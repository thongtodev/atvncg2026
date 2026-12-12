import React from 'react';
import {Link,useSearchParams} from 'react-router-dom';
import {Layout,Photo,SectionHead,TabStrip} from '../components/Common.jsx';
import {ranking,artistPath,formatNumber,isNumberedRound} from '../models/catalog.js';

const Flame=()=><img className="flame" src="/images/ui/flame-ember.png" alt="" aria-hidden="true" width="14" height="22"/>;

function Delta({n}){
 const cls=n==null?'is-new':n>0?'is-up':n<0?'is-down':'is-flat';
 const text=n==null?'Mới':n>0?'↑ '+n:n<0?'↓ '+Math.abs(n):'—';
 const sr=n==null?'Mới vào bảng':n>0?'Tăng '+n+' hạng':n<0?'Giảm '+Math.abs(n)+' hạng':'Giữ hạng';
 return <span className={'delta '+cls}><span aria-hidden="true">{text}</span><span className="sr-only">{sr}</span></span>;
}

export default function Fire({d}){
 const [q]=useSearchParams();
 const {rounds,selected:r,items}=ranking(d,q.get('cong'));
 return <Layout active="fire-power" bodyClass="fire-page theme-yb" title="BXH Hỏa Lực">
  <main className="board">
   <header className="board-hero gradebook-head">
    <p className="running-head"><span>Học bạ · Hỏa Lực</span><span>Niên khóa 26</span></p>
    <div className="gradebook-head__body">
     <h1>Bảng điểm <em>Hỏa Lực</em></h1>
     <p className="gradebook-head__lede">Điểm Hỏa Lực cá nhân của từng Anh Tài trong mỗi Công diễn.</p>
    </div>
    <dl className="board-hero__key">
     <div><dt>Thanh</dt><dd>Điểm so với người cao nhất công đó.</dd></div>
     <div><dt>Biến động</dt><dd>Thứ hạng so với Công diễn liền trước; “Mới” khi công trước chưa có hạng.</dd></div>
    </dl>
   </header>
   <TabStrip label="Chọn công diễn" className="tabs--folder">
    {rounds.filter(x=>isNumberedRound(x)||d.artist_round_scores.some(s=>s.performance_round_id===x.id)).map(x=>{const empty=!d.artist_round_scores.some(s=>s.performance_round_id===x.id);const on=r?.id===x.id;return <Link key={x.id} to={'/hoa-luc?cong='+x.number} className={(on?'is-active ':'')+(empty?'is-empty':'')} aria-current={on?'page':undefined}>
     {x.name}{empty&&<em>Chưa có điểm</em>}
    </Link>})}
   </TabStrip>
   {items.length?<>
    <SectionHead title={r.name}>{r.theme&&<p className="board__theme">{r.theme}</p>}</SectionHead>
    <ol className="podium" aria-label="Top 3">
     {items.slice(0,3).map((s,i)=><li key={s.id} className={'podium__item podium__item--'+(i+1)}>
      <Link to={artistPath(s.artist)} className="podium-card">
       <span className="podium-card__img"><Photo fit thumb src={s.artist.image} alt="" loading="eager"/></span>
       <span className="podium-card__rank stamp"><small>Hạng</small><b>#{s.rank??i+1}</b></span>
       <span className="podium-card__body">
        <strong className="podium-card__name">{s.artist.stage_name}</strong>
        <span className="podium-card__score">{formatNumber(s.fire_score)}<small>Hỏa Lực</small></span>
        {s.delta!=null&&<Delta n={s.delta}/>}
       </span>
      </Link>
     </li>)}
    </ol>
    <section className="results" aria-labelledby="results-title">
     <header className="results__head"><h2 id="results-title">BXH đầy đủ</h2><span>{items.length} Anh Tài có dữ liệu</span></header>
     <div className="results__cols" aria-hidden="true"><span>Hạng</span><span>Anh Tài</span><span>Hỏa Lực</span><span>Điểm</span><span>Biến động</span></div>
     <ol className="results__list">{items.map((s,i)=><li key={s.id}><Link to={artistPath(s.artist)} className={'result'+((s.rank??i+1)<=3?' is-top':'')}>
      <span className="result__rank">{s.rank&&s.rank<=5&&<Flame/>}#{s.rank??i+1}</span>
      <span className="result__artist"><Photo thumb src={s.artist.image} alt=""/><strong>{s.artist.stage_name}</strong></span>
      <span className="result__bar" aria-hidden="true"><span style={{width:s.percent+'%'}}/></span>
      <span className="result__score">{formatNumber(s.fire_score)}</span>
      <span className="result__delta"><Delta n={s.delta}/></span>
     </Link></li>)}</ol>
    </section>
   </>:<section className="board-empty"><Flame/><h2>Chưa có điểm Hỏa Lực</h2><p>Dữ liệu của {r?.name||'Công diễn này'} chưa được cập nhật.</p></section>}
  </main>
 </Layout>;
}
