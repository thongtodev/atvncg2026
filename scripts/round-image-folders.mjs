// Creates the standard image folders for every performance round and writes the expected file names.
// Naming follows congdien1/congdien2 (see public/images/congdien/README.txt):
//   <folder>/nha/<house-slug>.webp
//   <folder>/tietmuc/<performance-slug>.webp
//   <folder>/thanhvien/<performance-slug>-<artist-slug>.webp
// <folder> = round slug without dashes (cong-dien-3 → congdien3, chung-ket → chungket).
// Never touches image files or the database; existing folders only get their DANH-SACH.txt refreshed.
// Usage: node scripts/round-image-folders.mjs
import fs from 'node:fs';
import {withImport,sortOrder} from '../src/models/catalog.js';
import {isPlaceholder} from './round-image-placeholder.mjs';

const root=new URL('..',import.meta.url);
const read=p=>JSON.parse(fs.readFileSync(new URL(p,root),'utf8'));
const d=withImport(read('src/data/seed.json'),read('src/data/gaiImport.json'));
const byId=(rows,id)=>rows.find(r=>r.id===id);
const base=new URL('public/images/congdien/',root);

export const roundFolder=r=>r.slug.replace(/-/g,'');

const report=[];
for(const r of sortOrder(d.performance_rounds)){
  if(r.number===0)continue; // Công 0 uses its own nhom/ + tietmuc/ layout.
  const folder=roundFolder(r),dir=new URL(folder+'/',base);
  const houses=sortOrder(d.houses.filter(h=>h.performance_round_id===r.id));
  const perfs=sortOrder(d.performances.filter(p=>p.performance_round_id===r.id));
  const lines=[`Ảnh ${r.name} — tên file chuẩn (WebP, giữ đúng tên).`,`Đường dẫn lưu trong dữ liệu: images/congdien/${folder}/<thư mục>/<tên file>`,''];
  const files={nha:[],tietmuc:[],thanhvien:[]};
  for(const h of houses)files.nha.push([h.slug+'.webp',h.name]);
  for(const p of perfs){
    files.tietmuc.push([p.slug+'.webp',p.title]);
    for(const m of sortOrder(d.artist_performance.filter(x=>x.performance_id===p.id))){
      const a=byId(d.artists,m.artist_id);if(a)files.thanhvien.push([`${p.slug}-${a.slug}.webp`,`${a.stage_name} · ${p.title}`]);
    }
  }
  let present=0,temp=0,total=0;
  for(const [sub,list] of Object.entries(files)){
    fs.mkdirSync(new URL(sub+'/',dir),{recursive:true});
    lines.push(`${sub}/  (${list.length} file)`);
    for(const [name,label] of list){total++;const tmp=isPlaceholder(`images/congdien/${folder}/${sub}/${name}`),ok=!tmp&&fs.existsSync(new URL(sub+'/'+name,dir));if(ok)present++;if(tmp)temp++;lines.push(`  ${ok?'[x]':tmp?'[~]':'[ ]'} ${name}   — ${label}`)}
    lines.push('');
  }
  lines.push('[x] ảnh thật · [~] ảnh tạm, ghi đè bằng ảnh thật cùng tên · [ ] chưa có file','Đường dẫn đã gán sẵn vào dữ liệu: ghi đè ảnh tạm bằng ảnh thật cùng tên rồi deploy là ảnh tự lên.','Thành viên nhà dùng chung ảnh nhà (nha/), giống Công 1–2.');
  fs.writeFileSync(new URL('DANH-SACH.txt',dir),lines.join('\n')+'\n');
  report.push(`${folder}: ${present}/${total} ảnh thật${temp?`, ${temp} ảnh tạm`:''}`);
}
console.log(report.join('\n'));
