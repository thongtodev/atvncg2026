import React,{useId,useState} from 'react';
import {Link} from 'react-router-dom';
import {Layout,Photo,Barcode} from '../components/Common.jsx';
import {artistPath,birth,sortOrder,roundPath,CLASS_PHOTO} from '../models/catalog.js';

/** One yearbook portrait: the print turns over to a small backstage card; the name opens the artist's page. */
function Portrait({a,index}){
 const [flip,setFlip]=useState(false),back=useId();
 const toggle=e=>{if(e.type==='keydown'){if(!['Enter',' '].includes(e.key))return;e.preventDefault()}setFlip(x=>!x)};
 const facts=[['Tên thật',a.real_name],['Ngày sinh',birth(a)],['Fandom',a.fandom_name]].filter(([,v])=>v);
 return <li className={'portrait'+(flip?' is-flipped':'')}>
  <div className="portrait__frame" tabIndex={0} role="button" aria-expanded={flip} aria-controls={back} aria-label={(flip?'Lật lại ảnh ':'Lật thẻ ')+a.stage_name} onClick={toggle} onKeyDown={toggle}>
   <div className="portrait__inner">
    <div className="portrait__face portrait__front" aria-hidden={flip}>
     <span className="portrait__ph" aria-hidden="true">{a.stage_name}</span>
     <Photo fit thumb src={a.image} alt={a.stage_name} loading={index<10?'eager':'lazy'}/>
    </div>
    <div className="portrait__face portrait__back" id={back} aria-hidden={!flip}>
     <div className="card-back">
      <p className="card-back__band"><span>Anh Tài</span><span>Niên khóa 26</span></p>
      <dl className="card-back__facts">{facts.map(([k,v])=><div key={k}><dt>{k}</dt><dd>{v}</dd></div>)}</dl>
      <Barcode value={a.slug} className="card-back__code"/>
     </div>
    </div>
   </div>
  </div>
  <div className="portrait__caption">
   <h3><Link to={artistPath(a)}>{a.stage_name}</Link></h3>
   {a.role&&<p className="portrait__role">{a.role}</p>}
  </div>
 </li>;
}

export default function Home({d}){
 const artists=sortOrder(d.artists),rounds=sortOrder(d.performance_rounds),latest=rounds.at(-1);
 return <Layout active="artists" bodyClass="home-page theme-yb" title="Niên khóa 26">
  <main className="home">
   <header className="cover">
    <p className="running-head"><span>Kỷ yếu</span><span>Niên khóa 26</span><span>Fan project · 2026</span></p>
    <div className="cover__body">
     <div className="cover__copy">
      <p className="cover__kicker">Lưu bút một mùa diễn</p>
      <h1 className="cover__title">Anh Trai Vượt Ngàn <em>Chông Gai</em></h1>
     </div>
     <figure className="class-photo">
      <span className="class-photo__print taped"><Photo src={CLASS_PHOTO} alt={'Ảnh tập thể '+d.artists.length+' Anh Tài'} loading="eager"/></span>
      <figcaption className="hand">Ảnh tập thể · {d.artists.length} Anh Tài</figcaption>
      {latest&&<Link className="stub" to={roundPath(latest)}>
       <span className="stub__main"><small>Vé vào cửa · Mới nhất</small><strong>{latest.name}</strong>{latest.theme&&<em>“{latest.theme}”</em>}</span>
       <span className="stub__tear" aria-hidden="true">→</span>
      </Link>}
     </figure>
    </div>
   </header>

   <section className="classlist" aria-label={d.artists.length+' Anh Tài'}>
    <ol className="portraits">{artists.map((a,i)=><Portrait key={a.id} a={a} index={i}/>)}</ol>
   </section>
  </main>
 </Layout>;
}
