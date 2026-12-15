import React from 'react';
import {Link,useParams} from 'react-router-dom';
import {Layout,TabStrip,NotFound} from '../components/Common.jsx';
import {formatDate} from '../models/catalog.js';
import {concertShows} from '../models/concert.js';
import {loadSetlists} from '../repositories/concertRepository.js';

const pad=n=>String(n).padStart(2,'0');

export default function Concert({d}){
 const {showSlug}=useParams();
 const shows=concertShows(d,loadSetlists());
 const show=showSlug?shows.find(s=>s.slug===showSlug):shows.at(-1);
 if(!show)return <NotFound/>;
 return <Layout active="concert" bodyClass="concert-page theme-yb" title={'Setlist concert Day '+show.day}>
  <main className="board concert">
   <header className="board-hero gradebook-head">
    <div className="gradebook-head__body">
     <h1>Setlist <em>Concert</em></h1>
     <p className="gradebook-head__lede">Thứ tự bài hát từng đêm concert Anh Trai Vượt Ngàn Chông Gai 2026. Chọn tên bài để xem tiết mục gốc.</p>
    </div>
   </header>
   <TabStrip label="Chọn đêm concert" className="tabs--folder">
    {shows.map(s=><Link key={s.slug} to={'/concert/'+s.slug} className={s.slug===show.slug?'is-active':''} aria-current={s.slug===show.slug?'page':undefined}>
     Day {s.day}<em>{formatDate(s.date).slice(0,5)}</em>
    </Link>)}
   </TabStrip>
   <article className="setlist" aria-labelledby="setlist-title">
    <header className="setlist__head">
     <h2 id="setlist-title">Day {show.day}</h2>
     <p className="setlist__when"><time dateTime={show.date}>{formatDate(show.date)}</time><span>{show.venue}</span></p>
     <p className="setlist__count"><b>{show.songs.length}</b> bài</p>
     {show.rotating>0&&<p className="setlist__key"><i aria-hidden="true"/>Bài đổi giữa các đêm tại {show.venue}</p>}
    </header>
    <ol className="setlist__songs" style={{'--rows':Math.ceil(show.songs.length/2)}}>
     {show.songs.map(s=><li key={s.position} className={'setlist__song'+(s.rotating?' is-rotating':'')}>
      <span className="setlist__no" aria-hidden="true">{pad(s.position)}</span>
      {s.path?<Link className="setlist__title" to={s.path}>{s.title}</Link>:<span className="setlist__title">{s.title}</span>}
      {s.round&&<small className="setlist__from">{s.round}</small>}
      {s.rotating&&<span className="sr-only"> (đổi giữa các đêm)</span>}
     </li>)}
    </ol>
   </article>
  </main>
 </Layout>;
}
