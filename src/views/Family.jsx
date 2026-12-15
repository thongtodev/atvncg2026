import React from 'react';
import {Link} from 'react-router-dom';
import {Layout,Photo,NotFound} from '../components/Common.jsx';
import Book from '../components/Book.jsx';
import {useWide} from '../controllers/useBook.js';
import {artistPath,roundPath,performancePath,formatNumber} from '../models/catalog.js';
import {family,familyBook,showTitles,trophyImage,FAMILY_MEDIA,BOOK_PAGE} from '../models/family.js';

const names=list=>list.map((a,i)=><React.Fragment key={a.id}>{i>0&&<span aria-hidden="true"> · </span>}<Link to={artistPath(a)}>{a.stage_name}</Link></React.Fragment>);
const who=list=>list.map(a=>a.stage_name).join(', ');
/** A print held on the page by four photo corners. */
const Mount=({className='',children})=><span className={'mount '+className}>{children}<i className="mount__c" aria-hidden="true"/></span>;
const Heading=({page,children})=><h2 className="leaf-title" tabIndex={-1} data-page-title>{children||page.title}{page.continued&&<small> (tiếp)</small>}</h2>;

/** Front cover: cloth binding with the show's key art tipped in as a plate and a way in. */
function FrontCover({go}){
 return <div className="board board--cover">
  <Link className="board__home" to="/"><span aria-hidden="true">←</span> Niên khóa 26</Link>
  <figure className="board__plate"><Photo src={FAMILY_MEDIA.cover} alt="Key art Anh Trai Vượt Ngàn Chông Gai 2026" loading="eager"/></figure>
  <h1 className="sr-only" tabIndex={-1} data-page-title>Sổ vàng Gia tộc Anh Tài Toàn Năng</h1>
  <button type="button" className="board__open" onClick={()=>go(1)}>Mở sổ <span aria-hidden="true">→</span></button>
 </div>;
}
function BackCover(){
 return <div className="board board--back">
  <Link className="board__logo" to="/" data-page-title aria-label="ATVNCG 2026 – Trang chủ">ATVNCG<em>/26</em></Link>
  <p className="board__foot">Niên khóa 26</p>
 </div>;
}

function TitlePage({f}){
 return <div className="sheet-cover">
  <h2 className="sheet-cover__title" tabIndex={-1} data-page-title>Gia tộc Anh Tài <em>Toàn Năng</em></h2>
  <Mount className="sheet-cover__photo"><Photo src={FAMILY_MEDIA.group} alt={'Gia tộc Anh Tài Toàn Năng trên sân khấu '+f.final.name} loading="eager"/></Mount>
  <p className="sheet-cover__count"><b>{f.members.length}</b> / {f.total} Anh Tài</p>
  <p className="sheet-cover__lede">Giải thưởng chính của {f.final.name}{f.final.theme?<> · <i>{f.final.theme}</i></>:null}. {f.members.length} Anh Tài cùng đứng trong đội hình cuối cùng của Niên khóa 26.</p>
  <Link className="text-link" to={roundPath(f.final)}>Xem các tiết mục {f.final.name} →</Link>
 </div>;
}

function Contents({contents,go}){
 return <>
  <Heading page={{title:'Mục lục'}}/>
  <ol className="sheet-toc">{contents.map(c=><li key={c.id}><button type="button" onClick={()=>go(c.page)}>
   <span className="sheet-toc__title">{c.title}</span><span className="sheet-toc__dots" aria-hidden="true"/>{c.note&&<span className="sheet-toc__note">{c.note}</span>}
  </button></li>)}</ol>
 </>;
}

function Headline({page}){
 const it=page.item;
 return <div className="sheet-headline">
  <Heading page={page}>{it.title}</Heading>
  {page.note&&<p className="leaf-sub">{page.note}</p>}
  {it.image&&<Mount className="sheet-headline__photo"><Photo fit src={it.image} alt={it.title+': '+who(it.artists)}/></Mount>}
  <p className="sheet-names sheet-names--big">{names(it.artists)}</p>
 </div>;
}

function Duel({f,page}){
 const [lead,rival]=f.alliances;
 return <>
  <Heading page={page}/>
  <p className="leaf-sub">{f.final.name}</p>
  <table className="duel__table">
   <caption className="sr-only">Điểm nhóm từng vòng {f.final.name}</caption>
   <thead><tr><th scope="col">Vòng</th>{[lead,rival].map(x=><th scope="col" key={x.house.id}>{x.house.name}</th>)}</tr></thead>
   <tbody>{f.stages.map(s=><tr key={s.type}>
    <th scope="row">{s.type}</th>
    {[lead,rival].map(x=>{const row=s.rows.find(r=>r.house?.id===x.house.id);return <td key={x.house.id} className={row&&s.winner?.id===x.house.id?'is-win':''}>
     {row?<><Link to={performancePath(f.final,row.performance)}>{row.performance.title}</Link><b>{formatNumber(row.performance.group_score)}</b>{s.winner?.id===x.house.id&&<span className="sr-only"> (thắng vòng)</span>}</>:'—'}
    </td>})}
   </tr>)}</tbody>
   <tfoot><tr><th scope="row">Tổng</th>{[lead,rival].map(x=><td key={x.house.id} className={x===lead?'is-win':''}><b>{formatNumber(x.total)}</b></td>)}</tr></tfoot>
  </table>
 </>;
}

