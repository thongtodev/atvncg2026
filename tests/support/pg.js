// Real PostgreSQL (PGlite, WASM) with the minimum Supabase surface the project SQL relies on:
// roles anon/authenticated, auth.users + auth.uid(), storage.buckets/objects.
import fs from 'node:fs';
import {PGlite} from '@electric-sql/pglite';

export const SUPABASE_STUB = `
create role anon nologin; create role authenticated nologin;
create schema auth; create schema storage;
create table auth.users (id uuid primary key);
create function auth.uid() returns uuid language sql stable as $$ select nullif(current_setting('request.jwt.claim.sub', true), '')::uuid $$;
grant usage on schema auth, storage to anon, authenticated; grant execute on function auth.uid() to anon, authenticated;
create table storage.buckets (id text primary key, name text not null, public boolean, file_size_limit bigint, allowed_mime_types text[]);
create table storage.objects (id uuid primary key default gen_random_uuid(), bucket_id text references storage.buckets(id), name text, owner uuid);
alter table storage.objects enable row level security;
grant usage on schema public to anon, authenticated;
`;

export const sqlFile = p => fs.readFileSync(new URL('../../' + p, import.meta.url), 'utf8');

export async function freshDb() {
  const db = new PGlite();
  await db.exec(SUPABASE_STUB);
  return db;
}

/** Runs a script; on error rolls back the open transaction and rethrows with the file name. */
export async function run(db, name, sql = sqlFile(name)) {
  try { await db.exec(sql); }
  catch (e) { await db.exec('rollback').catch(() => {}); e.message = `${name}: ${e.message}`; throw e; }
}

export const CATALOG = ['artists','artist_social_links','artist_achievements','artist_works','performance_rounds','houses','artist_house','performances','artist_performance','artist_round_scores','inside_jokes','artist_inside_joke','gai_area_entries'];

export async function counts(db) {
  const out = {};
  for (const t of CATALOG) out[t] = Number((await db.query(`select count(*)::int n from public.${t}`)).rows[0].n);
  return out;
}
