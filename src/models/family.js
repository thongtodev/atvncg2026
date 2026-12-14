// "Gia tộc Anh Tài Toàn Năng": the finale's main award, read from the catalogue
// (artist_achievements imported from the Gai Con's Area sheet "Hành trình công diễn", column V and the AK block).
import {sortOrder,members,byId,slugify} from './catalog.js';

export const FAMILY_TITLE='Gia tộc anh tài toàn năng';
const SHOW='Anh Trai Vượt Ngàn Chông Gai 2026';
/** Award photos from the sheet (public/gai-area/media/image32, image14, image5), copied to the standard image folder. */
export const FAMILY_MEDIA={cover:'images/bìa.webp',group:'images/gia-toc/gia-toc.webp',xfire:'images/gia-toc/x-fire.webp',xleader:'images/gia-toc/x-leader.webp'};
/** Award-night photos under public/images, keyed by the award title's slug (only awards that have one). */
const AWARD_FOLDERS={
 'images/giai-thuong-nsx':['anh-tai-an-tuong','anh-tai-ban-linh','anh-tai-bien-hoa','anh-tai-but-pha-gioi-han','anh-tai-dot-pha','anh-tai-dung-cam','anh-tai-kien-cuong','anh-tai-kien-tao-giai-dieu','anh-tai-nhiet-huyet','anh-tai-thap-lua','anh-tai-truyen-lua'],
 'images/giaithuongnhataitro':['anh-tai-am-ap','anh-tai-duoc-yeu-thich-nhat','anh-tai-giai-tri','anh-tai-lam-manh','anh-tai-truyen-cam-hung'],
};
const AWARD_MEDIA={...Object.fromEntries(Object.entries(AWARD_FOLDERS).flatMap(([dir,slugs])=>slugs.map(k=>[k,dir+'/'+k+'.webp']))),
 'x-devotation':'images/gia-toc/x-devotion.webp','x-leader':FAMILY_MEDIA.xleader,'x-fire':FAMILY_MEDIA.xfire};
/** Awards with several photos (one per round won, or one per recipient), in the order the recipients are listed. */
const CT='images/chien-tuong/';
const AWARD_SETS={
 'dung-si':[CT+'dung-si.webp'],
};
/** "Chiến tướng" photos per Công diễn: one for the round, or one per winner ("round:artist-slug") when each has their own. */
const CHAMPION_MEDIA={
 '0':CT+'cong-dien-0.avif',
 '1:thai-vg':CT+'cong-dien-1-thai-vg.webp','1:ha-an-huy':CT+'cong-dien-1-ha-an-huy.webp',
 '2:ha-an-huy':CT+'cong-dien-2-ha-an-huy.webp','2:jun-pham':CT+'cong-dien-2-jun-pham.webp',
 '3':CT+'cong-dien3.webp','4':CT+'cong-dien4.webp','5':CT+'cong-dien-5.webp',
};
const CHAMPION=/^chiến tướng công\s+([\d,\s]+)$/i;
/** The catalogue stores one "Chiến tướng công 1, 2" title per artist; the honour roll shows one card per Công diễn
 *  (Công diễn 0 → 5), and one per winner when a round had several winners with their own photo. Other titles follow. */
