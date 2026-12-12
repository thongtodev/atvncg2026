export const normalizeArea=v=>String(v??'').normalize('NFD').replace(/[\u0300-\u036f]/g,'').replace(/[đĐ]/g,'d').toLowerCase().trim();
export function filterArea(rows,{query='',group=''}={}){
 const words=normalizeArea(query).split(/\s+/).filter(Boolean);
 return rows.filter(r=>(!group||r.group_name===group)&&(!words.length||words.every(w=>normalizeArea([r.title,r.group_name,...r.fields.map(f=>f.value)].join(' ')).includes(w))));
}
export function areaUrl(value){
 try{const u=new URL(value);return ['http:','https:'].includes(u.protocol)?u.href:null}catch{return null}
}
export function imageUrl(value){
 if(typeof value==='string'&&/^\/gai-area\/media\/[\w.-]+\.webp$/.test(value))return value;
 return areaUrl(value)
}
