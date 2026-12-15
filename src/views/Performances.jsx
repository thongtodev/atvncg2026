import React from 'react';
import {Link,useParams} from 'react-router-dom';
import {Layout,Photo,MemberGrid,VideoActions,NotFound,External,SectionHead,TabStrip,Ticket,Barcode} from '../components/Common.jsx';
import {family} from '../models/family.js';
import {sortOrder,roundPath,housePath,performancePath,members,videoUrl,safeUrl,formatNumber,roundMark,roundLabel,roundPerformances,hasScores,roundThemeImage} from '../models/catalog.js';

/** Heading for the round's performances outside the houses, named after what is actually there. */
function soloTitle(d,ps){
 const kinds=new Set(ps.map(p=>label(p,members(d,'artist_performance','performance_id',p.id))));
 const solo=kinds.has('Cá nhân'),group=kinds.has('Nhóm');
 return solo&&group?'Tiết mục cá nhân & nhóm':solo?'Tiết mục cá nhân':group?'Tiết mục nhóm':'Tiết mục đặc biệt';
}
const label=(p,ms)=>p.type?.toLowerCase()==='đặc biệt'?'Đặc biệt':ms.length===1?'Cá nhân':'Nhóm';

/** One house in the programme: its taped photo and its performances as tickets. */
function Act({d,r,h,total,best}){
 const ps=sortOrder(d.performances.filter(p=>p.house_id===h.id&&p.performance_round_id===r.id));
 return <li className="act">
  <Link className="act__photo" to={housePath(r,h)} tabIndex={-1} aria-hidden="true"><span className="taped"><Photo thumb src={h.image} alt=""/></span></Link>
  <div className="act__body">
   <h3><Link to={housePath(r,h)}>{h.name} <span aria-hidden="true">→</span></Link></h3>
   {total!=null&&<p className={'act__total'+(best?' is-best':'')}><span>Tổng điểm nhóm</span><b>{formatNumber(total)}</b>{best&&<em>Cao nhất {r.name}</em>}</p>}
   {ps.length>0&&<ul className="tickets" aria-label={'Tiết mục của '+h.name}>
    {ps.map(p=><li key={p.id}><Ticket to={performancePath(r,p)} kicker={p.type} title={p.title} score={p.group_score}/></li>)}
   </ul>}
  </div>
 </li>;
}

