// One-shot, additive import of Gai Con's Area sheet snapshots into the 12 catalogue tables.
//
//   node scripts/import-gai-area.mjs
//
// Reads  : src/data/seed.json (original catalogue, never modified)
//          public/gai-area/data/*.json (Excel snapshots)
// Writes : src/data/gaiImport.json   – overlay applied to seed.json by the offline repository
//          supabase/04_import.sql – same changes for a live database
//
// Rules (docs/GAI_AREA.md): only INSERT rows that do not exist yet, and only fill columns that are NULL.
// Existing rows are never overwritten, so admin edits survive. Re-running the SQL is a no-op.
import fs from 'node:fs';
import {slugify} from '../src/models/catalog.js';

const root = new URL('..', import.meta.url);
const read = p => JSON.parse(fs.readFileSync(new URL(p, root), 'utf8'));
const seed = read('src/data/seed.json');
const sheet = id => read('public/gai-area/data/' + id + '.json').filter(r => !r.is_header);
const STAMP = '2026-12-08 00:00:00';

// ---------- helpers ----------
const norm = s => String(s ?? '').normalize('NFD').replace(/[̀-ͯ]/g, '').replace(/[đĐ]/g, 'd').toLowerCase().replace(/[^a-z0-9]+/g, ' ').trim();
const clean = s => String(s ?? '').replace(/[ \t]+\n/g, '\n').replace(/\s+$/g, '').replace(/^\s+/g, '');
const field = (r, ...labels) => r.fields.find(f => labels.includes(f.label.replace(/\s+/g, ' ').trim()));
const val = (r, ...labels) => { const v = clean(field(r, ...labels)?.value); return v || null; };
const httpUrl = u => { try { const x = new URL(u); return ['http:', 'https:'].includes(x.protocol) ? x.href : null; } catch { return null; } };
const urlOf = (r, ...labels) => httpUrl(field(r, ...labels)?.url);
const urlKey = u => { const x = new URL(u); return (x.hostname.replace(/^(www|m)\./, '').replace('threads.net', 'threads.com') + x.pathname.replace(/\/+$/, '')).toLowerCase(); };
/** d/m/yyyy → yyyy-mm-dd, only for real calendar dates (31/02 → null). */
const isoDate = s => {
  const m = /^(\d{1,2})\/(\d{1,2})\/(\d{4})$/.exec(String(s ?? '').trim()); if (!m) return null;
  const iso = `${m[3]}-${m[2].padStart(2, '0')}-${m[1].padStart(2, '0')}`, d = new Date(iso + 'T00:00:00Z');
  return !Number.isNaN(d.getTime()) && d.toISOString().slice(0, 10) === iso ? iso : null;
};
const nextId = rows => Math.max(0, ...rows.map(r => r.id || 0)) + 1;

const artistKeys = seed.artists.map(a => ({ a, key: norm(a.stage_name) }));
const artistByName = name => artistKeys.find(x => x.key === norm(name))?.a;
/** Artists whose stage name appears as whole words inside free text. */
const artistsIn = text => {
  const t = ' ' + norm(text) + ' ';
  return artistKeys.filter(({ key }) => key.length >= 2 && t.includes(' ' + key + ' ')).map(x => x.a);
};

