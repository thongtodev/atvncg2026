import React,{useEffect,useLayoutEffect,useRef,useState} from 'react';
import {Link} from 'react-router-dom';
import {useBook,sidesOf} from '../controllers/useBook.js';

const Brand=()=><Link className="book__brand" to="/" aria-label="ATVNCG 2026 – Trang chủ">ATVNCG<em>/26</em></Link>;

/** The whole screen is a bound book. Wide screens: the front cover fills the screen, opens into two-page spreads,
 *  and closes on the back cover; phones turn one page at a time. Every page keeps a fixed design size
 *  (size.width × size.height) scaled to fit its half of the screen, so content never reflows or scrolls.
 *  `pages` carry {id,title,kind}; `render(page,{go})` draws a page; covers have kind 'cover' / 'back'. */
export default function Book({label,title,pages,render,contentsPage=0,size}){
 const b=useBook(pages.map(p=>p.id));
 const root=useRef(),stage=useRef(),focusNext=useRef(false);
 const go=i=>{if(b.go(i))focusNext.current=true};
 const ctx={go,pages};
 const last=pages.length-1,{here,turn,wide}=b;

 // scale of the fixed-size sheet inside one page
 const [scale,setScale]=useState(1);
 useLayoutEffect(()=>{
  const el=stage.current;if(!el)return;
  const fit=()=>setScale(Math.max(.2,Math.min(el.clientWidth/(wide?2:1)*.94/size.width,el.clientHeight*.95/size.height)));
  fit();const ro=new ResizeObserver(fit);ro.observe(el);return ()=>ro.disconnect();
 },[wide,size.width,size.height]);

 useEffect(()=>{
  if(focusNext.current&&!turn){focusNext.current=false;root.current?.querySelector('.book__stage>.book__page [data-page-title]')?.focus({preventScroll:true})}
 },[here,turn]);

 const run=(p,side)=>side==='is-right'?<span>{p.title}</span>:<><Brand/><span>{side==='is-left'&&title?title:p.title}</span></>;
 const page=(i,side,hidden)=>{
  const p=pages[i];
  if(!p)return <div className={'book__void '+side} aria-hidden="true" key={'void'+side}/>;
  const board=p.kind==='cover'||p.kind==='back';
  return <article className={'book__page book__page--'+p.kind+' '+side} aria-label={hidden?undefined:p.title} aria-hidden={hidden||undefined} inert={hidden?'':undefined} key={p.id+side}>
   {board?render(p,ctx):<div className="book__sheet">
    <header className="book__running">{run(p,side)}</header>
    <div className="book__body">{render(p,ctx)}</div>
   </div>}
  </article>;
 };

 // a spread is "closed" when it shows a single board (front cover, or back cover alone)
 const closed=s=>wide&&(s===0||sidesOf(s).right>last);
 let base,leaf=null;
 if(wide){
  if(!turn){const S=sidesOf(here);base=closed(here)?[page(here,'is-full')]:[page(S.left,'is-left'),page(S.right,'is-right')]}
  else{
   const ca=closed(turn.from),cb=closed(turn.to);
   if(ca&&cb)base=[page(turn.to,'is-full')];
   else if(ca||cb){
    // a board swings over the whole screen; the open spread lies beneath it
    const open=ca?turn.to:turn.from,board=ca?turn.from:turn.to,S=sidesOf(open);
    base=[page(S.left,'is-left'),page(S.right,'is-right')];
    const leaving=board===turn.from,front=board===0;
    leaf=<div className={'book__leaf book__leaf--'+(leaving?'away':'in')+(front?'':'-right')} onAnimationEnd={b.done}><div className="book__face">{page(board,'is-full',true)}</div></div>;
   }else{
    const A=sidesOf(turn.from),B=sidesOf(turn.to);
    if(turn.dir>0){
     base=[page(A.left,'is-left'),page(B.right,'is-right')];
     leaf=<div className="book__leaf book__leaf--fwd" onAnimationEnd={b.done}><div className="book__face">{page(A.right,'is-right',true)}</div><div className="book__face book__face--back">{page(B.left,'is-left',true)}</div></div>;
    }else{
     base=[page(B.left,'is-left'),page(A.right,'is-right')];
     leaf=<div className="book__leaf book__leaf--back" onAnimationEnd={b.done}><div className="book__face">{page(A.left,'is-left',true)}</div><div className="book__face book__face--back">{page(B.right,'is-right',true)}</div></div>;
    }
   }
  }
 }else if(!turn)base=[page(here,'is-single')];
 else if(turn.dir>0){
  base=[page(turn.to,'is-single')];
  leaf=<div className="book__leaf book__leaf--away" onAnimationEnd={b.done}><div className="book__face">{page(turn.from,'is-single',true)}</div></div>;
 }else{
  base=[page(turn.from,'is-single')];
  leaf=<div className="book__leaf book__leaf--in" onAnimationEnd={b.done}><div className="book__face">{page(turn.to,'is-single',true)}</div></div>;
 }
 const rest=turn?turn.to:here;
 const state=closed(rest)?' is-closed':'';

 return <section className={'book'+(wide?' is-wide':' is-narrow')+state} ref={root} aria-label={label} aria-roledescription="sổ"
  style={{'--pw':size.width+'px','--ph':size.height+'px','--s':scale}}>
  <div className={'book__stage'+(turn?' is-turning':'')} ref={stage} {...b.swipe}>
   {base}
   {leaf}
   <button type="button" className="book__edge book__edge--prev" onClick={b.prev} disabled={b.atStart} tabIndex={-1} aria-hidden="true"/>
   <button type="button" className="book__edge book__edge--next" onClick={b.next} disabled={b.atEnd} tabIndex={-1} aria-hidden="true"/>
   <button type="button" className="book__corner book__corner--prev" onClick={b.prev} disabled={b.atStart} aria-label="Lật trang trước" title="Trang trước"/>
   <button type="button" className="book__corner book__corner--next" onClick={b.next} disabled={b.atEnd} aria-label="Lật trang sau" title="Trang sau"/>
   <button type="button" className="book__ribbon" onClick={()=>go(contentsPage)} disabled={b.shown.includes(contentsPage)}>Mục lục</button>
   {wide&&<span className="book__thread" aria-hidden="true"><i style={{transform:`scaleY(${b.progress})`}}/></span>}
  </div>
  <p className="sr-only" aria-live="polite">{[...new Set(b.shown.map(i=>pages[i].title))].join(' · ')}</p>
 </section>;
}
