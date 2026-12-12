import {test} from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import {withImport,profile,filterJokes,safeUrl} from '../src/models/catalog.js';

const json=p=>JSON.parse(fs.readFileSync(new URL(p,import.meta.url),'utf8'));
const seed=json('../src/data/seed.json');
const overlay=json('../src/data/gaiImport.json');
const d=withImport(seed,overlay);
const norm=s=>String(s??'').normalize('NFD').replace(/[̀-ͯ]/g,'').replace(/[đĐ]/g,'d').toLowerCase().replace(/[^a-z0-9]+/g,' ').trim();

test('import is additive: seed rows kept, only appended or empty columns filled',()=>{
 for(const t of Object.keys(seed)){
  assert.equal(d[t].length,seed[t].length+(overlay.insert[t]?.length||0),t);
  seed[t].forEach((r,i)=>{for(const [k,v] of Object.entries(r))if(v!=null&&v!=='')assert.deepEqual(d[t][i][k],v,`${t}#${r.id}.${k} overwritten`)});
 }
});
test('imported rows use fresh ids and valid references',()=>{
 const refs={artist_id:'artists',performance_round_id:'performance_rounds',house_id:'houses',performance_id:'performances',inside_joke_id:'inside_jokes'};
 for(const [t,rows] of Object.entries(overlay.insert)){
  if(t!=='artist_inside_joke')assert.equal(new Set(d[t].map(r=>r.id)).size,d[t].length,t+' ids unique');
  for(const r of rows)for(const [k,ref] of Object.entries(refs))if(r[k]!=null)assert.ok(d[ref].some(x=>x.id===r[k]),`${t}.${k}=${r[k]}`);
 }
 const pairs=d.artist_inside_joke.map(x=>x.artist_id+'-'+x.inside_joke_id);
 assert.equal(new Set(pairs).size,pairs.length,'artist_inside_joke pairs unique');
});
test('no duplicate inside jokes and categories are valid',()=>{
 const keys=d.inside_jokes.map(j=>norm(j.joke));
 assert.equal(new Set(keys).size,keys.length);
 assert.ok(d.inside_jokes.every(j=>['program','community'].includes(j.category)&&j.joke.trim()));
 assert.ok(d.inside_jokes.every(j=>!j.joke.includes('\\n')&&!(j.context||'').includes('\\n')),'no literal backslash-n');
});
test('imported links are http(s) and social categories valid',()=>{
 for(const s of overlay.insert.artist_social_links){assert.ok(safeUrl(s.url));assert.ok(['official','personal','broadcast','fan'].includes(s.category))}
 for(const w of overlay.insert.artist_works)if(w.source_url)assert.ok(safeUrl(w.source_url));
 for(const j of overlay.insert.inside_jokes)if(j.source_url)assert.ok(safeUrl(j.source_url));
 for(const p of overlay.patch.performances||[])for(const k of ['youtube_url','karaoke_url'])if(p[k])assert.ok(safeUrl(p[k]));
});
test('merged catalogue still renders profiles and joke filters',()=>{
 for(const a of d.artists){const p=profile(d,a);assert.ok(p.jokes.length<=6);assert.ok(p.works.every(w=>w.title))}
 const all=filterJokes(d,{});assert.equal(all.length,d.inside_jokes.length);
 assert.ok(filterJokes(d,{category:'community'}).every(j=>j.category==='community'));
});
test('SQL migration matches the overlay and never updates populated columns',()=>{
 const sql=fs.readFileSync(new URL('../supabase/04_import.sql',import.meta.url),'utf8');
 assert.equal((sql.match(/insert into public\.inside_jokes /g)||[]).length,overlay.insert.inside_jokes.length);
 assert.equal((sql.match(/insert into public\.artist_social_links /g)||[]).length,overlay.insert.artist_social_links.length);
 assert.equal((sql.match(/insert into public\.artist_works /g)||[]).length,overlay.insert.artist_works.length);
 const statements=sql.split(/\n(?=update |insert |with |alter |-- |commit;)/);
 // Renames of rows made by an earlier import (theme → song title) only touch rows that still hold the generated old values.
 // Lyrics trimmed of an appended English version likewise only touch rows that still hold the old imported text.
 const isLyricsTrim=s=>/^update public\.performances set lyrics = .+ and lyrics = '/s.test(s);
 const isRename=s=>/^update public\.performances set title = /.test(s)||/^update public\.artist_performance set image = .+ and image = '/s.test(s)||isLyricsTrim(s);
 const renames=statements.filter(s=>s.startsWith('update ')&&isRename(s));
 for(const s of renames)assert.ok(/ and title = '/.test(s)&&/not exists/.test(s)||/ and image = 'images\//.test(s)||isLyricsTrim(s),s.slice(0,160));
 assert.equal(renames.filter(isLyricsTrim).length,0,'lyric trims live in 05_lyrics_bo_ban_tieng_anh.sql');
 const trimSql=fs.readFileSync(new URL('../supabase/05_lyrics_bo_ban_tieng_anh.sql',import.meta.url),'utf8');
 const trims=trimSql.split(/\n(?=update |commit;)/).filter(s=>s.startsWith('update '));
 assert.equal(trims.length,10);
 for(const s of trims)assert.ok(isLyricsTrim(s)&&s.trimEnd().endsWith("';"),s.slice(0,120));
 assert.match(trimSql,/^begin;$/m);assert.match(trimSql,/^commit;$/m);
 // "Vòng Dũng sĩ" numbers belong to no house; the fix for older databases only detaches rows still on the generated house.
 const solo=overlay.insert.performances.filter(p=>/dũng sĩ/i.test(p.type||''));
 assert.ok(solo.length>0);for(const p of solo)assert.equal(p.house_id,null,p.title);
 const soloSql=fs.readFileSync(new URL('../supabase/06_tiet_muc_dung_si.sql',import.meta.url),'utf8');
 const soloUpdates=soloSql.split('\n').filter(l=>l.startsWith('update '));
 assert.equal(soloUpdates.length,solo.length);
 for(const s of soloUpdates)assert.match(s,/^update public\.performances set house_id = null where .+ and house_id = \(select id from public\.houses where .+\);$/);
 // Fan-made English versions appended after the original lyrics are not imported.
 for(const x of overlay.patch.performances.filter(x=>x.lyrics))assert.ok(!/Engsub|English Singable|English translation|Fan-made English|bản Tiếng Anh/i.test(x.lyrics),'English version left in performance '+x.id);
 const updates=statements.filter(s=>s.startsWith('update ')&&!s.includes(" = regexp_replace(")&&!isRename(s)); // 0. newline fix is not a fill
 assert.ok(updates.length>0);
 // Text columns: "is null or = ''"; typed columns (integer, date, ...) only "is null" — comparing them with '' fails in PostgreSQL.
 const typed={artists:['birth_date','birth_year','sort_order'],performances:['group_score','aired_at','sort_order','house_id']};
 for(const s of updates){const [,t,col,v]=/^update public\.(\w+) set (\w+) = (.+?) where /s.exec(s);const isText=!typed[t]?.includes(col);
  assert.ok(s.trimEnd().endsWith(isText?`and (${col} is null or ${col} = '');`:`and ${col} is null;`),s.slice(0,120));
  if(!isText)assert.ok(!/^'/.test(v),'typed literal for '+col+': '+v);
  assert.notEqual(v,"''");}
 assert.equal(new Set(updates).size,updates.length,'no duplicate updates');
 assert.match(sql,/^begin;$/m);assert.match(sql,/^commit;$/m);
});

import {ranking,members,artistPath,roundPath,housePath,performancePath,roundLabel,roundMark} from '../src/models/catalog.js';
test('imported rounds: unique routes, members, house/round consistency',()=>{
 const round=id=>d.performance_rounds.find(r=>r.id===id);
 const urls=[...d.artists.map(artistPath),...d.performance_rounds.map(roundPath),...d.houses.map(h=>housePath(round(h.performance_round_id),h)),...d.performances.map(p=>performancePath(round(p.performance_round_id),p))];
 assert.equal(new Set(urls).size,urls.length);
 assert.equal(new Set(d.performance_rounds.map(r=>r.number)).size,d.performance_rounds.length);
 for(const p of d.performances){if(p.house_id)assert.equal(d.houses.find(h=>h.id===p.house_id).performance_round_id,p.performance_round_id);assert.ok(members(d,'artist_performance','performance_id',p.id).length>0,p.title)}
 const pairs=d.artist_round_scores.map(s=>s.artist_id+'-'+s.performance_round_id);assert.equal(new Set(pairs).size,pairs.length);
});
test('fire ranking works for every imported round with scores',()=>{
 for(const r of d.performance_rounds.filter(r=>d.artist_round_scores.some(s=>s.performance_round_id===r.id))){
  const res=ranking(d,r.number);assert.equal(res.selected.id,r.id);assert.ok(res.items.length>0);
  assert.ok(res.items.every(s=>s.percent>=8&&s.percent<=100&&s.fire_score>=0));
 }
 assert.equal(ranking(d).selected.number,Math.max(...d.artist_round_scores.map(s=>d.performance_rounds.find(r=>r.id===s.performance_round_id).number)));
});
test('round labels handle the final',()=>{
 assert.equal(roundLabel({name:'Công diễn 3',number:3}),'Công 3');assert.equal(roundMark({name:'Công diễn 3',number:3}),'3');
 assert.equal(roundLabel({name:'Chung kết',number:6}),'Chung kết');assert.equal(roundMark({name:'Chung kết',number:6}),'CK');
});
test('SQL covers new rounds, scores and awards',()=>{
 const sql=fs.readFileSync(new URL('../supabase/04_import.sql',import.meta.url),'utf8');
 for(const t of ['performance_rounds','houses','performances','artist_round_scores','artist_achievements'])
  assert.equal((sql.match(new RegExp('insert into public\\.'+t+' ','g'))||[]).length,overlay.insert[t].length,t);
 assert.match(fs.readFileSync(new URL('../supabase/01_schema.sql',import.meta.url),'utf8'),/add column if not exists group_score integer/);
});
