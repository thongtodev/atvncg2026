import React,{useState} from 'react';
import {Link,useParams} from 'react-router-dom';
import {deleteRow} from '../repositories/catalogRepository.js';
import {sortOrder,roundLabel,roundMark} from '../models/catalog.js';
import {roundBoard,nextOrder} from '../models/adminGroups.js';
import AdminForm from './AdminForm.jsx';

const STATUS={completed:'Đã phát sóng',airing:'Đang phát sóng',upcoming:'Sắp tới'};
const anchorOf=(table,row,slot='')=>table+':'+(row?.id??'new')+(slot?':'+slot:'');

/** Round workspace: one screen per công diễn, grouped house → members / performances → members. */
export default function AdminRounds({d,refresh}){
  const {itemId}=useParams();
  const round=itemId&&d.performance_rounds.find(r=>String(r.id)===itemId);
  return round?<RoundBoard key={round.id} d={d} refresh={refresh} roundId={round.id}/>:<RoundList d={d} refresh={refresh}/>;
}

function useEditor(refresh){
  const [edit,setEdit]=useState(null),[err,setErr]=useState(''),[busy,setBusy]=useState(false);
  const open=(table,row,preset,slot)=>{setErr('');setEdit({table,row,preset,anchor:anchorOf(table,row,slot)})};
  const close=()=>setEdit(null);
  async function remove(table,row,warning){
    if(!confirm(warning||'Xóa bản ghi này?'))return;
    setBusy(true);setErr('');
    try{await deleteRow(table,row);await refresh();setEdit(null)}catch(e){setErr(e.message)}finally{setBusy(false)}
  }
  return {edit,err,busy,open,close,remove};
}

function InlineForm({ed,d,refresh,anchor}){
  if(ed.edit?.anchor!==anchor)return null;
  const {table,row,preset}=ed.edit;
  return <div className="admin-board__form"><AdminForm key={anchor} compact table={table} row={row} d={d} preset={preset} onCancel={ed.close} onSaved={async()=>{await refresh();ed.close()}}/></div>;
}

const RowActions=({onEdit,onDelete,busy,label})=><span className="admin-row-actions">
  <button type="button" onClick={onEdit} aria-label={'Sửa '+label}>Sửa</button>
  <button type="button" className="is-danger" disabled={busy} onClick={onDelete} aria-label={'Xóa '+label}>Xóa</button>
</span>;

function RoundList({d,refresh}){
  const ed=useEditor(refresh);
  const rounds=sortOrder(d.performance_rounds);
  const count=(t,id)=>d[t].filter(x=>x.performance_round_id===id).length;
  return <>
    <div className="admin-page-head"><div><span>QUẢN LÝ THEO CÔNG DIỄN</span><h1>Theo công · theo nhà</h1></div>
      <button type="button" className="admin-btn admin-btn--primary" onClick={()=>ed.open('performance_rounds',null,{sort_order:nextOrder(d.performance_rounds),number:Math.max(0,...d.performance_rounds.map(r=>r.number||0))+1})}>+ THÊM CÔNG DIỄN</button></div>
    <p className="admin-lede">Chọn một công diễn để quản lý nhà, thành viên nhà, tiết mục, thành viên tiết mục và điểm Hỏa Lực trên cùng một màn hình.</p>
    {ed.err&&<p role="alert" className="admin-alert admin-alert--error">{ed.err}</p>}
    <InlineForm ed={ed} d={d} refresh={refresh} anchor={anchorOf('performance_rounds',null)}/>
    <ol className="admin-round-list">{rounds.map(r=><li key={r.id}>
      <Link to={'/admin/theo-cong/'+r.id} className="admin-round-card">
        <span className="admin-round-card__mark" aria-hidden="true">{roundMark(r)}</span>
        <span className="admin-round-card__body"><strong>{r.name}</strong>{r.theme&&<em>{r.theme}</em>}<small>{STATUS[r.status]||r.status||''}</small></span>
        <span className="admin-round-card__counts"><b>{count('houses',r.id)}</b> nhà<b>{count('performances',r.id)}</b> tiết mục<b>{count('artist_round_scores',r.id)}</b> điểm</span>
      </Link>
    </li>)}</ol>
  </>;
}