function Members({d,page}){
 return <>
  <Heading page={page}/>
  <ul className="sheet-ledger">{page.items.map(a=>{const titles=showTitles(d,a);return <li key={a.id}><Link to={artistPath(a)}>
   <Mount className="sheet-ledger__photo"><Photo fit thumb src={a.image} alt=""/></Mount>
   <span className="sheet-ledger__copy"><strong>{a.stage_name}</strong>
    {titles.length>0&&<span className="sheet-ledger__titles">{titles.join(' · ')}</span>}</span>
  </Link></li>})}</ul>
 </>;
}

function Trophies({page}){
 return <>
  <Heading page={page}/>
  <ul className="sheet-trophies" style={{"--rows":Math.ceil(page.items.length/2)}}>{page.items.map(a=><li key={a.id}><Link to={artistPath(a)}>
   <Mount><Photo fit thumb src={trophyImage(a)||a.image} fallback={a.image} alt=""/></Mount>
   <span>{a.stage_name}</span>
  </Link></li>)}</ul>
 </>;
}

function Awards({page}){
 return <>
  <Heading page={page}/>
  <ul className="sheet-awards">{page.items.map(it=>{
   const pics=it.images.length?it.images:it.artists.map(x=>x.image);
   return <li key={it.key}>
    <Mount className={pics.length>1?'is-stack':''}>{pics.map((src,i)=><Photo key={i} fit src={src} alt={i===0?it.title+' · '+who(it.artists):''}/>)}</Mount>
    <h3>{it.title}</h3>
    <p className="sheet-names">{names(it.artists)}</p>
   </li>;
  })}</ul>
 </>;
}

function Favourites({page}){
 return <>
  <Heading page={page}>{page.round.name}</Heading>
  <ul className="sheet-posters">{page.items.map(x=><li key={x.title}>
   <Link to={performancePath(x.round,x.performance)} tabIndex={-1} aria-hidden="true"><Mount><Photo fit src={x.image} alt=""/></Mount></Link>
   <h3>{x.title} · <Link to={performancePath(x.round,x.performance)}>{x.performance.title}</Link></h3>
   {x.house&&<p>{x.house.name}</p>}
  </li>)}</ul>
 </>;
}

function End({f,go,contents}){
 return <div className="sheet-end">
  <p className="sheet-end__mark" tabIndex={-1} data-page-title>Hết</p>
  <p>Gia tộc Anh Tài Toàn Năng · {f.final.name}</p>
  <p>Anh Trai Vượt Ngàn Chông Gai 2026</p>
  <p className="sheet-end__links"><button type="button" className="text-link" onClick={()=>go(contents)}>← Về mục lục</button><Link className="text-link" to="/">Về trang chủ</Link><Link className="text-link" to="/hoa-luc">Bảng điểm Hỏa Lực</Link></p>
 </div>;
}

export default function Family({d}){
 const wide=useWide();
 const f=family(d);
 if(!f.members.length||!f.final)return <NotFound/>;
 const {pages,contents}=familyBook(f,{compact:!wide}),toc=pages.findIndex(p=>p.kind==='contents');
 const render=(p,{go})=>{switch(p.kind){
  case 'cover':return <FrontCover go={go}/>;
  case 'title':return <TitlePage f={f}/>;
  case 'back':return <BackCover/>;
  case 'contents':return <Contents contents={contents} go={go}/>;
  case 'headline':return <Headline page={p}/>;
  case 'duel':return <Duel f={f} page={p}/>;
  case 'members':return <Members d={d} page={p}/>;
  case 'trophies':return <Trophies page={p}/>;
  case 'awards':return <Awards page={p}/>;
  case 'favourites':return <Favourites page={p}/>;
  case 'end':return <End f={f} go={go} contents={toc}/>;
  default:return null;
 }};
 return <Layout active="family" bodyClass="family-page family-book theme-yb" title="Gia tộc Anh Tài Toàn Năng" bare>
  <main className="family">
   <Book label="Sổ vàng Gia tộc Anh Tài Toàn Năng" title="Sổ vàng · Gia tộc Anh Tài Toàn Năng" pages={pages} render={render} contentsPage={toc} size={BOOK_PAGE[wide?'wide':'compact']}/>
  </main>
 </Layout>;
}
