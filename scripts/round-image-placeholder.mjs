// Placeholder images ("ẢNH TẠM") sit at the standard file names of rounds without real pictures yet.
// round-image-placeholders.json records each placeholder sha256 so DANH-SACH.txt can mark files still to replace ([~]).
// Paths are linked either way; overwriting a placeholder with the real picture is all that is needed.
import fs from 'node:fs';
import crypto from 'node:crypto';

const root=new URL('..',import.meta.url);
const manifestUrl=new URL('scripts/round-image-placeholders.json',root);
const manifest=fs.existsSync(manifestUrl)?JSON.parse(fs.readFileSync(manifestUrl,'utf8')):{};

/** rel = path as stored in the data, e.g. images/congdien/congdien3/nha/nha-quy-tu.webp */
export function isPlaceholder(rel){
  const hash=manifest[rel];if(!hash)return false;
  const file=new URL('public/'+rel,root);if(!fs.existsSync(file))return false;
  return crypto.createHash('sha256').update(fs.readFileSync(file)).digest('hex')===hash;
}

/** File exists and is a real picture (not an untouched placeholder). */
export const hasRealImage=rel=>fs.existsSync(new URL('public/'+rel,root))&&!isPlaceholder(rel);