export function splitChampions(items){
 const rounds=new Map(),others=[];
 for(const it of items){
  const m=it.title.match(CHAMPION);
  if(!m){others.push(it);continue}
  for(const n of m[1].split(',').map(x=>Number(x.trim())).filter(Number.isFinite))for(const a of it.artists){
   if(!rounds.has(n))rounds.set(n,[]);
   if(!rounds.get(n).some(x=>x.id===a.id))rounds.get(n).push(a);
  }
 }
 const cards=[...rounds].sort((a,b)=>a[0]-b[0]).flatMap(([n,artists])=>{
  const title='Chiến tướng Công diễn '+n,own=a=>CHAMPION_MEDIA[n+':'+a.slug];
  const list=sortOrder(artists);
  if(list.length>1&&list.every(own))return list.map(a=>({key:title+':'+a.slug,title,artists:[a],image:own(a),images:[own(a)]}));
  const img=CHAMPION_MEDIA[String(n)]||(list.length===1&&own(list[0]));
  return [{key:title,title,artists:list,image:img||undefined,images:img?[img]:[]}];
 });
 return [...cards,...others];
}
/** Every photo of an award (empty when the award has none). */
export const awardImages=title=>{const k=slugify(title||'');return AWARD_SETS[k]||(AWARD_MEDIA[k]?[AWARD_MEDIA[k]]:[])};
export const awardImage=title=>awardImages(title)[0];
/** Awards shared by several Anh Tài where each has their own photo: shown as one card per recipient. */
const PER_ARTIST={
 'hoi-sinh':{'toki-thanh-tho':'images/anh-tai-hoi-sinh/toki-thanh-tho.webp','14-casper':'images/anh-tai-hoi-sinh/14-casper.webp'},
};
/** One card per recipient for the awards above (in catalogue order); other awards stay as they are. */
export function splitByRecipient(items){
 return items.flatMap(it=>{
  const own=PER_ARTIST[slugify(it.title||'')];
  if(!own)return [it];
  return it.artists.map(a=>({...it,key:it.title+':'+a.slug,artists:[a],image:own[a.slug],images:own[a.slug]?[own[a.slug]]:[]}));
 });
}
/** "Tiết mục được yêu thích nhất" (audience vote on the Creators app), as the official posters name them. */
const FAV='images/tiet-muc-duoc-yeu-thich/';
const FAVOURITES=[
 [1,'cong-dien-0','vao-ha'],[2,'cong-dien-0','xin-hay-thu-tha'],
 [3,'cong-dien-1','nhong-nhong-nhong'],[4,'cong-dien-1','ly-ngua-o-hue'],
 [6,'cong-dien-2','anh-sang-cua-doi-toi'],[7,'cong-dien-2','tan-bien'],
 [8,'cong-dien-3','mot-dem-duy-nhat'],[9,'cong-dien-3','chien'],
 [10,'cong-dien-4','vung-xam'],[11,'cong-dien-4','tren-dat-minh'],
 [12,'cong-dien-5','loi-tai-mua'],[13,'cong-dien-5','tim-lai'],
 [14,'chung-ket','60-nam-cuoc-doi'],[15,'chung-ket','ngau-det'],
].map(([ep,round,performance])=>({title:'Tập '+ep,round,performance,image:FAV+'tap-'+ep+'.webp'}));
export const FAVOURITES_TITLE='Tiết mục được yêu thích nhất';
/** Each family member on stage with the "Gia tộc Anh Tài Toàn Năng" trophy (file names where they differ from the artist slug). */
const TROPHY_FILES={'tho-da-lab':'tho-dalab','thom-da-lab':'thom-dalab'};
const TROPHY_SLUGS=new Set(['cheng','dinh-manh-ninh','dong-hung','ha-an-huy','ho-dong-quan','hoang-dung','hoang-rob','hoang-ton','its-charles','ko','mew-amazing','osad','thai-le-minh-hieu','thai-vg','tho-da-lab','thom-da-lab','trinh-thang-binh']);
export const trophyImage=a=>a&&TROPHY_SLUGS.has(a.slug)?'images/gia-toc/'+(TROPHY_FILES[a.slug]||a.slug)+'.webp':undefined;
/** Award groups in the order the page shows them (the part of the description before " · "). */
const GROUPS=['Giải thưởng chính','Danh hiệu trong chương trình','Giải thưởng do khán giả bình chọn','Giải thưởng do NSX trao tặng'];

const same=(a,b)=>(a||'').trim().toLocaleLowerCase('vi')===(b||'').trim().toLocaleLowerCase('vi');
const showAwards=d=>d.artist_achievements.filter(x=>(x.description||'').endsWith(SHOW));
const holders=(d,title)=>sortOrder(d.artists.filter(a=>showAwards(d).some(x=>x.artist_id===a.id&&same(x.title,title))));

