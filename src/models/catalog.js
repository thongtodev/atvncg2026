export const sortOrder = a => [...a].sort((x,y)=>(x.sort_order??0)-(y.sort_order??0));
export const byId = (rows,id) => rows.find(x=>x.id===id);
export const members = (d,table,key,id) => sortOrder(d[table].filter(x=>x[key]===id)).map(p=>({...byId(d.artists,p.artist_id),pivot:p})).filter(x=>x.id);
export const artistPath = a => `/anh-tai/${a.slug}`;
export const roundPath = r => `/cong-dien/${r.slug}`;
export const housePath = (r,h) => `${roundPath(r)}/${h.slug}`;
export const performancePath = (r,p) => `${roundPath(r)}/tiet-muc/${p.slug}`;
export const formatNumber = n => n==null?'—':Number(n).toLocaleString('vi-VN');
export const formatDate = s => s?s.slice(0,10).split('-').reverse().join('/'):'—';
export const birth = a => a.birth_date?formatDate(a.birth_date):a.birth_year??'—';
export const slugify = s => s.normalize('NFD').replace(/\p{Diacritic}/gu,'').replace(/đ/gi,'d').toLowerCase().replace(/@/g,'-at-').replace(/_/g,'-').replace(/[^a-z0-9\s-]/g,'').trim().replace(/[\s-]+/g,'-').replace(/^-|-$/g,'');
export const safeUrl = s => {try{const u=new URL(s);return ['http:','https:'].includes(u.protocol)?u.href:undefined}catch{return undefined}};
/** Class photo of all the Anh Tài on the home page (public/images/anh-tap-the.webp). */
export const CLASS_PHOTO='images/anh-tap-the.webp';
/** Official theme artwork per Công diễn (public/images/chu-de-cong-dien; Công diễn 0 has none). */
const ROUND_THEME_ART={'cong-dien-1':'1.webp','cong-dien-2':'2.webp','cong-dien-3':'3.webp','cong-dien-4':'4.webp','cong-dien-5':'5.webp','chung-ket':'chung-ket.jpg'};
export const roundThemeImage=r=>r&&ROUND_THEME_ART[r.slug]?'images/chu-de-cong-dien/'+ROUND_THEME_ART[r.slug]:undefined;
export const asset = s => safeUrl(s) || (typeof s==='string'&&s.startsWith('images/')?'/'+s:undefined);
export const videoUrl = p => safeUrl(p.youtube_url)||`https://www.youtube.com/results?search_query=${encodeURIComponent('Anh Trai Vượt Ngàn Chông Gai 2026 '+p.title)}`;
export function ranking(d,number){const rounds=sortOrder(d.performance_rounds);const selected=rounds.find(r=>String(r.number)===String(number))||[...rounds].reverse().find(r=>d.artist_round_scores.some(s=>s.performance_round_id===r.id))||rounds[0];const scores=d.artist_round_scores.filter(s=>s.performance_round_id===selected?.id&&s.fire_score!=null).sort((a,b)=>(a.rank??Infinity)-(b.rank??Infinity)||b.fire_score-a.fire_score);const max=Math.max(1,...scores.map(s=>s.fire_score));const previous=[...rounds].reverse().find(r=>r.sort_order<selected?.sort_order);return {rounds,selected,max,items:scores.map(s=>{const old=d.artist_round_scores.find(x=>x.performance_round_id===previous?.id&&x.artist_id===s.artist_id);return {...s,artist:byId(d.artists,s.artist_id),delta:old?.rank&&s.rank?old.rank-s.rank:null,percent:Math.max(8,Math.min(100,Math.round(s.fire_score/max*100)))}}).filter(s=>s.artist)}}
/** One round of an artist's journey; when the artist sits in several houses that round (an alliance and Gia tộc in the finale), each house keeps its own performances. */
const journeyRound=(round,houses,performances,score)=>{
 const groups=houses.map(house=>({house,performances:performances.filter(p=>p.house_id===house.id)}));
 const loose=performances.filter(p=>!houses.some(h=>h.id===p.house_id));
 return {round,houses,performances,score,groups,loose};
};
export function profile(d,a){const own=t=>sortOrder(d[t].filter(x=>x.artist_id===a.id));const rounds=sortOrder(d.performance_rounds);const houses=sortOrder(d.houses.filter(h=>d.artist_house.some(x=>x.house_id===h.id&&x.artist_id===a.id)));const performances=sortOrder(d.performances.filter(p=>d.artist_performance.some(x=>x.performance_id===p.id&&x.artist_id===a.id)));const scores=own('artist_round_scores').map(s=>({...s,round:byId(rounds,s.performance_round_id)})).filter(s=>s.round).sort((x,y)=>x.round.sort_order-y.round.sort_order);const series=scores.filter(s=>s.fire_score);const latest=series.at(-1);const best=[...scores].filter(s=>s.rank).sort((x,y)=>x.rank-y.rank)[0];const max=Math.max(1,...d.artist_round_scores.filter(s=>s.performance_round_id===latest?.performance_round_id).map(s=>s.fire_score||0));return {socials:own('artist_social_links'),achievements:own('artist_achievements'),works:own('artist_works'),series,latest,best,max,percent:latest?Math.max(10,Math.min(100,Math.round(latest.fire_score/max*100))):0,journey:rounds.map(r=>journeyRound(r,houses.filter(h=>h.performance_round_id===r.id),performances.filter(p=>p.performance_round_id===r.id),scores.find(s=>s.performance_round_id===r.id))).filter(r=>r.houses.length||r.performances.length),jokes:sortOrder(d.inside_jokes.filter(j=>d.artist_inside_joke.some(x=>x.inside_joke_id===j.id&&x.artist_id===a.id))).slice(0,6)}}
export function filterJokes(d,{category='all',artistSlug='',keyword=''}={}){const a=d.artists.find(x=>x.slug===artistSlug);const q=keyword.trim().toLocaleLowerCase('vi');return d.inside_jokes.filter(j=>(!['program','community'].includes(category)||j.category===category)&&(!artistSlug||d.artist_inside_joke.some(x=>x.inside_joke_id===j.id&&x.artist_id===a?.id))&&(!q||[j.joke,j.context,j.location].some(s=>s?.toLocaleLowerCase('vi').includes(q)))).sort((a,b)=>a.category.localeCompare(b.category)||a.sort_order-b.sort_order)}
/** Apply an additive overlay ({insert, patch}) to a catalogue: patches only fill empty columns, inserts are appended. */
export function withImport(base,overlay={}){const out={};for(const t of Object.keys(base)){const patches=new Map((overlay.patch?.[t]||[]).map(p=>[p.id,p]));out[t]=[...base[t].map(r=>{const p=patches.get(r.id);if(!p)return r;const next={...r};for(const [k,v] of Object.entries(p))if(k!=='id'&&(next[k]==null||next[k]===''))next[k]=v;return next}),...(overlay.insert?.[t]||[])]}return out}
/** Short label / big mark for a round: "Công 3" / "3", or the round name / "CK" for non-numbered rounds such as Chung kết. */
export const isNumberedRound=r=>/^công diễn/i.test(r?.name||'');
export const roundLabel=r=>isNumberedRound(r)?'Công '+r.number:r.name;
export const roundMark=r=>isNumberedRound(r)?String(r.number):r.name.split(/\s+/).map(w=>w[0]).join('').toUpperCase();
/** Every performance of a round in reading order: performances without a house first, then house by house. */
export function roundPerformances(d,r){const ps=sortOrder(d.performances.filter(p=>p.performance_round_id===r.id));const hs=sortOrder(d.houses.filter(h=>h.performance_round_id===r.id));return [...ps.filter(p=>!p.house_id),...hs.flatMap(h=>ps.filter(p=>p.house_id===h.id)),...ps.filter(p=>p.house_id&&!hs.some(h=>h.id===p.house_id))]}
export const hasScores=(d,r)=>!!r&&d.artist_round_scores.some(s=>s.performance_round_id===r.id);
/** Local images have a generated small copy (scripts/make-thumbs.mjs) at /images/_sm/<same path>.webp. */
export const thumbAsset=path=>typeof path==='string'&&path.startsWith('/images/')&&!path.startsWith('/images/_sm/')&&!path.startsWith('/images/ui/')?'/images/_sm/'+path.slice(8).replace(/\.\w+$/,'.webp'):undefined;
/** Curly quotes around a joke; straight quotes in the data become curly ones. */
export function quoteText(s){const t=(s||'').trim().replace(/"([^"\n]*)"/g,'“$1”');return /^[“‘]/.test(t)?t:'“'+t+'”'}
export const shorten=(s,n=60)=>!s||s.length<=n?s:s.slice(0,n-1).trimEnd()+'…';

/** Some imported text is stored decomposed (base letter + combining accent). Precompose it for display, so a Vietnamese letter is never drawn from two fonts while a web-font subset is still loading. */
export const composeText=data=>Object.fromEntries(Object.entries(data).map(([t,rows])=>[t,rows.map(r=>Object.fromEntries(Object.entries(r).map(([k,v])=>[k,typeof v==='string'?v.normalize('NFC'):v])))]));
