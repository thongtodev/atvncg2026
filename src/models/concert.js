import {performancePath,roundLabel,sortOrder} from './catalog.js';

/** Title key that ignores case, punctuation and the "Hoả/Hỏa" accent placement. */
export const songKey=t=>String(t||'').normalize('NFC').toLowerCase().replace(/oả/g,'ỏa').replace(/[^\p{L}\p{N}]+/gu,' ').trim();

/**
 * Setlists joined with the catalogue: each song links to the performance it came from
 * (earliest round when a title was performed more than once). A song is "rotating" when
 * another show at the same venue did not play it.
 */
export function concertShows(d,shows){
 const order=new Map(sortOrder(d.performance_rounds).map((r,i)=>[r.id,i]));
 const rounds=new Map(d.performance_rounds.map(r=>[r.id,r]));
 const source=new Map();
 [...d.performances].sort((a,b)=>(order.get(a.performance_round_id)??99)-(order.get(b.performance_round_id)??99)||a.id-b.id)
  .forEach(p=>{const k=songKey(p.title);if(!source.has(k))source.set(k,p)});
 return [...shows].sort((a,b)=>a.day-b.day).map(show=>{
  const peers=shows.filter(s=>s.venue===show.venue&&s.slug!==show.slug).map(s=>new Set(s.songs.map(songKey)));
  const songs=show.songs.map((title,i)=>{
   const k=songKey(title),p=source.get(k),r=p&&rounds.get(p.performance_round_id);
   return {position:i+1,title,performance:p||null,round:r?roundLabel(r):'',path:p&&r?performancePath(r,p):'',rotating:peers.some(set=>!set.has(k))};
  });
  return {...show,songs,rotating:songs.filter(s=>s.rotating).length};
 });
}
