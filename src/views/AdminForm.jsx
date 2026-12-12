import React,{useState} from 'react';
import {uploadImage} from '../services/adminService.js';
import {saveRow} from '../repositories/catalogRepository.js';
import {sortOrder,slugify} from '../models/catalog.js';
import schema from '../data/adminSchema.json';

export const labels={stage_name:'Nghệ danh',real_name:'Tên thật',birth_date:'Ngày sinh',birth_year:'Năm sinh',role:'Vai trò',fandom_name:'Fandom',image:'Ảnh (đường dẫn hoặc URL)',sort_order:'Thứ tự',slug:'Slug',number:'Số công diễn',name:'Tên',theme:'Chủ đề',status:'Trạng thái',status_note:'Ghi chú trạng thái',artist_id:'Anh Tài',leader_artist_id:'Trưởng nhóm',house_id:'Nhà / nhóm',performance_round_id:'Công diễn',performance_id:'Tiết mục',inside_joke_id:'Inside Joke',is_leader:'Trưởng nhóm',title:'Tiêu đề',type:'Loại',aired_at:'Ngày phát sóng',youtube_url:'YouTube',karaoke_url:'Karaoke',facebook_url:'Facebook',fire_score:'Điểm Hỏa Lực',rank:'Hạng',note:'Ghi chú',joke:'Câu nói',context:'Ngữ cảnh',location:'Địa điểm',source_label:'Tên nguồn',source_url:'URL nguồn',category:'Danh mục',platform:'Nền tảng',link_type:'Loại liên kết',label:'Nhãn',url:'URL',description:'Mô tả',year:'Năm',lyrics:'Lời bài hát',group_score:'Điểm nhóm'};
export const nameOf=r=>r?.stage_name||r?.title||r?.name||r?.joke||r?.label||r?.platform||'';
export function keyOf(t,r){return t==='artist_inside_joke'?`${r.artist_id}-${r.inside_joke_id}`:String(r.id)}

const TEXTAREAS=['context','description','joke','note','lyrics'];
const roundName=(d,id)=>d.performance_rounds.find(r=>r.id===id)?.name||'';

/** Options for a reference select, narrowed by the round / house already chosen in the form. */
function refOptions(d,f,values){
  const round=Number(values.performance_round_id)||null,house=Number(values.house_id)||null;
  let rows=sortOrder(d[f.ref]);
  if(f.key==='house_id'&&round)rows=rows.filter(x=>x.performance_round_id===round);
  if(f.key==='performance_id'&&house)rows=rows.filter(x=>x.house_id===house);
  return rows;
}

/**
 * Generic create/edit form driven by adminSchema.json.
 * `preset` pre-fills a new row (e.g. {house_id: 4}) — used by the grouped round board.
 * Authorisation is enforced by RLS in saveRow; this form only validates shape.
 */
export default function AdminForm({table,row,d,preset,onSaved,onCancel,compact}){
  const fields=schema[table];
  const [values,setValues]=useState(()=>Object.fromEntries(fields.map(f=>{
    const fallback=!row&&f.key==='sort_order'?Math.max(0,...d[table].map(r=>r.sort_order||0))+1:f.default;
    const v=row?row[f.key]:preset?.[f.key]??fallback;
    return [f.key,v??''];
  })));
  const [files,setFiles]=useState({}),[busy,setBusy]=useState(false),[error,setError]=useState('');
  const change=(k,v)=>setValues(x=>({...x,[k]:v}));
  async function submit(e){
    e.preventDefault();setBusy(true);setError('');
    try{
      const clean={};
      for(const f of fields){
        let v=values[f.key];
        if(f.upload&&files[f.key])v=await uploadImage(files[f.key]);
        if(f.key==='slug'&&!v)v=slugify(values.stage_name||values.name||values.title||'');
        if(f.required&&(v===''||v==null))throw Error('Thiếu '+(labels[f.key]||f.key));
        clean[f.key]=f.type==='checkbox'?Boolean(v):v===''?null:f.type==='number'?Number(v):v;
        if(f.type==='number'&&clean[f.key]!=null&&!Number.isInteger(clean[f.key]))throw Error('Giá trị số phải là số nguyên');
      }
      await saveRow(table,row,clean);await onSaved();
    }catch(e){setError(e.message)}finally{setBusy(false)}
  }
  const input=f=>{
    const v=values[f.key];
    if(f.ref)return <select required={f.required} value={v} onChange={e=>change(f.key,e.target.value)}><option value="">— Chọn —</option>{refOptions(d,f,values).map(x=><option key={x.id} value={x.id}>{nameOf(x)}{x.performance_round_id?' · '+roundName(d,x.performance_round_id):''}</option>)}</select>;
    if(f.options)return <select value={v} onChange={e=>change(f.key,e.target.value)}>{f.options.map(x=><option key={x}>{x}</option>)}</select>;
    if(f.type==='checkbox')return <input type="checkbox" checked={Boolean(v)} onChange={e=>change(f.key,e.target.checked)}/>;
    if(TEXTAREAS.includes(f.key))return <textarea required={f.required} value={v} onChange={e=>change(f.key,e.target.value)}/>;
    return <input type={f.type==='number'?'number':f.type==='date'?'date':'text'} required={f.required&&f.key!=='slug'} value={v} onChange={e=>change(f.key,e.target.value)} placeholder={f.key==='slug'?'Tự sinh nếu bỏ trống':undefined}/>;
  };
  return <form className={'admin-form admin-form-card'+(compact?' admin-form-card--inline':'')} onSubmit={submit}>
    {error&&<p role="alert" className="admin-alert admin-alert--error">{error}</p>}
    <div className="admin-fields admin-fields--2">{fields.map(f=><label key={f.key}>{labels[f.key]||f.key}{input(f)}{f.upload&&<input type="file" accept="image/jpeg,image/png,image/webp,image/gif" onChange={e=>setFiles(x=>({...x,[f.key]:e.target.files?.[0]}))}/>}</label>)}</div>
    <div className="admin-form-actions"><button disabled={busy} className="admin-btn admin-btn--primary">{busy?'ĐANG LƯU…':'LƯU'}</button><button type="button" disabled={busy} className="admin-btn" onClick={onCancel}>HỦY</button></div>
  </form>;
}