function RoundBoard({d,refresh,roundId}){
  const ed=useEditor(refresh);
  const b=roundBoard(d,roundId);
  if(!b)return null;
  const {round}=b;
  const P={performance_round_id:round.id};
  const del=(t,row,msg)=>ed.remove(t,row,msg);
  const perfBlock=c=>{const p=c.performance;const a=anchorOf('performances',p);
    return <li key={p.id} className="admin-perf">
      <div className="admin-perf__head">
        <div><strong>{p.title}</strong><small>{[p.type,p.group_score!=null&&('Điểm nhóm '+p.group_score),p.aired_at].filter(Boolean).join(' · ')}</small></div>
        <RowActions label={p.title} busy={ed.busy} onEdit={()=>ed.open('performances',p)} onDelete={()=>del('performances',p,`Xóa tiết mục “${p.title}”? Thành viên tiết mục cũng bị xóa.`)}/>
      </div>
      <InlineForm ed={ed} d={d} refresh={refresh} anchor={a}/>
      <MemberChips d={d} ed={ed} refresh={refresh} table="artist_performance" items={c.members}
        onAdd={()=>ed.open('artist_performance',null,{performance_id:p.id,sort_order:nextOrder(c.members.map(m=>m.pivot))},'p'+p.id)} addAnchor={anchorOf('artist_performance',null,'p'+p.id)}/>
    </li>;};
  const addPerf=(houseId,slot)=><>
    <button type="button" className="admin-add" onClick={()=>ed.open('performances',null,{...P,house_id:houseId??'',sort_order:nextOrder(d.performances.filter(p=>p.performance_round_id===round.id))},slot)}>+ Thêm tiết mục</button>
    <InlineForm ed={ed} d={d} refresh={refresh} anchor={anchorOf('performances',null,slot)}/>
  </>;
  return <>
    <nav className="admin-crumbs" aria-label="Vị trí"><Link to="/admin/theo-cong">Theo công</Link><span aria-hidden="true">/</span><span>{roundLabel(round)}</span></nav>
    <div className="admin-page-head"><div><span>{STATUS[round.status]||'CÔNG DIỄN'}{round.theme?' · '+round.theme:''}</span><h1>{round.name}</h1></div>
      <div className="admin-head-actions"><button type="button" className="admin-btn" onClick={()=>ed.open('performance_rounds',round)}>SỬA CÔNG DIỄN</button>
        <button type="button" className="admin-btn admin-btn--primary" onClick={()=>ed.open('houses',null,{...P,sort_order:nextOrder(b.houses.map(h=>h.house))},'new-house')}>+ THÊM NHÀ</button></div></div>
    {ed.err&&<p role="alert" className="admin-alert admin-alert--error">{ed.err}</p>}
    <InlineForm ed={ed} d={d} refresh={refresh} anchor={anchorOf('performance_rounds',round)}/>
    <InlineForm ed={ed} d={d} refresh={refresh} anchor={anchorOf('houses',null,'new-house')}/>
    <div className="admin-board__summary"><span><b>{b.counts.houses}</b> nhà</span><span><b>{b.counts.performances}</b> tiết mục</span><span><b>{b.counts.scores}</b> điểm Hỏa Lực</span>
      <span className="admin-board__jump"><a href="#nha">Nhà</a>{b.unassigned.length>0&&<a href="#chua-xep-nha">Chưa xếp nhà</a>}<a href="#hoa-luc">Hỏa Lực</a></span></div>

    <section id="nha" className="admin-board">
      {b.houses.length===0&&<p className="admin-empty">Công diễn này chưa có nhà nào.</p>}
      {b.houses.map(h=>{const house=h.house;return <article key={house.id} className="admin-house">
        <header className="admin-house__head">
          <div><h2>{house.name}</h2><small>{h.leader?'Trưởng nhà: '+h.leader.stage_name:'Chưa có trưởng nhà'} · {h.members.length} thành viên · {h.performances.length} tiết mục</small></div>
          <RowActions label={house.name} busy={ed.busy} onEdit={()=>ed.open('houses',house)} onDelete={()=>del('houses',house,`Xóa nhà “${house.name}”? Thành viên nhà bị xóa; tiết mục của nhà được giữ lại nhưng không còn thuộc nhà.`)}/>
        </header>
        <InlineForm ed={ed} d={d} refresh={refresh} anchor={anchorOf('houses',house)}/>
        <div className="admin-house__cols">
          <div><h3>Thành viên nhà</h3>
            <MemberChips d={d} ed={ed} refresh={refresh} table="artist_house" items={h.members} leaderId={house.leader_artist_id}
              onAdd={()=>ed.open('artist_house',null,{house_id:house.id,sort_order:nextOrder(h.members.map(m=>m.pivot))},'h'+house.id)} addAnchor={anchorOf('artist_house',null,'h'+house.id)}/></div>
          <div><h3>Tiết mục</h3>
            <ol className="admin-perf-list">{h.performances.map(perfBlock)}</ol>
            {addPerf(house.id,'h'+house.id)}</div>
        </div>
      </article>})}
    </section>

    {(b.unassigned.length>0||b.houses.length===0)&&<section id="chua-xep-nha" className="admin-board">
      <article className="admin-house admin-house--loose"><header className="admin-house__head"><div><h2>Tiết mục chưa xếp nhà</h2><small>Tiết mục chung / đặc biệt hoặc chưa chọn nhà</small></div></header>
        <ol className="admin-perf-list">{b.unassigned.map(perfBlock)}</ol>
        {addPerf(null,'loose')}</article>
    </section>}

    <section id="hoa-luc" className="admin-board">
      <article className="admin-house">
        <header className="admin-house__head"><div><h2>Điểm Hỏa Lực</h2><small>{b.scores.length} Anh Tài có điểm{b.unscored.length?` · ${b.unscored.length} chưa có`:''}</small></div>
          <button type="button" className="admin-btn" onClick={()=>ed.open('artist_round_scores',null,P,'new-score')}>+ THÊM ĐIỂM</button></header>
        <InlineForm ed={ed} d={d} refresh={refresh} anchor={anchorOf('artist_round_scores',null,'new-score')}/>
        {b.scores.length>0&&<div className="admin-table-wrap"><table className="admin-table"><thead><tr><th>Hạng</th><th>Anh Tài</th><th>Điểm</th><th>Ghi chú</th><th>Thao tác</th></tr></thead>
          <tbody>{b.scores.map(({score:s,artist})=><React.Fragment key={s.id}><tr>
            <td>{s.rank??'—'}</td><td>{artist?.stage_name||'#'+s.artist_id}</td><td>{s.fire_score??'—'}</td><td>{s.note||''}</td>
            <td><RowActions label={'điểm '+(artist?.stage_name||'')} busy={ed.busy} onEdit={()=>ed.open('artist_round_scores',s)} onDelete={()=>del('artist_round_scores',s,'Xóa điểm Hỏa Lực này?')}/></td></tr>
            {ed.edit?.anchor===anchorOf('artist_round_scores',s)&&<tr className="admin-table__form"><td colSpan={5}><InlineForm ed={ed} d={d} refresh={refresh} anchor={anchorOf('artist_round_scores',s)}/></td></tr>}
          </React.Fragment>)}</tbody></table></div>}
        {b.unscored.length>0&&<p className="admin-hint">Chưa có điểm: {b.unscored.map(a=>a.stage_name).join(', ')}</p>}
      </article>
    </section>
  </>;
}

