import {supabase} from '../services/supabase.js';
import sections from '../data/gaiAreaSections.json';
export async function loadArea(section,{strict=false}={}){
 if(!sections.some(s=>s.id===section))throw Error('Danh mục không tồn tại');
 if(supabase){
  try{
   const rows=[];let offset=0;
   while(true){
    const {data,error}=await supabase.from('gai_area_entries').select('*').eq('section',section).order('sort_order').order('id').range(offset,offset+499);
    if(error)throw error;rows.push(...data);if(data.length<500)break;offset+=500;
   }
   return {rows,source:'supabase',warning:''};
  }catch(e){if(strict)throw e;console.warn('Gai Area snapshot fallback:',e.message)}
 }
 if(strict)throw Error('Chưa cấu hình Supabase');
 const response=await fetch('/gai-area/data/'+section+'.json');
 if(!response.ok)throw Error('Không tải được dữ liệu Gai Con’s Area');
 return {rows:await response.json(),source:'snapshot',warning:supabase?'Không tải được dữ liệu Supabase; đang hiển thị bản Excel đóng gói.':''};
}
export async function saveArea(row,existing){
 if(!supabase)throw Error('Chưa cấu hình Supabase');
 const {id,section,group_name,title,fields,images,source_row,sort_order,is_header}=row;
 const payload={id,section,group_name,title,fields,images,source_row,sort_order,is_header};
 const q=existing?supabase.from('gai_area_entries').update(payload).eq('id',id):supabase.from('gai_area_entries').insert(payload);
 const {data,error}=await q.select('id');if(error)throw error;if(data.length!==1)throw Error('Không lưu được bản ghi');
}
export async function deleteArea(id){
 if(!supabase)throw Error('Chưa cấu hình Supabase');
 const {data,error}=await supabase.from('gai_area_entries').delete().eq('id',id).select('id');if(error)throw error;if(data.length!==1)throw Error('Không xóa được bản ghi');
}
