import React,{useEffect,useRef} from 'react';
import {Link,useParams} from 'react-router-dom';
import {Layout,Photo,External,NotFound,SectionHead,Barcode} from '../components/Common.jsx';
import {inFamily} from '../models/family.js';
import {profile,sortOrder,artistPath,housePath,performancePath,birth,formatNumber,roundMark,roundLabel,quoteText,shorten} from '../models/catalog.js';

const labels={official:'Kênh chính thức',personal:'Trang cá nhân',broadcast:'Broadcast',fan:'Cộng đồng'};
const icons={facebook:'f',instagram:'◎',youtube:'▶',tiktok:'♪',threads:'@',spotify:'♫'};

function Chart({series}){
 const canvas=useRef(null);
 // Phones scroll the chart sideways: start at the newest rounds.
 useEffect(()=>{const el=canvas.current;if(el)el.scrollLeft=el.scrollWidth},[series.length]);
 if(!series.length)return null;
 const max=Math.max(100,Math.ceil(Math.max(...series.map(x=>x.fire_score))/100)*100);
 const points=series.map((s,i)=>({...s,x:series.length===1?500:90+i*820/(series.length-1),y:245-s.fire_score/max*175}));
 const delta=series.length>1?series.at(-1).fire_score-series[0].fire_score:null;
 return <section className="chart" aria-labelledby="chart-title">
  <SectionHead title="Đường đua Hỏa Lực" id="chart-title">
   {delta!=null&&<p className={'chart__trend '+(delta>=0?'is-up':'is-down')}><small>Thay đổi</small>{delta>=0?'+':''}{formatNumber(delta)}</p>}
  </SectionHead>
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
  <span className="social__icon" aria-hidden="true">{icons[s.platform?.toLowerCase()]||'↗'}</span>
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
 const index=[[p.journey.length,'journey-title','Hành trình'],[p.latest,'meter-title','Hỏa Lực'],[p.jokes.length,'pj-title','Inside Joke'],[p.achievements.length||p.works.length,'ach-title','Thành tựu'],[p.socials.length,'kenh-title','Kênh']].filter(([on])=>on);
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
      <div className="stat"><span className="stat__label">Xếp hạng cao nhất</span><strong className="stat__value">{rank?'#'+rank:'—'}</strong><small>{p.best?.round.name||'Đang cập nhật'}</small></div>
     </div>
     {a.fandom_name&&<p className="fandom"><small>Fandom</small><strong>{a.fandom_name}</strong></p>}
     {(official.length>0||p.socials.length>0)&&<div className="quick-links">
      {official.map(s=><Social key={s.id} s={s}/>)}
      {p.socials.length>official.length&&<a className="text-link" href="#kenh-title">Tất cả kênh ({p.socials.length}) <span aria-hidden="true">↓</span></a>}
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
     <div><p className="sec-head__kicker">Hỏa Lực gần nhất</p><h2 id="meter-title">{p.latest.round.name}</h2></div>
     <p className="meter-panel__score"><strong>{formatNumber(p.latest.fire_score)}</strong><small>Cao nhất {roundLabel(p.latest.round)}: {formatNumber(p.max)}</small></p>
    </div>
    <div className="meter" role="meter" aria-valuemin={0} aria-valuemax={p.max} aria-valuenow={p.latest.fire_score} aria-label="Tỉ lệ Hỏa Lực">
     <span className="meter__fill" style={{width:p.percent+'%'}}/>
    </div>
    <div className="meter__legend"><span>0</span><span>{formatNumber(p.max)}</span></div>
    <dl className="meter-panel__foot">
     <div><dt>Tỉ lệ Hỏa Lực</dt><dd>{p.percent}%</dd></div>
     <div><dt>Xếp hạng</dt><dd>#{p.latest.rank??'—'}</dd></div>
     <div><dt>Hạng cao nhất</dt><dd>#{rank??'—'}</dd></div>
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

   {p.socials.length>0&&<section className="socials" aria-labelledby="kenh-title">
    <SectionHead title="Kênh & cộng đồng" id="kenh-title"><span className="count">{p.socials.length} kênh</span></SectionHead>
    {Object.entries(labels).map(([k,l])=>{const socials=p.socials.filter(s=>s.category===k);return socials.length>0&&<section key={k} className="socials__group">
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