function MemberChips({d,ed,refresh,table,items,leaderId,onAdd,addAnchor}){
  return <>
    <ul className="admin-chips">{items.map(({pivot,artist})=>{const name=artist?.stage_name||'#'+pivot.artist_id;const lead=pivot.is_leader||(leaderId&&pivot.artist_id===leaderId);
      return <li key={pivot.id} className={ed.edit?.anchor===anchorOf(table,pivot)?'is-editing':''}>
        <button type="button" className="admin-chip" onClick={()=>ed.open(table,pivot)} title="Sửa">{name}{lead&&<em> · trưởng</em>}</button>
        <button type="button" className="admin-chip__x" disabled={ed.busy} onClick={()=>ed.remove(table,pivot,`Gỡ ${name} khỏi ${table==='artist_house'?'nhà':'tiết mục'}?`)} aria-label={'Gỡ '+name}>×</button>
      </li>})}
      <li><button type="button" className="admin-chip admin-chip--add" onClick={onAdd}>+ Thành viên</button></li>
    </ul>
    {items.map(({pivot})=><InlineForm key={pivot.id} ed={ed} d={d} refresh={refresh} anchor={anchorOf(table,pivot)}/>)}
    <InlineForm ed={ed} d={d} refresh={refresh} anchor={addAnchor}/>
  </>;
}
