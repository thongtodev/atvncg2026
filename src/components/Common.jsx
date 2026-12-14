import React,{useEffect,useLayoutEffect,useRef,useState} from 'react';
import {Link} from 'react-router-dom';
import {asset,thumbAsset,safeUrl,artistPath,videoUrl,formatDate,formatNumber} from '../models/catalog.js';

/** Body class between public pages and while loading (matches index.html). */
export const PUBLIC_BODY='theme-yb antialiased';

const nav=[
 ['artists','/','Anh Tài'],
 ['performances','/cong-dien','Công diễn'],
 ['fire-power','/hoa-luc','Hỏa Lực'],
 ['inside-jokes','/inside-joke','Inside Joke'],
 ['family','/gia-toc','Gia tộc'],
 ['concert','/concert','Concert']
];

function Brand(){
 return <Link className="mast__brand" to="/" aria-label="ATVNCG 2026 – Trang chủ">
  <span className="mast__logo">ATVNCG<em>/26</em></span>
  <span className="mast__tag">Niên khóa 26</span>
 </Link>;
}

/** Site frame (masthead, footer, scroll progress). `bare` drops the frame for full-screen pages such as the Gia tộc book. */
export function Layout({active,bodyClass,title,back,backLabel='Niên khóa 26',bare=false,children}){
 // Layout effect: the page class must be on <body> before the first paint, or the base (dark) theme flashes.
 useLayoutEffect(()=>{
  document.body.className=bodyClass+' antialiased';
  document.title=title+' – ATVNCG 2026';
  if(bare)return ()=>{document.body.className=PUBLIC_BODY};
  const progress=document.createElement('div');
  progress.className='scroll-progress';
  progress.setAttribute('aria-hidden','true');
  document.body.append(progress);
  const scroll=()=>{const max=document.documentElement.scrollHeight-innerHeight;progress.style.transform='scaleX('+(max>0?Math.min(1,scrollY/max):0)+')'};
  window.addEventListener('scroll',scroll,{passive:true});
  window.addEventListener('resize',scroll);
  scroll();
  return()=>{document.body.className=PUBLIC_BODY;progress.remove();window.removeEventListener('scroll',scroll);window.removeEventListener('resize',scroll)};
 },[bodyClass,title,bare]);
 const navRef=useRef(null);
 useEffect(()=>{
  const n=navRef.current,a=n?.querySelector('.is-active');
  if(n&&a&&n.scrollWidth>n.clientWidth)n.scrollLeft=a.offsetLeft-n.offsetLeft-(n.clientWidth-a.offsetWidth)/2;
 },[active]);
 if(bare)return <div id="noi-dung" tabIndex={-1} className="page page--bare">{children}</div>;
 return <>
  <a className="skip-link" href="#noi-dung">Bỏ qua điều hướng</a>
  <header className="mast">
   <Brand/>
   <nav ref={navRef} className="mast__nav" aria-label="Điều hướng chính">
    {nav.map(([k,p,l])=><Link key={k} className={active===k?'is-active':''} aria-current={active===k?'page':undefined} to={p}>{l}</Link>)}
   </nav>
  </header>
  {back&&<div className="crumb"><Link to={back}><span aria-hidden="true">←</span> {backLabel}</Link></div>}
  <div id="noi-dung" tabIndex={-1} className="page">{children}</div>
  <footer className="colophon">
   <div className="colophon__mark" aria-hidden="true">ATVNCG<em>/26</em></div>
   <nav className="colophon__nav" aria-label="Liên kết cuối trang">{nav.map(([k,p,l])=><Link key={k} to={p}>{l}</Link>)}</nav>
   <p>Fan project Anh Trai Vượt Ngàn Chông Gai 2026 · Niên khóa 26. Không phải trang chính thức của chương trình.</p>
  </footer>
 </>;
}

/** Section heading used across pages: small running head + condensed title + optional aside. */
export function SectionHead({kicker,title,children,as:Tag='h2',id}){
 return <header className="sec-head">
  <div>{kicker&&<p className="sec-head__kicker">{kicker}</p>}<Tag id={id}>{title}</Tag></div>
  {children&&<div className="sec-head__aside">{children}</div>}
 </header>;
}

export const Thorn=()=><div className="thorn" role="presentation"/>;

/**
 * fit: show the whole picture (no crop) over a blurred copy of itself, for frames whose ratio differs from the image.
 * thumb: load the generated small copy first (scripts/make-thumbs.mjs), falling back to the original, then to `fallback`.
 */
