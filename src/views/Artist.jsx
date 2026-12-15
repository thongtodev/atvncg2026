import React,{useEffect,useRef} from 'react';
import {Link,useParams} from 'react-router-dom';
import {Layout,Photo,External,NotFound,SectionHead,Barcode} from '../components/Common.jsx';
import {inFamily} from '../models/family.js';
import {profile,sortOrder,artistPath,housePath,performancePath,birth,formatNumber,roundMark,roundLabel,quoteText,shorten} from '../models/catalog.js';

const labels={official:'Kênh chính thức',personal:'Trang cá nhân',broadcast:'Broadcast',fan:'Cộng đồng'};
/** Platform marks drawn as 24px line icons in one stroke weight. */
const ICON_PATHS={
 facebook:<path d="M14 8h2.5V4.5H14A3.5 3.5 0 0 0 10.5 8v2.5H8V14h2.5v6.5H14V14h2.5l.5-3.5h-3V8.5c0-.3.2-.5.5-.5Z"/>,
 instagram:<><rect x="4" y="4" width="16" height="16" rx="4.5"/><circle cx="12" cy="12" r="3.6"/><circle cx="16.6" cy="7.4" r=".6"/></>,
 youtube:<><rect x="3" y="6" width="18" height="12" rx="3.5"/><path d="m10.5 9.5 4 2.5-4 2.5Z"/></>,
 tiktok:<path d="M13.5 4v10.5a3 3 0 1 1-3-3M13.5 4c.4 2.3 1.9 3.8 4.5 4"/>,
 threads:<path d="M16.2 11.3c-.4-2.3-2-3.4-4.1-3.4-2.6 0-4.2 1.9-4.2 4.3 0 2.9 1.8 4.6 4.4 4.6 2.4 0 4.1-1.4 4.1-3.4 0-1.8-1.4-2.8-3.3-2.8-1.6 0-2.7.8-2.7 2 0 1 .9 1.7 2.1 1.7 1.9 0 2.9-1.5 2.9-4.2M12 20.5a8.5 8.5 0 1 1 8.5-8.5"/>,
 spotify:<><circle cx="12" cy="12" r="8.5"/><path d="M7.5 9.6c3.2-1 6.6-.7 9.2.8M8.2 12.5c2.6-.7 5.2-.4 7.3.8M8.9 15.2c2-.5 3.9-.3 5.5.6"/></>
};
const Icon=({platform})=>{const p=ICON_PATHS[platform?.toLowerCase()];return p?<svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" strokeWidth="1.7" strokeLinecap="round" strokeLinejoin="round" focusable="false">{p}</svg>:<span>↗</span>};

function Chart({series}){
 const canvas=useRef(null);
 // Phones scroll the chart sideways: start at the newest rounds.
 useEffect(()=>{const el=canvas.current;if(el)el.scrollLeft=el.scrollWidth},[series.length]);
 if(!series.length)return null;
 const max=Math.max(100,Math.ceil(Math.max(...series.map(x=>x.fire_score))/100)*100);
 const points=series.map((s,i)=>({...s,x:series.length===1?500:90+i*820/(series.length-1),y:245-s.fire_score/max*175}));
 // Change against the round just before the latest, so the sign matches the last move on the line.
 const delta=series.length>1?series.at(-1).fire_score-series.at(-2).fire_score:null;
 return <section className="chart" aria-labelledby="chart-title">
  <SectionHead title="Đường đua Hỏa Lực" id="chart-title">
   {delta!=null&&<p className={'chart__trend '+(delta>=0?'is-up':'is-down')}><small>So với {roundLabel(series.at(-2).round)}</small>{delta>=0?'+':''}{formatNumber(delta)}</p>}
  </SectionHead>
  <p className="chart__hint" aria-hidden="true">← Vuốt sang trái để xem {roundLabel(series[0].round)}</p>
  <div className="chart__canvas" ref={canvas} tabIndex={0} aria-label="Biểu đồ, cuộn ngang để xem các công">
   <svg viewBox="0 0 1000 310" role="img" aria-label={'Biểu đồ điểm Hỏa Lực: '+series.map(s=>s.round.name+' '+s.fire_score).join(', ')}>
    {[0,.25,.5,.75,1].map(v=><g key={v}><line x1="70" y1={245-v*175} x2="940" y2={245-v*175} className="fire-chart-grid"/><text x="18" y={250-v*175} className="fire-chart-axis">{formatNumber(max*v)}</text></g>)}
    <polyline points={points.map(p=>`${p.x},${p.y}`).join(' ')} className="fire-chart-line"/>
    {points.map(p=><g key={p.id} className="fire-chart-point">
     <circle cx={p.x} cy={p.y} r="16" className="fire-chart-point__halo"/>
     <circle cx={p.x} cy={p.y} r="5" className="fire-chart-point__dot"/>
     <text x={p.x} y={p.y-30} textAnchor="middle" className="fire-chart-score">{p.fire_score}</text>
     <text x={p.x} y="282" textAnchor="middle" className="fire-chart-round">{p.round.name.toUpperCase()}</text>
     <text x={p.x} y="302" textAnchor="middle" className="fire-chart-rank">#{p.rank??'—'}</text>
    </g>)}
   </svg>
  </div>
 </section>;
}

function Social({s}){
 return <External className="social" href={s.url}>
  <span className="social__icon" aria-hidden="true"><Icon platform={s.platform}/></span>
  <span className="social__copy"><small>{s.link_type||s.platform}</small><strong>{s.label||s.platform}</strong></span>
  <span className="social__go" aria-hidden="true">↗</span>
 </External>;
}

/** One house's performance posters in a round (or those outside the artist's houses). */
function Perfs({r,items}){
 return <ul className="journey-perfs">{items.map(x=><li key={x.id}><Link className="journey-perf" to={performancePath(r,x)}>
  <span className="journey-perf__img"><Photo fit thumb src={x.image} alt=""/></span>
  <span className="journey-perf__copy"><small>{x.type}</small><strong>{x.title}</strong></span>
 </Link></li>)}</ul>;
}

export default function Artist({d}){
 const {slug}=useParams(),a=d.artists.find(x=>x.slug===slug),rail=useRef(null);
 if(!a)return <NotFound/>;
 const p=profile(d,a),rank=p.best?.rank;
 const badge=rank===1?'Quán quân Hỏa Lực':rank<=3?'Top 3 Hỏa Lực':rank<=5?'Top 5 Hỏa Lực':null;
 const official=p.socials.filter(s=>s.category==='official').slice(0,4);
 // The quick links already show the first official channels: the full list carries the rest.
 const shown=new Set(official.map(s=>s.id)),more=p.socials.filter(s=>!shown.has(s.id));
 const index=[[p.journey.length,'journey-title','Hành trình'],[p.latest,'meter-title','Hỏa Lực'],[p.jokes.length,'pj-title','Inside Joke'],[p.achievements.length||p.works.length,'ach-title','Thành tựu'],[more.length,'kenh-title','Kênh']].filter(([on])=>on);
 return <Layout active="artists" bodyClass="profile-page theme-yb" title={a.stage_name}>
  <main className="profile">
   <section className="dossier">
    <div className="pass-wrap">
     <div className="pass">
      <span className="pass__slot" aria-hidden="true"/>
      <p className="pass__band"><span>Backstage</span><span>All access</span></p>
      <span className="pass__photo"><Photo fit src={a.image} alt={a.stage_name} loading="eager"/></span>
      <div className="pass__id">
       <span><small>Anh Tài · Niên khóa 26</small><strong>{a.stage_name}</strong></span>
      </div>
      <div className="pass__foot"><Barcode value={a.slug}/><span>ATVNCG/26</span></div>
     </div>
    </div>
    <div className="dossier__page">
     {(badge||inFamily(d,a))&&<p className="badges">
      {inFamily(d,a)&&<Link className="badge badge--family" to="/gia-toc"><span aria-hidden="true"/>Gia tộc Anh Tài Toàn Năng</Link>}
      {badge&&<span className="badge"><span aria-hidden="true"/>{badge}</span>}
     </p>}
     <div className="dossier__title">
      <h1 className="dossier__name">{a.stage_name}</h1>
      {rank&&<p className="stamp" aria-label={'Hạng cao nhất #'+rank+(p.best?.round?' tại '+p.best.round.name:'')}><small>Hạng cao nhất</small><b>#{rank}</b><small>{p.best?.round.name}</small></p>}
     </div>
     <dl className="ledger">{[['Tên thật',a.real_name],['Ngày sinh',birth(a)],['Vai trò',a.role]].map(([k,v])=><div key={k}><dt>{k}</dt><dd>{v||'—'}</dd></div>)}</dl>
     <div className="stat-pair">
      <div className="stat"><span className="stat__label">Điểm Hỏa Lực</span><strong className="stat__value">{p.latest?formatNumber(p.latest.fire_score):'—'}</strong><small>{p.latest?.round.name||'Chưa có dữ liệu điểm'}</small></div>
     </div>
     {a.fandom_name&&<p className="fandom"><small>Fandom</small><strong>{a.fandom_name}</strong></p>}
     {(official.length>0||p.socials.length>0)&&<div className="quick-links">
      {official.map(s=><Social key={s.id} s={s}/>)}
      {more.length>0&&<a className="text-link" href="#kenh-title">Thêm {more.length} kênh <span aria-hidden="true">↓</span></a>}
     </div>}
    </div>
   </section>

   {index.length>1&&<nav className="profile-index" aria-label="Mục trong hồ sơ">{index.map(([,id,l])=><a key={id} href={'#'+id}>{l}</a>)}</nav>}

   {p.journey.length>0&&<section className="journey" aria-labelledby="journey-title">
    <SectionHead title="Hành trình chông gai" id="journey-title"/>
    {p.journey.map(({round:r,groups,loose,score})=><article className="journey-round" key={r.id}>
     <header className="journey-round__head">
      <span className="journey-round__num" aria-hidden="true">{roundMark(r)}</span>
      <div><h3>{r.name}</h3>{r.theme&&<p>{r.theme}</p>}</div>
      {score&&<dl className="journey-round__score"><div><dt>Hỏa Lực</dt><dd>{formatNumber(score.fire_score)}</dd></div><div><dt>Hạng</dt><dd>#{score.rank??'—'}</dd></div></dl>}
     </header>
     <div className="journey-round__body">
      {groups.map(({house:h,performances})=><div className="journey-group" key={h.id}>
       <Link className="journey-house" to={housePath(r,h)}><span className="journey-house__img"><Photo fit thumb src={h.image} alt=""/></span><span><small>{r.number===0?'Nhóm':'Nhà'}</small><strong>{h.name}</strong></span></Link>
       {performances.length>0&&<Perfs r={r} items={performances}/>}
      </div>)}
      {loose.length>0&&<Perfs r={r} items={loose}/>}
     </div>
    </article>)}
   </section>}

   {p.latest&&<section className="meter-panel" aria-labelledby="meter-title">
    <div className="meter-panel__head">
     <h2 id="meter-title">Hỏa Lực {p.latest.round.name}</h2>
     <p className="meter-panel__score"><strong>{formatNumber(p.latest.fire_score)}</strong><small>Cao nhất {roundLabel(p.latest.round)}: {formatNumber(p.max)}</small></p>
    </div>
    <div className="meter" role="meter" aria-valuemin={0} aria-valuemax={p.max} aria-valuenow={p.latest.fire_score} aria-label="Tỉ lệ Hỏa Lực">
     <span className="meter__fill" style={{width:p.percent+'%'}}/>
    </div>
    <div className="meter__legend"><span>0</span><span>{formatNumber(p.max)}</span></div>
    <dl className="meter-panel__foot">
     <div><dt>Tỉ lệ Hỏa Lực</dt><dd>{p.percent}%</dd></div>
     <div><dt>Xếp hạng</dt><dd>#{p.latest.rank??'—'}</dd></div>
    </dl>
    <p className="meter-panel__note">Tỉ lệ Hỏa Lực: điểm của {a.stage_name} so với điểm cao nhất {roundLabel(p.latest.round)}. <Link className="text-link" to={'/hoa-luc?cong='+p.latest.round.number}>Xem BXH {roundLabel(p.latest.round)} →</Link></p>
   </section>}

   <Chart series={p.series}/>

   {p.jokes.length>0&&<section className="profile-jokes" aria-labelledby="pj-title">
    <SectionHead title="Inside Joke" id="pj-title"><Link className="text-link" to={'/inside-joke?anh-tai='+a.slug}>Xem tất cả →</Link></SectionHead>
    <ul className="quote-grid">{p.jokes.map(j=><li key={j.id} className="quote">
     <blockquote>{quoteText(j.joke)}</blockquote>
     {j.context&&<p>{j.context}</p>}
     <External className="text-link" href={j.source_url}><span title={j.source_label||undefined}>{shorten(j.source_label)||'Xem nguồn'}</span> ↗</External>
    </li>)}</ul>
   </section>}

   <div className="profile-split">
    <section aria-labelledby="ach-title">
     <SectionHead title="Thành tựu" id="ach-title"/>
     <ol className="timeline">
      {p.achievements.map(x=><li key={x.id}>
       <span className="timeline__year">{x.year||'—'}</span>
       <div><h3>{x.title}</h3>{x.description&&<p>{x.description}</p>}<External className="text-link" href={x.source_url}>Xem nguồn<span className="sr-only"> về {x.title}</span> ↗</External></div>
      </li>)}
     </ol>
     {!p.achievements.length&&<p className="empty">Đang cập nhật.</p>}
    </section>
    <section aria-labelledby="works-title">
     <SectionHead title="Tác phẩm nổi bật" id="works-title"/>
     <ol className="works">
      {p.works.map(x=><li key={x.id}><External className="work" href={x.source_url||'https://www.youtube.com/results?search_query='+encodeURIComponent(a.stage_name+' '+x.title)}>
       <span className="work__copy"><small>{x.type}</small><strong>{x.title}</strong>{x.note&&<em>{x.note}</em>}</span>
       <span className="work__go" aria-hidden="true">↗</span>
      </External></li>)}
     </ol>
     {!p.works.length&&<p className="empty">Đang cập nhật.</p>}
    </section>
   </div>

   {more.length>0&&<section className="socials" aria-labelledby="kenh-title">
    <SectionHead title={official.length?'Các kênh khác':'Kênh & cộng đồng'} id="kenh-title"><span className="count">{more.length} kênh</span></SectionHead>
    {Object.entries(labels).map(([k,l])=>{const socials=more.filter(s=>s.category===k);return socials.length>0&&<section key={k} className="socials__group">
     <h3>{l}</h3>
     <ul>{socials.map(s=><li key={s.id}><Social s={s}/></li>)}</ul>
    </section>})}
   </section>}

   <section className="rail-section" aria-labelledby="rail-title">
    <SectionHead title="Các Anh Tài khác" id="rail-title">
     <div className="rail-controls">{[-1,1].map(n=><button key={n} type="button" aria-label={n<0?'Cuộn sang trái':'Cuộn sang phải'} onClick={()=>rail.current?.scrollBy({left:n*480,behavior:matchMedia('(prefers-reduced-motion: reduce)').matches?'auto':'smooth'})}>{n<0?'←':'→'}</button>)}</div>
    </SectionHead>
    <ul className="rail" ref={rail}>{sortOrder(d.artists).map(x=><li key={x.id}><Link className={'rail-card'+(x.id===a.id?' is-active':'')} aria-current={x.id===a.id?'page':undefined} to={artistPath(x)}>
     <span className="rail-card__img"><Photo fit thumb src={x.image} alt=""/></span>
     <strong>{x.stage_name}</strong>
    </Link></li>)}</ul>
   </section>
  </main>
 </Layout>;
}
