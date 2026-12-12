// Grouping helpers for the admin console: everything that belongs to a performance round
// (houses, performances, members, fire scores) can be organised round → house.
import {sortOrder,byId} from './catalog.js';

/** Tables whose rows belong to a round (directly or through a house/performance). */
export const ROUND_TABLES=['houses','performances','artist_house','artist_performance','artist_round_scores'];

/** Round id of a row, or null when it cannot be resolved. */
export function roundIdOf(d,table,row){
  if(!row)return null;
  if(['houses','performances','artist_round_scores'].includes(table))return row.performance_round_id??null;
  if(table==='artist_house')return byId(d.houses,row.house_id)?.performance_round_id??null;
  if(table==='artist_performance')return byId(d.performances,row.performance_id)?.performance_round_id??null;
  return null;
}

/** House id of a row (performances and their members inherit the performance's house). */
export function houseIdOf(d,table,row){
  if(!row)return null;
  if(table==='houses')return row.id;
  if(table==='artist_house'||table==='performances')return row.house_id??null;
  if(table==='artist_performance')return byId(d.performances,row.performance_id)?.house_id??null;
  return null;
}

const roundsSorted=d=>sortOrder(d.performance_rounds);

/**
 * Groups rows round → house, in round/house sort order. Rows without a round go last.
 * Returns [{roundId, round, houses:[{houseId, house, rows}]}]; houseId null = not assigned to a house.
 */
export function groupByRound(d,table,rows){
  const byRound=new Map();
  for(const r of rows){const rid=roundIdOf(d,table,r),hid=table==='artist_round_scores'?null:houseIdOf(d,table,r);
    if(!byRound.has(rid))byRound.set(rid,new Map());const hs=byRound.get(rid);if(!hs.has(hid))hs.set(hid,[]);hs.get(hid).push(r);}
  const order=[...roundsSorted(d).map(r=>r.id),null];
  return order.filter(id=>byRound.has(id)).map(rid=>{const hs=byRound.get(rid);
    const hOrder=[...sortOrder(d.houses.filter(h=>h.performance_round_id===rid)).map(h=>h.id),null];
    const extra=[...hs.keys()].filter(k=>!hOrder.includes(k));
    return {roundId:rid,round:byId(d.performance_rounds,rid)||null,houses:[...hOrder,...extra].filter(k=>hs.has(k)).map(hid=>({houseId:hid,house:byId(d.houses,hid)||null,rows:hs.get(hid)}))};});
}

const withArtist=(d,rows)=>sortOrder(rows).map(p=>({pivot:p,artist:byId(d.artists,p.artist_id)||null}));

/** Everything needed to manage one round on a single screen. */
export function roundBoard(d,roundId){
  const round=byId(d.performance_rounds,roundId);if(!round)return null;
  const perfs=sortOrder(d.performances.filter(p=>p.performance_round_id===roundId));
  const perfCard=p=>({performance:p,members:withArtist(d,d.artist_performance.filter(x=>x.performance_id===p.id))});
  const houses=sortOrder(d.houses.filter(h=>h.performance_round_id===roundId)).map(h=>({
    house:h,leader:byId(d.artists,h.leader_artist_id)||null,
    members:withArtist(d,d.artist_house.filter(x=>x.house_id===h.id)),
    performances:perfs.filter(p=>p.house_id===h.id).map(perfCard)}));
  const houseIds=new Set(houses.map(h=>h.house.id));
  const scores=d.artist_round_scores.filter(s=>s.performance_round_id===roundId)
    .sort((a,b)=>(a.rank??Infinity)-(b.rank??Infinity)||(b.fire_score??0)-(a.fire_score??0))
    .map(s=>({score:s,artist:byId(d.artists,s.artist_id)||null}));
  const scored=new Set(scores.map(s=>s.score.artist_id));
  return {round,houses,
    unassigned:perfs.filter(p=>!p.house_id||!houseIds.has(p.house_id)).map(perfCard),
    scores,
    unscored:sortOrder(d.artists).filter(a=>!scored.has(a.id)),
    counts:{houses:houses.length,performances:perfs.length,scores:scores.length}};
}

/** Next sort_order for a new row of `table` among `rows`. */
export const nextOrder=rows=>Math.max(0,...rows.map(r=>r.sort_order||0))+1;
