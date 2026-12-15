import {supabase} from '../services/supabase.js';
import {CATALOG_TABLES} from '../models/tables.js';
export const tables=CATALOG_TABLES;

import {withImport,composeText} from '../models/catalog.js';
/** Offline catalogue = original seed + additive Gai Con’s Area import (the same rows migration 202612080002 adds). Loaded lazily: not needed when Supabase is configured. */
const offlineCatalog=async()=>{const [seed,extra]=await Promise.all([import('../data/seed.json'),import('../data/gaiImport.json')]);return composeText(withImport(seed.default,extra.default))};

export async function loadCatalog(){if(!supabase)return offlineCatalog(); const entries=await Promise.all(tables.map(async t=>{let rows=[],offset=0;while(true){let q=supabase.from(t).select('*');q=t==='artist_inside_joke'?q.order('artist_id').order('inside_joke_id'):q.order('id');const {data,error}=await q.range(offset,offset+499);if(error)throw error;rows.push(...data);if(data.length<500)break;offset+=500;}return [t,rows]}));return composeText(Object.fromEntries(entries))}
function match(q,table,row){return table==='artist_inside_joke'?q.eq('artist_id',row.artist_id).eq('inside_joke_id',row.inside_joke_id):q.eq('id',row.id)}
export async function saveRow(table,original,values){if(!supabase||!tables.includes(table))throw Error('Chưa cấu hình dữ liệu');const q=original?match(supabase.from(table).update(values),table,original):supabase.from(table).insert(values);const {data,error}=await q.select();if(error)throw error;if(data.length!==1)throw Error('Không lưu được bản ghi (quyền truy cập hoặc dữ liệu đã thay đổi)')}
export async function deleteRow(table,row){if(!supabase||!tables.includes(table))throw Error('Chưa cấu hình dữ liệu');const {data,error}=await match(supabase.from(table).delete(),table,row).select();if(error)throw error;if(data.length!==1)throw Error('Không xóa được bản ghi (quyền truy cập hoặc dữ liệu đã thay đổi)')}
