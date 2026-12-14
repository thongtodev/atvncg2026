import {test} from 'node:test';import assert from 'node:assert/strict';import fs from 'node:fs';import {ranking,profile,filterJokes,members,slugify,artistPath,roundPath,housePath,performancePath,safeUrl} from '../src/models/catalog.js';
const d=JSON.parse(fs.readFileSync(new URL('../src/data/seed.json',import.meta.url),'utf8'));
test('source seed record counts',()=>assert.deepEqual(Object.fromEntries(Object.entries(d).map(([k,v])=>[k,v.length])),{artists:34,artist_social_links:269,artist_achievements:44,artist_works:99,performance_rounds:3,houses:22,artist_house:99,performances:63,artist_performance:168,artist_round_scores:68,inside_jokes:80,artist_inside_joke:128}));
const refs={artist_id:'artists',leader_artist_id:'artists',performance_round_id:'performance_rounds',house_id:'houses',performance_id:'performances',inside_joke_id:'inside_jokes'};
for(const [table,rows] of Object.entries(d))test('foreign keys: '+table,()=>{for(const r of rows)for(const [k,t] of Object.entries(refs))if(r[k]!=null)assert.ok(d[t].some(x=>x.id===r[k]),`${table}.${k}: ${r[k]}`)});
test('all house performances belong to the same round',()=>{for(const p of d.performances)if(p.house_id)assert.equal(d.houses.find(h=>h.id===p.house_id).performance_round_id,p.performance_round_id)});
test('all referenced bundled images exist',()=>{for(const [t,rows] of Object.entries(d))for(const r of rows)if(r.image?.startsWith('images/'))assert.ok(fs.existsSync(new URL('../public/'+r.image,import.meta.url)),`${t}: ${r.image}`)});
test('public routes unique',()=>{const urls=[...d.artists.map(artistPath),...d.performance_rounds.map(roundPath),...d.houses.map(h=>housePath(d.performance_rounds.find(r=>r.id===h.performance_round_id),h)),...d.performances.map(p=>performancePath(d.performance_rounds.find(r=>r.id===p.performance_round_id),p))];assert.equal(new Set(urls).size,urls.length)});
test('all artist profiles and chart data renderable',()=>{for(const a of d.artists){const p=profile(d,a);assert.ok(p.journey.length);assert.ok(p.percent>=0&&p.percent<=100);assert.ok(p.jokes.length<=6);assert.ok(p.series.every(s=>s.round));}});
test('ranking logic, order and bounds across rounds',()=>{for(const r of d.performance_rounds){const result=ranking(d,r.number);assert.equal(result.selected.id,r.id);assert.ok(result.items.every(s=>s.artist&&s.percent>=8&&s.percent<=100));assert.ok(result.items.every((s,i)=>i===0||(s.rank??Infinity)>=(result.items[i-1].rank??Infinity)))}});
test('inside joke filters respect artist and category',()=>{for(const a of d.artists){const res=filterJokes(d,{artistSlug:a.slug,category:'program'});assert.ok(res.every(j=>j.category==='program'&&d.artist_inside_joke.some(x=>x.artist_id===a.id&&x.inside_joke_id===j.id)))}});
test('performances retain pivot order and artists',()=>{for(const p of d.performances){const ms=members(d,'artist_performance','performance_id',p.id);assert.ok(ms.length>0);assert.ok(ms.every((a,i)=>i===0||a.pivot.sort_order>=ms[i-1].pivot.sort_order))}});
test('slug and external link safeguards',()=>{assert.equal(slugify('Thơm (Da LAB)'),'thom-da-lab');assert.equal(slugify('K.O'),'ko');assert.equal(safeUrl('javascript:alert(1)'),undefined);assert.equal(safeUrl('https://example.com'),'https://example.com/')});
test('repository table list matches the seed tables',async()=>{
 const {CATALOG_TABLES}=await import('../src/models/tables.js');
 assert.deepEqual(CATALOG_TABLES,Object.keys(JSON.parse(fs.readFileSync(new URL('../src/data/seed.json',import.meta.url),'utf8'))));
});
test('round reading order, thumbnails and quotes',async()=>{
 const m=await import('../src/models/catalog.js');
 const d=m.withImport(JSON.parse(fs.readFileSync(new URL('../src/data/seed.json',import.meta.url),'utf8')),JSON.parse(fs.readFileSync(new URL('../src/data/gaiImport.json',import.meta.url),'utf8')));
 for(const r of d.performance_rounds){
  const list=m.roundPerformances(d,r),own=d.performances.filter(p=>p.performance_round_id===r.id);
  assert.equal(list.length,own.length,r.name);assert.equal(new Set(list.map(p=>p.id)).size,list.length);
 }
 assert.equal(m.thumbAsset('/images/anh-tai/a.png'),'/images/_sm/anh-tai/a.webp');
 assert.equal(m.thumbAsset('/images/_sm/anh-tai/a.webp'),undefined);
 assert.equal(m.thumbAsset('https://x.test/a.png'),undefined);
 assert.equal(m.quoteText('"A" - "B"'),'“A” - “B”');
 assert.equal(m.quoteText('“đã có”'),'“đã có”');
 assert.equal(m.quoteText('chưa có'),'“chưa có”');
 assert.equal(m.shorten('x'.repeat(80)).length,60);
});
test('Gia tộc Anh Tài Toàn Năng comes from the catalogue',async()=>{
 const m=await import('../src/models/catalog.js'),{family,inFamily,showTitles}=await import('../src/models/family.js');
 const d=m.withImport(JSON.parse(fs.readFileSync(new URL('../src/data/seed.json',import.meta.url),'utf8')),JSON.parse(fs.readFileSync(new URL('../src/data/gaiImport.json',import.meta.url),'utf8')));
 const f=family(d);
 assert.equal(f.members.length,17);
 assert.deepEqual(f.xfire.map(a=>a.stage_name).sort(),['Hà An Huy','Đinh Mạnh Ninh'].sort());
 assert.deepEqual(f.xleader.map(a=>a.stage_name),['Huỳnh Lập']);
 assert.equal(f.alliances.length,2);
 assert.equal(f.alliances.reduce((n,x)=>n+x.members.length,0)+f.unplaced.length,17);
 assert.ok(f.alliances[0].total>=f.alliances[1].total);
 assert.equal(f.stages.length,3);
 for(const a of f.members){assert.ok(inFamily(d,a));assert.ok(!showTitles(d,a).some(t=>/gia tộc|khiên/i.test(t)))}
 for(const p of ['gia-toc','x-fire','x-leader'])assert.ok(fs.existsSync(new URL(`../public/images/gia-toc/${p}.webp`,import.meta.url)),p);
 const {trophyImage}=await import('../src/models/family.js');
 for(const a of f.members){const t=trophyImage(a);assert.ok(t,a.slug);assert.ok(fs.existsSync(new URL('../public/'+t,import.meta.url)),t)}
 const pictured=f.awards.flatMap(g=>g.items).filter(it=>it.image);
 assert.equal(pictured.length,30);
 assert.ok(!f.awards.some(g=>/tiếp sức/i.test(g.group)));
 assert.deepEqual(f.awards.flatMap(g=>g.items).filter(it=>it.title==='Hồi Sinh').map(it=>it.artists.length),[1,1]);
 assert.ok(f.awards.flatMap(g=>g.items).every(it=>it.images.length<=1));
 for(const it of pictured)for(const img of it.images)assert.ok(fs.existsSync(new URL('../public/'+img,import.meta.url)),img);
 assert.equal(f.favourites.length,14);
 const champions=f.awards.find(g=>g.group==='Danh hiệu trong chương trình').items.filter(it=>it.title.startsWith('Chiến tướng'));
 assert.deepEqual(champions.map(it=>it.title.replace('Chiến tướng Công diễn ','')+':'+it.artists.length),['0:5','1:1','1:1','2:1','2:1','3:1','4:1','5:1']);
 assert.equal(new Set(f.awards.flatMap(g=>g.items.map(it=>it.key))).size,f.awards.flatMap(g=>g.items).length);
 for(const x of f.favourites)assert.ok(fs.existsSync(new URL('../public/'+x.image,import.meta.url)),x.image);
 // the page as a book: every entry lands on exactly one page, ids are unique hash targets
 const {familyBook,chunkEven}=await import('../src/models/family.js');
 assert.deepEqual(chunkEven([1,2,3,4,5,6,7,8,9],6).map(x=>x.length),[5,4]);
 assert.deepEqual(chunkEven([],4),[]);
 const {chunkFull}=await import('../src/models/family.js');
 assert.deepEqual(chunkFull([...Array(17).keys()],4).map(x=>x.length),[4,4,4,5]);
 assert.deepEqual(chunkFull([...Array(10).keys()],4).map(x=>x.length),[4,4,2]);
 assert.deepEqual(chunkFull([1],4).map(x=>x.length),[1]);
 const {pages,contents}=familyBook(f);
 assert.deepEqual([pages[0].kind,pages[1].kind,pages[2].kind],['cover','title','contents']);assert.deepEqual([pages.at(-2).kind,pages.at(-1).kind],['end','back']);
 assert.equal(new Set(pages.map(x=>x.id)).size,pages.length);
 const ids=k=>pages.filter(x=>x.kind===k).flatMap(x=>x.items.map(y=>y.id||y.key||y.title));
 assert.deepEqual(ids('members').sort(),f.members.map(a=>a.id).sort());
 assert.deepEqual(ids('trophies'),f.members.map(a=>a.id));
 assert.ok(pages.filter(x=>x.kind==='trophies').every(x=>x.items.length>1&&x.items.length<=5));
 assert.equal(ids('awards').length,f.awards.filter(g=>g.group!=='Giải thưởng chính').reduce((n,g)=>n+g.items.length,0));
 assert.equal(ids('favourites').length,14);
 assert.equal(pages.filter(x=>x.kind==='headline').length,f.awards.find(g=>g.group==='Giải thưởng chính').items.length);
 assert.ok(pages.every(x=>!x.items||x.items.length<=9));
 for(const c of contents)assert.equal(pages[c.page].section,c.id);
});
