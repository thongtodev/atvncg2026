// Small copies of every picture under public/images, used by <Photo thumb> for grids and thumbnails.
//   public/images/<path>.<ext>  →  public/images/_sm/<path>.webp  (max 640px wide, WebP)
// Runs before `npm run dev` and `npm run build`. Only files whose original changed since the last run are redone,
// so overwriting an "ẢNH TẠM" placeholder with the real picture refreshes its thumbnail on the next build.
// Without sharp (or on any error) it only warns: pages then load the original pictures.
// Usage: node scripts/make-thumbs.mjs
import fs from 'node:fs';
import path from 'node:path';
import {fileURLToPath} from 'node:url';

const root=path.resolve(path.dirname(fileURLToPath(import.meta.url)),'..');
const src=path.join(root,'public/images'),out=path.join(src,'_sm');
const WIDTH=640,QUALITY=72;

let sharp;
try{sharp=(await import('sharp')).default}catch{console.warn('make-thumbs: sharp is not installed, skipping (originals will be used).');process.exit(0)}

const walk=dir=>fs.readdirSync(dir,{withFileTypes:true}).flatMap(e=>{
 const p=path.join(dir,e.name);
 if(e.isDirectory())return p===out||e.name==='ui'?[]:walk(p);
 return /\.(webp|jpe?g|png|avif)$/i.test(e.name)?[p]:[];
});

let made=0,kept=0,failed=0;
for(const file of walk(src)){
 const target=path.join(out,path.relative(src,file)).replace(/\.\w+$/,'.webp');
 if(fs.existsSync(target)&&fs.statSync(target).mtimeMs>=fs.statSync(file).mtimeMs){kept++;continue}
 try{
  fs.mkdirSync(path.dirname(target),{recursive:true});
  await sharp(file).resize({width:WIDTH,withoutEnlargement:true}).webp({quality:QUALITY}).toFile(target);
  made++;
 }catch(e){failed++;console.warn('make-thumbs: '+path.relative(root,file)+': '+e.message)}
}
console.log(`make-thumbs: ${made} new, ${kept} up to date${failed?`, ${failed} failed`:''}`);