/** Titles an artist earned in the show, from the award groups the book shows (so no Tiếp sức khiên), without the family title itself. */
export const showTitles=(d,a)=>sortOrder(showAwards(d).filter(x=>x.artist_id===a.id&&!same(x.title,FAMILY_TITLE)&&GROUPS.some(g=>x.description.startsWith(g+' · ')))).map(x=>x.title);
export const inFamily=(d,a)=>showAwards(d).some(x=>x.artist_id===a.id&&same(x.title,FAMILY_TITLE));

export function family(d){
 const rounds=sortOrder(d.performance_rounds),final=rounds.at(-1);
 const memberList=holders(d,FAMILY_TITLE);
 const ids=new Set(memberList.map(a=>a.id));
 // Finale alliances that compete (have scored performances); the closing "Outro" numbers are left out.
 const scored=final?sortOrder(d.performances.filter(p=>p.performance_round_id===final.id&&p.group_score!=null)):[];
 const alliances=final?sortOrder(d.houses.filter(h=>h.performance_round_id===final.id&&scored.some(p=>p.house_id===h.id))).map(h=>{
  const all=members(d,'artist_house','house_id',h.id);
  return {house:h,total:scored.filter(p=>p.house_id===h.id).reduce((n,p)=>n+p.group_score,0),members:all.filter(a=>ids.has(a.id)),others:all.filter(a=>!ids.has(a.id))};
 }).sort((a,b)=>b.total-a.total):[];
 const stages=[...new Set(scored.map(p=>p.type))].map(type=>{
  const rows=scored.filter(p=>p.type===type).map(p=>({performance:p,house:byId(d.houses,p.house_id)})).sort((a,b)=>b.performance.group_score-a.performance.group_score);
  return {type,rows,winner:rows[0]?.house};
 });
 const placed=new Set(alliances.flatMap(x=>x.members.map(a=>a.id)));
 const awards=GROUPS.map(group=>{
  const items=new Map();
  for(const x of sortOrder(showAwards(d).filter(x=>x.description.startsWith(group+' · ')&&!same(x.title,FAMILY_TITLE)))){
   const a=byId(d.artists,x.artist_id);if(!a)continue;
   if(!items.has(x.title))items.set(x.title,[]);items.get(x.title).push(a);
  }
  const list=[...items].map(([title,artists])=>({key:title,title,artists,image:awardImage(title),images:awardImages(title)}));
  return {group,items:splitByRecipient(group==='Danh hiệu trong chương trình'?splitChampions(list):list)};
 }).filter(g=>g.items.length);
 // favourite performances, resolved against the catalogue (skipped when the performance is not there)
 const favourites=FAVOURITES.map(x=>{
  const round=d.performance_rounds.find(r=>r.slug===x.round),performance=round&&d.performances.find(q=>q.performance_round_id===round.id&&q.slug===x.performance);
  return performance&&{...x,round,performance,house:byId(d.houses,performance.house_id)};
 }).filter(Boolean);
 return {
  final,members:memberList,total:d.artists.length,
  xfire:holders(d,'X-FIRE'),xleader:holders(d,'X-LEADER'),
  alliances,stages,unplaced:memberList.filter(a=>!placed.has(a.id)),awards,favourites
 };
}

/** Short notes under the two headline awards (the show's own wording). */
export const MAIN_AWARD_NOTES={'X-FIRE':'Chiến tướng của năm','X-LEADER':'Thủ lĩnh xuất sắc nhất'};
/** How many entries one page of the "sổ vàng" holds, per kind of page: the wide book (two 520×788 pages)
 *  and the compact one for phones (one 360×700 page). Pages never scroll, so these numbers are what fits. */
