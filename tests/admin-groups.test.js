import {test} from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import {withImport} from '../src/models/catalog.js';
import {ROUND_TABLES,roundIdOf,houseIdOf,groupByRound,roundBoard,nextOrder} from '../src/models/adminGroups.js';

const json=p=>JSON.parse(fs.readFileSync(new URL(p,import.meta.url),'utf8'));
const d=withImport(json('../src/data/seed.json'),json('../src/data/gaiImport.json'));

test('every round-scoped row resolves to an existing round',()=>{
  for(const t of ROUND_TABLES)for(const r of d[t]){const rid=roundIdOf(d,t,r);assert.ok(d.performance_rounds.some(x=>x.id===rid),`${t}#${r.id}`)}
});

test('groupByRound keeps every row exactly once, rounds in order, houses within their round',()=>{
  const order=new Map([...d.performance_rounds].sort((a,b)=>(a.sort_order??0)-(b.sort_order??0)||a.id-b.id).map((r,i)=>[r.id,i]));
  for(const t of ROUND_TABLES){
    const groups=groupByRound(d,t,d[t]);
    const flat=groups.flatMap(g=>g.houses.flatMap(h=>h.rows));
    assert.equal(flat.length,d[t].length,t);assert.equal(new Set(flat).size,flat.length,t);
    const idx=groups.map(g=>order.get(g.roundId));assert.deepEqual(idx,[...idx].sort((a,b)=>a-b),t+' round order');
    for(const g of groups)for(const h of g.houses){
      if(h.house)assert.equal(h.house.performance_round_id,g.roundId,t);
      for(const r of h.rows){assert.equal(roundIdOf(d,t,r),g.roundId);if(t!=='artist_round_scores')assert.equal(houseIdOf(d,t,r)??null,h.houseId)}
    }
  }
});

test('roundBoard covers all houses, performances and scores of a round',()=>{
  for(const r of d.performance_rounds){
    const b=roundBoard(d,r.id);
    assert.equal(b.houses.length,d.houses.filter(h=>h.performance_round_id===r.id).length);
    const perfs=[...b.houses.flatMap(h=>h.performances),...b.unassigned].map(c=>c.performance.id);
    assert.deepEqual(new Set(perfs),new Set(d.performances.filter(p=>p.performance_round_id===r.id).map(p=>p.id)));
    assert.equal(new Set(perfs).size,perfs.length);
    assert.equal(b.scores.length+b.unscored.length,d.artists.length);
    for(const h of b.houses)for(const m of h.members)assert.equal(m.pivot.house_id,h.house.id);
    for(const c of [...b.houses.flatMap(h=>h.performances),...b.unassigned])for(const m of c.members)assert.equal(m.pivot.performance_id,c.performance.id);
  }
  assert.equal(roundBoard(d,-1),null);
});

test('nextOrder appends after the highest sort order',()=>{
  assert.equal(nextOrder([]),1);assert.equal(nextOrder([{sort_order:3},{sort_order:null},{}]),4);
});
