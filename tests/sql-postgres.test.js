// Runs every SQL file of the project on a real PostgreSQL engine (PGlite) with a Supabase stub:
// 01_schema → 02_seed → 03_gai_area_entries → 04_import, then the whole chain again.
import {test, before} from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import {freshDb, run, counts, sqlFile, CATALOG} from './support/pg.js';

const json = p => JSON.parse(fs.readFileSync(new URL(p, import.meta.url), 'utf8'));
const seed = json('../src/data/seed.json');
const overlay = json('../src/data/gaiImport.json');
// The whole database is these four files, run in order.
const CHAIN = ['supabase/01_schema.sql', 'supabase/02_seed.sql', 'supabase/03_gai_area_entries.sql', 'supabase/04_import.sql'];
const runChain = async db => { for (const f of CHAIN) await run(db, f); };
/** Content fingerprint of every catalogue table. */
async function fingerprint(db) {
  const out = {};
  for (const t of CATALOG) out[t] = (await db.query(`select md5(coalesce(string_agg(x::text, '|' order by x::text), '')) h from public.${t} x`)).rows[0].h;
  return out;
}
async function columnTypes(db) {
  const {rows} = await db.query(`select table_name, column_name, data_type from information_schema.columns where table_schema = 'public'`);
  return Object.fromEntries(rows.map(r => [r.table_name + '.' + r.column_name, r.data_type]));
}
const TEXT = new Set(['text', 'character varying', 'character']);

let db, first;
before(async () => { db = await freshDb(); await runChain(db); first = {counts: await counts(db), hash: await fingerprint(db)}; });

test('full SQL chain runs on PostgreSQL and loads seed + import rows', () => {
  for (const t of CATALOG.filter(t => t !== 'gai_area_entries'))
    assert.equal(first.counts[t], seed[t].length + (overlay.insert[t]?.length || 0), t);
  assert.ok(first.counts.gai_area_entries > 0);
});

test('every SQL file can be run again: no error, no new rows, no changed rows', async () => {
  await runChain(db);
  assert.deepEqual(await counts(db), first.counts);
  assert.deepEqual(await fingerprint(db), first.hash);
});

test('filled columns in the database match the offline overlay with correct types', async () => {
  for (const [t, rows] of Object.entries(overlay.patch)) for (const p of rows) {
    const {rows: [r]} = await db.query(`select * from public.${t} where id = $1`, [p.id]);
    for (const [k, v] of Object.entries(p)) {
      const got = r[k] instanceof Date ? r[k].toISOString().slice(0, 10) : r[k];
      assert.deepEqual(got, v, `${t}#${p.id}.${k}`);
    }
  }
});

