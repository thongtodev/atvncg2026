import {useCallback,useEffect,useRef,useState} from 'react';

const WIDE='(min-width:761px)',CALM='(prefers-reduced-motion:reduce)';
const media=q=>typeof window!=='undefined'&&window.matchMedia?window.matchMedia(q):null;
export function useMedia(q){
 const [on,setOn]=useState(()=>!!media(q)?.matches);
 useEffect(()=>{const m=media(q);if(!m)return;const fn=()=>setOn(m.matches);fn();m.addEventListener('change',fn);return ()=>m.removeEventListener('change',fn)},[q]);
 return on;
}
/** True on screens wide enough for two-page spreads. */
export const useWide=()=>useMedia(WIDE);
const fromHash=ids=>{const h=decodeURIComponent((typeof location!=='undefined'?location.hash:'').slice(1));const i=ids.indexOf(h);return i<0?0:i};

/** Which pages lie open. Wide screens show a real book: the front cover alone, then spreads (1·2, 3·4 …),
 *  and the back cover alone when the page count ends on it. Phones show one page at a time.
 *  `left`/`right` return -1 or `count` for "no page on that side" (the book is closed). */
export const spreadOf=(i,wide)=>!wide||i<=0?Math.max(0,i):(i%2?i:i-1);
export const sidesOf=s=>s===0?{left:-1,right:0}:{left:s,right:s+1};

/** Page-turning state for a book of `ids.length` pages. The URL hash names the first page in view. */
export function useBook(ids){
 const wide=useMedia(WIDE),calm=useMedia(CALM);
 const last=ids.length-1;
 const [at,setAt]=useState(()=>fromHash(ids));
 const [turn,setTurn]=useState(null);
 const here=spreadOf(Math.min(at,last),wide),end=spreadOf(last,wide);
 const step=wide?2:1;
 const timer=useRef();

 const go=useCallback(i=>{
  const to=spreadOf(Math.max(0,Math.min(last,i)),wide);
  if(to===here||turn)return false;
  if(calm){setAt(to);return true}
  setTurn({from:here,to,dir:to>here?1:-1});
  clearTimeout(timer.current);timer.current=setTimeout(()=>{setAt(to);setTurn(null)},1000);
  return true;
 },[here,turn,calm,last,wide]);
 const done=useCallback(e=>{if(!turn||(e&&e.target!==e.currentTarget))return;clearTimeout(timer.current);setAt(turn.to);setTurn(null)},[turn]);
 useEffect(()=>()=>clearTimeout(timer.current),[]);

 useEffect(()=>{if(ids[here]&&location.hash.slice(1)!==ids[here])history.replaceState(history.state,'','#'+ids[here])},[here,ids]);
 useEffect(()=>{const fn=()=>go(fromHash(ids));window.addEventListener('hashchange',fn);return ()=>window.removeEventListener('hashchange',fn)},[go,ids]);

 // arrow keys / Page Up-Down turn pages unless the reader is typing
 useEffect(()=>{
  const fn=e=>{
   if(e.altKey||e.ctrlKey||e.metaKey||/^(INPUT|TEXTAREA|SELECT)$/.test(e.target.tagName)||e.target.isContentEditable)return;
   if(e.key==='ArrowRight'||e.key==='PageDown'){if(go(here+step))e.preventDefault()}
   else if(e.key==='ArrowLeft'||e.key==='PageUp'){if(go(here-step))e.preventDefault()}
  };
  window.addEventListener('keydown',fn);return ()=>window.removeEventListener('keydown',fn);
 },[go,here,step]);

 // horizontal swipe on touch screens
 const touch=useRef(null);
 const swipe={
  onPointerDown:e=>{if(e.pointerType!=='mouse')touch.current={x:e.clientX,y:e.clientY}},
  onPointerUp:e=>{const t=touch.current;touch.current=null;if(!t)return;const dx=e.clientX-t.x,dy=e.clientY-t.y;if(Math.abs(dx)>56&&Math.abs(dx)>Math.abs(dy)*1.5)go(here+(dx<0?step:-step))},
  onPointerCancel:()=>{touch.current=null},
 };

 const shown=wide?(({left,right})=>[left,right])(sidesOf(here)).filter(i=>i>=0&&i<=last):[here];
 return {wide,calm,here,turn,go,done,swipe,shown,
  prev:()=>go(here-step),next:()=>go(here+step),
  atStart:here===0,atEnd:here===end,
  progress:last>0?Math.max(...shown)/last:1};
}