// ---------- output ----------
const insert = Object.fromEntries(Object.keys(seed).map(t => [t, []]));
const patch = Object.fromEntries(Object.keys(seed).map(t => [t, []]));
const sql = [];
/** Text literal; '' and whitespace-only become NULL so no empty string ever reaches the database. */
const q = v => v == null || String(v).trim() === '' ? 'null' : "'" + String(v).replace(/'/g, "''") + "'";
const all = t => [...seed[t], ...insert[t]];

// Column types of every column this script writes (supabase/01_schema.sql).
// Anything not listed is text. tests/sql-postgres.test.js checks this map against the real database schema.
const COLUMN_TYPES = {
  artists: { birth_date: 'date', birth_year: 'integer', sort_order: 'integer' },
  performances: { aired_at: 'date', group_score: 'integer', house_id: 'bigint', performance_round_id: 'bigint', sort_order: 'integer' },
  artist_round_scores: { fire_score: 'integer', rank: 'integer' },
  artist_house: { is_leader: 'boolean', sort_order: 'integer' },
  artist_performance: { sort_order: 'integer' },
  houses: { sort_order: 'integer' },
  performance_rounds: { number: 'integer', sort_order: 'integer' }
};
const typeOf = (table, col) => COLUMN_TYPES[table]?.[col] || 'text';
const INT = /^-?\d+$/, UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
/** Normalises a JS value to the column type: returns null for empty or invalid input. */
function typed(type, v) {
  if (v == null) return null;
  if (typeof v === 'string') { v = v.trim(); if (!v) return null; }
  switch (type) {
    case 'integer': case 'bigint': case 'smallint': { const n = typeof v === 'number' ? v : INT.test(v) ? Number(v) : NaN; return Number.isSafeInteger(n) ? n : null; }
    case 'numeric': { const n = typeof v === 'number' ? v : /^-?\d+(\.\d+)?$/.test(v) ? Number(v) : NaN; return Number.isFinite(n) ? n : null; }
    case 'boolean': return typeof v === 'boolean' ? v : ({ true: true, false: false, t: true, f: false, '1': true, '0': false })[String(v).toLowerCase()] ?? null;
    case 'date': return /^\d{4}-\d{2}-\d{2}$/.test(v) && isoDate(v.slice(8) + '/' + v.slice(5, 7) + '/' + v.slice(0, 4)) === v ? v : null;
    case 'uuid': return UUID.test(v) ? v.toLowerCase() : null;
    case 'jsonb': return typeof v === 'string' ? (() => { try { return JSON.parse(v); } catch { return null; } })() : v;
    default: return String(v);
  }
}
/** SQL literal for a value already normalised by typed(). */
function lit(type, v) {
  if (v == null) return 'null';
  switch (type) {
    case 'integer': case 'bigint': case 'smallint': case 'numeric': return String(v);
    case 'boolean': return v ? 'true' : 'false';
    case 'date': return `date '${v}'`;
    case 'uuid': return `'${v}'::uuid`;
    case 'jsonb': return q(JSON.stringify(v)) + '::jsonb';
    default: return q(v);
  }
}
/** "Column is still empty" in a form that is valid for its type: only text can be compared with ''. */
const emptyGuard = (table, col) => typeOf(table, col) === 'text' ? `(${col} is null or ${col} = '')` : `${col} is null`;
const isEmpty = v => v == null || (typeof v === 'string' && v.trim() === '');

function fill(table, row, values, where) {
  const existing = patch[table].find(p => p.id === row.id);
  const changes = {};
  for (const [k, raw] of Object.entries(values)) {
    const v = typed(typeOf(table, k), raw);
    // Fill only columns empty in the catalogue and not already filled by an earlier sheet row (no duplicate updates).
    if (v != null && isEmpty(row[k]) && !(existing && k in existing)) changes[k] = v;
  }
  if (!Object.keys(changes).length) return;
  if (existing) Object.assign(existing, changes); else patch[table].push({ id: row.id, ...changes });
  for (const [k, v] of Object.entries(changes))
    sql.push(`update public.${table} set ${k} = ${lit(typeOf(table, k), v)} where ${where} and ${emptyGuard(table, k)};`);
}

// ---------- 0. data fix for databases filled before 12/2026 ----------
// Inside jokes once stored a literal backslash-n (two characters) instead of a line break.
// standard_conforming_strings = on: '\n' is the two-character sequence, E'\n' a real newline.
sql.push('\n-- 0. Sửa Inside Joke lưu "\\n" dạng chữ thay vì xuống dòng (dòng không chứa chuỗi này không bị đổi)');
for (const col of ['joke', 'context', 'location'])
  sql.push(String.raw`update public.inside_jokes set ${col} = regexp_replace(${col}, '[ \t]*\\n', E'\n', 'g') where strpos(${col}, '\n') > 0;`);

// ---------- 1. artists: fill fandom / birth date gaps ----------
sql.push('\n-- 1. Anh Tài: chỉ điền các ô đang trống');
for (const r of sheet('tram-thong-tin').filter(r => r.group_name.startsWith('Hồ sơ'))) {
  const a = artistByName(val(r, 'ANH TÀI') || r.title); if (!a) continue;
  const birth = isoDate(val(r, 'NGÀY SINH'));
  fill('artists', a, { fandom_name: val(r, 'FANDOM'), birth_date: birth }, `slug = ${q(a.slug)}`);
}
for (const r of sheet('inside-joke').filter(r => r.group_name === 'Biệt danh & fandom')) {
  const a = artistByName((val(r, 'Nghệ Danh') || '').replace(/[^\p{L}\p{N}\s().'-]/gu, '').trim()); if (!a) continue;
  fill('artists', a, { fandom_name: val(r, 'Fandom') }, `slug = ${q(a.slug)}`);
}

// ---------- 2. artist_social_links: links not catalogued yet ----------
sql.push('\n-- 2. Mạng xã hội Anh Tài chưa có trong catalogue');
const platformOf = host => [[/facebook\.com|m\.me|messenger\.com/, 'Facebook'], [/instagram\.com/, 'Instagram'], [/threads\.(com|net)/, 'Threads'], [/tiktok\.com/, 'TikTok'], [/youtube\.com|youtu\.be/, 'YouTube'], [/spotify\.com/, 'Spotify'], [/zalo\.me/, 'Zalo']].find(([re]) => re.test(host))?.[1];
const knownUrl = new Set(seed.artist_social_links.map(s => s.artist_id + '|' + urlKey(s.url)));
// Sheet columns drift, so fan clubs / community groups are detected from the page name, not the column.
const FAN = /\bFC\b|\bfan|\bhub\b|\bhội\b|\bteam\b|\bđu\b|cộng đồng|gia đình/i;
function addSocial(a, url, label, category, linkType) {
  const platform = platformOf(new URL(url).hostname); if (!platform) return;
  if (category !== 'broadcast' && (FAN.test(label) || platform === 'Zalo')) { category = 'fan'; linkType = 'Cộng đồng'; }
  const key = a.id + '|' + urlKey(url); if (knownUrl.has(key)) return; knownUrl.add(key);
  const sort = Math.max(0, ...all('artist_social_links').filter(s => s.artist_id === a.id).map(s => s.sort_order)) + 1;
  const row = { id: nextId(all('artist_social_links')), artist_id: a.id, platform, category, link_type: linkType, label, url, sort_order: sort, created_at: STAMP, updated_at: STAMP };
  insert.artist_social_links.push(row);
  sql.push(`insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, ${q(platform)}, ${q(category)}, ${q(linkType)}, ${q(label)}, ${q(url)}, coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = ${q(a.slug)}
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = ${q(url)});`);
}
const categoryOf = label => /BROADCAST/.test(label) ? 'broadcast' : /TRANG CÁ NHÂN/.test(label) ? 'personal' : 'official';
for (const r of sheet('tram-thong-tin')) {
  if (r.group_name.startsWith('Broadcast')) {
    const url = urlOf(r, 'BROADCAST'); if (!url) continue;
    for (const a of artistsIn(val(r, 'ANH TÀI'))) addSocial(a, url, clean(r.title), 'broadcast', 'Broadcast nhóm');
    continue;
  }
  const a = artistByName(val(r, 'ANH TÀI') || r.title); if (!a) continue;
  for (const f of r.fields) {
    const url = httpUrl(f.url); if (!url) continue;
    const label = f.label.replace(/\s+/g, ' ').replace(/\(.*\)/, '').trim();
    if (!/TRANG CÁ NHÂN|INSTAGRAM|THREADS|YOUTUBE|SPOTIFY|FANPAGE|FACEBOOK|TIKTOK/.test(label)) continue;
    addSocial(a, url, clean(f.value).split('\n')[0] || label, categoryOf(label), label.charAt(0) + label.slice(1).toLowerCase());
  }
}

// ---------- 3. artist_works: music + film projects ----------
sql.push('\n-- 3. Tác phẩm: dự án âm nhạc và phim');
const knownWork = new Set(seed.artist_works.map(w => w.artist_id + '|' + norm(w.title)));
for (const r of sheet('full-content').filter(r => /DỰ ÁN\/SẢN PHẨM ÂM NHẠC|DỰ ÁN PHIM/.test(r.group_name))) {
  const title = val(r, 'Tên dự án, sản phẩm'); if (!title) continue;
  const type = val(r, 'Loại') || (/PHIM/.test(r.group_name) ? 'Phim' : 'Âm nhạc');
  const date = val(r, 'Ngày ra mắt');
  const note = [val(r, 'Dự án', 'Vai trò'), date && /\d/.test(date) ? 'Ra mắt ' + date : null].filter(Boolean).join(' · ') || null;
  const url = urlOf(r, 'Link');
  for (const a of artistsIn(val(r, 'Anh tài'))) {
    const key = a.id + '|' + norm(title); if (knownWork.has(key)) continue; knownWork.add(key);
    const sort = Math.max(0, ...all('artist_works').filter(w => w.artist_id === a.id).map(w => w.sort_order)) + 1;
    insert.artist_works.push({ id: nextId(all('artist_works')), artist_id: a.id, title, type, note, source_url: url, sort_order: sort, created_at: STAMP, updated_at: STAMP });
    sql.push(`insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, ${q(title)}, ${q(type)}, ${q(note)}, ${q(url)}, coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = ${q(a.slug)}
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower(${q(title)}));`);
  }
}

// ---------- 4. performances: lyrics + missing video links ----------
sql.push('\n-- 4. Tiết mục: lời bài hát và link còn thiếu');
const perfByTitle = new Map();
for (const p of seed.performances) { const k = norm(p.title); perfByTitle.set(k, [...(perfByTitle.get(k) || []), p]); }
const roundSlug = p => seed.performance_rounds.find(r => r.id === p.performance_round_id).slug;
const perfWhere = p => `slug = ${q(p.slug)} and performance_round_id = (select id from public.performance_rounds where slug = ${q(roundSlug(p))})`;
// Some sheet cells append a fan-made English version after the original lyrics, opened by a credit line
// ("Engsub by…", "English Singable Adaptation…", "… bản Tiếng Anh", "Title: …"), sometimes after a "____" rule.
// Only that appended version is dropped; English lines inside the original song stay.
const ENGLISH_VERSION = /Engsub|English Singable|English translation|Fan-made English|bản Tiếng Anh|^\s*Title:/i;
const RULE = /^[\s​_-]*_{3,}[\s​_-]*$/;
const withoutEnglishVersion = text => {
  if (!text) return text;
  const lines = text.split('\n'); let cut = lines.findIndex(l => ENGLISH_VERSION.test(l));
  if (cut < 0) return text;
  for (let i = cut - 1; i >= Math.max(0, cut - 2); i--) if (RULE.test(lines[i])) cut = i;
  return clean(lines.slice(0, cut).join('\n')) || null;
};
const lyricsTrim = []; // written to supabase/05_lyrics_bo_ban_tieng_anh.sql
const soloFix = []; // written to supabase/06_tiet_muc_dung_si.sql
for (const r of sheet('lyrics').filter(r => r.group_name !== 'Fanchant')) {
  const full = val(r, 'LYRICS'), lyrics = withoutEnglishVersion(full);
  for (const p of perfByTitle.get(norm(val(r, 'TÊN BÀI') || r.title)) || []) {
    if (full && lyrics !== full) lyricsTrim.push(`update public.performances set lyrics = ${q(lyrics)} where ${perfWhere(p)} and lyrics = ${q(full)};`);
    fill('performances', p, { lyrics, youtube_url: urlOf(r, 'TÊN BÀI'), karaoke_url: urlOf(r, 'Karaoke') }, perfWhere(p));
  }
}
for (const r of sheet('hanh-trinh').filter(r => r.group_name === 'Tổng hợp tiết mục')) {
  for (const p of perfByTitle.get(norm(val(r, 'Tiết mục'))) || [])
    fill('performances', p, { youtube_url: urlOf(r, 'Tiết mục'), karaoke_url: urlOf(r, 'Karaoke') }, perfWhere(p));
}

// ---------- 5. inside_jokes + artist links ----------
sql.push('\n-- 5. Inside Joke từ kho cộng đồng (bỏ qua câu đã có)');
const knownJoke = new Set(seed.inside_jokes.map(j => norm(j.joke)));
function addJoke({ joke, context, location, source_label, source_url, category }, artists) {
  joke = clean(joke); if (!joke || knownJoke.has(norm(joke))) return; knownJoke.add(norm(joke));
  const sort = Math.max(0, ...all('inside_jokes').filter(j => j.category === category).map(j => j.sort_order)) + 1;
  const row = { id: nextId(all('inside_jokes')), joke, context, location, source_label, source_url, category, sort_order: sort, created_at: STAMP, updated_at: STAMP };
  insert.inside_jokes.push(row);
  const uniq = [...new Map(artists.map(a => [a.id, a])).values()];
  uniq.forEach(a => insert.artist_inside_joke.push({ inside_joke_id: row.id, artist_id: a.id }));
  sql.push(`with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select ${q(joke)}, ${q(context)}, ${q(location)}, ${q(source_label)}, ${q(source_url)}, ${q(category)}, coalesce((select max(sort_order) from public.inside_jokes where category = ${q(category)}), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = ${q(joke)})
  returning id
)` + (uniq.length
    ? `\ninsert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in (${uniq.map(a => q(a.slug)).join(', ')});`
    : '\nselect count(*) from j;'));
}
for (const r of sheet('inside-joke')) {
  const g = r.group_name;
  if (g === 'Trong chương trình' || g === 'Điểm nhấn các tập' || g === 'Cộng đồng') {
    const portal = field(r, 'Cổng dịch chuyển', 'Cổng dịch chuyển (Threads, Fb, TikTok,...)');
    const context = val(r, 'Người/ Ngữ cảnh');
    addJoke({
      joke: val(r, 'INSIDE JOKES', 'HIGHLIGHTS'), context, location: val(r, 'Ở đâu (Kèm time)'),
      source_label: clean(portal?.value) || null, source_url: httpUrl(portal?.url),
      category: g === 'Cộng đồng' ? 'community' : 'program'
    }, artistsIn(context));
  } else if (g === 'Biệt danh & fandom') {
    const a = artistByName((val(r, 'Nghệ Danh') || '').replace(/[^\p{L}\p{N}\s().'-]/gu, '').trim()); if (!a) continue;
    const nick = val(r, '"Nghệ" Danh'), slogan = val(r, 'Slo-không-chính-thức-gan');
    if (nick) addJoke({ joke: nick, context: 'Biệt danh của ' + a.stage_name, location: null, source_label: null, source_url: null, category: 'community' }, [a]);
    if (slogan) addJoke({ joke: slogan, context: 'Slogan không chính thức của ' + a.stage_name, location: null, source_label: null, source_url: null, category: 'community' }, [a]);
  }
}

// ---------- 6. rounds after the catalogue: houses, performances, members, fire scores, awards ----------
// Source: sheet "Hành trình công diễn". "Tổng hợp tiết mục" lists blocks (house row + member rows) per round;
// the per-round column groups hold the individual fire-score table (rows 84+) split across columns H..Z.
const journey = read('public/gai-area/data/hanh-trinh.json');
const emojiAlias = new Map();
for (const r of sheet('inside-joke').filter(r => r.group_name === 'Biệt danh & fandom')) {
  const raw = val(r, 'Nghệ Danh') || ''; const a = artistByName(raw.replace(/[^\p{L}\p{N}\s().'-]/gu, '').trim());
  const emoji = raw.replace(/[\p{L}\p{N}\s().'-]/gu, '').trim(); if (a && emoji) emojiAlias.set(emoji, a);
}
const compact = s => norm(s).replace(/ /g, '');
function artistLoose(name) {
  const raw = clean(name); if (!raw) return null;
  if (emojiAlias.has(raw)) return emojiAlias.get(raw);
  const exact = artistByName(raw.replace(/[^\p{L}\p{N}\s().'&-]/gu, '').trim()) || artistKeys.find(x => compact(x.a.stage_name) === compact(raw))?.a;
  if (exact) return exact;
  const found = artistsIn(raw); return found.length === 1 ? found[0] : null;
}
const sentence = s => { const t = clean(s).toLocaleLowerCase('vi'); return t.charAt(0).toLocaleUpperCase('vi') + t.slice(1); };
const roundNumber = title => /HỘI NGỘ/i.test(title) ? 0 : /CHUNG KẾT/i.test(title) ? 6 : Number(/CÔNG DIỄN\s+(\d+)/i.exec(title)?.[1]);

// 6a. parse performance blocks
const blocks = []; let round = null, stage = null, block = null;
for (const r of journey.filter(r => r.group_name === 'Tổng hợp tiết mục' && !r.is_header).sort((a, b) => a.source_row - b.source_row)) {
  const content = val(r, 'Nội dung'), house = val(r, 'Nhóm'), score = val(r, 'Điểm nhóm'), artist = val(r, 'Anh tài');
  if (content && /^CÔNG DIỄN/i.test(content)) { round = { number: roundNumber(content), theme: sentence(content.split(':').slice(1).join(':')) }; stage = null; block = null; continue; }
  if (content && /^HẾT NỘI DUNG/i.test(content)) { round = null; block = null; continue; }
  if (!round) continue;
  if (content) stage = content;
  if (house) {
    block = { round, stage, house: clean(house).replace(/\s*🟥\s*/g, '').trim(), score: null, title: val(r, 'Tiết mục'), youtube: urlOf(r, 'Tiết mục'), karaoke: urlOf(r, 'Karaoke'), members: [] };
    blocks.push(block);
  }
  if (!block) continue;
  if (block.score == null && (typed('integer', score) ?? -1) >= 0) block.score = typed('integer', score);
  const a = artistLoose(artist); if (a && !block.members.some(m => m.id === a.id)) block.members.push(a);
}

// 6b. new rounds (the catalogue stops at the latest round it knows)
sql.push('\n-- 6. Công diễn mới: nhà / liên minh, tiết mục, thành viên, điểm nhóm');
const knownRounds = new Set(seed.performance_rounds.map(r => r.number));
const roundRow = new Map(seed.performance_rounds.map(r => [r.number, r]));
for (const rd of [...new Map(blocks.map(b => [b.round.number, b.round])).values()]) {
  if (knownRounds.has(rd.number)) continue;
  const name = rd.number === 6 ? 'Chung kết' : 'Công diễn ' + rd.number, slug = slugify(name);
  const row = { id: nextId(all('performance_rounds')), number: rd.number, slug, name, theme: rd.theme || null, status: 'completed', status_note: null, sort_order: rd.number };
  insert.performance_rounds.push(row); roundRow.set(rd.number, row);
  sql.push(`insert into public.performance_rounds (number, slug, name, theme, status, sort_order)
select ${rd.number}, ${q(slug)}, ${q(name)}, ${q(row.theme)}, 'completed', ${rd.number}
where not exists (select 1 from public.performance_rounds where number = ${rd.number});`);
}
const roundSql = n => `(select id from public.performance_rounds where number = ${n})`;

// 6c. houses, performances and members for new rounds; group score for every round
const usedSlugs = new Map();
const uniqueSlug = (roundId, base) => { const key = roundId + '|'; const set = usedSlugs.get(key) || new Set(all('performances').filter(p => p.performance_round_id === roundId).map(p => p.slug)); usedSlugs.set(key, set); let s = base || 'tiet-muc', i = 2; while (set.has(s)) s = base + '-' + i++; set.add(s); return s; };
for (const b of blocks) {
  const rd = roundRow.get(b.round.number); if (!rd) continue;
  const isNew = !knownRounds.has(b.round.number);
  if (!isNew) {
    for (const p of (perfByTitle.get(norm(b.title)) || []).filter(p => p.performance_round_id === rd.id))
      fill('performances', p, { group_score: b.score }, perfWhere(p));
    continue;
  }
  const houseSlug = slugify(b.house);
  let house = all('houses').find(h => h.performance_round_id === rd.id && h.slug === houseSlug);
  if (!house) {
    house = { id: nextId(all('houses')), performance_round_id: rd.id, slug: houseSlug, name: b.house, leader_artist_id: null, image: null, sort_order: all('houses').filter(h => h.performance_round_id === rd.id).length + 1 };
    insert.houses.push(house);
    sql.push(`insert into public.houses (performance_round_id, slug, name, sort_order)
select ${roundSql(b.round.number)}, ${q(houseSlug)}, ${q(b.house)}, ${lit('integer', house.sort_order)}
where not exists (select 1 from public.houses where performance_round_id = ${roundSql(b.round.number)} and slug = ${q(houseSlug)});`);
  }
  const houseSql = `(select id from public.houses where performance_round_id = ${roundSql(b.round.number)} and slug = ${q(houseSlug)})`;
  b.members.forEach(a => {
    if (all('artist_house').some(x => x.house_id === house.id && x.artist_id === a.id)) return;
    const sort = all('artist_house').filter(x => x.house_id === house.id).length + 1;
    insert.artist_house.push({ id: nextId(all('artist_house')), house_id: house.id, artist_id: a.id, image: null, is_leader: false, sort_order: sort });
    sql.push(`insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select ${houseSql}, a.id, ${lit('boolean', false)}, ${lit('integer', sort)} from public.artists a where a.slug = ${q(a.slug)}
on conflict (house_id, artist_id) do nothing;`);
  });
  if (!b.title) continue;
  // "Chủ đề: <theme>\n<song>" (Công 4 X-Song): the song is the title. Earlier imports used the theme line.
  const lines = clean(b.title).split('\n').map(s => s.trim()).filter(Boolean);
  const themed = /^Chủ đề:/i.test(lines[0]) && lines.length > 1;
  const title = themed ? lines[1] : lines[0].replace(/^Chủ đề:\s*/i, '');
  const type = b.stage ? clean(b.stage).split('\n')[0].replace(/\s*\(.*$/, '').trim() : 'Công diễn';
  const slug = uniqueSlug(rd.id, slugify(title));
  // "Vòng Dũng sĩ" numbers are each artist's own stage, not the house's: they stay outside every house.
  const solo = /dũng sĩ/i.test(type);
  const legacy = themed ? { title: lines[0].replace(/^Chủ đề:\s*/i, ''), slug: null } : null;
  if (legacy) {
    legacy.slug = slugify(legacy.title);
    const dir = `images/congdien/${rd.slug.replace(/-/g, '')}`;
    // Rename a row created by an earlier import, only while title, slug and image are still the generated values.
    sql.push(`update public.performances set title = ${q(title)}, slug = ${q(slug)},
  image = case when image = ${q(`${dir}/tietmuc/${legacy.slug}.webp`)} then ${q(`${dir}/tietmuc/${slug}.webp`)} else image end
where performance_round_id = ${roundSql(b.round.number)} and slug = ${q(legacy.slug)} and title = ${q(legacy.title)}
  and not exists (select 1 from public.performances where performance_round_id = ${roundSql(b.round.number)} and slug = ${q(slug)});`);
  }
  const perf = { id: nextId(all('performances')), performance_round_id: rd.id, house_id: solo ? null : house.id, title, slug, type, image: null, youtube_url: b.youtube, karaoke_url: b.karaoke, facebook_url: null, aired_at: null, sort_order: all('performances').filter(p => p.performance_round_id === rd.id).length + 1, group_score: b.score };
  insert.performances.push(perf);
  sql.push(`insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select ${roundSql(b.round.number)}, ${solo ? 'null' : houseSql}, ${q(title)}, ${q(slug)}, ${q(type)}, ${q(b.youtube)}, ${q(b.karaoke)}, ${lit('integer', typed('integer', b.score))}, ${lit('integer', perf.sort_order)}
where not exists (select 1 from public.performances where performance_round_id = ${roundSql(b.round.number)} and slug = ${q(slug)})${legacy ? `
  and not exists (select 1 from public.performances where performance_round_id = ${roundSql(b.round.number)} and slug = ${q(legacy.slug)})` : ''};`);
  // Rows an earlier import attached to the house are detached only while they still point at that generated house.
  if (solo) soloFix.push(`update public.performances set house_id = null where performance_round_id = ${roundSql(b.round.number)} and slug = ${q(slug)} and house_id = ${houseSql};`);
  const perfSql = `(select id from public.performances where performance_round_id = ${roundSql(b.round.number)} and slug = ${q(slug)})`;
  b.members.forEach((a, i) => {
    insert.artist_performance.push({ id: nextId(all('artist_performance')), performance_id: perf.id, artist_id: a.id, image: null, sort_order: i + 1 });
    sql.push(`insert into public.artist_performance (performance_id, artist_id, sort_order)
select ${perfSql}, a.id, ${lit('integer', i + 1)} from public.artists a where a.slug = ${q(a.slug)}${legacy ? ` and ${perfSql} is not null` : ''}
on conflict (performance_id, artist_id) do nothing;`);
    if (legacy) {
      const dir = `images/congdien/${rd.slug.replace(/-/g, '')}/thanhvien`;
      sql.push(`update public.artist_performance set image = ${q(`${dir}/${slug}-${a.slug}.webp`)}
where performance_id = ${perfSql} and artist_id = (select id from public.artists where slug = ${q(a.slug)}) and image = ${q(`${dir}/${legacy.slug}-${a.slug}.webp`)};`);
    }
  });
}

// 6d. individual fire scores + awards (table rows 84+, columns H..Z across the per-round groups)
sql.push('\n-- 7. Điểm Hỏa Lực cá nhân các công diễn chưa có điểm');
const colNo = c => [.../^([A-Z]+)/.exec(c)[1]].reduce((n, ch) => n * 26 + ch.charCodeAt(0) - 64, 0);
const cells = new Map();
for (const r of journey.filter(r => r.group_name !== 'Tổng hợp tiết mục'))
  for (const f of r.fields) { const m = /^([A-Z]+)(\d+)$/.exec(f.cell); if (m) cells.set(f.cell, clean(f.value)); }
const cell = (col, row) => cells.get(col + row) ?? null;
const scoreCols = [['I', 0], ['K', 1], ['M', 2], ['O', 3], ['Q', 4], ['S', 5]];
const nextCol = c => String.fromCharCode(c.charCodeAt(0) + 1);
const knownScore = new Set(seed.artist_round_scores.map(s => s.artist_id + '|' + s.performance_round_id));
const awards = [];
for (let row = 84; row < 160; row++) {
  const a = artistLoose(cell('H', row)); if (!a) continue;
  for (const [col, n] of scoreCols) {
    const rd = roundRow.get(n), score = cell(col, row), rank = cell(nextCol(col), row);
    if (!rd || !/^\d+$/.test(score || '')) continue;
    const key = a.id + '|' + rd.id; if (knownScore.has(key)) continue; knownScore.add(key);
    const fire = typed('integer', score), rk = typed('integer', rank) > 0 ? typed('integer', rank) : null;
    if (fire == null || fire < 0) continue;
    insert.artist_round_scores.push({ id: nextId(all('artist_round_scores')), artist_id: a.id, performance_round_id: rd.id, fire_score: fire, rank: rk, note: null });
    sql.push(`insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, ${roundSql(n)}, ${lit('integer', fire)}, ${lit('integer', rk)} from public.artists a where a.slug = ${q(a.slug)}
on conflict (artist_id, performance_round_id) do nothing;`);
  }
  for (const [col, label] of [['U', 'Danh hiệu trong chương trình'], ['V', 'Giải thưởng chính'], ['W', 'Giải thưởng do NSX trao tặng'], ['X', 'Giải thưởng do khán giả bình chọn'], ['Y', 'Tiếp sức Anh Tài']])
    for (const title of (cell(col, row) || '').split(/\s*[\/\n]\s*/).map(t => t.replace(/[^\p{L}\p{N}\s,.&'-]/gu, '').replace(/\s+/g, ' ').trim()).filter(Boolean))
      awards.push({ a, title, label });
}
sql.push('\n-- 8. Danh hiệu và giải thưởng ATVNCG 2026');
const knownAward = new Set(seed.artist_achievements.map(x => x.artist_id + '|' + norm(x.title)));
for (const { a, title, label } of awards) {
  const key = a.id + '|' + norm(title); if (knownAward.has(key)) continue; knownAward.add(key);
  const description = label + ' · Anh Trai Vượt Ngàn Chông Gai 2026';
  const sort = Math.max(0, ...all('artist_achievements').filter(x => x.artist_id === a.id).map(x => x.sort_order)) + 1;
  insert.artist_achievements.push({ id: nextId(all('artist_achievements')), artist_id: a.id, title, description, year: '2026', source_url: null, sort_order: sort, created_at: STAMP, updated_at: STAMP });
  sql.push(`insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, ${q(title)}, ${q(description)}, '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = ${q(a.slug)}
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower(${q(title)}));`);
}

// ---------- 9. images for the imported rounds (Công 3+) ----------
// Standard names (public/images/congdien/README.txt, scripts/round-image-folders.mjs). A path is linked only when the
// file exists (a real picture or an "ẢNH TẠM" placeholder, so replacing the file later needs no data change), and the SQL only fills an empty image column, so images changed in the admin are never replaced.
// Replace a file with the real picture (same name) and redeploy: no data change needed.
sql.push('\n-- 9. Ảnh nhà / tiết mục / thành viên các công mới (đường dẫn chuẩn, kể cả ảnh tạm): chỉ khi ô ảnh đang trống');
const roundOfId = id => all('performance_rounds').find(r => r.id === id);
const imagePath = (rd, sub, name) => {
  const rel = `images/congdien/${rd.slug.replace(/-/g, '')}/${sub}/${name}.webp`;
  return fs.existsSync(new URL('public/' + rel, root)) ? rel : null;
};
const imageGuard = `and ${emptyGuard('houses', 'image')};`;
const artistSql = a => `(select id from public.artists where slug = ${q(a.slug)})`;
const artistOf = id => all("artists").find(a => a.id === id);
for (const h of insert.houses) {
  const rd = roundOfId(h.performance_round_id), img = imagePath(rd, 'nha', h.slug);
  if (!img) continue;
  const houseSql = `(select id from public.houses where performance_round_id = ${roundSql(rd.number)} and slug = ${q(h.slug)})`;
  h.image = img;
  sql.push(`update public.houses set image = ${q(img)} where performance_round_id = ${roundSql(rd.number)} and slug = ${q(h.slug)} ${imageGuard}`);
  // House members share the house picture, as in Công 1–2.
  for (const m of insert.artist_house.filter(x => x.house_id === h.id)) {
    m.image = img;
    sql.push(`update public.artist_house set image = ${q(img)} where house_id = ${houseSql} and artist_id = ${artistSql(artistOf(m.artist_id))} ${imageGuard}`);
  }
}
for (const p of insert.performances) {
  const rd = roundOfId(p.performance_round_id);
  const perfSql = `(select id from public.performances where performance_round_id = ${roundSql(rd.number)} and slug = ${q(p.slug)})`;
  const img = imagePath(rd, 'tietmuc', p.slug);
  if (img) { p.image = img; sql.push(`update public.performances set image = ${q(img)} where performance_round_id = ${roundSql(rd.number)} and slug = ${q(p.slug)} ${imageGuard}`); }
  for (const m of insert.artist_performance.filter(x => x.performance_id === p.id)) {
    const a = artistOf(m.artist_id), mi = imagePath(rd, 'thanhvien', p.slug + '-' + a.slug);
    if (!mi) continue;
    m.image = mi;
    sql.push(`update public.artist_performance set image = ${q(mi)} where performance_id = ${perfSql} and artist_id = ${artistSql(a)} ${imageGuard}`);
  }
}

// ---------- write ----------
const counts = Object.fromEntries(Object.entries(insert).filter(([, v]) => v.length).map(([k, v]) => [k, v.length]));
const patched = Object.fromEntries(Object.entries(patch).filter(([, v]) => v.length).map(([k, v]) => [k, v.length]));
const overlay = { source: "GAI CON'S AREA 2026 snapshots (public/gai-area/data)", generated_by: 'scripts/import-gai-area.mjs', insert: Object.fromEntries(Object.entries(insert).filter(([, v]) => v.length)), patch: Object.fromEntries(Object.entries(patch).filter(([, v]) => v.length)) };
fs.writeFileSync(new URL('src/data/gaiImport.json', root), JSON.stringify(overlay, null, 1) + '\n');
fs.writeFileSync(new URL('supabase/04_import.sql', root),
  `-- 04_import.sql — sinh bởi scripts/import-gai-area.mjs, không sửa tay.
-- Nhập bổ sung dữ liệu Gai Con's Area vào các bảng catalogue: chỉ thêm dòng chưa có và chỉ điền cột đang trống,
-- không ghi đè dòng có sẵn hay chỉnh sửa của admin. Chạy lại an toàn. Chạy sau 01_schema.sql, 02_seed.sql, 03_gai_area_entries.sql.
-- Rows: ${JSON.stringify(counts)} · filled: ${JSON.stringify(patched)}
begin;
${sql.join('\n')}

commit;
`);
fs.writeFileSync(new URL('supabase/05_lyrics_bo_ban_tieng_anh.sql', root),
  `-- 05_lyrics_bo_ban_tieng_anh.sql — sinh bởi scripts/import-gai-area.mjs, không sửa tay.
-- Bỏ bản dịch tiếng Anh do fan làm đã bị nhập nối sau lời gốc (${lyricsTrim.length} bài).
-- Mỗi câu chỉ sửa khi lời vẫn y nguyên bản nhập cũ: lời đã sửa trong admin không bị đụng. Chạy lại an toàn.
-- Chạy sau 04_import.sql.
begin;
${lyricsTrim.join('\n')}

commit;
`);
fs.writeFileSync(new URL('supabase/06_tiet_muc_dung_si.sql', root),
  `-- 06_tiet_muc_dung_si.sql — sinh bởi scripts/import-gai-area.mjs, không sửa tay.
-- Tiết mục "Vòng Dũng sĩ" (${soloFix.length}) là sân khấu riêng của Anh Tài, không thuộc nhà nào: bỏ gán nhà mà lần nhập trước đã đặt.
-- Chỉ sửa khi tiết mục vẫn gắn đúng nhà do lần nhập trước tạo; nhà đã đổi trong admin không bị đụng. Chạy lại an toàn. Chạy sau 04_import.sql.
begin;
${soloFix.join('\n')}

commit;
`);
console.log('inserted', counts, 'patched', patched, 'lyrics trimmed', lyricsTrim.length, 'solo fixed', soloFix.length);
