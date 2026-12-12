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

/** Top three on a stage riser: #2 · #1 · #3, the riser height follows the place. */
function Stage({items,deltas}){
 return <ol className="honor" aria-label="Top 3">
  {items.map((s,i)=>{const rank=s.rank??i+1;return <li key={s.id} className={'honor__spot honor__spot--'+(i+1)}>
   <Link to={artistPath(s.artist)} className="honor__who">
    <span className="honor__print"><Photo fit thumb src={s.artist.image} alt="" loading="eager"/></span>
    <strong className="honor__name"><span className="sr-only">Hạng {rank}: </span>{s.artist.stage_name}</strong>
    <span className="honor__score"><b>{formatNumber(s.fire_score)}</b><span className="honor__unit"> Hỏa Lực</span></span>
    {deltas&&<Delta n={s.delta}/>}
   </Link>
   <span className="honor__riser" aria-hidden="true"><span>{rank}</span></span>
  </li>})}
 </ol>;
}

export default function Fire({d}){
 const [q]=useSearchParams();
 const {rounds,selected:r,items}=ranking(d,q.get('cong'));
 const rest=items.slice(3);
 // The first scored round has nothing to compare with: every row would read "Mới".
 const deltas=items.some(s=>s.delta!=null);
 return <Layout active="fire-power" bodyClass="fire-page theme-yb" title="BXH Hỏa Lực">
  <main className="board">
   <header className="board-hero gradebook-head">
    <div className="gradebook-head__body">
     <h1>Bảng điểm <em>Hỏa Lực</em></h1>
     <p className="gradebook-head__lede">Điểm Hỏa Lực cá nhân của từng Anh Tài trong mỗi Công diễn.</p>
    </div>
   </header>
   <TabStrip label="Chọn công diễn" className="tabs--folder">
    {rounds.filter(x=>isNumberedRound(x)||d.artist_round_scores.some(s=>s.performance_round_id===x.id)).map(x=>{const empty=!d.artist_round_scores.some(s=>s.performance_round_id===x.id);const on=r?.id===x.id;return <Link key={x.id} to={'/hoa-luc?cong='+x.number} className={(on?'is-active ':'')+(empty?'is-empty':'')} aria-current={on?'page':undefined}>
     {x.name}{empty&&<em>Chưa có điểm</em>}
    </Link>})}
   </TabStrip>
   {items.length?<>
    <SectionHead title={r.name}>{r.theme&&<p className="board__theme">{r.theme}</p>}</SectionHead>
    <Stage items={items.slice(0,3)} deltas={deltas}/>
    {rest.length>0&&<section className="fire-ledger" aria-labelledby="ledger-title">
     <header className="fire-ledger__head"><h2 id="ledger-title">Bảng xếp hạng</h2><span>{items.length} Anh Tài có điểm</span></header>
     <ol className="fire-ledger__list" start={4}>{rest.map((s,i)=><li key={s.id}><Link to={artistPath(s.artist)} className={'ledger-row'+(deltas?'':' ledger-row--plain')}>
      <span className="ledger-row__rank">{s.rank??i+4}</span>
      <span className="ledger-row__photo"><Photo thumb src={s.artist.image} alt=""/></span>
      <strong className="ledger-row__name">{s.artist.stage_name}</strong>
      <span className="ledger-row__dots" aria-hidden="true"/>
      <span className="ledger-row__score">{formatNumber(s.fire_score)}</span>
      {deltas&&<span className="ledger-row__delta"><Delta n={s.delta}/></span>}
     </Link></li>)}</ol>
    </section>}
   </>:<section className="board-empty"><Flame/><h2>Chưa có điểm Hỏa Lực</h2><p>Dữ liệu của {r?.name||'Công diễn này'} chưa được cập nhật.</p></section>}
  </main>
 </Layout>;
}