test("'' is only compared with or written to text columns", async () => {
  const types = await columnTypes(db);
  const files = CHAIN.filter(f => !f.includes('gai_area_entries'));
  for (const f of files) {
    const sql = sqlFile(f);
    for (const m of sql.matchAll(/^update public\.(\w+) set (\w+) = (.+?) where /gms)) {
      const [, table, col, value] = m, type = types[table + '.' + col];
      assert.ok(type, `${f}: unknown column ${table}.${col}`);
      const stmt = sql.slice(m.index, sql.indexOf(';\n', m.index));
      if (!TEXT.has(type)) {
        assert.ok(!new RegExp(`\\b${col}\\s*(=|<>|!=)\\s*''`).test(stmt), `${f}: ${table}.${col} (${type}) compared with ''`);
        assert.ok(!/^'/.test(value) || type === 'date' || type === 'uuid', `${f}: ${table}.${col} (${type}) set to a quoted literal ${value}`);
      }
      assert.notEqual(value.trim(), "''", `${f}: ${table}.${col} set to ''`);
    }
    for (const m of sql.matchAll(/\b(\w+)\s*(?:=|<>|!=)\s*''/g)) {
      const owners = Object.entries(types).filter(([k]) => k.endsWith('.' + m[1])).map(([, v]) => v);
      if (owners.length) assert.ok(owners.every(t => TEXT.has(t)), `${f}: ${m[1]} = '' on non-text column`); // else a setting such as search_path
    }
  }
});

test('no empty strings stored in nullable text columns written by the import', async () => {
  for (const [t, cols] of Object.entries({artist_social_links: ['label', 'link_type'], artist_works: ['note', 'source_url'], inside_jokes: ['context', 'location', 'source_label', 'source_url'], performances: ['youtube_url', 'karaoke_url', 'lyrics']}))
    for (const c of cols) assert.equal((await db.query(`select count(*)::int n from public.${t} where ${c} = ''`)).rows[0].n, 0, `${t}.${c}`);
});

test('foreign keys, unique keys and duplicate checks hold after the import', async () => {
  const zero = async (label, q) => assert.equal((await db.query(q)).rows.length, 0, label);
  await zero('performance house in another round', `select p.id from public.performances p join public.houses h on h.id = p.house_id where h.performance_round_id <> p.performance_round_id`);
  await zero('duplicate inside joke', `select joke from public.inside_jokes group by joke having count(*) > 1`);
  // 02_seed.sql already holds 2 duplicated links from the Laravel seeders (kept: existing data is never deleted);
  // the import must not add any new one.
  const dupLinks = `select artist_id, url from public.artist_social_links group by 1, 2 having count(*) > 1`;
  assert.deepEqual((await db.query(dupLinks)).rows.length, 2, 'only the known seed duplicates');
  await zero('duplicate imported social link', `select s.id from public.artist_social_links s where s.id > ${Math.max(...seed.artist_social_links.map(r => r.id))} and exists (select 1 from public.artist_social_links o where o.artist_id = s.artist_id and o.url = s.url and o.id <> s.id)`);
  await zero('duplicate imported work', `select artist_id, lower(title) from public.artist_works where id > ${Math.max(...seed.artist_works.map(r => r.id))} group by 1, 2 having count(*) > 1`);
  await zero('duplicate award', `select artist_id, lower(title) from public.artist_achievements where id > ${Math.max(...seed.artist_achievements.map(r => r.id))} group by 1, 2 having count(*) > 1`);
  await zero('performance without members', `select p.id from public.performances p where not exists (select 1 from public.artist_performance ap where ap.performance_id = p.id)`);
  // Identity sequences are past the explicit seed ids, so new rows never collide.
  for (const t of CATALOG.filter(t => !['artist_inside_joke', 'gai_area_entries'].includes(t))) {
    const {rows: [r]} = await db.query(`select (select coalesce(max(id), 0) from public.${t}) mx, pg_sequence_last_value(pg_get_serial_sequence('public.${t}', 'id')) last`);
    assert.ok(Number(r.last ?? 0) >= Number(r.mx), `${t} sequence behind max(id)`);
  }
});

test('re-running never overwrites admin edits or restores deleted rows', async () => {
  const d = await freshDb();
  for (const f of CHAIN.slice(0, 2)) await run(d, f);
  const target = overlay.patch.artists[0], perf = overlay.patch.performances.find(p => p.group_score != null);
  // Admin edits before the import: the import must keep them instead of filling its own values.
  await d.exec(`update public.artists set fandom_name = 'Sửa bởi admin', birth_date = date '2000-01-01' where id = ${target.id};
    delete from public.artist_works where id = ${seed.artist_works[0].id};`);
  for (const f of CHAIN) await run(d, f);
  // Admin edit after the import (group_score exists from now on): a re-run must keep it too.
  await d.exec(`update public.performances set group_score = 7 where id = ${perf.id}`);
  for (const f of CHAIN) await run(d, f);
  const {rows: [a]} = await d.query(`select fandom_name, birth_date::text b from public.artists where id = ${target.id}`);
  assert.deepEqual([a.fandom_name, a.b], ['Sửa bởi admin', '2000-01-01']);
  assert.equal((await d.query(`select group_score from public.performances where id = ${perf.id}`)).rows[0].group_score, 7);
  assert.equal((await d.query(`select 1 from public.artist_works where id = ${seed.artist_works[0].id}`)).rows.length, 0);
  await d.close();
});

test('Công 4 X-Song: rows from an earlier import (theme as title) are renamed, admin titles kept', async () => {
  const d = await freshDb();
  await runChain(d);
  const before = await counts(d);
  const R = `(select id from public.performance_rounds where number = 4)`, dir = 'images/congdien/congdien4';
  // State left by the earlier import: theme as title/slug and image paths built from it.
  const old = [['tich-tich-tinh-tang', 'thach-sanh', 'Thạch Sanh'], ['tren-dat-minh', 'thanh-giong', 'Thánh Gióng'], ['tieng-ru-coi-nguon', 'lac-long-quan-au-co', 'Sửa bởi admin']];
  for (const [slug, oldSlug, oldTitle] of old) await d.exec(`
    update public.artist_performance ap set image = '${dir}/thanhvien/${oldSlug}-' || a.slug || '.webp' from public.artists a
      where a.id = ap.artist_id and ap.performance_id = (select id from public.performances where performance_round_id = ${R} and slug = '${slug}');
    update public.performances set slug = '${oldSlug}', title = '${oldTitle}', image = '${dir}/tietmuc/${oldSlug}.webp' where performance_round_id = ${R} and slug = '${slug}';`);
  await run(d, 'supabase/04_import.sql');
  assert.deepEqual(await counts(d), before, 'no duplicate rows');
  const perf = async s => (await d.query(`select id, title, image from public.performances where performance_round_id = ${R} and slug = '${s}'`)).rows[0];
  for (const [slug, , title] of [['tich-tich-tinh-tang', , 'Tích Tịch Tình Tang'], ['tren-dat-minh', , 'Trên Đất Mình']]) {
    const p = await perf(slug);
    assert.deepEqual([p.title, p.image], [title, `${dir}/tietmuc/${slug}.webp`]);
    const {rows} = await d.query(`select image from public.artist_performance where performance_id = ${p.id}`);
    assert.ok(rows.length && rows.every(r => r.image.startsWith(`${dir}/thanhvien/${slug}-`)), slug);
  }
  // Title changed in the admin: the row is left alone.
  assert.equal((await perf('lac-long-quan-au-co')).title, 'Sửa bởi admin');
  assert.equal(await perf('tieng-ru-coi-nguon'), undefined);
  await d.close();
});

test('RLS: anon and non-admin users cannot write', async () => {
  for (const role of ['anon', 'authenticated']) {
    await db.exec(`set role ${role}`);
    try {
      assert.ok((await db.query('select count(*)::int n from public.artists')).rows[0].n > 0);
      await assert.rejects(db.exec(`insert into public.inside_jokes (joke, category) values ('x', 'program')`), role);
      const {affectedRows} = await db.query(`update public.artists set role = 'x'`).catch(() => ({affectedRows: 0}));
      assert.equal(affectedRows || 0, 0, role + ' update');
    } finally { await db.exec('reset role'); }
  }
});