export function Rounds({d}){
 const {roundSlug}=useParams();
 const rounds=sortOrder(d.performance_rounds),r=roundSlug?rounds.find(x=>x.slug===roundSlug):rounds.at(-1);
 if(!r)return <NotFound/>;
 const ps=sortOrder(d.performances.filter(p=>p.performance_round_id===r.id&&!p.house_id));
 const hs=sortOrder(d.houses.filter(h=>h.performance_round_id===r.id));
 const unit=r.number===0?'Nhóm':'Nhà',art=roundThemeImage(r);
 // Finale: the competing alliances carry their total; the unscored closing numbers (Outro) get their own block.
 const fam=family(d),totals=fam.final?.id===r.id&&fam.alliances.length>1?new Map(fam.alliances.map(x=>[x.house.id,x.total])):null;
 const best=totals?fam.alliances[0].house.id:null;
 const competing=totals?hs.filter(h=>totals.has(h.id)):hs,closing=totals?hs.filter(h=>!totals.has(h.id)):[];
 const closingTitle=[...new Set(d.performances.filter(p=>closing.some(h=>h.id===p.house_id)).map(p=>p.type).filter(Boolean))].join(' · ')||'Tiết mục khác';
 return <Layout active="performances" bodyClass="round-page theme-yb" title={r.name}>
  <main className="round">
   <header className="programme">
    <div className={'programme__body'+(art?' programme__body--art':'')}>
    <p className="programme__mark" aria-hidden="true"><small>Đêm diễn</small><b>{roundMark(r)}</b></p>
    <div className="programme__copy">
     <h1>{r.name}</h1>
     {r.theme&&<p className="programme__theme"><span>Chủ đề</span>“{r.theme}”</p>}
     {r.status_note&&<p className="programme__note">{r.status_note}</p>}
     {hasScores(d,r)&&<Link className="text-link" to={'/hoa-luc?cong='+r.number}>BXH Hỏa Lực {roundLabel(r)} →</Link>}
     {family(d).final?.id===r.id&&family(d).members.length>0&&<Link className="text-link" to="/gia-toc">Gia tộc Anh Tài Toàn Năng →</Link>}
    </div>
    {art&&<figure className="programme__art"><span className="taped"><Photo src={art} alt={'Ảnh chủ đề '+r.name+(r.theme?': '+r.theme:'')} loading="eager"/></span></figure>}
    </div>
   </header>
   <TabStrip label="Chọn công diễn" className="tabs--folder">
    {rounds.map(x=><Link key={x.id} className={x.id===r.id?'is-active':''} aria-current={x.id===r.id?'page':undefined} to={roundPath(x)}>{x.name}</Link>)}
   </TabStrip>
   {ps.length>0&&<section className="round-block" aria-labelledby="ps-title">
    <SectionHead title={r.number===0?'Tiết mục đặc biệt':soloTitle(d,ps)} id="ps-title"><span className="count">{ps.length} tiết mục</span></SectionHead>
    <ul className="photo-tickets">{ps.map(p=><li key={p.id}><Ticket image={p.image} to={performancePath(r,p)} kicker={label(p,members(d,'artist_performance','performance_id',p.id))} title={p.title} score={p.group_score}/></li>)}</ul>
   </section>}
   {hs.length>0&&<section className="round-block" aria-labelledby="hs-title">
    <SectionHead title={r.number===0?'Các nhóm':'Các nhà'} id="hs-title"><span className="count">{competing.length} {unit.toLowerCase()}</span></SectionHead>
    <ol className="acts">{competing.map(h=><Act key={h.id} d={d} r={r} h={h} total={totals?.get(h.id)} best={h.id===best}/>)}</ol>
   </section>}
   {closing.length>0&&<section className="round-block" aria-labelledby="closing-title">
    <SectionHead title={closingTitle} id="closing-title"><span className="count">{closing.length} nhóm</span></SectionHead>
    <ol className="acts">{closing.map(h=><Act key={h.id} d={d} r={r} h={h}/>)}</ol>
   </section>}
   {!ps.length&&!hs.length&&<p className="empty">Đang cập nhật nội dung {r.name}.</p>}
  </main>
 </Layout>;
}

export function House({d}){
 const {roundSlug,houseSlug}=useParams(),r=d.performance_rounds.find(x=>x.slug===roundSlug),h=d.houses.find(x=>x.slug===houseSlug&&x.performance_round_id===r?.id);
 if(!r||!h)return <NotFound/>;
 const ps=sortOrder(d.performances.filter(p=>p.house_id===h.id&&p.performance_round_id===r.id));
 const ms=members(d,'artist_house','house_id',h.id);
 return <Layout active="performances" bodyClass="house-page theme-yb" title={h.name} back={roundPath(r)} backLabel={r.name}>
  <main className="house">
   <header className="house-hero">
    <div className="house-hero__visual"><span className="taped"><Photo src={h.image} alt={h.name} loading="eager" className="house-hero__img"/></span></div>
    <div className="house-hero__copy">
     <h1>{h.name}</h1>
     {ms.length>0&&<p className="house-hero__members">{ms.map(m=>m.stage_name).join(' · ')}</p>}
    </div>
   </header>
   <ol className="house-perfs">
    {ps.map((p,i)=><li key={p.id} className="house-perf">
     <External className="house-perf__visual" href={videoUrl(p)}>
      <Photo fit src={p.image} alt={'Xem '+p.title+' trên YouTube'}/>
      <span className="house-perf__play" aria-hidden="true">▶</span>
     </External>
     <div className="house-perf__body">
      <p className="house-perf__meta">{p.type}{p.group_score!=null&&<em className="score-chip">Điểm nhóm <b>{formatNumber(p.group_score)}</b></em>}</p>
      <h2><Link to={performancePath(r,p)}>{p.title}</Link></h2>
      <VideoActions p={p}/>
      <MemberGrid round={r} members={members(d,'artist_performance','performance_id',p.id)}/>
     </div>
    </li>)}
   </ol>
   {!ps.length&&<p className="empty">Chưa có tiết mục.</p>}
  </main>
 </Layout>;
}

