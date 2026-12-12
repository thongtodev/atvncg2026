import {test} from 'node:test';import assert from 'node:assert/strict';import fs from 'node:fs';import {withImport} from '../src/models/catalog.js';import {concertShows,songKey} from '../src/models/concert.js';
const read=p=>JSON.parse(fs.readFileSync(new URL(p,import.meta.url),'utf8'));
const d=withImport(read('../src/data/seed.json'),read('../src/data/gaiImport.json')),raw=read('../src/data/concertSetlists.json'),shows=concertShows(d,raw);
test('setlist song counts per night',()=>assert.deepEqual(shows.map(s=>[s.slug,s.songs.length]),[['day-1',35],['day-2',36],['day-3',39],['day-4',40]]));
test('songs link to catalogue performances (only Món Quà has none)',()=>assert.deepEqual([...new Set(shows.flatMap(s=>s.songs.filter(x=>!x.performance).map(x=>x.title)))],['Món Quà']));
test('Hỏa Tâm links to its first performance',()=>{const s=shows[0].songs[0];assert.equal(songKey(s.title),songKey('Hoả Tâm'));assert.match(s.path,/^\/cong-dien\/cong-dien-0\//)});
test('rotating songs = songs missing from another night at the same venue',()=>{
 const pick=n=>shows.find(s=>s.day===n).songs.filter(x=>x.rotating).map(x=>x.position);
 assert.deepEqual(pick(3),[24,25,26,27,28,29,30]);assert.deepEqual(pick(4),[24,25,26,27,28,29,30,31]);
});