export const BOOK_PAGE={wide:{width:520,height:788},compact:{width:360,height:700}};
const PER_PAGE={wide:{members:5,trophies:4,awards:4,favourites:2},compact:{members:5,trophies:4,awards:4,favourites:2}};
/** Split a list into the fewest pages of at most `size`, spread evenly (9 → 5 + 4, never 6 + 3). */
export function chunkEven(list,size){
 const n=Math.ceil(list.length/size);if(!n)return [];
 const base=Math.floor(list.length/n),extra=list.length%n;let at=0;
 return Array.from({length:n},(_,i)=>{const k=base+(i<extra?1:0),part=list.slice(at,at+k);at+=k;return part});
}
/** Pages of exactly `size`; a single leftover joins the last page (17 by 4 → 4 + 4 + 4 + 5) instead of standing alone. */
export function chunkFull(list,size){
 const pages=[];for(let i=0;i<list.length;i+=size)pages.push(list.slice(i,i+size));
 if(pages.length>1&&pages.at(-1).length===1)pages.at(-2).push(...pages.pop());
 return pages;
}
const COUNT_UNIT={members:'Anh Tài',awards:'giải',favourites:'tiết mục'};
/** The Gia tộc page as a book: an ordered list of pages, each { id (URL hash), section, title (section title), kind, … }.
 *  `contents` lists the sections for the table of contents with the index of their first page. */
export function familyBook(f,{compact=false}={}){
 const pages=[],contents=[],PER=PER_PAGE[compact?'compact':'wide'];
 const section=(id,title,kind,chunks,extra={},note)=>{
  if(!chunks.length)return;
  contents.push({id,title,page:pages.length,note});
  chunks.forEach((items,i)=>pages.push({id:i?id+'-'+slugify(items[0]?.key||items[0]?.slug||items[0]?.title||String(i)):id,section:id,title,kind,items,continued:i>0,...extra}));
 };
 pages.push({id:'bia',section:'bia',title:'Bìa sổ',kind:'cover'});
 pages.push({id:'trang-tua',section:'trang-tua',title:'Gia tộc Anh Tài Toàn Năng',kind:'title'});
 pages.push({id:'muc-luc',section:'muc-luc',title:'Mục lục',kind:'contents'});
 const main=f.awards.find(g=>g.group==='Giải thưởng chính');
 if(main){
  contents.push({id:'giai-thuong-chinh',title:main.group,page:pages.length,note:main.items.length+' '+COUNT_UNIT.awards});
  main.items.forEach(it=>pages.push({id:slugify(it.title),section:'giai-thuong-chinh',title:main.group,kind:'headline',item:it,note:MAIN_AWARD_NOTES[it.title]}));
 }
 const [lead,rival]=f.alliances;
 if(f.stages.length&&lead&&rival){
  const short=x=>x.house.name.replace(/^Liên Minh /i,'');
  section('doi-dau',short(lead)+' đối đầu '+short(rival),'duel',[[]],{},f.final?.name);
 }
 for(const x of f.alliances)if(x.members.length)section(slugify(x.house.name),x.house.name,'members',chunkEven(x.members,PER.members),{house:x.house},x.members.length+' '+COUNT_UNIT.members);
 if(f.unplaced.length)section('thanh-vien-khac','Thành viên Gia tộc','members',chunkEven(f.unplaced,PER.members),{},f.unplaced.length+' '+COUNT_UNIT.members);
 section('nhan-cup','Khoảnh khắc nhận cúp','trophies',chunkFull(f.members,PER.trophies),{},f.members.length+' '+COUNT_UNIT.members);
 for(const g of f.awards)if(g!==main)section(slugify(g.group),g.group,'awards',chunkEven(g.items,PER.awards),{},g.items.length+' '+COUNT_UNIT.awards);
 // favourite performances: one page per Công diễn, in broadcast order
 const byRound=[];
 for(const x of f.favourites){const last=byRound.at(-1);if(last&&last[0].round.id===x.round.id)last.push(x);else byRound.push([x])}
 if(byRound.length){
  contents.push({id:'yeu-thich',title:FAVOURITES_TITLE,page:pages.length,note:f.favourites.length+' '+COUNT_UNIT.favourites});
  byRound.forEach((round,i)=>chunkEven(round,PER.favourites).forEach((items,k)=>pages.push({id:(i?'yeu-thich-'+items[0].round.slug:'yeu-thich')+(k?'-'+slugify(items[0].performance.slug):''),section:'yeu-thich',title:FAVOURITES_TITLE,kind:'favourites',round:items[0].round,items,continued:k>0})));
 }
 pages.push({id:'het',section:'het',title:'Hết',kind:'end'});
 pages.push({id:'bia-sau',section:'bia-sau',title:'Bìa sau',kind:'back'});
 return {pages,contents};
}