function Pager({r,list,index}){
 const prev=list[index-1],next=list[index+1];
 if(!prev&&!next)return null;
 return <nav className="perf-pager" aria-label={'Tiết mục khác trong '+r.name}>
  {prev?<Link className="perf-pager__link" to={performancePath(r,prev)} rel="prev"><small><span aria-hidden="true">←</span> Tiết mục trước</small><strong>{prev.title}</strong></Link>:<span/>}
  {next&&<Link className="perf-pager__link perf-pager__link--next" to={performancePath(r,next)} rel="next"><small>Tiết mục tiếp <span aria-hidden="true">→</span></small><strong>{next.title}</strong></Link>}
 </nav>;
}

export function Performance({d}){
 const {roundSlug,performanceSlug}=useParams(),r=d.performance_rounds.find(x=>x.slug===roundSlug),p=d.performances.find(x=>x.slug===performanceSlug&&x.performance_round_id===r?.id);
 if(!r||!p)return <NotFound/>;
 const h=d.houses.find(h=>h.id===p.house_id),ms=members(d,'artist_performance','performance_id',p.id);
 const list=roundPerformances(d,r),index=list.findIndex(x=>x.id===p.id);
 const plain=['Cá nhân','Nhóm','Đặc biệt','Công diễn'];
 return <Layout active="performances" bodyClass="performance-page theme-yb" title={p.title} back={h?housePath(r,h):roundPath(r)} backLabel={h?.name||r.name}>
  <main className="perf">
   <section className="perf-hero ticket-hero">
    <External className="perf-hero__visual" href={videoUrl(p)}>
     <Photo fit src={p.image} alt={'Xem '+p.title+' trên YouTube'} loading="eager"/>
     <span className="house-perf__play" aria-hidden="true">▶</span>
    </External>
    <div className="perf-hero__copy">
     <p className="eyebrow">Tiết mục {label(p,ms).toLowerCase()} · {r.name}{h?' · '+h.name:''}</p>
     <h1>{p.title}</h1>
     {(p.group_score!=null||!plain.includes(p.type))&&<p className="perf-hero__meta">{!plain.includes(p.type)&&<span>{p.type}</span>}{p.group_score!=null&&<span className="score-chip">Điểm nhóm <b>{formatNumber(p.group_score)}</b></span>}</p>}
     <VideoActions p={p}/>
     <p className="perf-hero__links">
      <Link className="text-link" to={roundPath(r)}>Tất cả tiết mục {roundLabel(r)}</Link>
      {hasScores(d,r)&&<Link className="text-link" to={'/hoa-luc?cong='+r.number}>BXH Hỏa Lực {roundLabel(r)}</Link>}
     </p>
    </div>
    <div className="ticket-hero__stub" aria-hidden="true"><small>Công diễn</small><b>{roundMark(r)}</b><Barcode value={p.slug}/></div>
   </section>
   {ms.length>0&&<section className="perf-members" aria-labelledby="pm-title">
    <SectionHead title="Thành viên" id="pm-title"><span className="count">{ms.length} Anh Tài</span></SectionHead>
    <MemberGrid round={r} members={ms}/>
   </section>}
   {p.lyrics&&<section className="lyrics" aria-labelledby="ly-title">
    <SectionHead kicker="Lời bài hát" title={p.title} id="ly-title">{safeUrl(p.karaoke_url)&&<External className="text-link" href={p.karaoke_url}>Hát karaoke ↗</External>}</SectionHead>
    <div className="lyrics__body">{p.lyrics.split(/\n{2,}/).map((block,i)=>{const [first,...rest]=block.split('\n');const tag=/^\[.*\]$/.test(first.trim());return <p key={i}>{tag?<><span className="lyrics__tag">{first.trim().slice(1,-1)}</span>{rest.join('\n')}</>:block}</p>})}</div>
   </section>}
   <Pager r={r} list={list} index={index}/>
  </main>
 </Layout>;
}
