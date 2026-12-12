import React,{useState,useEffect} from 'react';
import {Link,useSearchParams} from 'react-router-dom';
import {Layout,External} from '../components/Common.jsx';
import {filterJokes,artistPath,sortOrder,members,quoteText,shorten} from '../models/catalog.js';

export const categoryLabel=c=>c==='program'?'TRONG CHƯƠNG TRÌNH':'CỘNG ĐỒNG';
const PAGE=30;

export default function Jokes({d}){
 const [params,setParams]=useSearchParams();
 const cat=params.get('loai')||'all',slug=params.get('anh-tai')||'',keyword=params.get('q')||'';
 const [q,setQ]=useState(keyword),[shown,setShown]=useState(PAGE);
 const query=(over={})=>{const next={loai:cat,q:keyword,'anh-tai':slug,...over};return Object.fromEntries(Object.entries(next).filter(([k,v])=>v&&!(k==='loai'&&v==='all')))};
 // Typing filters after a short pause; the URL keeps the filter so links and Back work.
 useEffect(()=>{setQ(keyword)},[keyword]);
 useEffect(()=>{if(q===keyword)return;const t=setTimeout(()=>setParams(query({q:q.trim()}),{replace:true}),300);return()=>clearTimeout(t)},[q]);
 useEffect(()=>setShown(PAGE),[cat,slug,keyword]);
 const filtered=filterJokes(d,{category:cat,artistSlug:slug,keyword});
 const artists=sortOrder(d.artists.filter(a=>d.artist_inside_joke.some(x=>x.artist_id===a.id)));
 const stats=[['Tổng',d.inside_jokes.length],...['program','community'].map(c=>[categoryLabel(c),d.inside_jokes.filter(j=>j.category===c).length])];
 const filteredOn=cat!=='all'||slug||keyword;
 const visible=filtered.slice(0,shown);
 return <Layout active="inside-jokes" bodyClass="jokes-page theme-yb" title="Inside Joke">
  <main className="jokes">
   <header className="jokes-hero guestbook-head">
    <p className="running-head"><span>Lưu bút của Gai Con</span><span>Niên khóa 26</span></p>
    <h1>Inside <em>Joke</em></h1>
    <p className="jokes-hero__lede">Những câu nói, biệt danh và tình huống chỉ cần nhắc một chữ là người đang đu chương trình hiểu ngay.</p>
    <dl className="jokes-hero__stats">{stats.map(([k,v])=><div key={k}><dt>{k}</dt><dd>{v}</dd></div>)}</dl>
   </header>
   <form className="jokes-filter" role="search" onSubmit={e=>{e.preventDefault();setParams(query({q:q.trim()}))}}>
    <div className="tabs tabs--compact" role="group" aria-label="Loại Inside Joke">
     {['all','program','community'].map(c=><Link key={c} className={c===cat?'is-active':''} aria-current={c===cat?'true':undefined} to={'?'+new URLSearchParams(query({loai:c,q:q.trim()}))}>{c==='all'?'Tất cả':categoryLabel(c).toLowerCase()}</Link>)}
    </div>
    <div className="jokes-filter__controls">
     <input type="search" aria-label="Tìm Inside Joke" placeholder="Tìm câu nói, ngữ cảnh…" value={q} onChange={e=>setQ(e.target.value)}/>
     <select aria-label="Anh Tài" value={slug} onChange={e=>setParams(query({'anh-tai':e.target.value,q:q.trim()}))}><option value="">Tất cả Anh Tài</option>{artists.map(a=><option key={a.id} value={a.slug}>{a.stage_name}</option>)}</select>
    </div>
   </form>
   <p className="jokes__count" role="status">{filtered.length>shown?`${shown} / ${filtered.length} câu`:`${filtered.length} câu`}{filteredOn&&<> · <Link className="text-link" to="/inside-joke">Xóa bộ lọc</Link></>}</p>
   <ul className="jokes-wall">
    {visible.map(j=><li key={j.id} className={'joke joke--'+j.category}>
     <p className="joke__top"><span>{categoryLabel(j.category).toLowerCase()}</span></p>
     <blockquote>{quoteText(j.joke)}</blockquote>
     {j.context&&<p className="joke__context">{j.context}</p>}
     {j.location&&<p className="joke__where">◎ {j.location}</p>}
     <p className="joke__who">{members(d,'artist_inside_joke','inside_joke_id',j.id).map(a=><Link key={a.id} to={artistPath(a)}>{a.stage_name}</Link>)}</p>
     <External className="text-link" href={j.source_url}><span title={j.source_label||undefined}>{shorten(j.source_label)||'Xem nguồn'}</span> ↗</External>
    </li>)}
   </ul>
   {filtered.length>shown&&<button type="button" className="action jokes__more" onClick={()=>setShown(n=>n+PAGE)}>Xem thêm {Math.min(PAGE,filtered.length-shown)} câu</button>}
   {!filtered.length&&<p className="empty">Không tìm thấy Inside Joke phù hợp. <Link className="text-link" to="/inside-joke">Xóa bộ lọc</Link></p>}
  </main>
 </Layout>;
}