export function Photo({src,fallback,alt='',className,loading='lazy',fit=false,thumb=false}){
 const original=asset(src),backup=asset(fallback);
 const candidates=[...new Set([thumb&&thumbAsset(original),original,thumb&&thumbAsset(backup),backup].filter(Boolean))];
 const [step,setStep]=useState(0);
 useEffect(()=>setStep(0),[src,fallback]);
 const path=candidates[step];
 if(!path)return <div className={'photo-empty '+(className||'')} role="img" aria-label={alt||'Chưa có ảnh'}><span>Chưa có ảnh</span></div>;
 const next=()=>setStep(s=>s+1);
 if(!fit)return <img src={path} alt={alt} className={className} loading={loading} decoding="async" onError={next}/>;
 return <span className={'photo-fit '+(className||'')}>
  <img className="photo-fit__bg" src={path} alt="" aria-hidden="true" loading={loading} decoding="async"/>
  <img className="photo-fit__img" src={path} alt={alt} loading={loading} decoding="async" onError={next}/>
 </span>;
}

/** Index-tab strip that keeps the active tab in view when it would sit past the right edge (phones). */
export function TabStrip({label,className='',children}){
 const ref=useRef(null);
 useEffect(()=>{const el=ref.current,on=el?.querySelector('.is-active');if(!el||!on)return;
  const left=on.offsetLeft-el.offsetLeft;if(left+on.offsetWidth>el.clientWidth||left<el.scrollLeft)el.scrollLeft=Math.max(0,left-(el.clientWidth-on.offsetWidth)/2);
  const edge=()=>el.classList.toggle('is-scrollable',el.scrollWidth-el.clientWidth-el.scrollLeft>4);edge();
  el.addEventListener('scroll',edge,{passive:true});window.addEventListener('resize',edge);
  return()=>{el.removeEventListener('scroll',edge);window.removeEventListener('resize',edge)};
 });
 return <nav ref={ref} className={'tabs '+className} aria-label={label}>{children}</nav>;
}

/** Decorative barcode drawn from a string, so each pass or ticket gets its own stable pattern. */
export function Barcode({value='',className=''}){
 const widths=[...String(value).padEnd(14,'·')].flatMap(c=>{const n=c.charCodeAt(0);return [1+n%3,1+(n>>2)%2,1+(n>>3)%3,1+(n>>1)%2]});
 let x=0;const bars=[];
 widths.forEach((w,i)=>{if(i%2===0)bars.push(<rect key={i} x={x} y="0" width={w} height="40"/>);x+=w});
 return <svg className={'barcode '+className} viewBox={`0 0 ${x} 40`} preserveAspectRatio="none" aria-hidden="true" focusable="false">{bars}</svg>;
}

/** Admission ticket (the "kẹp vé" motif): main part + perforated stub showing the group score, or a play mark. */
export function Ticket({to,kicker,title,score,image,className=''}){
 return <Link className={'ticket'+(image?' ticket--photo':'')+(className?' '+className:'')} to={to}>
  {image&&<span className="ticket__img"><Photo fit thumb src={image} alt=""/></span>}
  <span className="ticket__main">{kicker&&<small>{kicker}</small>}<strong>{title}</strong></span>
  {score!=null
   ?<span className="ticket__stub"><small>Điểm nhóm</small><b>{formatNumber(score)}</b></span>
   :<span className="ticket__stub ticket__stub--play" aria-hidden="true">▶</span>}
 </Link>;
}

export function External({href,children,className}){
 const url=safeUrl(href);
 return url?<a className={className} href={url} target="_blank" rel="noopener noreferrer">{children}</a>:null;
}

export function MemberGrid({members,round}){
 return <ul className="member-grid">
  {members.map(m=><li key={m.id}><Link className="member" to={artistPath(m)}>
   <span className="member__photo"><Photo fit thumb src={round.number===0?m.image:m.pivot.image||m.image} fallback={m.image} alt=""/></span>
   <strong>{m.stage_name}</strong>
  </Link></li>)}
 </ul>;
}

export function VideoActions({p}){
 const upcoming=p.aired_at&&new Date(p.aired_at+'T00:00:00+07:00')>new Date();
 return <div className="actions">
  {upcoming&&<span className="actions__note">Sắp phát sóng {formatDate(p.aired_at)}</span>}
  <External className="action action--primary" href={videoUrl(p)}>{upcoming?'Tìm YouTube':'YouTube'} <span aria-hidden="true">↗</span></External>
  <External className="action" href={p.karaoke_url}>Karaoke <span aria-hidden="true">↗</span></External>
  <External className="action" href={p.facebook_url}>Facebook <span aria-hidden="true">↗</span></External>
 </div>;
}

export function NotFound(){
 return <Layout active="" title="Không tìm thấy" bodyClass="page-missing theme-yb">
  <main className="missing">
   <p className="eyebrow">Lạc đường giữa chông gai</p>
   <h1>Không tìm thấy nội dung</h1>
   <Link className="action action--primary" to="/">← Về trang chủ</Link>
  </main>
 </Layout>;
}
