import {useState,useEffect,useCallback} from 'react';
import {loadCatalog} from '../repositories/catalogRepository.js';
export function useCatalog(){const [data,setData]=useState(null),[error,setError]=useState('');const refresh=useCallback(async()=>{setError('');try{setData(await loadCatalog())}catch(e){setError(e.message||'Không tải được dữ liệu')}},[]);useEffect(()=>{refresh()},[refresh]);return {data,error,refresh}}
