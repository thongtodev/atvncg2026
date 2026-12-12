-- 04_import.sql — sinh bởi scripts/import-gai-area.mjs, không sửa tay.
-- Nhập bổ sung dữ liệu Gai Con's Area vào các bảng catalogue: chỉ thêm dòng chưa có và chỉ điền cột đang trống,
-- không ghi đè dòng có sẵn hay chỉnh sửa của admin. Chạy lại an toàn. Chạy sau 01_schema.sql, 02_seed.sql, 03_gai_area_entries.sql.
-- Rows: {"artist_social_links":120,"artist_achievements":56,"artist_works":79,"performance_rounds":4,"houses":19,"artist_house":152,"performances":33,"artist_performance":216,"artist_round_scores":111,"inside_jokes":230,"artist_inside_joke":200} · filled: {"artists":7,"performances":61}
begin;

-- 0. Sửa Inside Joke lưu "\n" dạng chữ thay vì xuống dòng (dòng không chứa chuỗi này không bị đổi)
update public.inside_jokes set joke = regexp_replace(joke, '[ \t]*\\n', E'\n', 'g') where strpos(joke, '\n') > 0;
update public.inside_jokes set context = regexp_replace(context, '[ \t]*\\n', E'\n', 'g') where strpos(context, '\n') > 0;
update public.inside_jokes set location = regexp_replace(location, '[ \t]*\\n', E'\n', 'g') where strpos(location, '\n') > 0;

-- 1. Anh Tài: chỉ điền các ô đang trống
update public.artists set fandom_name = 'Cháu Nụi' where slug = 'dai-nghia' and (fandom_name is null or fandom_name = '');
update public.artists set fandom_name = 'Fan-Fia' where slug = 'thai-vg' and (fandom_name is null or fandom_name = '');
update public.artists set fandom_name = 'Tuner' where slug = 'hoang-ton' and (fandom_name is null or fandom_name = '');
update public.artists set fandom_name = 'Chim Cá' where slug = 'thom-da-lab' and (fandom_name is null or fandom_name = '');
update public.artists set fandom_name = 'Pin Con' where slug = 'its-charles' and (fandom_name is null or fandom_name = '');
update public.artists set birth_date = date '1996-10-20' where slug = 'le-xuan-tien' and birth_date is null;
update public.artists set birth_date = date '2002-05-26' where slug = 'phung-minh-cuong' and birth_date is null;

-- 2. Mạng xã hội Anh Tài chưa có trong catalogue
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast instagram', 'VITA-MINT của Tùng 🍀', 'https://www.instagram.com/channel/c4C_ZH1CGpNnASo5/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'tung-mint'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/c4C_ZH1CGpNnASo5/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'YouTube', 'official', 'Youtube', 'TUNG MINT (Official)', 'https://www.youtube.com/@tungmintofficial', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'tung-mint'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.youtube.com/@tungmintofficial');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'TikTok', 'official', 'Tiktok', 'Đông Hùng', 'https://www.tiktok.com/@donghung.official', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dong-hung'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.tiktok.com/@donghung.official');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'TikTok', 'official', 'Tiktok', 'Hoàng Dũng', 'https://www.tiktok.com/@hoangdung.music', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-dung'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.tiktok.com/@hoangdung.music');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'TikTok', 'official', 'Tiktok', 'Lê Xuân Tiền', 'https://www.tiktok.com/@lxt.official', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'le-xuan-tien'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.tiktok.com/@lxt.official');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'TikTok', 'official', 'Tiktok', 'OSAD', 'https://www.tiktok.com/@osad.official', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'osad'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.tiktok.com/@osad.official');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'official', 'Fanpage', 'Hồ Đông Quan', 'https://www.facebook.com/HoDongQuan.sye?locale=vi_VN', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ho-dong-quan'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/HoDongQuan.sye?locale=vi_VN');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'TikTok', 'official', 'Tiktok', 'phung_minhcuong', 'https://www.tiktok.com/@phung_minhcuong', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'phung-minh-cuong'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.tiktok.com/@phung_minhcuong');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'fan', 'Cộng đồng', 'FC CHÁU NỤI', 'https://www.facebook.com/profile.php?id=61591576631803&mibextid=wwXIfr', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dai-nghia'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/profile.php?id=61591576631803&mibextid=wwXIfr');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'personal', 'Trang cá nhân', 'CHUNG VIBES', 'https://www.facebook.com/chungvibes', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'nguyen-van-chung'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/chungvibes');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'personal', 'Trang cá nhân', 'HƯỚNG NỘI ĐU CHÚ THÁI VG', 'https://www.facebook.com/profile.php?id=61589764844912', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-vg'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/profile.php?id=61589764844912');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'fan', 'Cộng đồng', 'minties.hub', 'https://www.threads.com/@minties.hub?igshid=NTc4MTIwNjQ2YQ==', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'tung-mint'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@minties.hub?igshid=NTc4MTIwNjQ2YQ==');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'official', 'Fanpage', 'Thanh Duy và lửa của anh ấy', 'https://www.facebook.com/groups/1227347061606887', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thanh-duy'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/groups/1227347061606887');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'fan', 'Cộng đồng', 'FB FC Thanh Duy Sài Gòn', 'https://www.facebook.com/LDveDUY', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thanh-duy'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/LDveDUY');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'broadcast', 'Broadcast facebook', 'Tinh Cầu Yêu Thương - Project for Thanh Duy', 'https://www.threads.com/@fcthanhduysaigon', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thanh-duy'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@fcthanhduysaigon');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'personal', 'Trang cá nhân', 'VÒNG TRÒN NHỎ CÓ CHÚ THỎ CAO CAO', 'https://www.facebook.com/profile.php?id=61589444567867', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'tho-da-lab'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/profile.php?id=61589444567867');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'broadcast', 'Broadcast facebook', 'Thomething', 'https://www.threads.com/@thomething_', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'tho-da-lab'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@thomething_');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'official', 'Instagram', 'con thỏ thơm mùi dứa', 'https://www.threads.com/@punnyapple.memo', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'tho-da-lab'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@punnyapple.memo');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'broadcast', 'Broadcast instagram', 'moonplace_forrabbitrun.dalab', 'https://www.threads.com/@moonplace_forrabbitrun.dalab', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'tho-da-lab'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@moonplace_forrabbitrun.dalab');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'official', 'Fanpage', 'PARTNER CỦA TRỊNH THĂNG BÌNH', 'https://www.facebook.com/share/g/1BpQwqy1f6/?mibextid=wwXIfr', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'trinh-thang-binh'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/share/g/1BpQwqy1f6/?mibextid=wwXIfr');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'fan', 'Cộng đồng', 'FC Trịnh Thăng Bình', 'https://www.facebook.com/fctrinhthangbinh.official', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'trinh-thang-binh'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/fctrinhthangbinh.official');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'fan', 'Cộng đồng', 'FC Hoàng Tôn Hà Nội', 'https://www.facebook.com/FCHoangTonHaNoi', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-ton'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/FCHoangTonHaNoi');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'broadcast', 'Broadcast facebook', 'TUNEITUP.AFHT', 'https://www.threads.com/@tuneitup.afht', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-ton'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@tuneitup.afht');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'fan', 'Cộng đồng', 'Fan Thuê của Da LAB', 'https://www.facebook.com/share/g/18KATC6pS5/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thom-da-lab'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/share/g/18KATC6pS5/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'broadcast', 'Broadcast facebook', 'THUMBS UP 519', 'https://www.threads.com/@thumbs.up_for.thom', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thom-da-lab'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@thumbs.up_for.thom');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'official', 'Instagram', 'All for JGKiD', 'https://www.threads.com/@allforjgkid', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thom-da-lab'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@allforjgkid');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'broadcast', 'Broadcast instagram', 'Thơm hơn một tí', 'https://www.facebook.com/thom.honmotti', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thom-da-lab'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/thom.honmotti');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'official', 'Threads', 'Thơm Phức Yee Haw', 'https://www.threads.com/@thomphucyeehaw', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thom-da-lab'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@thomphucyeehaw');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'official', 'Youtube', 'con thỏ thơm mùi dứa', 'https://www.threads.com/@punnyapple.memo', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thom-da-lab'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@punnyapple.memo');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'official', 'Tiktok', 'Chạy số cùng Quách Văn Thơm', 'https://www.threads.com/@chaysocung.quachvanthomdalab', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thom-da-lab'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@chaysocung.quachvanthomdalab');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'official', 'Fanpage', 'Jun & CARROT', 'https://www.facebook.com/groups/1853810197995451', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/groups/1853810197995451');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'personal', 'Trang cá nhân', 'Bò Kho Carrot', 'https://www.threads.com/@bokhocarrot', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@bokhocarrot');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'broadcast', 'Broadcast facebook', '"Thuận" Buồm Xuôi Gió', 'https://www.threads.com/@thuanbuomxuoigio.afjp', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@thuanbuomxuoigio.afjp');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'official', 'Instagram', 'JUN-STATS', 'https://www.threads.com/@junstats', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@junstats');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'broadcast', 'Broadcast instagram', 'MimeJUN', 'https://www.threads.com/@mimejun.250301', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@mimejun.250301');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'official', 'Threads', 'Cam Lai Thuận Khởi', 'https://www.threads.com/@camlaithuankhoi', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@camlaithuankhoi');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'official', 'Youtube', 'Carrotchan', 'https://www.threads.com/@carrotchan.team', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@carrotchan.team');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'official', 'Tiktok', 'Duy Thuận Đắc Hòa', 'https://www.threads.com/@duythuandachoa', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@duythuandachoa');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'official', 'Spotify', 'JunStats', 'https://www.facebook.com/junstats/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/junstats/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'fan', 'Cộng đồng', 'Quán Trà Đá (FC Đinh Mạnh Ninh)', 'https://m.me/ch/Aba9JZssZQmiplrV/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dinh-manh-ninh'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://m.me/ch/Aba9JZssZQmiplrV/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'fan', 'Cộng đồng', 'FC Đinh Mạnh Ninh', 'https://www.facebook.com/fandinhmanhninh/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dinh-manh-ninh'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/fandinhmanhninh/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'fan', 'Cộng đồng', 'GROUP FC - CHUYỆN NHÀ JET JET', 'https://www.facebook.com/groups/chuyennhajetjet', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'vuong-anh-tu'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/groups/chuyennhajetjet');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'fan', 'Cộng đồng', 'MEW AMAZING OFFICIAL FAN GROUP - AMAZING CLUB', 'https://www.facebook.com/share/g/18ChGjeE3p/?mibextid=wwXIfr', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'mew-amazing'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/share/g/18ChGjeE3p/?mibextid=wwXIfr');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'fan', 'Cộng đồng', 'Neko Lê 2302 - Carnation Fanbase', 'https://www.facebook.com/Nekole.CarnationFanbase', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'neko-le'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/Nekole.CarnationFanbase');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'fan', 'Cộng đồng', 'FC BB Trần - BBQ', 'https://www.facebook.com/BBQ.FCBBTRAN', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'bb-tran'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/BBQ.FCBBTRAN');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Zalo', 'fan', 'Cộng đồng', 'https://zalo.me/g/pgeablsbbr5hdrjiuydv', 'https://zalo.me/g/pgeablsbbr5hdrjiuydv', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-rob'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://zalo.me/g/pgeablsbbr5hdrjiuydv');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'personal', 'Trang cá nhân', 'Dinomite.284', 'https://www.threads.com/@dinomite.284', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thuan-nguyen'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@dinomite.284');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'fan', 'Cộng đồng', 'Hội Đồng Hương Của Chú Đông Hùng', 'https://www.facebook.com/share/g/1DjkjHgo21/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dong-hung'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/share/g/1DjkjHgo21/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'fan', 'Cộng đồng', 'FB Đồng Hương - FC Đông Hùng', 'https://www.facebook.com/profile.php?id=61591129933107', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dong-hung'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/profile.php?id=61591129933107');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Zalo', 'broadcast', 'Broadcast facebook', 'Zalo: Hội Đồng Hương Hừng Đông', 'https://zalo.me/g/pswncwkejzwyljc6hwha', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dong-hung'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://zalo.me/g/pswncwkejzwyljc6hwha');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'fan', 'Cộng đồng', 'Group mess: Hội Đồng Hương Hừng Đông', 'https://m.me/ch/AbbK1WMYY8Dv2QhQ/?send_source=cm%3Acopy_invite_link', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dong-hung'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://m.me/ch/AbbK1WMYY8Dv2QhQ/?send_source=cm%3Acopy_invite_link');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'fan', 'Cộng đồng', 'FC Toki Thành Thỏ', 'https://www.facebook.com/tokithanhthofc', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'toki-thanh-tho'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/tokithanhthofc');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'personal', 'Trang cá nhân', 'DEARCHENG', 'https://www.threads.com/@dear.chengforlife?igshid=NTc4MTIwNjQ2YQ==', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'cheng'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@dear.chengforlife?igshid=NTc4MTIwNjQ2YQ==');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'broadcast', 'Broadcast facebook', 'FB: Cá nóc Cheng', 'https://www.facebook.com/profile.php?id=61563837720302', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'cheng'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/profile.php?id=61563837720302');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'official', 'Instagram', 'Chengrubino', 'https://www.threads.com/@chengrubino', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'cheng'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@chengrubino');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'fan', 'Cộng đồng', 'FC K.O - Sơn Sò - Muối Fam', 'https://www.facebook.com/share/g/18ywCMGEuy/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ko'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/share/g/18ywCMGEuy/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'fan', 'Cộng đồng', 'FC SƠN K.O', 'https://www.facebook.com/share/1a95hu9oj7/?mibextid=wwXIfr', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ko'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/share/1a95hu9oj7/?mibextid=wwXIfr');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'personal', 'Trang cá nhân', 'FB Bạn Nhạc.', 'https://www.facebook.com/BanNhacyeuBi', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-dung'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/BanNhacyeuBi');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Facebook', 'personal', 'Trang cá nhân', 'LÌ XÌ CỦA LÊ XUÂN TIỀN', 'https://www.facebook.com/share/1LJWeux9tG/?mibextid=wwXIfr', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'le-xuan-tien'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.facebook.com/share/1LJWeux9tG/?mibextid=wwXIfr');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'personal', 'Trang cá nhân', 'O3''AM - All For Osad', 'https://www.threads.com/@o3am.allforosad', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'osad'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@o3am.allforosad');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'broadcast', 'Broadcast facebook', 'Garetendre - Trạm Yêu Thương For OSAD', 'https://www.threads.com/@garetendre.osad', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'osad'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@garetendre.osad');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Zalo', 'fan', 'Cộng đồng', 'QUANderful', 'https://zalo.me/g/jqfccr374', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ho-dong-quan'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://zalo.me/g/jqfccr374');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'fan', 'Cộng đồng', 'QUANderful - FC Hồ Đông Quan', 'https://www.threads.com/@quanderful_fchodongquan', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ho-dong-quan'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@quanderful_fchodongquan');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'broadcast', 'Broadcast facebook', '𝐐𝐔𝐀𝐍𝐬𝐭𝐚𝐭𝐢𝐨𝐧 𝟏𝟎𝟏𝟏', 'https://www.threads.com/@quanstation1011', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ho-dong-quan'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@quanstation1011');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'official', 'Instagram', 'Quan Quan', 'https://www.threads.com/@quanquannekkkkk', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ho-dong-quan'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@quanquannekkkkk');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'broadcast', 'Broadcast instagram', 'Giáo trình social Hồ Đông Quan', 'https://www.threads.com/@giaotrinhsocialhdq', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ho-dong-quan'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@giaotrinhsocialhdq');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'official', 'Fanpage', 'Cương’s Ring (@cuongs_ring) • Threads, Say more', 'https://www.threads.com/@cuongs_ring', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'phung-minh-cuong'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@cuongs_ring');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Zalo', 'fan', 'Cộng đồng', 'Hợp Tác Xã Hóng Hớt Hiếu Hjhj', 'https://zalo.me/g/zrdtlu682', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-le-minh-hieu'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://zalo.me/g/zrdtlu682');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'personal', 'Trang cá nhân', 'Ánthesis', 'https://www.threads.com/@anthesis.tlmh', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-le-minh-hieu'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@anthesis.tlmh');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'broadcast', 'Broadcast facebook', 'The HiHi Lab 2.0', 'https://www.threads.com/@the.hihi.lab.2.0', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-le-minh-hieu'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@the.hihi.lab.2.0');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'official', 'Instagram', 'Hiếu Chi Quang', 'https://www.threads.com/@hieuchiquang', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-le-minh-hieu'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@hieuchiquang');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Threads', 'broadcast', 'Broadcast instagram', 'Team số liệu Thái Lê Minh Hiếu', 'https://www.threads.com/@teamsolieu.tlmh', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-le-minh-hieu'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.threads.com/@teamsolieu.tlmh');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Thuê Fan', 'https://www.instagram.com/channel/AbYsUKMkv6rn_vD5/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'tho-da-lab'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbYsUKMkv6rn_vD5/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Thuê Fan', 'https://www.instagram.com/channel/AbYsUKMkv6rn_vD5/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thom-da-lab'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbYsUKMkv6rn_vD5/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Quán Trà Đá anh Đinh Mạnh Liêm''s', 'https://www.instagram.com/channel/AbYTv8rU0WmZJDqt/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'trinh-thang-binh'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbYTv8rU0WmZJDqt/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Đang bị Đinh Mạnh Ninh chiếm dụng', 'https://www.instagram.com/channel/AbYlGTIiVC_VEWjw/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dinh-manh-ninh'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbYlGTIiVC_VEWjw/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Phiền lắm!', 'https://www.instagram.com/channel/AbY9SqXutUtq13kB/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'nguyen-van-chung'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbY9SqXutUtq13kB/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Phiền lắm!', 'https://www.instagram.com/channel/AbY9SqXutUtq13kB/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'vuong-anh-tu'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbY9SqXutUtq13kB/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'TIỆM BÁNH 3T', 'https://www.instagram.com/channel/AbaNL8kSVSY-875s/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'le-xuan-tien'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbaNL8kSVSY-875s/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'TIỆM BÁNH 3T', 'https://www.instagram.com/channel/AbaNL8kSVSY-875s/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thuan-nguyen'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbaNL8kSVSY-875s/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Nhà Ngoại Ô! Hô Hô Hô!', 'https://www.instagram.com/channel/AbZDAhucwk3xJXpx/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dong-hung'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbZDAhucwk3xJXpx/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Nhà Ngoại Ô! Hô Hô Hô!', 'https://www.instagram.com/channel/AbZDAhucwk3xJXpx/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ko'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbZDAhucwk3xJXpx/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Nhà Ngoại Ô! Hô Hô Hô!', 'https://www.instagram.com/channel/AbZDAhucwk3xJXpx/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = '14-casper'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbZDAhucwk3xJXpx/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Nhà Soạn Nhạc - Boygroup thế hệ mới nhất toàn cầu 🌎🎤⭐', 'https://www.instagram.com/channel/AbY4ShrJBU-BMTJq/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-ton'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbY4ShrJBU-BMTJq/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Nhà Soạn Nhạc - Boygroup thế hệ mới nhất toàn cầu 🌎🎤⭐', 'https://www.instagram.com/channel/AbY4ShrJBU-BMTJq/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ha-an-huy'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbY4ShrJBU-BMTJq/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Nhà Soạn Nhạc - Boygroup thế hệ mới nhất toàn cầu 🌎🎤⭐', 'https://www.instagram.com/channel/AbY4ShrJBU-BMTJq/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'tho-da-lab'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbY4ShrJBU-BMTJq/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Nhà Soạn Nhạc - Boygroup thế hệ mới nhất toàn cầu 🌎🎤⭐', 'https://www.instagram.com/channel/AbY4ShrJBU-BMTJq/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'osad'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbY4ShrJBU-BMTJq/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Nhà Soạn Nhạc - Boygroup thế hệ mới nhất toàn cầu 🌎🎤⭐', 'https://www.instagram.com/channel/AbY4ShrJBU-BMTJq/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ho-dong-quan'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbY4ShrJBU-BMTJq/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Anh Thái của đời tôi 🐉🐴', 'https://www.instagram.com/channel/AbajYz2aNvQ7W1g3/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'mew-amazing'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbajYz2aNvQ7W1g3/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Anh Thái của đời tôi 🐉🐴', 'https://www.instagram.com/channel/AbajYz2aNvQ7W1g3/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'tung-mint'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbajYz2aNvQ7W1g3/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Anh Thái của đời tôi 🐉🐴', 'https://www.instagram.com/channel/AbajYz2aNvQ7W1g3/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-rob'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbajYz2aNvQ7W1g3/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Anh Thái của đời tôi 🐉🐴', 'https://www.instagram.com/channel/AbajYz2aNvQ7W1g3/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'its-charles'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbajYz2aNvQ7W1g3/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Anh Thái của đời tôi 🐉🐴', 'https://www.instagram.com/channel/AbajYz2aNvQ7W1g3/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-vg'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbajYz2aNvQ7W1g3/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Anh Thái của đời tôi 🐉🐴', 'https://www.instagram.com/channel/AbajYz2aNvQ7W1g3/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-dung'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbajYz2aNvQ7W1g3/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Anh Thái của đời tôi 🐉🐴', 'https://www.instagram.com/channel/AbajYz2aNvQ7W1g3/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbajYz2aNvQ7W1g3/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Nhà NGUYÊN TỐ🧪', 'https://www.instagram.com/channel/AbazFMQK3-pFFQCX/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'phung-minh-cuong'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbazFMQK3-pFFQCX/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Nhà NGUYÊN TỐ🧪', 'https://www.instagram.com/channel/AbazFMQK3-pFFQCX/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ko'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbazFMQK3-pFFQCX/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Nhà NGUYÊN TỐ🧪', 'https://www.instagram.com/channel/AbazFMQK3-pFFQCX/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'toki-thanh-tho'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbazFMQK3-pFFQCX/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Nhà NGUYÊN TỐ🧪', 'https://www.instagram.com/channel/AbazFMQK3-pFFQCX/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'cheng'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbazFMQK3-pFFQCX/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Nhà NGUYÊN TỐ🧪', 'https://www.instagram.com/channel/AbazFMQK3-pFFQCX/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'duy-khanh'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbazFMQK3-pFFQCX/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Liên Minh Nguyên Tố Mỹ Mãn', 'https://www.instagram.com/channel/eqpEyEE8dwKtdszk/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thuan-nguyen'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/eqpEyEE8dwKtdszk/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Liên Minh Nguyên Tố Mỹ Mãn', 'https://www.instagram.com/channel/eqpEyEE8dwKtdszk/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ha-an-huy'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/eqpEyEE8dwKtdszk/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Liên Minh Nguyên Tố Mỹ Mãn', 'https://www.instagram.com/channel/eqpEyEE8dwKtdszk/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ko'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/eqpEyEE8dwKtdszk/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Liên Minh Nguyên Tố Mỹ Mãn', 'https://www.instagram.com/channel/eqpEyEE8dwKtdszk/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'toki-thanh-tho'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/eqpEyEE8dwKtdszk/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Liên Minh Nguyên Tố Mỹ Mãn', 'https://www.instagram.com/channel/eqpEyEE8dwKtdszk/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'cheng'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/eqpEyEE8dwKtdszk/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Liên Minh Nguyên Tố Mỹ Mãn', 'https://www.instagram.com/channel/eqpEyEE8dwKtdszk/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'osad'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/eqpEyEE8dwKtdszk/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Liên Minh Nguyên Tố Mỹ Mãn', 'https://www.instagram.com/channel/eqpEyEE8dwKtdszk/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'duy-khanh'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/eqpEyEE8dwKtdszk/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Thiền Viện Thăng Hoa', 'https://www.instagram.com/channel/AbbX-f62t09nyZ4x/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'mew-amazing'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbbX-f62t09nyZ4x/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Thiền Viện Thăng Hoa', 'https://www.instagram.com/channel/AbbX-f62t09nyZ4x/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-rob'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbbX-f62t09nyZ4x/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Thiền Viện Thăng Hoa', 'https://www.instagram.com/channel/AbbX-f62t09nyZ4x/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'its-charles'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbbX-f62t09nyZ4x/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Thiền Viện Thăng Hoa', 'https://www.instagram.com/channel/AbbX-f62t09nyZ4x/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-dung'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbbX-f62t09nyZ4x/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Thiền Viện Thăng Hoa', 'https://www.instagram.com/channel/AbbX-f62t09nyZ4x/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'osad'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/AbbX-f62t09nyZ4x/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Hiển Nhiên 🌸', 'https://www.instagram.com/channel/nln6MYMa27fC2MbW/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'huynh-lap'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/nln6MYMa27fC2MbW/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Hiển Nhiên 🌸', 'https://www.instagram.com/channel/nln6MYMa27fC2MbW/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-le-minh-hieu'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/nln6MYMa27fC2MbW/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Hiển Nhiên 🌸', 'https://www.instagram.com/channel/nln6MYMa27fC2MbW/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'toki-thanh-tho'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/nln6MYMa27fC2MbW/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Hiển Nhiên 🌸', 'https://www.instagram.com/channel/nln6MYMa27fC2MbW/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'will'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/nln6MYMa27fC2MbW/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Hiển Nhiên 🌸', 'https://www.instagram.com/channel/nln6MYMa27fC2MbW/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'cheng'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/nln6MYMa27fC2MbW/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Hiển Nhiên 🌸', 'https://www.instagram.com/channel/nln6MYMa27fC2MbW/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dinh-manh-ninh'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/nln6MYMa27fC2MbW/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Hiển Nhiên 🌸', 'https://www.instagram.com/channel/nln6MYMa27fC2MbW/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'duy-khanh'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/nln6MYMa27fC2MbW/');
insert into public.artist_social_links (artist_id, platform, category, link_type, label, url, sort_order)
select a.id, 'Instagram', 'broadcast', 'Broadcast nhóm', 'Hiển Nhiên 🌸', 'https://www.instagram.com/channel/nln6MYMa27fC2MbW/', coalesce((select max(sort_order) from public.artist_social_links where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'neko-le'
and not exists (select 1 from public.artist_social_links s where s.artist_id = a.id and s.url = 'https://www.instagram.com/channel/nln6MYMa27fC2MbW/');

-- 3. Tác phẩm: dự án âm nhạc và phim
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Trạm Dừng Chân Kế Tiếp', 'MV', 'Cá nhân · Ra mắt 12/06/2026', 'https://youtu.be/0YdLh1V8krI?si=qr90z4vEXgL56hTD', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'duy-khanh'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Trạm Dừng Chân Kế Tiếp'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'một ly', 'Album Track', 'Feat · Ra mắt 17/06/2026', 'https://youtu.be/yJgIzg_inOw?si=xlzESCXbmOqLqApI', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-ton'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('một ly'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Thật Lòng', 'MV', 'Cá nhân · Ra mắt 20/06/2026', 'https://youtu.be/-w1huqDGou4?si=TnODmUfMohJ1By22', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'mew-amazing'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Thật Lòng'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Thật Lòng', 'MV', 'Cá nhân · Ra mắt 20/06/2026', 'https://youtu.be/-w1huqDGou4?si=TnODmUfMohJ1By22', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Thật Lòng'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Rồi Em Sẽ Toả Sáng', 'OST', 'Cá nhân · Ra mắt 27/06/2026', 'https://youtu.be/CsZZSQ5WEdA?si=R7yGFTDHhVRGaHUH', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ha-an-huy'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Rồi Em Sẽ Toả Sáng'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'I''m Not OK', 'Audio', 'Feat · Ra mắt 13/07/2026', 'https://youtu.be/FeZ5FROn-iw?si=UPnI6wI1LiIyxwDC', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'its-charles'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('I''m Not OK'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Thành Phố Tuyệt Vời', 'MV (Theme Song)', 'Kết hợp · Ra mắt 30/06/2026', 'https://youtu.be/SU6JCeY68-w?si=dDu64lkzApb2MHYd', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-ton'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Thành Phố Tuyệt Vời'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Thành Phố Tuyệt Vời', 'MV (Theme Song)', 'Kết hợp · Ra mắt 30/06/2026', 'https://youtu.be/SU6JCeY68-w?si=dDu64lkzApb2MHYd', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-vg'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Thành Phố Tuyệt Vời'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Thành Phố Tuyệt Vời', 'MV (Theme Song)', 'Kết hợp · Ra mắt 30/06/2026', 'https://youtu.be/SU6JCeY68-w?si=dDu64lkzApb2MHYd', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ho-dong-quan'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Thành Phố Tuyệt Vời'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Thành Phố Tuyệt Vời', 'MV (Theme Song)', 'Kết hợp · Ra mắt 30/06/2026', 'https://youtu.be/SU6JCeY68-w?si=dDu64lkzApb2MHYd', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Thành Phố Tuyệt Vời'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Move On! (H.O.T Version)', 'Lyric Video', 'Kết hợp · Ra mắt 14/07/2026', 'https://youtu.be/N5mkq_CSGzk?si=ZQnJX8Z0yEY0T9RV', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-ton'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Move On! (H.O.T Version)'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Move On! (H.O.T Version)', 'Lyric Video', 'Kết hợp · Ra mắt 14/07/2026', 'https://youtu.be/N5mkq_CSGzk?si=ZQnJX8Z0yEY0T9RV', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-le-minh-hieu'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Move On! (H.O.T Version)'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Move On! (H.O.T Version)', 'Lyric Video', 'Kết hợp · Ra mắt 14/07/2026', 'https://youtu.be/N5mkq_CSGzk?si=ZQnJX8Z0yEY0T9RV', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'osad'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Move On! (H.O.T Version)'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Nếu Có Thế Giới Song Song', 'MV', 'Cá nhân · Ra mắt 27/07/2026', 'https://youtu.be/6Hqit4XuxyE?si=k6t3hPWrm7akQLPl', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'vuong-anh-tu'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Nếu Có Thế Giới Song Song'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Taking A Break', 'MV', 'Cá nhân · Ra mắt 03/08/2026', 'https://youtu.be/rCCxeXsX-7o', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = '14-casper'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Taking A Break'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Nói Nhỏ Em Nghe (Say You Remember)', 'MV', 'Cá nhân · Ra mắt 05/08/2026', 'https://youtu.be/z7qcIfoa4L0?si=BpNNKM1Qj0LDs0or', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-dung'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Nói Nhỏ Em Nghe (Say You Remember)'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Tráng Sĩ Ca', 'OST', 'Cá nhân · Ra mắt 06/08/2026', 'https://youtu.be/0B0mSTJVSkc?si=bS9BNrPIdmlMgwC3', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dong-hung'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Tráng Sĩ Ca'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Cứ Sunsilk là Bóng', 'TVC', 'Kết hợp · Ra mắt 13/08/2026', 'https://youtu.be/3Kcyk9VI8NA?si=QkJqySkk_R8RtRKy', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'tho-da-lab'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Cứ Sunsilk là Bóng'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Gala Nhạc Việt Seasons: Mùa Rực Rỡ Của Chúng Ta', 'Show', 'Kết hợp · Ra mắt 19/08/2026', 'https://youtu.be/qpKo7CeIN2w?si=YvUzl1fxLkDmD-EP', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'huynh-lap'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Gala Nhạc Việt Seasons: Mùa Rực Rỡ Của Chúng Ta'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Gala Nhạc Việt Seasons: Mùa Rực Rỡ Của Chúng Ta', 'Show', 'Kết hợp · Ra mắt 19/08/2026', 'https://youtu.be/qpKo7CeIN2w?si=YvUzl1fxLkDmD-EP', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dinh-manh-ninh'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Gala Nhạc Việt Seasons: Mùa Rực Rỡ Của Chúng Ta'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Khát Vọng Vinh Quang', 'Single', 'Sáng tác · Ra mắt 22/08/2026', 'https://youtu.be/iI1QHvHcNyA?si=zOvq44SaIKTwPhMV', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'nguyen-van-chung'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Khát Vọng Vinh Quang'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Cơn Mưa Hạ Của Em', 'Show', 'Cá nhân · Ra mắt 22/08/2026', 'https://youtu.be/6QX7imPtj7s?si=lQ-LVB72ZxuvbhuU', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dinh-manh-ninh'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Cơn Mưa Hạ Của Em'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Rực Rỡ', 'Show', 'Kết hợp · Ra mắt 24/08/2026', 'https://youtu.be/3oDI--DvDOg?si=yEWbhq8SvNeHxlP_', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dinh-manh-ninh'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Rực Rỡ'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'lạc bước trong ngần mắt em', 'MV', 'Feat · Ra mắt 27/08/2026', 'https://youtu.be/q8zsrBrbPLE?si=zu9fPILi3jdf0ZkA', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-ton'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('lạc bước trong ngần mắt em'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Tức Kịch', 'Audio', 'Feat · Ra mắt 04/09/2026', 'https://youtu.be/AXD4xPNeF6A?si=lqvpbE4TXLkQWCpb', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ho-dong-quan'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Tức Kịch'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Chỉ Là Thừa', 'Album Track', 'Feat · Ra mắt 10/09/2026', 'https://youtu.be/lqICUpj00Tw?si=NBDwNLSpPzPLjS5v', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'osad'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Chỉ Là Thừa'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Cứ Thế', 'MV', 'Kết hợp · Ra mắt 10/09/2026', 'https://youtu.be/BVwmm3dno2A?si=zRa-nwkkudE5G1HB', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-dung'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Cứ Thế'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Một Bài Hát Ru', 'Show', 'Kết hợp · Ra mắt 12/09/2026', 'https://youtu.be/B3oPIYHeLpM?si=JBjQWMsh0WV05pSv', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ha-an-huy'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Một Bài Hát Ru'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Ngày Tháng Tươi Đẹp Trong Tay', 'Show', 'Kết hợp · Ra mắt 14/09/2026', 'https://youtu.be/gcKfyYYPErc?si=44CvSbXPGTgbVzLo', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ko'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Ngày Tháng Tươi Đẹp Trong Tay'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Ngày Tháng Tươi Đẹp Trong Tay', 'Show', 'Kết hợp · Ra mắt 14/09/2026', 'https://youtu.be/gcKfyYYPErc?si=44CvSbXPGTgbVzLo', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'cheng'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Ngày Tháng Tươi Đẹp Trong Tay'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Lớn Rồi Còn Khóc Nhè', 'Show', 'Kết hợp', 'https://youtu.be/sin1VXIkyRA?si=Ld3XqB-bfRVBkvyQ', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ha-an-huy'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Lớn Rồi Còn Khóc Nhè'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Luôn Là Chính Con x Mẹ Yêu', 'Show', 'Kết hợp', 'https://youtu.be/AONWQlKghnM?si=fcyX5FGOD_gSFScG', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ha-an-huy'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Luôn Là Chính Con x Mẹ Yêu'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Hoài Niệm', 'MV', 'Kết hợp · Ra mắt 17/09/2026', 'https://youtu.be/uIzrMhm4TG4?si=8-uMs3mF_9ThwPF5', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Hoài Niệm'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Vết Thương', 'MV', 'Sáng tác · Ra mắt 24/09/2026', 'https://youtu.be/TVKMZebpLxg?si=At81KEM8YedayR-8', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ha-an-huy'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Vết Thương'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Từng Giây Đều Đáng Sống', 'Audio', 'Sáng tác · Ra mắt 01/10/2026', 'https://youtu.be/cV5eEAHyiEY?si=Yye1eoYv1CuL_LtH', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'nguyen-van-chung'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Từng Giây Đều Đáng Sống'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'CHỈ CÒN LẠI MỘT ÁNH SÁNG (Dạo Bước HongKong 1999 Cover)', 'Audio', 'Cá nhân · Ra mắt 07/10/2026', 'https://youtu.be/fPvHTtfPriI?si=seoZgbbWYRILxLRF', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'its-charles'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('CHỈ CÒN LẠI MỘT ÁNH SÁNG (Dạo Bước HongKong 1999 Cover)'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Giữa Tình Người Bao La', 'MV (Theme Song)', 'Kết hợp · Ra mắt 09/10/2026', 'https://youtu.be/DiPtMUpIfGE?si=OsicmjB_dcJnAftd', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Giữa Tình Người Bao La'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Giữa Tình Người Bao La', 'MV (Theme Song)', 'Kết hợp · Ra mắt 09/10/2026', 'https://youtu.be/DiPtMUpIfGE?si=OsicmjB_dcJnAftd', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'duy-khanh'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Giữa Tình Người Bao La'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Dưới Cờ Tổ Quốc Anh Về', 'MV', 'Sáng tác · Ra mắt 10/10/2026', 'https://youtu.be/sOZO8-ZF6Bk?si=ItYy2HYK_0kL_IpZ', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'nguyen-van-chung'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Dưới Cờ Tổ Quốc Anh Về'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Vẫn Ở Đây', 'MV', 'Kết hợp · Ra mắt 13/10/2026', 'https://youtu.be/qJn0uACPdG0?si=TN1sQib2r_lElhKI', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'cheng'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Vẫn Ở Đây'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Mùa Yêu Đầu (x Bảo Tín Minh Châu)', 'TVC', 'Cá nhân · Ra mắt 16/10/2026', 'https://youtu.be/PGd3Xc5AkdA?si=cQcVIzX_3Q1z5FEv', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dinh-manh-ninh'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Mùa Yêu Đầu (x Bảo Tín Minh Châu)'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Mê Món Việt, Mê Nhạc Việt, Mê Pepsi', 'TVC', 'Cá nhân · Ra mắt 16/10/2026', 'https://youtu.be/dKkhjVYOWLw?si=fvMYlH3qnxB134lJ', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ha-an-huy'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Mê Món Việt, Mê Nhạc Việt, Mê Pepsi'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'SPX - Đâu Cũng Ship - Sao Phải Xoắn', 'TVC', 'Kết hợp · Ra mắt 20/10/2026', 'https://youtube.com/shorts/52HqzLxIpCE?si=MTj1YfGA00kfe2yH', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ko'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('SPX - Đâu Cũng Ship - Sao Phải Xoắn'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'SPX - Đâu Cũng Ship - Sao Phải Xoắn', 'TVC', 'Kết hợp · Ra mắt 20/10/2026', 'https://youtube.com/shorts/52HqzLxIpCE?si=MTj1YfGA00kfe2yH', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'osad'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('SPX - Đâu Cũng Ship - Sao Phải Xoắn'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'SPX - Đâu Cũng Ship - Sao Phải Xoắn', 'TVC', 'Kết hợp · Ra mắt 20/10/2026', 'https://youtube.com/shorts/52HqzLxIpCE?si=MTj1YfGA00kfe2yH', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ho-dong-quan'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('SPX - Đâu Cũng Ship - Sao Phải Xoắn'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Một Tình Yêu', 'Single', 'Cá nhân · Ra mắt 20/10/2026', 'https://youtu.be/wCz3FQs4BEY?si=UYkQ6TG9Cc5jj_yz', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-vg'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Một Tình Yêu'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Em Tên Là Chi?', 'Single', 'Cá nhân · Ra mắt 20/10/2026', 'https://youtu.be/hkngcOUUqiQ?si=_7wJ7t86tpbpeCOd', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'its-charles'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Em Tên Là Chi?'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Như Một Người Rưng', 'Remake', 'Kết hợp · Ra mắt 28/10/2026', 'https://www.youtube.com/watch?v=hGu7BVQy5G0&list=RDMMhGu7BVQy5G0&start_radio=1', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ha-an-huy'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Như Một Người Rưng'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Như Một Người Rưng', 'Remake', 'Kết hợp · Ra mắt 28/10/2026', 'https://www.youtube.com/watch?v=hGu7BVQy5G0&list=RDMMhGu7BVQy5G0&start_radio=1', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-vg'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Như Một Người Rưng'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Như Một Người Rưng', 'Remake', 'Kết hợp · Ra mắt 28/10/2026', 'https://www.youtube.com/watch?v=hGu7BVQy5G0&list=RDMMhGu7BVQy5G0&start_radio=1', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'osad'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Như Một Người Rưng'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Như Một Người Rưng', 'Remake', 'Kết hợp · Ra mắt 28/10/2026', 'https://www.youtube.com/watch?v=hGu7BVQy5G0&list=RDMMhGu7BVQy5G0&start_radio=1', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ho-dong-quan'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Như Một Người Rưng'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'THẬP KỶ VINH QUANG (AOGW26 Theme Song)', 'MV (Theme Song)', 'Kết hợp · Ra mắt 29/10/2026', 'https://youtu.be/GTIQOzEYtwI?si=K2enroVQipJhM-zx', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-vg'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('THẬP KỶ VINH QUANG (AOGW26 Theme Song)'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Vì Anh Quá Đẹp Trai', 'Album Track', 'Sáng tác · Ra mắt 31/10/2026', 'https://youtu.be/_DDdTphLxKI?si=C7KhyNwfEjy3r3ou', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'mew-amazing'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Vì Anh Quá Đẹp Trai'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Thân Nam Nhi', 'Single', 'Cá nhân · Ra mắt 05/11/2026', 'https://youtu.be/GCFFfTUTPXI?si=W7RWEBh5Q7GuxPn4', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'cheng'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Thân Nam Nhi'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Nếu Em Không Ngại', 'MV Lyric', 'Feat · Ra mắt 07/11/2026', 'https://youtu.be/NVDLuqXg7JA?si=r6Cpwu1bOYspFWa9', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'osad'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Nếu Em Không Ngại'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Lời Ong Bướm', 'MV', 'Feat · Ra mắt 12/11/2026', 'https://youtu.be/sIibBF19M8s?si=rzdkAXJ5wxaAAdqe', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ha-an-huy'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Lời Ong Bướm'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Triệu Chứng Của Xinh Đẹp', 'MV', 'Sáng tác · Ra mắt 20/11/2026', 'https://youtu.be/XLS63tEedSg?si=2nPeb-Xatugsr9W-', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'its-charles'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Triệu Chứng Của Xinh Đẹp'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'tạnh mưa (duet ver)', 'MV', 'Feat · Ra mắt 20/11/2026', 'https://youtu.be/bnDHV5F_JAo?si=xm0BgZ1uqr0AJU2S', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-dung'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('tạnh mưa (duet ver)'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Không Muốn Thể Hiện', 'MV', 'Kết hợp · Ra mắt 22/11/2026', 'https://youtu.be/qYJhGQQKNeM?si=_kQfj6253SIW0HEc', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ko'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Không Muốn Thể Hiện'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Không Muốn Thể Hiện', 'MV', 'Kết hợp · Ra mắt 22/11/2026', 'https://youtu.be/qYJhGQQKNeM?si=_kQfj6253SIW0HEc', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'toki-thanh-tho'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Không Muốn Thể Hiện'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Em Múa Em Ca', 'Album Track', 'Sáng tác · Ra mắt 26/11/2026', 'https://youtu.be/lF2_WhjYV8Q?si=cVAE0a5IlmZ_n_pE', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'cheng'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Em Múa Em Ca'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Mời Em Đến Với Cuộc Đời', 'Album Track', 'Sáng tác · Ra mắt 26/11/2026', 'https://youtu.be/tjkQQfSbc4w?si=KvvRiak-S3LypJGF', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'cheng'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Mời Em Đến Với Cuộc Đời'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Ăn Cắp La Làng', 'Album Track', 'Sáng tác · Ra mắt 26/11/2026', 'https://youtu.be/SCEL_m_OIWc?si=DqIdk-y_TuqAMIZ9', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'cheng'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Ăn Cắp La Làng'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'COTA', 'MV', 'Feat · Ra mắt 26/11/2026', 'https://youtu.be/SdpKkbo_Aj0?si=uTpjEILIif5-u2jx', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'toki-thanh-tho'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('COTA'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, '‘BàiHátĐượcViếtBởi2500NgườiChengKhôngSửaChữNàoCóGìViếtĐó’', 'TVC', 'Kết hợp · Ra mắt 27/11/2026', 'https://youtu.be/P1dlJHA3FS8?si=T0cjq2ZTPaWDzxMw', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'cheng'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('‘BàiHátĐượcViếtBởi2500NgườiChengKhôngSửaChữNàoCóGìViếtĐó’'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'EP ''trái cây chín''', 'EP', 'Cá nhân · Ra mắt 03/12/2026', 'https://youtube.com/playlist?list=PLTIeEJUSVC_vQjsOCDcZrxolgWZcB1RV8&si=-cMJuER2wbvoBE9l', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thanh-duy'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('EP ''trái cây chín'''));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'vạn lời đắm đuối', 'Album Track', 'Kết hợp · Ra mắt 03/12/2026', 'https://youtu.be/GZBuf1dZPnE?si=0jksn2Xe9UYW_WmX', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-rob'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('vạn lời đắm đuối'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'vạn lời đắm đuối', 'Album Track', 'Kết hợp · Ra mắt 03/12/2026', 'https://youtu.be/GZBuf1dZPnE?si=0jksn2Xe9UYW_WmX', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thanh-duy'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('vạn lời đắm đuối'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Ốc Mượn Hồn', 'Phim điện ảnh', 'Diễn viên, Sáng tác nhạc phim · Ra mắt 05/06/2026', 'https://youtu.be/7hT-EBaqrAo?si=MvcMDMXLWi68e8F0', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'nguyen-van-chung'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Ốc Mượn Hồn'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Nghỉ Hè Sợ Nghỉ Hưu', 'Phim điện ảnh', 'Đạo diễn, biên kịch, nhà sản xuất, diễn viên · Ra mắt 21/08/2026', 'https://youtu.be/_gPgo3HQFGE?si=RPCXRZtQcaZ7pYXK', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'huynh-lap'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Nghỉ Hè Sợ Nghỉ Hưu'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Lên Hương', 'Phim điện ảnh', 'Diễn viên (Cameo) · Ra mắt 18/09/2026', 'https://youtube.com/shorts/JNEf_aefawo?si=QNJZfukt7iqBCXuB', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'bb-tran'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Lên Hương'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Trại Buôn Người', 'Phim điện ảnh', 'Diễn viên · Ra mắt 25/09/2026', 'https://youtu.be/xGiimAKN0TM?si=bLga6n2aWREXDaPQ', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'tung-mint'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Trại Buôn Người'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Quyết Cua Anh Này', 'Phim điện ảnh', 'Lồng tiếng · Ra mắt 02/10/2026', 'https://youtu.be/XKdEiTx9W68?si=bWL_LEbvmJv_LSs6', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'nguyen-van-chung'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Quyết Cua Anh Này'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Án Mạng Karaoke', 'Phim điện ảnh', 'Diễn viên · Ra mắt 30/10/2026', 'https://youtu.be/EaV-Pib3lME?si=DpRAxalM1CWY6PmB', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dai-nghia'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Án Mạng Karaoke'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Nếp Thờ Nhà Việt', 'Phim ngắn/TVC', 'Đạo diễn, biên kịch, nhà sản xuất, diễn viên · Ra mắt 24/11/2026', 'https://youtu.be/oINNkybn50g?si=7Ki3fA5VnGuO9ruJ', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'huynh-lap'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Nếp Thờ Nhà Việt'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Mẹ Mìn', 'Phim điện ảnh', 'Diễn viên · Ra mắt 02/12/2026', 'https://youtu.be/4rTkZ9HYSA8?si=lBmGFo3JPq0XqYl6', coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dai-nghia'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Mẹ Mìn'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Bạch Gia Sum Vầy 2', 'Phim chiếu mạng (OTT)', 'Diễn viên', null, coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ho-dong-quan'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Bạch Gia Sum Vầy 2'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Cậu Út Cậu Con Cúc', 'Phim chiếu mạng', 'Đạo diễn, biên kịch, nhà sản xuất, diễn viên · Ra mắt 2027', null, coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'huynh-lap'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Cậu Út Cậu Con Cúc'));
insert into public.artist_works (artist_id, title, type, note, source_url, sort_order)
select a.id, 'Đặc Công Rừng Sác', 'Phim điện ảnh', 'Diễn viên · Ra mắt 2027', null, coalesce((select max(sort_order) from public.artist_works where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'le-xuan-tien'
and not exists (select 1 from public.artist_works w where w.artist_id = a.id and lower(w.title) = lower('Đặc Công Rừng Sác'));

-- 4. Tiết mục: lời bài hát và link còn thiếu
update public.performances set lyrics = '[NHÓM ANH CHÀNG NHÀ BÊN]
Thức giấc, chợt em đi rồi
Mỗi tối, còn riêng anh thôi
Thế giới vẫn xoay, ngày cứ trôi
Giờ anh đã biết gỡ rối sợi dây tơ lòng
Lý trí dặn anh đừng nhớ mong
Đã đến lúc anh biết I gotta move on

[Verse 1]
[THÁI LÊ MINH HIẾU
Từ ngày ta xa rời, còn mình anh nơi đây ngồi
Con tim thôi rối bời, buồn nào rồi cũng sẽ vơi
Kỷ niệm qua đi rồi, trôi đi theo từng hạt mưa rơi
Còn mình anh thôi, còn mình anh thôi

[HOÀNG TÔN]
Dù biết hai ta không thể về bên nhau
Anh vẫn biết cách đưa mình vượt qua cơn đau
I''ma pop champagne xuyên cả màn đêm thâu
Woah-ooh-woah, let it go

[Chorus]
[OSAD]
Thức giấc, chợt em đi rồi
Mỗi tối, còn riêng anh thôi
Thế giới vẫn xoay, ngày cứ trôi
Giờ anh đã biết gỡ rối sợi dây tơ hồng
Lý trí dặn anh đừng nhớ mong
Đã đến lúc anh biết I gotta move on

[NHÓM ANH CHÀNG NHÀ BÊN]
I gotta move on, I gotta gotta move on
Woah-woah, oh-oh-oh-oh-oh
I gotta move on, I gotta gotta move on
Woo-hah-hah

[Verse 2]

[THÁI LÊ MINH HIẾU]
Gọi anh Thái Lê Minh Hiếu
Bước chân ra đường, gái mê anh không thiếu

[HOÀNG TÔN]
Còn anh tên là Nguyễn Hoàng Tôn
Để giọng anh mà rót mật vào tai thì miễn bàn luôn (Woah)

[OSAD]
Còn anh, Nam Quang Mai
Nói chuyện với anh là cười đến ngang mang tai
[NHÓM ANH CHÀNG NHÀ BÊN]
Đội anh gọi là H-O-T, bọn em nhìn thấy là cặp mắt no nê, yah

[Verse 3]
[OSAD]
Nhưng mà em ơi, mọi thứ về em, giờ anh đã quên tiệt
Từ cái nickname cho đến cái tên Việt
Quên luôn bản tình ca anh viết tặng cho em ngày tình ta xanh biếc
Đã từng gào thét ở trong những cơn mơ
Đã từng nhặt lá và đá cả ống bơ
Bởi vì giờ đây một mình thì anh vẫn ngon ơ
Bởi vì giờ đây anh đã quá quen với nỗi nhớ

[Bridge]
[HOÀNG TÔN - THÁI LÊ MINH HIẾU - NHÓM ANH CHÀNG NHÀ BÊN]
Đến để rồi lại đi, đến để rồi lại vội đi
Cất em vào những nghĩ suy
Nhớ rồi lại vội quên, nhớ để rồi lại vội quên
Những ngày còn bên em

[Chorus]
[NHÓM ANH CHÀNG NHÀ BÊN]
Thức giấc, chợt em đi rồi
Mỗi tối, còn riêng anh thôi
Thế giới vẫn xoay, ngày cứ trôi
Giờ anh đã biết gỡ rối sợi dây tơ lòng
Lý trí dặn anh đừng nhớ mong
Đã đến lúc anh biết I gotta move on

[NHÓM ANH CHÀNG NHÀ BÊN]
I gotta move on, I gotta move on
I gotta—, I gotta—
(One, two, three)
I gotta move on, I gotta move on
I gotta move on
I-I g-got m-move—
I gotta move on (Hey), I gotta move on (Oh)
I gotta move on
(One, two, three)
Yeah-y-yeah

[Chorus]
[NHÓM ANH CHÀNG NHÀ BÊN]
Thức giấc, chợt em đi rồi
Mỗi tối, còn riêng anh thôi
Thế giới vẫn xoay, ngày cứ trôi
Giờ anh đã biết gỡ rối sợi dây tơ lòng (Hey, hey)
Lý trí dặn anh đừng nhớ mong
Đã đến lúc anh biết I gotta move on

I gotta move on, I gotta gotta move on
Woah-woah, oh-oh-oh-oh
I gotta move on, I gotta gotta movе on
Woo-woo-hah-hah' where slug = 'move-on' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Verse 1: Thái VG, OSAD, Cheng, Neko Lê]
Trên vai anh mang theo lá cờ
Đam mê trong tim không thể xoá mờ
Đập tan đi tất cả nghi ngờ
Every year, I do it bigger (Hey)
Không có giấc mơ nào quá cỡ
Giới hạn tạo ra để phá vỡ
Kho báu còn chờ phía xa bờ
Nên không thể chợp mắt trước ba giờ (Ah)
Ta vò nát hàng trăm bản nháp
Để bây giờ phác lên những kiệt tác
Mồ hôi đổ như dòng thác
Thì ra là biện pháp tạo nên những trác tuyệt khác
Bao nhiêu năm, quanh ta không ai
Nay anh em ta qua chông gai
Đưa hai tay lên cao, we make it *vỗ tay* *vỗ tay*

[Verse 2: 14 Casper, Mew Amazing, Hô Đông Quan, Thái Lê Minh Hiếu, Đại Nghĩa]
Một mình một thương, một thân này can trường
Có lắm điều phi thường, chớp mắt thời cơ lại tới
Tổn thương thì thân này cũng đã quen rồi
Góc tối này quen rồi, chương hai đã đến hồi mới
Và bầu trời rộng lớn ấy cũng giống như hôm nào, call me by fire
Con tim ta đang bùng cháy
Ta kéo trời lên bằng tay
Bình minh rực rỡ từ đây
Vạn vật đổi thay khi ta bước qua

[Pre-Chorus: Duy Khánh, BB Trần, Lê Xuân Tiền, Hoàng Rob]
Ta bước qua cánh cửa mới
Vượt qua giông tố, trùng khơi
Cùng vươn mình qua tầng mây xanh
Tìm ngọn lửa mặt trời
Ta bước qua những ranh giới
Tận cùng đường biên thế giới
Nơi đam mê dẫn lối

[Chorus: Đinh Mạnh Ninh, Trịnh thăng Bình, Thanh Duy, Jun Phạm]
Nếu như ngày mai chỉ còn lại
Giá băng và hoang vu tăm tối
Nói đi, liệu trong ta còn gì?
Khi giấc mơ lụi tàn
Mọi thứ đã muộn màng
Vượt ngàn chông gai
Tái sinh và không quay đầu lại
Bước đi và không còn sợ hãi
Tái sinh để thấy ta tồn tại
Không thể quay đầu lại
Ta sẽ không ngần ngại
Vượt ngàn chông gai

[Verse 3: Thơm (Da LAB), Thỏ(Da LAB), Tùng Mint, Phùng Minh Cương, K.O, Toki Thành Thỏ]
Chông gai đã quen rồi, nhanh chân lên thôi
Hạt mầm ngày nào giờ đâm chồi, vươn đi muôn nơi
Nếu không thể nói hết bằng lời, ta dùng tới tay chân bè phối
Nhờ tới cả trăm ngàn người, mời vào chơi
Yeah, you know Vietnamese, we trông ngầu
Dù là bất cứ nơi đâu, luôn ngẩng đầu
Một dòng máu nóng lan tỏa khắp năm châu
Từ lửa khói và những vết thương sâu
Sinh ra đã là kẻ bất khuất
Sợ gì hơn thua hay là mất chất

[Pre-Chorus: Vương Anh Tú, Nguyễn Văn Chung, Dũng DT, Thuận Nguyễn]
Ta bước qua cánh cửa mới
Vượt qua giông tố, trùng khơi
Cùng vươn mình qua tầng mây xanh
Tìm ngọn lửa mặt trời
Ta bước qua những ranh giới
Tận cùng đường biên thế giới
Nơi đam mê dẫn lối

[Chorus: IT''S CHARLES., Hà An Huy, Will & Huỳnh Lập]
Nếu như ngày mai chỉ còn lại
Giá băng và hoang vu tăm tối
Nói đi, liệu trong ta còn gì?
Khi giấc mơ lụi tàn
Mọi thứ đã muộn màng
Vượt ngàn chông gai
Tái sinh và không quay đầu lại
Bước đi và không còn sợ hãi
Tái sinh để thấy ta tồn tại
Không thể quay đầu lại
Ta sẽ không ngần ngại
Vượt ngàn chông gai

[Breakdown: All]
Chông gai (Oh-oh, oh-oh-oh-oh-oh)
(Oh-oh, oh-oh-oh-oh-oh)
Chông gai (Oh-oh, oh-oh-oh-oh-oh)
(Oh-oh, oh-oh-oh-oh-oh)
Chông gai, chông gai, chông gai
Chông gai, chông gai, chông gai

[Bridge: Hoàng Dũng, Đông Hùng, Hoàng Tôn, All]
Ngàn vì sao kia đang nhắc tên ta, in trên bầu trời bao la
Ngàn vì sao kia mang theo khát vọng đến nơi xa
Liệu ta sẽ để cho thời gian chôn vùi
Mặc cho tháng năm sẽ tàn phai mãi mãi?
Ngàn chông gai, một giấc mơ
Vượt ngàn chông gai

[Chorus: All]
Nếu như ngày mai chỉ còn lại
Giá băng và hoang vu tăm tối
Nói đi, liệu trong ta còn gì?
Khi giấc mơ lụi tàn
Mọi thứ đã muộn màng
Vượt ngàn chông gai
Tái sinh và không quay đầu lại
Bước đi và không còn sợ hãi
Tái sinh để thấy ta tồn tại
Không thể quay đầu lại
Ta sẽ không ngần ngại
Vượt ngàn chông gai

[Outro: All]
(Woah-oh, oh-oh-oh-oh-oh)
(Woah-oh, oh-oh-oh-oh-oh)
Vượt ngàn chông gai
(Woah-oh, oh-oh-oh-oh-oh)
(Woah-oh, oh-oh-oh-oh-oh)
Vượt ngàn chông gai' where slug = 'hoa-tam' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set karaoke_url = 'https://youtu.be/4MUuj5Q2Wy4?si=rgTYqlupT7zVFV5M' where slug = 'hoa-tam' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = 'Ừ thì, anh rất tốt nhưng than ôi
Ừ thì, em rất tiếc đấy
Chẳng ai mong chạy trốn theo ai mà sao cứ thế?
Hi, guess who''s back? Mew Amazing

Oh, bao lâu nay, em mất phanh
Em chỉ cần người đêm ngày dỗ dành
Anh chỉ là người yêu cũ chiết cành
Oh my God, chắc là cũng đành
Ooh, sao anh buồn thế?
Yêu người không yêu mình, nghe đau lòng thế
Giống như là chuyển dấu đổi vế
Nên là over, game over
Định kiếm nhà em thì sáp nhập, không biết ở đâu, ah
Thì thôi chuyện đôi mình sắp nhạt, vậy chắc là anh chẳng cần nữa
Oh, anh ấy rất tốt nhưng cũng rất tiếc
Oh, ya-ya-ya
Oh, yêu đương gì đâu, chỉ thấy lưng nhau
Oh, ya-ya-ya
Oh, đêm đêm từng đêm, anh luôn loay hoay câu hỏi vì sao, vì sao
Lòng như sét đánh ngang trời

Chàng trai vội đem lòng mình từ lâu chưa nói
Đem tình yêu vào thư từ lâu anh đã yêu em
Ký tên tình yêu gửi trọn cho em như thế
Trên đầu thư còn ghi ngày buồn tháng nhớ năm thương
Cô ấy hồi hương, tìm anh nói cho trọn lời
Em biết từ lâu, lòng anh gió mưa tơi bời
Vậy thì sao lòng em dửng dưng, lạnh lùng như thế?
Cô nhìn anh rồi phân vân, hmm

Ừ thì, anh rất tốt nhưng than ôi
Ừ thì, em rất tiếc đấy
Chẳng ai mong chạy trốn theo ai nhưng tình yêu là như thế đấy
Ừ thì, anh rất tốt nhưng than ôi
Ừ thì, em rất tiếc đấy
Chẳng ai mong chạy trốn theo ai mà sao—
(Woah-ooh-woah-ooh-woah-oh-oh)
Ừ thì sao ý nhờ? (Woah-ooh-woah-ooh-woah-oh-oh)
Ừ thì sao ý nhờ? (Woah-ooh-woah-ooh-woah-oh-oh)
Ừ thì sao ý nhờ? (Woah-ooh-woah-ooh-woah-oh-oh)

Ừ thì, anh rất tốt, oh
Ừ thì, anh rất tốt
Hey, ừ thì, anh rất tốt
Lên nào
Ừ thì, anh rất tốt

[Violin Solo]

Ừ thì, anh rất tốt nhưng than ôi
Ừ thì, em rất tiếc đấy' where slug = 'u-thi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Bước chân vào đời, ta có đam mê cùng bao ước mơ
Dẫu chăng toàn là mơ ước ngây thơ
Mong sao một ngày vươn tới tương lai
Thành công với bao công danh, tiền tài ta nắm trong tay
Ôi, thật trong sáng
Có kinh nghiệm đâu mà tính toán
Nhưng đời toan tính làm cho chúng ta bừng tỉnh
Rồi ta đành lùi bước trước tinh thần quá nhiều vết xước
Thôi bỏ qua những mơ ước (Haiz)
Sóng xô cuộc đời, ta mãi lo sao đầy ba bữa cơm
Lấy đâu thì giờ mơ ước với ước mơ
Mấy trăm miệng đời thêm thắt, nói vô rồi lại nói ra
Nói ta mọc sừng, vươn cánh, thêm nanh (Grrah)

Ôi, cớ sao mà trong cõi ta bà
Lòng người sao sợ quá? (Sợ quá)
Ôi, cớ sao mà chông gai khắp nơi à
Rồi ta mau mau vượt qua
(Let''s go)

Rồi chính ta tìm về tin yêu, tìm về đam mê
Không quan tâm những khen chê
Từ đó ta làm lại tương lai, vượt ngàn chông gai
Đau thương ta cứ bỏ lại
Rực rỡ là hành trình mà ta qua những lần mình thăng hoa
Yêu thương luôn ở đây mà (Chứ còn gì nữa)
Từ đó bao giận hờn cho qua, lòng đầy hoan ca
Cho bao mơ ước bay xa

Làm được nha
Làm được nha
Phải làm được nha
Hổng có bỏ, nghe chưa?

Ta bước vào đường đời ào ào
Vượt nắng, vượt gió, vượt những cơn mưa rào
Vượt ngàn giông tố, vượt ngàn chông gai
Cứ thử vượt qua hết để ta biết ta là ai
Đời có lúc khóc, lắm lúc rất hài
Lúc vui như đứa nhóc, lúc khóc lóc khi thất bại
Lúc thì trai, lúc thì gái
Ai nói gì nói, miễn ta biết ta là ai' where slug = 'lam-duoc-nha' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Đi vô, đi ra, đi vô, đi về
Đi vô, đi ra, đi vô, đi về
Đi vô, đi ra, đi vô, đi về
Đi vô, đi ra, đi vô, đi về

Cớ sao buồn này, Kim?
Cớ sao sầu này, Kim?
Ai thương em hơn anh mà tìm?
Cớ sao hoài này, Kim?
Có biết cho lòng anh
Đã mơ từng phút vui buồn cùng em?

Đời còn lắm chuỗi ngày sầu lo
Tình là những bến bờ mộng mơ
Em như hoa nở trong mùa mưa
Sống giữa khi trời đất giông tố
Anh đem yêu thương xoá muôn áng mây mờ

Cớ sao buồn này, Kim?
Cớ sao sầu này, Kim?
Khi yêu nhau, tuy xa mà gần
Cớ sao hoài này, Kim?
Hãy sống cho tình yêu
Sống trong mộng thắm
Khi tuổi còn xanh, ayy

Đi vô, đi ra, đi vô, đi về
Đi vô, đi ra, đi vô, đi về
Đi vô, đi ra, đi vô, đi về
Đi vô, đi ra, đi vô, đi về

Đời là những chuỗi ngày sầu lo (Mặc kệ sầu lo)
Tình là những bến bờ mộng mơ (Ok baby)
Em như hoa nở trong mùa mưa
Sống giữa khi trời đất giông tố
Anh đem yêu thương xoá muôn áng mây mờ

Ai thông minh hơn ta?
Không ai thông minh hơn
Ta đây quá thông minh
Vì ta có một chân tình
Ai thông minh hơn ta nà?
Không ai thông minh hơn
Ta đây quá thông minh
Vì ta có một chân tình
Hãy sống cho tình yêu
Sống trong mộng thắm
Khi tuổi còn xuân, yah' where slug = 'kim' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Intro: Mew Amazing & Đại Nghĩa]
Ooh-ah
Huh, yah (Cha-cha-cha)
Let''s go (One, two, three, four)

[Verse 1: Đại Nghĩa & Mew Amazing]
Một nụ hồng, một nụ hồng tặng cho mắt nai
Em thơ ngây bước đi trên con đường về
Một nụ hồng, một nụ hồng tặng cho mắt nai
Trông xinh xinh, em thướt tha màu áo trắng tinh
Mới có hôm nào, em còn thơ ngây
Bước trên con đường quen thuộc tới trường
Thế nhưng bây giờ, em đã khôn lớn
Và đáng yêu, đáng yêu, đáng yêu

[Verse 2: Huỳnh Lập & Đại Nghĩa]
Từng nhịp, từng nhịp, từng nhịp theo bước chân
Em tung tăng hát ca trên con phố này
Để một người, một người ngồi mãi thẩn thờ
Và ngày ngày đợi chờ bóng em đi qua
Mới có hôm nào, em còn nơi đây
Thế nhưng bây giờ, em đã xa rồi
Vì sao lại để tôi một mình
Mãi ngồi nơi đây chờ bóng ai-ai-ai-ai?
(Hát lên nào)

[Chorus: Huỳnh Lập, Đại Nghĩa & Mew Amazing]
Mắt nai ơi, xin đừng đi nhé em
Mắt nai ơi, xin đừng xa cách tôi
Dù cho ngày tháng có đi qua
Có những phong ba
Tôi vẫn ngồi mãi nơi đây
Mắt nai ơi, xin đừng đi cha-cha
Hát vang lên oh-la-la-cha-cha
Nào ta cùng bước cha-cha-cha
Nào ta cùng hát cha-cha-cha
Cùng vui ngày tháng mộng mơ

[Verse 3: Mew Amazing, Đại Nghĩa & Huỳnh Lập]
Không có nghe cái gì hết á, giờ nói lại nà
Anh ấy hơn anh sao? Anh ấy tuy trông hơi cao cao
Nhưng văn anh ấy nghe hơi sao sao
Nghe hơi giống như chuông xe đạp *ting* *ting*
Em bé xinh như hoa, em khiến tim anh đi Rumba
Hay quá đôi ta cha-cha-cha
Cho anh ôm em luôn không thả
Cảm thấy muốn yêu anh, say yeah-yeah
Cảm thấy muốn yêu anh, say yeah-yeah
Oh, cảm thấy muốn bên anh, say yeah-yeah
Cảm thấy muốn bên anh, say yeah-yeah
Người vừa duyên và có tầm là có tâm và có tiền
Vừa ó đăm mà cũng hiền
Nàng có ưng thì hỏng phiền mà cho anh xin cái số điện thoại với cái địa chỉ VNeID, size quần, size áo, size chân, lông mi
Anh đưa em vào nhịp điệu ây cha-cha-cha

[Interlude: Đại Nghĩa]
Em xinh tươi như bông như hoa
Cho ai kia ngất ngây tâm hồn
Một ngày nhớ, một ngày mong
Đêm lại về thao thức bâng khuâng
Con tim ai khát khao đợi chờ
Trong cõi lòng ôm mối tương tư
Cô bé ơi, cô bé ơi, cô bé ơi là cô bé ơi
Cô bé ơi

[Bridge: Đại Nghĩa, Mew Amazing & Huỳnh Lập]
Lên là lên, là lên, là lên
Lên cái gì, là lên cái gì?
Lên cái gì, là lên tone (Hey)
Nghĩa, Lập, Mew
Mình cùng hát, cùng cha-cha

[Chorus: Đại Nghĩa, Mew Amazing & Huỳnh Lập]
Mắt nai ơi, xin đừng đi nhé em
Mắt nai ơi, xin đừng xa cách tôi
Dù cho ngày tháng có đi qua
Có những phong ba
Tôi vẫn ngồi mãi nơi đây
Mắt nai ơi, xin đừng đi cha-cha
Hát vang lên oh-la-la-cha-cha
Nào ta cùng bước cha-cha-cha
Nào ta cùng hát cha-cha-cha
Cùng vui ngày tháng mộng mơ

[Outro: Đại Nghĩa, Mew Amazing & Huỳnh Lập]
Đừng đi em nhé
Ô-la, ô-cha-cha-cha
Chờ anh theo với
Ô-la, ô-cha-cha-cha, cha-cha-cha' where slug = 'mat-nai-cha-cha-cha' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Verse 1]
Ánh mắt không rời
Với những bối rối như không mời
Vì có một người là anh ở trên đời
Biến hóa khôn lường
Khó thế mà anh cũng làm được
Thì nói gì là việc gây nhớ thương

[Chorus]
I''m a trouble, trouble, troublemaker
Người khiến em cuồng quay trong mỗi cơn mơ
Làm trái tim phải rối tung lên trong nghi ngờ
Đây có chắc là thứ em mong chờ?

[Verse 2]
Trên môi em là Gucci Rouge
Anh tặng em mùa thu khi mà ta vừa quen
Theo đôi chân cùng đi vi vu
Em thật wonderful, rơi vào wonderland
Đôi tai rót mật
Điều gì làm em tin anh đang nói thật
Mới nhắm mắt nhấp môi
Đã quá đắm quá đuối mất rồi!

[Chorus]
I''m a trouble, trouble, troublemaker
Người khiến em cuồng quay trong mỗi cơn mơ
Làm trái tim phải rối tung lên trong nghi ngờ
Đây có chắc là thứ em mong chờ?

[Bridge]
Là lỗi do anh không phải vì em đâu nhé
Chẳng thấy anh đâu mong không làm em rơi lệ
Là lỗi do anh không phải vì em đâu nhé
No no no' where slug = 'rac-roi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Người hãy cứ bước trên con đường dài
Riêng em đã chọn
Người hãy xóa hết bao nhiêu ngọt ngào
Mà ta đã từng
Vì anh chẳng cho em được điều em muốn
Vì anh chẳng thể giữ em bên mình
Thì xin hãy rời xa

Không còn thương thì thôi, không cần môi kề môi
Cứ mặc nhau vậy thôi em đi đi
Chẳng còn như ngày thơ, qua rồi những mộng mơ
Cố hàn gắn vụn vỡ thêm chia ly
Tháng năm ấy phai tàn cùng nỗi đau em không màng
Vậy thì giờ đừng nói chi

Người hãy cứ bước trên con đường dài
Riêng em đã chọn
Người hãy xóa hết bao nhiêu ngọt ngào
Mà ta đã từng
Vì anh chẳng cho em được điều em muốn
Vì anh chẳng thể giữ em bên mình

Đừng cố níu kéo nữa
Chỉ làm tình ta thêm dối gian
Đừng cố nắm lấy yêu thương nhạt nhòa
Sau bao dỗi hờn
Còn đâu những đam mê
Ngày còn yêu dấu?
Còn đâu khi trái tim em đổi thay?
Thì xin hãy rời xa' where slug = 'xin-hay-roi-xa' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Verse]
Những đoạn đường mình đi qua chỉ còn lại nỗi xót xa
Chỉ đến đây thôi mặn đắng đôi môi của tôi
Sẽ chẳng còn ngày bên nhau biết được từ khi bắt đầu
Người hãy khóc lên đi đừng cố mạnh mẽ làm chi
Người anh từng yêu giờ đang ở nơi xa
Mình đã cố gắng để chẳng chơi vơi và
Em rời xa rồi
Em rời xa rồi
Nơi mà
Ta đã khóa môi
Ta đã khóa môi
Nơi mà em và anh vượt bao ngày tháng buồn vui mà ta đã qua
Em trót buông lời nói chua chát lạnh lẽo cùng ánh mắt xa lạ
Câu ca chia xa sao lại vội vàng quá
Hãy khóc trên vai của anh trước khi mà ta rời xa em nhá

[Chorus]
Hãy khóc trên vai anh ngày mình chia tay
Hãy nhắn tin cho anh khi em thấy buồn
Đừng nói cho ai nghe mình đã chia đôi
Đừng để son môi em nhoà và mỗi khi anh xem
Đừng đứng dưới cơn mưa ngoài trời bão tố
Đừng cố uống cho say em không như vậy
Hãy kể cho anh nghe điều gì làm em yếu đuối
Và dẫu chẳng còn là tình yêu' where slug = 'hay-khoc-tren-vai-anh' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Intro]
Chỉ cần ta vẫn đứng nơi đây chờ em
Chờ vòng tay ngóng đôi môi mềm
Chỉ cần ta vẫn đứng nơi đây lặng im
Từng giây từng phút
Chỉ cần ta vẫn đứng nơi đây chờ em
Chờ tình yêu ghé qua êm đềm
Để ngày mai em chợt đến như giấc mộng bao đêm

["Điều Gì"]

[Chorus]
Người hãy nói cho anh những gì đã làm em khó quên
Có thể cho anh được một câu trả lời?
Hãy nói anh nghe những gì đã làm em đổi thay
Là những phút say trong bài nhạc không rõ lời?

[Verse]
Nước mắt lăn dài trên má, phố xá buốt giá em không còn ai
Cất hết ưu phiền, đanh đá, chỉ khiến nỗi nhớ kia nhân thành hai
Chấm dứt chuyện này là đúng, lại khiến anh muốn được thêm lần sai
Yeah I know chuyện mình chấm dứt ngay lúc em nói em không cần ai
Từ đầu chuyện mình rất khác
Nụ cười người ngày còn chất phác
Giờ nhạt nhòa và mùi rượu nồng nàn này đã lấn át
Tình mình dần dà thất thoát
Không còn đắm say như khi ngày mà ta bắt đầu
Như một bức tranh tươi xanh giờ dần phai mất màu
Nhặt lại từng phần kí ức
Rụng rời và nhiều vết nứt
Đang say trong tình yêu đột nhiên lại bị đánh thức
Tuyệt vọng, dại khờ đến mức
Rơi vào hố sâu tận cùng của cả hai thái cực
Thiên đàng vỡ ra hai ta đang chìm trong đáy vực

[Chorus]
Người hãy nói cho anh những gì đã làm em khó quên
Có thể cho anh được một câu trả lời?
Hãy nói cho anh nghe những gì đã làm em đổi thay
Là những phút say trong bài nhạc không rõ lời?' where slug = 'dieu-gi-noi-ta-cho-em' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Verse 1]
[WILL]
Giữa bóng tối nơi căn phòng chỉ hai ta bên nhau uh
Em nhẹ nhàng bước đến, em nhẹ nhàng bước đến

[HỒ ĐÔNG QUAN]
Và bờ môi ấy cứ cắn chặt lấy anh trong đêm thâu uh
Em để lại dấu vết yeah

[TOKI THÀNH THỎ]
Và giờ đây anh và em là ai
Hãy nhẹ nói vào tai của anh này (Của anh này)
Oh baby (Oh baby)

[K.O]
Này người ơi không cần phải chờ lâu
Anh xin đáp ứng hết điều em sắp yêu cầu
Woah-oh

[WILL]
Yeah you''re sexy with your body
Driving me crazy

[NHÓM TÌNH ĐẦU RỰC CHÁY]
Anh đưa đôi tay em hôn lên đôi môi đêm nay sẽ không có lối về, yah

[TOKI THÀNH THỎ]
Cứ thế men say sẽ đưa hai ta vào trong giấc mơ

[Chorus]
[K.O]
Một hai ba hãy đếm xem đêm nay đôi ta mất bao lâu
Giờ giây và phút để nhìn vào đôi mắt nhau, oh

[HỒ ĐÔNG QUAN]
Một hai ba hãy nói em yêu anh trong vòng tay nồng nàn
Oh my love, woah
Và tối nay anh chỉ mơ
Mơ, mơ, mơ, mơ

[NHÓM TÌNH ĐẦU RỰC CHÁY]
Tối nay anh chỉ-
Mơ, mơ, mơ, mơ, mơ

[Verse 2]
[HỒ ĐÔNG QUAN]
Do you want me baby?
Khi bọn anh xuất hiện thì everybody gonna go crazy
From head to toes just tell me what you want
Em chọn bờ môi còn bàn tay để lên vai anh

[K.O]
Anh không biết mình đang lạc trôi
Vì nhìn vào môi mắt hay là làn môi
Thật sự bình tĩnh giữ khoảng cách khuyên tâm trí đừng vội vàng
Đêm nay sẽ thật nhẹ nhàng rồi cùng nàng chìm trong đắm đuối

[Chorus]
[WILL]
Một hai ba hãy đếm xem đêm nay đôi ta mất bao lâu
Giờ giây và phút để nhìn vào đôi mắt nhau, oh

[TOKI THÀNH THỎ]
Một hai ba hãy nói em yêu anh trong vòng tay nồng nàn
Oh my love, woah
Và tối nay anh chỉ mơ, mơ, mơ, mơ, mơ

(Chỉ làm hại cho đôi bên)' where slug = 'cham-lan-moi-em' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Hãy nghe bản tình ca không tên mà anh viết
Bao lời dành riêng cho em chỉ anh biết
Nơi những ngôi sao ngủ yên
Bản tình ca không tên

Dù cho ngày mai tương lai chẳng ai thấy
Em vẫn như xưa và chẳng hề đổi thay
Luôn luôn bên anh tay trong tay
Giữ giấc mơ của ta vẹn nguyên như ngày đầu tiên

Ngoài kia biển khơi còn muôn ngàn sóng gió
Nơi đây an yên cho anh chút quay về
Bừng sáng lên trong màn đêm
Là ánh sao chỉ đường trong bóng tối bao người vẫn đi tìm

Hãy nghe bản tình ca không tên mà anh viết
Bao lời dành riêng cho em chỉ anh biết
Nơi những ngôi sao ngủ yên
Nơi giấc mơ kia dài thêm

Giống như một bông hoa mang hương vào trong gió
Em là mọi điều yêu thương mà anh có
Cho ánh nắng kia rực lên
Bản tình ca không tên

Từ nơi ấy cất lên
Từng thanh âm anh luôn kiếm tìm
Một nơi để anh dành trọn cuộc đời bên em

Hãy nghe bản tình ca không tên mà anh viết
Bao lời dành riêng cho em chỉ anh biết
Nơi những ngôi sao ngủ yên
Nơi giấc mơ kia dài thêm

Giống như một bông hoa mang hương vào trong gió
Em là mọi điều yêu thương mà anh có
Cho ánh nắng kia rực lên
Bản tình ca không tên' where slug = 'ban-tinh-ca-khong-ten' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Verse 1]
Liệu niềm đau có hết trong trái tim này?
Liệu niềm vui có đến khi giấc mơ tan?
Dẫu cho đôi lần mình không thể quên
Cũng vui đôi lần tạm thôi cũng vui
Dù cho ta cố gắng bao lâu mỏi mòn
Thì tình yêu này cũng không nên đâu em
Phút giây ta nhận được ra nỗi đau
Cũng chính là ngày mà ta biết yêu

[Chorus]
Mặc kệ anh quay đi, mặc kệ anh yếu đuối
Tràn giọt cạn lòng nhau và chuyện tình mình về sau
Anh không chắc đâu em, anh đã cố yêu em dù sai bao lần
Bấy nhiêu lần
Và rồi trong đêm thâu, giờ này em đi đâu?
Để lại một mình anh và chuyện tình mình về sau
Anh không chắc đâu em
Anh đã cố yêu em dù sai bao lần
Bấy nhiêu lần huh-ah-huh

[Verse 2]
Hai trái tim cùng đóng lại xoay bước tâm can
Cho bớt đau tiềm thức bởi câu nói buông lơi
Nhìn về phía em trong lòng xót xa
Rồi nhìn lại phía anh không thể nói ra
Xin lỗi em vì những điều chưa biết nên làm sao
Anh vẫn nơi tiềm thức của đôi chúng ta ngày cũ
Giá băng lời hẹn ước anh đi lạc
Trong suy tư đôi mắt sâu thẳm trong băng giá, ah

[Chorus]
Mặc kệ anh quay đi, mặc kệ anh yếu đuối
Anh không chắc đâu em, anh đã cố yêu em dù sai bao lần (Bấy nhiêu lần)
Và rồi trong đêm thâu, giờ này em đi đâu?
Để lại một mình anh và chuyện tình mình về sau
Anh không chắc đâu em
Anh đã cố yêu em dù sai bao lần
Bấy nhiêu lần huh-ah-huh' where slug = 'nhuc-tiem-thuc' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Pre-Chorus]
Chưa một lần anh hết thắc mắc sao em lìa xa anh này
Để tiếp tục con đường yêu bên cạnh người ấy
Chưa bao giờ anh ngưng suy nghĩ anh đã làm sai điều gì
Hay là còn điều gì anh chưa bằng người ấy?

[Chorus]
Người ấy có tốt với em yêu em như anh đã từng yêu?
Người ấy có biết tính em hay trách móc thích nuông chiều?
Anh nhớ em nhiều, anh nhớ em nhiều
Sao để lòng vơi bớt đi bao đêm đợi mong?
Người ấy có lớn tiếng hay luôn khiến em đau buồn không?
Người ấy có biết quý em hay yêu thương em thật lòng?
Anh nhớ em nhiều, anh nhớ em nhiều
Sao cho lòng vơi bớt đi nỗi buồn, nỗi đau trong lòng anh

[Verse]
Âm vang nơi xa quãng đường dài còn nhiều phiền hoài phía trước
Râm ran trong tim vuốt nước mắt, mạnh mẽ một mình ta bước
Bão tố sóng gió là gì khi ta mới chính là điều diệu kì
Những phũ phàng này cũng chỉ khiến ta thêm vững vàng
Không gian đêm nay hãy giữ lấy vì chỉ một mình ta thấy
Cảm xúc hôm nay mới chính là điều mình đang nhìn thấy
Hãy khóc hết nỗi lòng này
Xoá hết xoá hết nỗi buồn này một lần vì ta' where slug = 'nguoi-ay' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Đấy, vỡ tan là như thế đấy
Mới ước mơ thật nhiều, mộng mơ thật nhiều
Đến khi thì vội vã, vội vàng đổi thay. Nhanh hơn một mũi tên bay
Rồi lao thẳng đến, thẳng đến, thẳng đến tim tôi

Đấy, đắng cay là như thế đấy
Mới đó vẫn là mình, hạnh phúc của mình
Đến nay thành của người khác
Lặng nhìn cơn mưa cuốn trôi đi giọt lệ tôi chưa?
Để ánh mắt ấy đốt cháy nỗi nhớ trong tôi

Nỗi đau là từng ngày tự lừa mình không sao
Từng ngày tự dặn mình sẽ qua rất mau
Tự vùi lấp nỗi cô đơn sâu
Tự khâu vá con tim vốn đang nhiều niềm đau
Giờ còn lại gì ngoài đôi môi
Nồng nàn dịu dàng người bên ai đấy thôi
Chẳng phải, chẳng phải tôi

Em quay lưng đi đường mưa còn riêng tôi
Bao lời hứa còn trên môi
Câu chuyện xưa đành chia đôi
Những mộng ước dần phai phôi
Bao nhiêu năm ta bên nhau vui buồn
Ngỡ rằng sẽ đi cùng đến cuối đường
Nhưng chỉ chớp mắt những ánh sáng bỗng chốc tắt
Rồi màn đêm ập đến hạnh phúc chợt mất
Tôi lang thang nơi không gian kiếm tìm em khi đông sang
Mong chờ chân trời kia đến lúc hửng sáng
Những quảng trường rộng thênh thang, những mảnh vỡ mà em mang
Khiến bên trong tôi giờ đây là những khoảng trống buồn mênh mang
Quên đi những khoảnh khắc làm ta ngỡ ngàng
Tiếp tục bước dù cho lỡ làng
Những ngày mai là không dễ dàng
Tưởng mãi mãi nhưng rồi vỡ tan, yeah

Vì nỗi đau là từng ngày tự lừa mình không sao
Từng ngày tự dặn mình sẽ qua rất mau
Tự vùi lấp nỗi cô đơn sâu
Tự khâu vá con tim vốn đang nhiều niềm đau
Giờ còn lại gì ngoài đôi môi
Nồng nàn dịu dàng người bên ai đấy thôi
Chẳng phải, chẳng phải tôi

Ai đi mang theo niềm vui?
Ai đi mang theo tiếng cười?
Để lại những cay đắng u sầu
Để tôi khóc với những đêm thâu

Ai đi mang theo tình tôi?
Mang luôn em đi mất rồi
Chẳng phải, chẳng phải thế đâu, oh

Nỗi đau là từng ngày tự lừa mình không sao
Từng ngày tự dặn mình sẽ qua rất mau
Tự vùi lấp nỗi cô đơn sâu
Tự khâu vá con tim vốn đang nhiều niềm đau
Giờ còn lại gì ngoài đôi môi
Nồng nàn dịu dàng người bên ai đấy thôi
Chẳng phải, chẳng phải tôi' where slug = 'vo-tan' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Từng chiều anh trông ngóng
Vẫn đó nơi hàng cây già
Đợi nhau vu vơ, anh mang tên em trong giấc mơ
Rồi mùa thi chợt đến
Bồi hồi nhìn phượng rơi
Đợi chờ một chút mưa cho đôi mình
Được đứng bên nhau thật lâu

Thấp thoáng thấy bóng em ngoan hiền
Tim anh lặng giữa phố đông người
Ngập ngừng trên môi không nói ra
Ngày nào nụ cười em bé thơ
Bên em, bạn bè cùng tới lớp
Giờ chờ em đã lớn xinh

Một lần bên em hát
Nắng gió sân trường vui đùa
Ngồi tựa vai nhau, anh đưa em qua bao con phố (anh đưa em qua bao con phố)
Và anh nói thật dịu dàng rằng đã yêu rất lâu rồi
Nụ cười em cho anh ngàn mơ ước

Từng chiều anh trông ngóng
Vẫn đó nơi hàng cây già
Đợi nhau vu vơ, anh mang tên em trong giấc mơ
Rồi mùa thi chợt đến
Bồi hồi nhìn phượng rơi
Đợi chờ một chút mưa cho đôi mình
Được đứng bên nhau thật lâu

Giờ trên từng bước chân cuộc đời
Anh đã có một người để ngóng trông
Em đã nhìn thấy anh trong đời
Nhìn thấy anh và sẽ bên người mãi mãi

Một lần bên em hát
Nắng gió sân trường vui đùa
Ngồi tựa vai nhau, anh đưa em qua bao con phố, woah-ooh-woah
Và anh nói thật dịu dàng rằng đã yêu rất lâu rồi
Nụ cười em cho anh ngàn mơ ước

Từng chiều anh trông ngóng
Vẫn đó nơi hàng cây già
Đợi nhau vu vơ, anh mang tên em trong giấc mơ
Rồi mùa thi chợt đến
Bồi hồi nhìn phượng rơi
Đợi chờ một chút mưa cho đôi mình
Được đứng bên nhau thật lâu' where slug = 'xe-dap' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set karaoke_url = 'https://youtu.be/qOhe_T4w4-U' where slug = 'xe-dap' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = '[Verse 1]

Em tôi đôi mươi như nụ hồng thật tươi
Nghe trong xanh quanh nơi em cất tiếng cười
Em tôi hân hoan trong cuộc tình đầu tiên
Tưởng đời sẽ trôi êm nên em biết đâu muộn phiền
Nhưng yêu đương vẫn khó ngờ như mọi khi
Ngày vui tàn canh, người ta bỏ em ra đi
Em tôi đôi mươi đóng chặt cửa con tim
Em như con thuyền bé chưa va sóng đã chìm

[Chorus]
Em ơi em, sáng sớm vui kia sẽ không đến đâu
Nếu em ôm đêm buồn thêm lâu
Em lưu chi ưu tư sau đôi mắt nâu?
Em tiếc chi vài câu nhạc sầu?
Mơ chi mai ta sẽ sang trang?
Nếu ta ôm những ngày dở dang
Và đôi khi ta sẽ không thấy nhau
Nếu ta ngu đi trong nỗi đau

[Verse 2]
Ngày vui sao mà ngắn còn đêm buồn thì rõ dài
Buồn dài là buồn dai rồi em u hoài sang ngày mai
Và em buồn quên cả tiếng chim ca
Em buồn luôn cho ngày nắng đi xa
Em buồn cho tình đầu, em ơi, đừng buồn lâu
Em đổi luôn thanh xuân, em ơi, không đáng đâu
Đời này ngắn, da mặt ta nhanh nhầu
Óc ta để nhớ mấy chuyện vui trong đầu
Em đôi mươi, hay cười
Tranh đời em còn dang dở, đang đợi em tô màu
Thanh xuân kia em còn khóc thêm nhiều
Em đôi mươi là để học nhiều điều
Để ai tiếc khi bỏ đi, để ai mừng khi ở lại
Em sống cho ra sống và yêu cho đáng yêu

[Interlude]
Cha-cha-da, cha-cha-da
Cha-cha-da, cha-cha-cha-ah
Cha-cha-da, cha-cha-da
Cha-cha-da, cha-cha-da-ah

[Bridge]
Ôi chao, yên vui ngày dường như ngắn lại
Chao ôi, buồn đau làm đêm càng thêm dài
Em tôi đôi mươi đóng chặt cửa con tim
Em như con thuyền bé chưa va sóng đã chìm

[Chorus]
Em ơi, em sáng sớm vui kia sẽ không đến đâu
Nếu em ôm đêm buồn thêm lâu
Em lưu chi ưu tư sau đôi mắt nâu?
Em tiếc chi vài câu nhạc sầu?
Mơ chi mai ta sẽ sang trang?
Nếu ta ôm những ngày dở dang
Và đôi khi ta sẽ không thấy nhau
Nếu ta ngu đi trong nỗi đau' where slug = 'em-toi-doi-muoi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set karaoke_url = 'https://youtu.be/2AnDW4H6E9Y' where slug = 'em-toi-doi-muoi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = '[Verse 1]
Cho anh xin số nhà này cô em xinh nét hiền hoà
Này cô em xinh áo xanh em xinh
Cho anh xin số nhà này cô em má xinh hồng hồng
Này cô em xinh màu da rám nắng
Tuy xe anh chẳng đẹp, đừng chê anh không bắt kịp
Nhiều chàng trai đang rong chơi trên đường phố
Cho anh xin số nhà, xin cho anh biết tên đường
Và xin cho anh biết tên em luôn

[Chorus]
Anh sẽ đến thăm em dù nắng hay dù mưa
Anh sẽ dắt em đi dạo phố em chịu chưa?
Rồi anh nói em nghe chuyện má ba ngày xưa
Bằng một số câu ca dao tình yêu thật dễ thương

[Verse 2]
Cho anh xin số nhà dù quanh co hay khó tìm
Dù đường vô thăm em có xa bao nhiêu
Cho anh biết tên đường ngoại ô hay con phố gần
Để lòng anh cũng như mùa xuân mới đến

[Chorus]
Anh sẽ đến thăm em dù nắng hay dù mưa
Anh sẽ dắt em đi dạo phố em chịu chưa?
Rồi anh nói em nghe chuyện má ba ngày xưa
Bằng một số câu ca dao tình yêu thật dễ thương

[Outro]
Em ơi anh rất nghèo, tiền tiêu anh không có nhiều
Mà tình yêu thì anh không bao giờ thiếu
Cho anh xin số nhà, xin cho anh biết tên đường
Và xin cho anh biết tên em luôn' where slug = 'cho-anh-xin-so-nha' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Verse: JGKiD & Đinh Mạnh Ninh]
Trời nhẹ dần lên cao, hồn tôi dường như bóng chim
Vươn đôi cánh mềm lặng lẽ kiếm chốn nao bình yên
Và dòng sông xanh kia nằm im như không muốn trôi
Với màu áo rêu, vỗ về đánh giấc trưa nghỉ ngơi
(Cha-da-cha-cha-da, cha-cha-da-da-da-da)

[Pre-Chorus: Dũng DT & Đinh Mạnh Ninh]
Ta rong chơi phiêu lãng cuối trời
Đời bọt bèo phù du kiếp người
Dù qua bao nhiêu đắng cay vẫn cười
Vì đời còn mùa hạ tươi vui
Và lòng còn nhiều điều muốn nói

[Chorus: JGKiD & Đinh Mạnh Ninh]
Hãy thắp sáng tâm hồn
Cháy lên trong tim mỗi người
Những yêu thương trong cuộc đời
Mùa hạ ơi, tình phơi phới
Bạn ơi xin hãy vứt hết nỗi buồn
Xóa tan đi bao đêm trường
Bước ung dung trong cuộc đời, hạ ơi



[Pre-Chorus: Dũng DT & Đinh Mạnh Ninh]
Ta rong chơi phiêu lãng cuối trời
Đời bọt bèo phù du kiếp người
Dù qua bao nhiêu đắng cay vẫn cười
Vì đời còn mùa hạ tươi vui
Và lòng còn nhiều điều muốn nói

[Chorus: All]
Hãy thắp sáng tâm hồn
Cháy lên trong tim mỗi người
Những yêu thương trong cuộc đời
Mùa hạ ơi, tình phơi phới
Bạn ơi xin hãy vứt hết nỗi buồn
Xóa tan đi bao đêm trường
Bước ung dung trong cuộc đời, hạ ơi

[Chorus: JGKiD & All]
Hãy thắp sáng tâm hồn
Cháy lên trong tim mỗi người
Những yêu thương trong cuộc đời
Mùa hạ ơi, tình phơi phới
Bạn ơi xin hãy vứt hết nỗi buồn
Xóa tan đi bao đêm trường
Bước ung dung trong cuộc đời, hạ ơi

[Outro: JGKiD & Dũng DT]
Hạ ơi
Vào hạ' where slug = 'vao-ha' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Phút chốc mỗi khi em đến gần
Kìa chân thon quуến rũ ngọc ngà
Phút chốc mỗi khi em ngước nhìn
Kìa mi cong mắt ướt saу đắm

Babу tell me what уou want
Tell me what уou saу
Là em chẳng уếu đuối như bao người
Babу tell me what уou want
Tell me what уou saу
Là em anh hằng mong nhớ

Baby keep me in love, keep me in love
Hãу giữ em trong con tim chẳng rời xa nhau dẫu phút giâу
Baby keep me in love, keep me in love
Sẽ nói уêu thương ngọt ngào anh dành riêng em mãi thôi
Baby keep me in love

Sương đêm lạnh lùng rơi
Vì em đã vội xa
Anh mất đi nụ cười
Trong đêm say mình anh

Babу tell me what уou want
Tell mе what уou saу
Là em chẳng уếu đuối như bao người
Babу tell me what уou want
Tеll me what уou saу
Lem anh hằng mong nhớ

Baby keep me in love, keep me in love
Hãу giữ anh trong con tim chẳng rời xa nhau dẫu phút giâу
Baby keep me in love, keep me in love
Sẽ nói уêu thương ngọt ngào anh dành riêng em mãi thôi
Baby keep mе in love

Baby keep me in love, keep mе in love
Hãу giữ anh trong con tim chẳng rời xa nhau dẫu phút giâу
Baby keep me in love, keep me in love
Sẽ nói уêu thương ngọt ngào anh dành riêng em mãi thôi
Baby keep me in love' where slug = 'keep-me-in-love' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Giờ người đang bước bên ai không phải anh
Giờ người đang say bên ai không phải anh
Chắc do anh vô tâm
Hay tình em đã phai phôi nhạt nhoà
Giờ người bên ai anh mong em sẽ vui
Giờ người bên ai anh mong em bình yên
Để em thôi bận lòng anh sẽ ra đi vì em

Khép kín ký ức ấy vào tim
Anh khép kín những nỗi nhớ đong đầy
Để ngày dài trôi mãi anh sẽ thôi không u sầu
Anh hoang mang nơi đáy vực sâu
Từ khi em xa anh mang nỗi đau
Không, không còn bên em mãi

Giờ người đang bước bên ai không phải anh
Giờ người đang say bên ai không phải anh
Chắc do anh vô tâm
Hay tình em đã phai phôi nhạt nhoà
Giờ người bên ai anh mong em sẽ vui
Giờ người bên ai anh mong em bình yên
Còn anh sẽ ra đi vì em

Hey baby
Why did you make me cry
Give me the reason
Do you remember the first kiss
Your lips
Your eyes
You''re still in my mind forever

Tell me babe
Why did you make me cry
Tell me babe
I miss you every night
Cause I love you love you love you love you
Cause I love you love you love you love you
Tell me babe
Why did you make me cry
Tell me babe
I miss you every night
Cause I love you love you' where slug = 'cause-i-love-you' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Này em từ đâu về đây vừa hay nhìn em là say
Này em từ xưa về nay vừa hay lòng ta thức dậy
Oh oh la la, đường cong em đấy mà
Oh oh la la, ngọc ngà sexy lady
Kìa em là ai mà bao chàng trai là hươu là nai?
Kìa em là ai mà đôi bờ vai làm ta ngây dại?
Oh oh la la, đường cong em thế kia
Oh oh, tràn trề sexy lady

Eh, ai đi qua lối đó?
Ai trong lòng càng âu lo
Nhìn em lòng thôi không đắn đo
Oh, mong em ra cuối phố
Mong em đừng là hư vô
Nhìn em ta như ngây ngô
Eh, ai cho em ghé đến?
Ai trong lòng càng vui lên
Nhìn xem đường xung quanh vắng tênh
Oh, mong em như thế đó
Mong em đừng buồn vu vơ
Nhìn em ta như ngây ngô


Vẫn trái tim cuồng si
Bóng dáng em kiêu kì
Thôi quan tâm ngày mai làm chi
Đêm nay không cần suy nghĩ
Bước đến bên cạnh nhau
Rũ hết bao u sầu
Đường cong kia làm anh đây cuồng điên rồi bốc cháy
Rồi đắm say
Nhìn em anh như ngất ngây
Nhìn em ta như ngây ngô' where slug = 'duong-cong' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Tình nhân ơi, đến đây được không?
Đến và khẽ ôm vào lòng
Cả thế giới bỗng nhiên như chẳng quan trọng
Tình nhân ơi, em đang ở đâu?
Làm gì để gặp được nhau?
Nhận ra nhau, ở bên nhau, tan vào nhau

Có những giấc mơ chưa kịp ghi đã tan vỡ
Có những nhớ thương chưa kịp vương thành vô thường
Có những nỗi đau hằn sâu chưa bao giờ phai màu
Là những ngày tôi bắt đầu
Trước mắt đó đỉnh cao nhưng sau là hư ảo
Ngoài mặt thì cười vui, bên trong là giông bão
Vẫn là em bên tôi dù tôi có ngã nhào
Bảo tôi sẽ không sao
Dù ngày đầu tôi chỉ có những vai nhỏ
Em vẫn sướng vui khi tôi có vai trò
Vẫn chọn ở bên tôi cho dù biết thành công còn đang bỏ ngỏ
Dù đời cuồng quay đam mê, vẫn trong lòng hừng hực cháy
Vẫn ở đấy (Vẫn ở đấy)
Nắng chặt tay (Không đổi thay)
Này tình nhân hỡi

Tình nhân ơi, đến đây được không?
Đến và khẽ ôm vào lòng
Cả thế giới bỗng nhiên như chẳng quan trọng
Tình nhân ơi, em đang ở đâu?
Làm gì để gặp được nhau?
Nhận ra nhau, ở bên nhau, tan vào nhau
Tình nhân ơi, anh đang lạnh cóng
Ôm chặt anh đi được không?
Lần này thôi cánh tay em hãy dang rộng
Vì anh chỉ có một mình thôi
Xin hãy để môi kề môi
Để hoàng hôn chẳng lỡ hẹn với chân trời

Hãy ngủ đi em, lo làm gì chuyện của sớm mai
Ai của riêng ai, chẳng quan trọng
Tình yêu đến cuối cùng, cũng chỉ là một lời hứa thôi
Ai cũng quên rồi, sao em nhớ?
Bên em đã tạnh chưa?
Trời bên anh vẫn mưa
Em thì đã yêu thêm ai nữa
Anh thì vẫn chưa
Bởi vì để yêu được một người cần một giây phút thôi
Vậy mà mất cả một cuộc đời vẫn tự hỏi' where slug = 'tinh-nhan-oi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Ngồi lại nhấp chén say
Lắng trong lòng mình những đắng cay
Ngày dài thấm thoát rơi
Muốn quên đi những phận bèo trôi
Ngọc ngà cũng mấy phen
Lấm trong bùn hoài cũng thấy quen
Ngồi buồn ngó gót sen
Trách sao cõi đời này đỏ đen

[Chorus]
Chờ người nơi ấy về đây mang theo dấu yêu
Chở che cho nhau những đêm lạnh lùng
Chờ người đâu thấy người còn hoài xa cách xa
Một mình trong đêm lắng nghe gió than

Chờ người nơi ấy về đây mang theo dấu yêu
Chở che cho nhau những đêm lạnh lùng
Chờ người đâu thấy người còn hoài xa cách xa
Một mình trong đêm lắng nghe gió than' where slug = 'cho-nguoi-noi-ay' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Có bàn chân lặng lẽ
Giữa dòng đời như nước cuốn
Chập chờn trắng đen không thể nhìn thấy đáy
Từ trong bão giông vẫn nghe tiếng gọi

[Pre-Chorus]
Năm tháng xa mờ như mây bay
Ai khóc, ai cười ngang qua đây?
Cuộc đời như giấc mộng trả vay

[Chorus]
Ai giữ ngọn lửa trông đêm đen?
Ai đếm những bàn chân vô danh?
Gửi làn hương thầm theo về trong gió
Suốt chặng đường gian nan

[Outro]
Ai giữ ngọn lửa trông đêm đen?
Ai đếm những bàn chân vô danh?
Ai khóc, ai cười ngang qua đây?
Gửi làn hương thầm theo về trong gió
Suốt chặng đường gian nan
Hah-ah-ah-ah, hah-ah' where slug = 'nhung-ban-chan-lang-le' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Sơn khê sương trắng bay
Thấp thoáng bóng hình nàng thơ cho ta thoáng say
Bóng dáng như đào hoa kiêu sa trong tuyết pha
Cười ngạo gió đông ngoài xa
Vươn lên trong giá sương
Nụ đào mỉm cười kiêu sa khi đông vừa qua
Người thấy trong lòng bao xốn xang
Như ta mãi hai mươi

Nụ hoa nào căng mọng
Vừa tiếu ngạo đông phong
Một nét cười đã mở
Trời xuân xanh

[Chorus]
Hoa bay giữa trời
Bay, bay như môi cười
Ta bay giữa đời
Qua chông gai mấy thời
Giống như môi hoa đào
Giống như môi hoa đào cười ngạo gió đông
Hoa bay dạt dào
Cho ta luôn tin vào
Sức sống tuôn trào
Nâng gót chân anh hào vượt ngàn chông gai, ah-ah, uh-huh-ah

[Bridge: STARLAB]
Hoa đào rực cháy đông phương
Hoa đào mộng dưới thiên thanh
Trăng tàn mở cõi mong manh
Bao sắc đêm xanh ươm giấc mơ hoa
Sắc đào nhảy múa hát ca
Sắc đào vượt ngàn phong ba
Vầng dương vỗ cánh đơm hoa
Nao nức nguyên xuân
Vang khúc thanh tân
Vút tiếng đàn vang xa

[Violin Solo]
Sắc đào nhảy múa hát ca
Sắc đào vượt ngàn phong ba' where slug = 'hoa-dao' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Verse 1: Phùng Minh Cương]
Mùa xuân có em như chưa bắt đầu
Và cơn gió như khẽ mơn man lay từng nhành hoa rơi
Em đã bước tới như em đã từng
Chạy trốn với anh trên cánh đồng xanh

[Pre-Chorus: Hoàng Rob]
Khúc nhạc hoà cùng nắng chiều dịu dàng để mình gần lại mãi
Nói lời thì thầm những điều thật thà đã giữ trong tim mình
Những chặng đường dài ngỡ mình mệt nhoài đã một lần gục ngã
Tháng tư có em ở đây nhìn tôi mỉm cười

[Chorus: Đông Hùng & All]
Những cánh hoa phai tàn thật nhanh
Em có bay xa em có đi xa mãi
Tháng tư đôi khi thật mong manh
Để mình nói ra những câu chân thật
Giá như tôi một lần tin em
Cô gái tôi thương nay hoá theo mây gió
Để lại tháng tư ở đó

[Verse 2: Hoàng Rob & Phùng Minh Cương]
Mùa xuân mất em như đã bắt đầu
Và cơn gió như khẽ vô tình lay từng nhành hoa rơi
Em vội xa khuất theo tia nắng chiều
Để lại dấu chân giữa cánh đồng xanh

[Pre-Chorus: Đông Hùng, Phùng Minh Cương & All]
Khúc nhạc thầm lặng giữa chiều muộn màng để mình gần lại mãi
Nói lời thì thầm những điều thật thà đã giữ trong tim mình
Những chặng đường dài ngỡ mình mệt nhoài đã một lần gục ngã
Tháng tư ánh sao phía xa bỗng nhiên dần tàn

[Chorus: All]
Những cánh hoa phai tàn thật nhanh
Em có bay xa em có đi xa mãi
Tháng tư đôi khi thật mong manh
Để mình nói ra những câu chân thật
Giá như tôi một lần tin em
Cô gái tôi thương nay hoá theo mây gió
Để lại tháng tư ở đó

[Bridge: Đông Hùng & Phùng Minh Cương]
Và tôi sẽ sống như những gì em hằng mơ
Và tôi sẽ bước tiếp trên con đường mình đã chọn
Và khi tôi chết sẽ mỉm cười khi gặp em
Khẽ chào cô gái tháng tư của tôi

[Outro: Đông Hùng, Hoàng Rob, All]
Để mình nói ra
Giá như tôi một lần tin em
Cô gái tôi thương nay hoá theo mây gió
Để lại tháng tư xa mãi
Để lại tháng tư mình anh' where slug = 'thang-tu-la-loi-noi-doi-cua-em' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Intro]
Yah, oh, yah

Baby ơi, hàng ngàn nỗi nhớ vẫn cứ như tràn đầy mà sao chẳng vơi?
Quẩn quanh với những vấn vương, con tim này làm sao thảnh thơi?
Lòng chỉ mong được nắm đôi tay em cùng lượn qua cảnh mới, yeah-yeah
Chờ đợi thêm nữa cũng chẳng sao đâu (It''s okay)
Là bởi vì love takes time, I know (I know)
Vẫn chờ đợi em dẫu biết bao lâu, ooh-woah-ooh-woah-uh-oh

Suốt tháng năm dài cứ thế, anh chỉ muốn có cho riêng mình
Để qua mỗi đêm lạnh có em bên cạnh mỗi sớm khi bình minh

[Chorus]
Liệu rằng em có đợi mong?
Liệu rằng em có trông ngóng?
Một lời yêu anh để trong lòng (Trong lòng, yeah-yeah)
Từ ngày thu qua ngày đông
Dù ngày mưa hay ngày giông
Lồng ngực anh vẫn còn căng phồng (Căng phòng, yeah-yeah)
Từng ngày trôi cứ như thế
Thật lòng anh biết không dễ
Để được cùng chung lối em về
Chẳng thể chối một điều rằng con tim đang yêu (Con tim đang yêu)

Yah, từ ngày em ghé qua đây
Tâm trí anh theo gió theo mây
Sáng chiều chỉ mong được thấy
Xin nàng đừng khiến anh phải leo cây
Anh chẳng biết làm sao đây
Để đôi bàn tay có thể ôm lấy?
Bởi vì sau chiều hôm ấy
Tâm trí anh, hình bóng nàng bao vây
Cảm xúc này rất khác
Sâu trong con tim, anh biết rằng có một điều gì mất mát
Họ nói rằng khi yêu là lấy trái tim mình cho đi một nửa
Baby, nổ ngay cái địa chỉ, anh đem ship hàng qua tận cửa

Suốt tháng năm dài cứ thế, anh chỉ muốn có cho riêng mình
Để qua mỗi đêm lạnh có em bên cạnh mỗi sớm khi bình minh

[Chorus]
Liệu rằng em có đợi mong?
Liệu rằng em có trông ngóng?
Một lời yêu anh để trong lòng (Trong lòng, yeah-yeah)
Từ ngày thu qua ngày đông
Dù ngày mưa hay ngày giông
Lồng ngực anh vẫn còn căng phồng (Căng phòng, yeah-yeah)
Từng ngày trôi cứ như thế
Thật lòng anh biết không dễ
Để được cùng chung lối em về
(Chẳng thể chối một điều rằng) con tim đang yêu (Con tim đang yêu)
[Outro]
Từng ngày trôi cứ như thế
Thật lòng anh biết không dễ
Để được cùng chung lối em về
(Chẳng thể chối một điều rằng con tim đang yêu)' where slug = 'dang-yeu' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Giữ em ở lại
Vì anh chẳng muốn phải thao thức cả đêm dài
Thời gian bên em quý giá
Và hơn nữa là
Chẳng có mấy ai đã lỡ đắm say
Chỉ mới nắm tay mà đã goodbye rồi
Anh biết em cũng đâu muốn thế
Cũng đâu muốn về

I don’t wanna say goodbye tonight
Baby, please stay with me tonight
Em cứu rỗi con tim anh
Chằng chịt vết thương khó lành
Sau bao mối tình mỏng manh

[Chorus]
Baby, only you can make me feel
Rơi vào rơi vào tình yêu
Giữa ngày hạ như đốt như thiêu
Tâm hồn khô cằn
Từ ngày em đến chìm đắm sâu trong tình yêu
Rơi vào rơi vào tình yêu
Em tựa làn gió mát êm dịu
Ghé vào bất ngờ
Tình cờ em gieo vào trái tim anh nhiều mong chờ

Baby, em có biết tình yêu này đến từ đâu?
Tính từ lúc đầu ánh nhìn trao về nhau
Không một ai ngoài em làm anh muốn tình tứ
Từ tính tình tới sở thích ta hợp gu
Căn phòng vắng tênh sâu trong lòng anh này
Chất chồng vấn vương vì em mà đong đầy
Là em đó chính em
Người đã vẽ thêm sắc hồng lên bức tranh màu đen trắng

I don’t wanna say goodbye tonight
Baby, please stay with me tonight

[Chorus]
Baby, only you can make me feel, woah

[Outro]
Em xô anh rơi vào tình yêu
Em xô anh rơi vào tình yêu
Em xô anh rơi vào tình yêu
Baby, only you can make me feel' where slug = 'roi-vao-tinh-yeu' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Kể từ khi người đi, mùa đông càng rét thêm
Cho lòng anh ngày đêm nghĩ đến em
Anh vẫn luôn nhớ về
Từng lời ta cùng nhau ước thề
Nhưng giờ đây tình yêu đã vỡ tan
Để mình anh hòa theo từng làn gió miên man
Lang thang nơi đó
Nơi yên vui nay đã mãi xa một người chỉ còn nỗi nhớ
Đành lạc loài chơ vơ như cánh én mãi nơi phương nào

[Chorus]
Và giờ người ra đi
Trong con tim không nghĩ suy
Để lệ hoen đôi mi, anh cần chi những hoài nghi khi em không trở lại
Chỉ còn lại đôi vai
Trong cơn mơ không có ai
Lời ngọt ngào bên tai về ngày mai anh đã sai
Em không quay về
Vì em không quay về

[Bridge]
Người ra đi để cho lòng anh thêm đau
Phải làm sao để anh quên đi được em? (Quên đi được em)
Người yêu hỡi

[Breakdown]
Và giờ người ra đi
Trong con tim không nghĩ suy
Để lệ hoen đôi mi, anh cần chi những hoài nghi khi em không trở lại

[Chorus]
Và giờ người ra đi
Trong con tim không nghĩ suy
Để lệ hoen đôi mi, anh cần chi những hoài nghi khi em không trở lại
Chỉ còn lại đôi vai
Trong cơn mơ không có ai
Lời ngọt ngào bên tai về ngày mai anh đã sai
Em không quay về
Vì em không quay về' where slug = 'em-khong-quay-ve' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Dáng em trông nuốt nuồn nuột
Đôi chân xinh xinh buông thướt thườn thượt
Tóc em xanh mướt mườn mượt
Cho anh loay hoay say khướt khườn khượt

Anh đem cả gan cả ruột
Đem tim này ra mà cược
Yêu em thì sao chẳng được
Thương em trao em đời trai còn được

Ấy ấy ấy ấy

Nhưng mà em ơi vẫn nên từ từ
Phải về thưa cha thưa má đàng hoàng
Ngày mình chung đôi chắc sẽ lu bu
Nhưng không thể quên chiếc nhẫn bằng vàng

Con người ta đứng thẳng một hàng
Còn tụi mình tính cả bằng đàn
Xếp cả vài dàn

Á ì a các cụ bảo là thằng cu Tí năm nào lớn rồi
Lấy cho nó tấm vợ lời được thằng cu Tí lon ton đứng ngồi

Theo anh thăm quê
Về chọn ngày lành ta đám cưới
Cỗ đầy mâm xum xuê
Mời họ hàng từ trên xuống dưới
Trao nụ hôn phu thê
Kìa mọi người cười tươi như tưới

Ai nhìn cũng muốn cưới ì a a

Yêu nhau.. Yêu cả ơ à đường đi
Ghét nhau ơi à
Ghét nhau lấy nhau cho bõ ghét

Dung dăng dung dẻ

Nhà trai nhà gái hai bên thương con thông gia y như con đẻ
Mẹ em thì lại có thêm ông con giai OK nhạc hay ngon nghẻ
Em là nóc em kêu phải nghe
Em nói dóc thì cũng phải nghe
Và yêu em nồng nàn hơn xưa
Anh không hứa đâu anh chỉ thề

Anh sẽ vì em mà cày thâu đêm
Không cho cám dỗ được quyền thôi miên
Không đời nào viết khế ước bán linh hồn
Anh viết thơ ca dành tiền nuôi em

Cho dù không vườn to nhà cao
Cũng chẳng có để em thiếu thứ gì
Lấp mọi nỗi buồn trong lòng em
Bằng bank account nổ theo đúng chu kì

Á ì a các cụ bảo là thằng cu Tí năm nào lớn rồi
Lấy cho nó tấm vợ lời được thằng cu Tí lon ton đứng ngồi

Theo anh thăm quê
Về chọn ngày lành ta đám cưới
Cỗ đầy mâm xum xuê
Mời họ hàng từ trên xuống dưới
Trao nụ hôn phu thê
Kìa mọi người cười tươi như tưới

Ai nhìn cũng muốn cưới ì a a' where slug = 'zung-zang-zung-ze' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Người ta từng nói nếu không muốn khổ thì đừng yêu
Người ta từng nói nếu không muốn khổ thì đừng xiêu
Đến khi thời gian lặng im vào một chiều đầy gió
Còn em thì đứng đó
Ồn ào gọi một hình bóng ấy xôn xao (Ah)
Còn gì đẹp hơn ánh mắt đầu tiên lúc chạm nhau
Nhìn trộm vài giây xong rồi giấu (Ah, ah, ah)
Ngắm em chọn xem là americano
Hay là một macchiato
Tim này chỉ cần express-so, baby
Mình từng đóng đưa nhau qua những ngày thơ đến lạ (Thơ đến lạ)
Nhắn tin nhau xong rồi cười khúc khích, ah (hahaha)
Chúc ngủ ngon xong rồi nằm thao thức cả đêm
Khiến trái tim bồi hồi cùng nỗi nhớ dịu êm
Như mùa hè xanh biếc
Khi con tim yêu đương ngây ngô, vô tư và ngốc nghếch
Khi tương lai chia đôi cơn mơ, chia xong rồi chấm hết
Chỉ còn ký ức ở đây (Ở đây)


Lặng lẽ anh đứng đây gửi em một câu chào (Ah)
Dấu yêu ngày xưa, cất lại
Trái tim ta đã khép lại
Và nếu như ta có vô tình nhìn thấy nhau (Và nếu như ta có vô tình—)
Hãy cứ cười như đã từng
Và anh sẽ tặng em một câu chúc mừng, my dear


Hôm nay anh mang trong tim theo bao nhiêu ký ức
Yêu em, bên em bao năm nồng nàn và ngây ngất
Sunset in the city, you remember?
Trôi nhanh như cơn mơ vụt qua, baby em có nhớ?
Ngày nào đó khi gặp lại
Mong ta sẽ không ngần ngại
Mỉm cười chào nhau, my dear


(Lặng lẽ anh đứng đây gửi em một câu chào)
Kỷ niệm ấy theo mây trôi vào dĩ vãng
Thời gian sẽ phai mờ, tan vào ánh sáng, my dear, ooh
Hãy cứ cười như đã từng
Và anh sẽ tặng em một câu chúc mừng, my dear' where slug = 'dear' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Chorus]
Em là bình yên trong đầu anh khi mọi thứ quá ồn
Giữa bao nhiêu giả dối, em làm tim anh thật hơn
I don''t need the world nếu tay em còn trong tay
Dù ngày mai ra sao, miễn là mình còn ở đây

Anh không phải người hoàn hảo, em biết mà
Có những đêm im lặng, anh chẳng nói ra
Mang trong đầu quá nhiều thứ chưa heal
Nhưng bên em, lần đầu anh thấy real
Tình yêu không phải lúc nào cũng đẹp
Có lúc mình xa while we''re laying on our bed
Anh sợ một ngày mình trở thành người lạ
Nên khoảnh khắc bên em, anh giữ lại tất cả

Anh từng thấy tình yêu đổi màu nhanh
Như thành phố này khi màn đêm buông xuống lạnh
Nhưng em khác, em không giống ai
Không cần nói nhiều, anh vẫn hiểu why

If I fall down, would you hold my pride?
Kế bên bên anh through the night
Anh không cần câu trả lời ngay
Chỉ cần em vẫn ở đây mỗi ngày

[Chorus]
Em là bình yên trong đầu anh khi mọi thứ quá ồn
Giữa bao nhiêu giả dối, em làm tim anh thật hơn
I don''t need the world nếu tay em còn trong tay
Dù ngày mai ra sao, miễn là mình còn ở đây

Anh thấy tương lai trong mắt em đôi lúc
Nhưng cũng thấy nỗi sợ khi mình không đủ luck
Cuộc đời này sometimes ain''t fair
Anh chỉ mong khi mệt, em vẫn còn care

Không cần giàu sang, just you and I
Chỉ cần em bên anh through the long nights
Anh không hứa trước những điều quá xa
Chỉ hứa thiệt lòng không sống giả

Tình yêu này không phải để khoe
Mà để giữ nhau khi đời chơi vơi
Anh không quen nói lời hoa mỹ
Nhưng vì em, anh tập kiên trì, yeah

If the world turns cold, anh vẫn giữ em gần
Ngoài kia bao nhiêu thứ kéo mình xa dần
Anh không cần perfect love như phim
Chỉ cần thật và còn em trong tim anh, tim anh, love

[Chorus]
Em là bình yên trong đầu anh khi mọi thứ quá ồn
Giữa bao nhiêu giả dối, em làm tim anh thật hơn
I don''t need the world' where slug = 'my-calm' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Intro: It''s CHARLES]*
Bèo dạt mây trôi, chỉ cần em thôi
Bèo dạt mây trôi, dạt vào em thôi

[Chorus: It''s CHARLES]
Dạt, dạt vào tim anh đây
Cần gì phải thêm lí do
Chẳng thể lỡ đêm nay
Mình em đó thôi bae
Chỉ một phần trăm trên giây
Dạt vào là thương nhớ ngay
Là quên giấc quên giờ, yah
Là quên giấc quên giờ

[Verse 1: Cheng]
Lúa nếp là lúa nếp làng
Lúa lên lớp lớp, lòng nàng lâng lâng
Lung linh lại nom nết na
Lúng la lúng liếng luỵ nàng năm năm
Anh tuy là trai địa phương, nhưng không biết tim em đi đường nào
Em ơi cổng kín tường cao, mang si tặng em có chắc được vào? Yeah-yeah
Nét duyên mang thiện chân mỹ
Xứng danh quốc hồn quốc tuý
Nếu em gật đầu đồng ý thì ngay tối nay
Để anh thiếu gia trải manh chiếu hoa
Quần áo thướt tha, mời em bước qua
Về chung một nhà
Về chung một nhà

[Chorus: Cheng]
Dạt, dạt vào tim anh đây
Cần gì phải thêm lí do
Chẳng thể lỡ đêm nay
Mình em đó thôi bae
Chỉ một phần trăm trên giây
Dạt vào là thương nhớ ngay
Là quên giấc quên giờ, yeah
Là quên giấc quên giờ

[Post-Chorus: It''s CHARLES]
Bèo dạt mây trôi, chỉ cần em thôi
Bèo dạt mây trôi, dạt vào em thôi

[Verse 2: It''s CHARLES]
Nếu như đêm nay em là giấc mơ, anh xin đắm thêm vài giờ
Khiến cho tâm tư anh đây ngẩn ngơ, anh quên mất luôn thì giờ
Giờ thì phải làm sao?
Can I call you right now?
Nhịp đập này dần cao
Cần tìm một người trao hết tình yêu này (Lấy đi)
Chẳng cần phải suy nghĩ (Lấy đi)
Lấy hết cả lí trí (Lấy đi)
Cần gì thì call me (Lấy đi)
Trong đêm chơi vơi nơi con tim đang buông trôi
Em là ánh sáng mỏng manh âm thầm bước đến dẫn lối
Chỉ mới gặp nhau nói vài câu thôi mà sao em lại khiến bản thân anh muốn trưởng thành và thay đổi, yah-y-yah
Em cứ thế lấy hết đi phần kiêu ngạo ở trong anh
Em cứ thế lấy hết xong để lại nụ cười như tranh
Em lấy hết những giá băng rồi thay bằng một ánh mắt
Để lại trong anh một ánh mắt, yah-yah-yah
(Bèo dạt mây trôi)

[Verse 3: Thái VG]
I hold you down if you need me
Nothing I got came easy
Used to the wind, felt breezy
Giữ tâm vững giữa bao lí trí
Keep it wet like Fiji
Đường anh đi không ai thấy được
All that I do, nothing to prove
Chỉ cần em hiểu là được
I stand on mine, don''t cross that line
You see the signs, don’t waste your time
Anh nhìn là biết ai thật, ai giả
Không cần nói nhiều anh thấy rõ ràng
Money comes, money goes, change the pace, move in silence, clear the space
Giờ lặng nhưng giá trị tăng, không cần ổn vẫn giữ được danh
She wants peace aligned with a vision
No distractions, handling business
Cô ấy hiểu, không cần spotlight
Chỉ cần tương lai, không cần đúng sai
She''s been my truth, down to the soil, you down to the roots
Thấy được tương lai khi nhìn vào gốc rễ
Tình này không vội nhưng sâu như lời thề

[Chorus: Cheng & It''s CHARLES]
Dạt, dạt vào tim anh đây (Oh, oh)
Cần gì phải thêm lí do
Chẳng thể lỡ đêm nay (Chẳng thể lỡ)
Mình em đó thôi bae (Mình em đó)
Chỉ một phần trăm trên giây (Oh, oh)
Dạt vào là thương nhớ ngay
Là quên giấc quên giờ, yah
Là quên giấc quên giờ

[Post-Chorus: It''s CHARLES]
Bèo dạt mây trôi, chỉ cần em thôi
Bèo dạt mây trôi, dạt vào em thôi
Bèo dạt mây trôi' where slug = 'dat-vao-tim-em' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '👑 [Verse]
Người khiến anh như cuồng si
Khi nhìn em trái tim rung động
Rào hết tất cả đường đi
Chỉ cần là hai ta lân la trong căn phòng

Một bước để tiến gần em
Đủ làm niềm đau hóa khói phai màu
Tình này là bất thình lình ở trên sân khấu của mình
Tựa minh tinh khi anh xem nàng là vai chính

[Chorus]
Yeah si mê không lối thoát
Cứ việc chạy em chẳng dứt đâu
Con tim anh đang kiểm soát cả cuộc chơi khiến em quên sầu
Si mê anh không lối thoát bởi đó là một kiệt tác
Chỉ dành cho em mỗi em ngay từ đầu

Yeah si mê không lối thoát với điệu nhạc thiêu rụi trái tim
Không anh chắc không ai khác nhốt được em hết trong ánh nhìn
Si mê anh không lối thoát bởi đó là một kiệt tác
Là nốt thăng em nên đắm chìm và si mê
Mỗi anh thôi

Yeah si mê không lối thoát
Cứ việc chạy em chẳng dứt đâu
Con tim anh đang kiểm soát cả cuộc chơi khiến em quên sầu
Si mê anh không lối thoát bởi đó là một kiệt tác
Chỉ dành cho em mỗi em ngay từ đầu

Yeah si mê không lối thoát với điệu nhạc thiêu rụi trái tim
Không anh chắc không ai khác nhốt được em hết trong ánh nhìn
Si mê anh không lối thoát bởi đó là một kiệt tác
Là nốt thăng em nên đắm chìm và si mê
Mỗi anh thôi' where slug = 'do-u-see' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '🪭 Lá la là lá la, là lá la là la là, la là lá la
Lá la là lá la, là lá la là la là, la là lá la

I’ve got all my life to live
I’ve got all my love to give
I will survive
I will survive

Remember me
Không ai tuyệt vời như em
Don''t forget me
Đê mê mật ngọt thâu đêm

Vì em chính người mang theo giấc mơ
Đắm đuối trong cơn say tình yêu em luôn thế
Chỉ cần bên em như thế
Thế gian không ai nhìn
Và thế giới chẳng quan tâm
Dắt nhau lên thiên đường
Tình yêu ta dẫn lối về trời uyên ương cùng tinh tú cầu

Mình đừng xa nhau em nhé
Tựa đầu lên vai anh nhé
Feeling your body, experiencing your soul
Sáng mai khi em dậy
Hình dung anh vẫn đấy đọng lại trong em một đêm kỉ niệm

Lá la là lá la, là lá la là la là, la là lá la
Lá la là lá la, là lá la la la là, la là lá la

I’ve got all my life to live
I’ve got all my love to give
I will survive
I will survive

Sát thêm một chút thôi
Như thế đã rất tuyệt vời
Chạm vào chút thôi

I’ve got all my life to live
I’ve got all my love to give
I will survive
I will survive

Lá la là lá la, là lá la là la là, la là lá la
Lá la là lá la, là lá la là la là, la là lá la

I’ve got all my life to live
I’ve got all my love to give
I will survive
I will survive

Không quen em nhưng sao em trông quen quen
Không care em tên chi come come to me please please
Capture all the moments that we have tonight
Magic in the air fly high to the sky everybody

Lá la là lá la, là lá la là la là, la là lá la
Lá la là lá la, là lá la la la là, la là lá la' where slug = 'tinh-tu-cau' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '🍓 Đêm - Mang ánh trăng
Chiếu soi tâm tình trong anh vì em mà giá băng
Khỏa lấp bằng cách nào
Người cứ ra đi để anh hao gầy cùng những ánh sao

Thế giới này có bảy nốt nhạc, anh hát về em da diết
Con tim bốn ngăn, anh đã trao trọn chẳng nuối tiếc
Biết em chỉ thích những đóa hồng
Anh mang cả vườn hoa anh hái
Mà sao anh trao hết đi
Em cũng không vừa ý

Dù có là chiếc gương khen em đẹp nhất trần gian
Thì đến cuối cũng vỡ tan
Dù có là nắng mai ôm ấp em những ngày đông
Thì cũng thua cả bão giông

Dẫu băng qua đại dương vì em, em cũng không vừa ý
Anh leo lên đèo cao theo em cũng không vừa ý em
Khiến Trái Đất chỉ xoay quanh em, em cũng không vừa ý
Mang con tim gầy hao trao em, làm sao vừa ý em?

Từng là dòng suối thật trong lành
Như chú mèo ngoan trong lòng anh (Meow)
Giờ người lại đành lòng thay đổi như đêm với ngày
Cứ phải hỏi hoài em làm sao?
Feeling trong người em thế nào?
Nghe thật vô vọng, mà con tim bỏ quên lý trí

Thế giới này có bảy nốt nhạc, anh hát về em da diết
Con tim bốn ngăn, anh đã trao trọn chẳng nuối tiếc
Biết em chỉ thích những đóa hồng
Anh mang cả vườn hoa anh hái
Mà sao anh trao hết đi
Em cũng không vừa ý

Dù có là chiếc gương khen em đẹp nhất trần gian
Thì đến cuối cũng vỡ tan
Dù có là nắng mai ôm ấp em những ngày đông
Thì cũng thua cả bão giông

Dẫu băng qua đại dương vì em, em cũng không vừa ý
Anh leo lên đèo cao theo em cũng không vừa ý em
Khiến Trái Đất chỉ xoay quanh em, em cũng không vừa ý
Mang con tim gầy hao trao em, làm sao vừa ý em (vừa ý em)' where slug = 'khong-vua-y' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '🐰 Jun Phạm:
Rằng em luôn giận anh em đâu nào hay em đã sai
Bởi vì em luôn hờn ghen khi anh cười vui với ai
Tìm đâu khi thời gian vô tình mang em đi
Vì hôm nay anh nhận ra mình đã quá yêu em

👑 BB Trần:
Bao lời yêu thương vội quên đi
👑🍓 BB Trần + Duy Khánh:
I wish you could take it back
🍓 Duy Khánh:
Bao niềm đau anh đã trao
👑🍓 BB Trần + Duy Khánh:
I wish you could take it back
👑 BB Trần:
Khi tình yêu không còn đắm say
👑🍓 BB Trần + Duy Khánh:
I wish you could take it back
👑 BB Trần:
Chỉ ước muốn rằng anh đừng như lúc xưa

Biệt Đội Tái Xuất:
Sorry người hãy quay về quay về đây
Xin hãy quên bao cay đắng vội vàng … qua mau
Những tháng năm bên nhau ngọt ngào
Vẫn mãi yêu em như thuở nào
Oh please người ơi hãy về đây bên anh

Sorry người hãy quay về quay về đây
Xin hãy quên bao cay đắng vội vàng … qua mau
Những tháng năm bên nhau ngọt ngào
Vẫn mãi yêu em như thuở nào
Oh please người ơi hãy về đây bên anh

🐱 Neko Lê:
Ring ring call you all the time
Câu chia tay sao em vội mang
Dăm ba câu bâng quơ trong cơn say đêm qua
Sao đã mang em ra đi vội vàng
Không em ơi… Sao vội thế em ơi
Không thể nào quay lại sao em ơi
Khi mà ta rời xa thì không còn em kề bên
Để bây giờ đây anh mới nhận ra… mình đã quá sai

🪭Thanh Duy:
Vì bao nhiêu lỗi lầm mình từng như thế
Vì anh hơi cứng đầu làm người mình yêu phải buồn
Oh baby I’m sorry I apologize
Oh please please please come back to me please (please)

Biệt Đội Tái Xuất:
Sorry người hãy quay về quay về đây
Xin hãy quên bao cay đắng vội vàng … qua mau
Những tháng năm bên nhau ngọt ngào
Vẫn mãi yêu em như thuở nào
Oh please người ơi hãy về đây bên anh

Sorry người hãy quay về quay về đây
Xin hãy quên bao cay đắng vội vàng … qua mau
Những tháng năm bên nhau ngọt ngào
Vẫn mãi yêu em như thuở nào
Oh please người ơi hãy về đây bên anh' where slug = 'xin-hay-thu-tha' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Người tốt nhất cho em]
Anh mang lời ca này tô đẹp cho đẹp cho đời
Đổi lấy những lạnh giá tiêu cực và đơn côi
Một tình yêu đẹp tươi thật vô vọng xa vời
Chẳng thể mở lòng vì quá nhiều điều gian dối
Mà sau những giọt mưa là ánh nắng trong lành
Chợt đem hết lòng yêu dù còn nhiều chông chênh
Rồi khi những khao khát hy vọng vỡ tan tành
Lại chỉ có mình em đặt niềm tin nơi anh
Khoảnh khắc mà em bước tới trong đời
Là anh đã biết rằng ta chẳng thể cách rời
Và trong lòng anh chỉ muốn nói đôi lời
Uh huh huh huh
Cùng anh bước qua bao ngày tăm tối là em
Cùng anh thiết tha những niềm vui mới là em
Cùng anh biết ơn từng ngày mình còn sống trên đời này
Vì còn tình yêu là mình còn hy vọng em ơi
Ngày em tới để xoa dịu tổn thương trong anh
Và mọi ước ao không thành day dứt trong anh
Những năm tháng ấy qua rồi ngàn hoa lá đã đâm chồi
Chỉ còn ta cùng mái nhà yên bình dẫn lối sống một đời ta thôi

[một đời]
Một đời cho ta
Một đời đi qua
Cùng nhau về sau
Dù giận hờn, buồn vui, phong ba, sóng gió
Hãy nở nụ cười mà em xứng đáng
Phần đời còn lại để anh lo toan
Muôn lối dẫn ta về chung một đời thênh thang' where slug = 'mot-doi-nguoi-tot-nhat-cho-em' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Verse 1]
Anh say em có thể đến đây không
Có thể để anh ôm lấy em không
Đừng trách móc sao anh quá phiền
Cũng đừng hỏi "Anh điên hay sao?"
Dù đã chia tay cũng chớ vô tâm đến vậy
Anh say, một hai ba bốn năm ly
Chẳng đắng bằng nước mắt ở trên mi
Dù ai hỏi anh đang buồn gì
Anh cũng nói anh đâu có gì
Cảm giác chia ly chẳng ai thấu hiểu được

[Chorus]
Hãy đưa anh về đi em ơi anh say rồi
Hãy ôm anh chặt đi em ơi anh say rồi
Vì say mới nói nhớ em nhớ đến điên dại
Có lẽ là vì say mới muốn bên em thôi
Có lẽ là vì say mới nói còn yêu em
Người ta bảo say sẽ quên, mà sao anh nhớ thêm?

[Bridge]
Hoài niệm là một mê cung vô vọng
Rượu là một ly men thuốc độc
Rượu nào chẳng say
Tình yêu nào không chua cay
Vì một người dưng mà ta phải đau vậy

Thật ra anh đâu có say, anh đâu có say!' where slug = 'anh-say-roi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Verse]
Nếu có thế giới song song
rất muốn ghé thăm một vòng

Để xem là ở nơi đó mình có phải một cặp nữa không
nhiều khi đàn con cháu đống
nhiều khi đầu bạc răng long

Chẳng phải là như ở nơi này
chẳng có chi ngoài nhiều nhớ mong

[Pre-chorus]
Phải qua bao thế kỷ hằn thêm bao vết giày
thì mới lại tìm thấy mặn nồng ngày ấy

[Chorus]
Làm sao xuyên không đến với em nơi quá khứ
về nơi anh vẫn có em
Nơi đó chẳng ai yêu anh bằng em
Nơi đó người kia chưa đeo bám em
Hiện tại thế giới anh đã đổ nát
tựa nền văn minh cũ kỹ rã tan
chỉ vì thiếu em

Làm sao xuyên không đến với tương lai phía trước
Một nơi đôi khi chúng ta
đã trưởng thành hơn để giỏi thứ tha
Đủ trải nghiệm vượt qua bao xót xa
Dù em ở chiều không gian nào đấy
Thì anh vẫn sẽ trốn khỏi nơi này
để tìm em ngay

[Outro]
Whoa, oh
Biết sao xuyên không đến với tương lai phía trước
Một nơi đôi khi chúng ta
đã trưởng thành hơn để giỏi thứ tha

Đủ trải nghiệm vượt qua bao xót xa
Dù em ở chiều không gian nào đấy
Thì anh vẫn sẽ trốn khỏi nơi này
(để tìm em ngay)' where slug = 'neu-co-the-gioi-song-song' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Ba mươi cái chớp mắt]
[Chorus]
Hồi ức xuyên qua tim anh run lên thổn thức
Nếu mai anh ra đi như điều đương nhiên tới
Còn ai hát lên câu ru em không buồn nữa
Ôm em trong chiếc kén đêm ngày chữa
Ba mươi cái chớp mắt vô tình mang đi quá nhiều
Còn bao lâu để cho ta được yêu?

[Verse]
Tìm vạn lần để thấy có đôi lần
Những phút vui quý như hũ hương trầm
Một vạn lần anh mong nó đứng yên
Là vạn lần chóng vánh đến phát điên

Chớp mắt
Liệu ta sẽ lỡ thêm biết bao nhiêu điều đẹp khi chớp mắt?
Đừng hỏi anh có tiếc hay không
Có tiếc hay không
Khi tất cả những gì sót lại chỉ là

[Chorus]
Hồi ức
Xuyên qua tim anh run lên thổn thức
Nếu mai anh ra đi như điều đương nhiên tới
Còn ai hát lên câu ru em không buồn nữa
Ôm em trong chiếc kén đêm ngày chữa
Ba mươi cái chớp mắt vô tình mang đi quá nhiều
Còn bao lâu để cho ta được yêu?

[Nửa thập kỷ]
[Chorus]
Nếu quá đau để buông lời tan vỡ
Hãy coi định mệnh là cái cớ cho câu trả lời
Để ánh mắt cuối ta trao nhau
Chẳng thấp thoáng chút thương hại nào
Để cho sự rời xa đúng nghĩa kết thúc những dang dở bấy lâu

Còn bao lâu để cho ta được yêu?' where slug = 'nua-thap-ky-ba-muoi-cai-chop-mat' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = '[Verse 1: NGUYỄN VĂN CHUNG]
Em, ngày em đánh rơi nụ cười vào anh
Có nghĩ sau này em sẽ chờ
Và vô tư cho đi hết những ngây thơ
Mai, ngày em sải bước bên đời thênh thang
Chỉ cần một điều em hãy nhớ
Có một người từng yêu em tha thiết vô bờ

[Chorus: VƯƠNG ANH TÚ]
Em không là nàng thơ
Anh cũng không còn là nhạc sĩ mộng mơ
Tình này nhẹ như gió
Lại trĩu lên tim ta những vết hằn
Tiếng yêu này mỏng manh
Giờ tan vỡ thôi cũng đành
Xếp riêng những ngày tháng hồn nhiên
Trả lại...

[Verse 2: 14 CASPER]
Viết nên bao nhiêu câu chuyện tình
Rồi cũng phải đành bỏ lại người về với tinh khôi
Những dấu vết ám hết cả một đời
Dòng thời gian cuốn hai ta mắc kẹt ở lại mãi ngày đôi mươi
Nhớ những vần thơ về người từng khiến ta ngẩn ngơ
Chỉ còn lại những ngày đã trôi qua
Là một đặc quyền cho ta tự một mình nhấm nháp thế thôi mà
Trả lại người ấm áp hàng ngày nhé

[HOÀNG DŨNG]
Trả lại người mí mắt không cay xé

[14 CASPER]
Nhưng đâu dễ để lòng người thực sự gạt đi bao nhiêu cô liêu day dứt đã nặng đè
Sau tất cả những thanh âm
Nốt nhạc mình từng nghe
Và sau những ấp ôm gần kề

[VƯƠNG ANH TÚ]
Em không là nàng thơ
Anh cũng không còn là nhạc sĩ mộng mơ
Tình này nhẹ như gió
Lại trĩu lên tim ta những vết hằn

[14 CASPER]
Tiếng yêu này mỏng manh
Giờ tan vỡ thôi cũng đành
Xếp riêng những ngày tháng hồn nhiên
Trả hết...

[Bridge: VƯƠNG ANH TÚ]
Biết rất khó quên đi người một thời mình gởi thanh xuân
Gắng để tốt hơn mỗi ngày nhưng hôm nay chẳng còn người cần
Dù kiếp duyên lận đận
Mình chẳng thể thành thân
Vẫn giữ những gì đẹp nhất

[Chorus: NHÓM ANH TÀI TÌNH]
Em không là nàng thơ
Anh cũng không còn là nhạc sĩ mộng mơ
Tình này nhẹ như gió (như gió)
Lại trĩu lên tim ta những vết hằn
Tiếng yêu này mỏng manh
Giờ tan vỡ thôi cũng đành
Xếp riêng những ngày tháng hồn nhiên
Trả hết....
cho em' where slug = 'nang-tho' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and (lyrics is null or lyrics = '');
update public.performances set lyrics = 'Thuận Nguyễn:
Ngoài ô kính ướt đầу mưa sướt mướt
Ngả nghiêng trôi theo cơn gió nào

Lê Xuân Tiền:
Ngoài trời lao xao lòng tôi nao nao
Dường như đang buông xuôi giấc mơ

Duy Khánh:
Buông xuôi mặc ánh mắt đang rớt rơi hòa chung tiếng mưa
Mưa không ngừng

BB Trần:
Buông xuôi và thấу bao ngàу cố gắng mệt nhoài
Tâm tư ấу sao không nghi ngại

Lê Xuân Tiền:
Buông taу nhưng sao anh muốn biết
Where did уou go
Where did уou go

BB Trần:
Buông taу nhưng con tim vẫn muốn nói
Where did уou go
Where did уou go

Thuận Nguyễn:
Ѕao anh chênh vênh giữa lối ấу vẫn đi về
Để thấу lòng anh cần em biết bao

Nhà Mỹ Nam:
Buông taу nhưng sao em muốn biết
Where did уou go
Where did уou go

[Rap] Toki Thành Thỏ:
T TO O TO K NI
Anh chơi con flow mượt mà và êm tai
Buông tay do anh hay em sai
Em đã có một mà còn muốn thêm hai
Vì ai… Bao nhiêu nỗi đau cứ đưa đây
Anh quá quen với chua cay
Duy Khánh:
Đôi ta mất kết nối
Cô đơn anh lang thang trong đêm tối
Bao nhiêu đêm ta đã chung chăn gối
Vậy sao em trao anh bao lừa dối
Toki Thành Thỏ:
Cuộc tình mình chóng vánh
em quay anh nhanh như tiếng lắc của xí ngầu
Chỉ bởi vì anh và hắn hơn thua nhau một chữ giàu
U know?
Duy Khánh:
Vậy thì thôi em đi đi
Đừng ngoảnh mặt lại làm chi
Toki Thành Thỏ:
Buông tay anh ra
Duy Khánh:
Tha cho hai ta
Toki Thành Thỏ + Duy Khánh:
Vì anh chẳng thể ngừng suy nghĩ

Lê Xuân Tiền:
Buông taу nhưng sao anh muốn biết
Where did уou go
Where did уou go

BB Trần:
Buông taу nhưng con tim vẫn muốn nói
Where did уou go
Where did уou go

Thuận Nguyễn:
Ѕao anh chênh vênh giữa lối ấу vẫn đi về
Để thấу lòng anh cần em biết bao

Toki Thành Thỏ:
Buông taу nhưng sao anh muốn biết
Where did уou go
Where did уou go' where slug = 'buong-tay' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and (lyrics is null or lyrics = '');
update public.performances set karaoke_url = 'https://youtu.be/LlouvPHNV8g?si=_glQ1F01cF6WXPFu' where slug = 'buong-tay' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = '[Verse 1: K.O]
Có khi nào em bỗng thấy lạc lõng giữa đám đông?
Có khi nào sợ hãi thấy mình em giữa cơn giông?
Có khi nào là mãi mãi? Có nỗi sầu còn vương
Mỗi đêm dài lại thức giấc, bình minh sang vội vàng
Lặng nhìn quanh, đứng chơ vơ một mình
Màn đêm như vỡ tan
Lặng tìm quanh, đôi mắt ai vô hình
Tìm đâu xa quá xa

[Verse 2: 14 Casper & Đông Hùng]
Đã đến lúc định đoạt cái kết của ngươi
Ta sẽ tước đi hình hài và những phần người
Ta là định mệnh nên ngươi không thể tránh được bất hạnh có thật
Ngươi từ nay sẽ phải hoá thành quái vật mà thôi
Ngươi là ai mà cho rằng ta phải gánh chịu bất hạnh như vậy?
Khi định mệnh ập tới thì có là ai cũng sẽ phải nhận lấy
Không có chỗ cho đúng sai, ngươi chẳng thể cầu xin lại
Ta đến khi cần phải đến, định mệnh sẽ ập xuống bất kì ai
Định mệnh cứ đến không cần báo trước
Định mệnh đã đến làm sao tránh được?
Định mệnh của ngươi đã từng có tất
Định mệnh của ngươi giờ là quái vật

[Chorus: Đông Hùng & K.O]
Tôi chợt xa, hah
Tôi chợt xa, hah
Chợt xa hơi ấm trên môi
Tôi chợt quên hết
Tôi chợt quên hết
Chợt quên ký ức trong tôi
Em chợt xa, hah
Em chợt xa, hah
Và mang vỡ nát qua tôi
Em chợt quên hết
Em chợt quên hết
Chợt quên ký ức trong tôi

[Verse 3: 14 Casper & Đông Hùng]
Khi trời qua hừng đông, vạn vật cùng bừng sáng, nhân gian chờ mong
Là ngày mà hiệp sĩ ánh sáng trở về
Đồng đội lại cùng ta diệt ác trừ tà, oh-oh
Ngươi đừng quá ngạo nghễ, định mệnh của ta vốn dĩ là thế
Ta đâu làm sai? Ta đâu hại ai?
Mặc kệ đời ta dẫu cho có tan nát cũng thế thôi mà
Gươm trên tay ta chinh phạt hiểm ác tiếng bay xa
Sự thật là do ta đưa ra, quái vật là lũ chỉ biết dối trá
Xé dọc màn đêm trường, ta trả lại bình minh về cho cả thiên hạ
Có phủ hết lên một vạn lớp cát bụi thì ta vẫn thấy tia ánh sáng nhập nhoà
Phía trước ngươi chỉ còn lại vực thẳm mà thôi
Cứ bước đến vì định mệnh đã phơi bày rồi
Không ai có thể ngăn được lại, khi vó ngựa ta đã tới
Fight!

[Chorus: Đông Hùng & 14 Casper]
Tôi chợt xa
Chợt xa
Xa hơi ấm trên môi
Tôi chợt quên
Chợt quên hết
Quên ký ức trong tôi
Xa, hah
Xa hơi ấm trên môi
Quên hết
Quên ký ức trong tôi
Tôi chợt xa, hah
Tôi chợt xa, hah
Chợt xa hơi ấm trên môi
Em chợt quên hết
Chợt quên hết
Chợt quên ký ức trong tôi

[Outro: K.O]
Tôi chợt xa
Chợt xa
Xa hơi ấm trên môi
Em chợt quên hết
Quên hết
Quên ký ức trong tôi' where slug = 'xa' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and (lyrics is null or lyrics = '');
update public.performances set karaoke_url = 'https://youtu.be/Lc8g4MjnviE?si=rjTWFa6kPTo58kIi' where slug = 'xa' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = '[Intro: All]
Hôm nay anh mơ ánh nắng về tình cờ
Phút mong chờ có bao giờ đến như ngày còn thơ
Cho đôi ta sẽ không phai nhanh như màu lá

[Verse 1: It''s CHARLES & Trịnh Thăng Bình]
Ngày hôm qua, một mình ta ngồi ngân nga vài câu ca
Khi chiều hoàng hôn vừa đến trước sân nhà, ooh-woah
Chợt nhận ra dường như em vừa đi qua cuộc đời ta
Và em gieo vào lòng ta nhiều kí ức xa lạ, ooh-woo

[Pre-Chorus: Will]
Người nơi ấy biết chăng nơi này anh cô đơn bao ngày
Người đâu thấy xót xa hao gầy riêng anh chốn đây

[Chorus: Đại Nghĩa & Đinh Mạnh Ninh]
Khi em ra đi quá khứ còn lại gì? (Còn lại gì?)
Trái tim này, mắt môi này trót trao người nào hay
Khi em ra đi quá khứ còn lại gì nữa đâu?
(Chỉ riêng mình anh, nhìn lại xem quá khứ còn lại gì)
Hôm nay anh mơ ánh nắng về tình cờ (oh-oh)
Phút mong chờ có bao giờ đến như ngày còn thơ?
Cho đôi ta sẽ không phai nhanh
Như màu lá, của ngày hôm qua

[Verse 2: Trịnh Thăng Bình & Will]
Nếu quá khứ lúc đấy quá đắng cay
Anh rất muốn đến để đổi thay
Khi chúng ta chẳng còn lại gì trong tay
Chẳng còn nụ cười như lúc đầu
Dại khờ ngọt ngào trong mắt nhau
Thời gian mình còn lại là được bao lâu
Người bước đi bao giọt nước tràn ly
Ngàn nghĩ suy con tim chẳng nghe chính mình
Đã đến lúc khép lại chương cuối chẳng còn thời gian để xoá nhoà
Từng là tất cả chỉ để thành hai người xa lạ

[Pre-Chorus: Đại Nghĩa]
Người nơi ấy biết chăng nơi này anh cô đơn bao ngày
Người đâu thấy xót xa hao gầy, tim anh tan nát

[Chorus: Đinh Mạnh Ninh & It''s CHARLES]
Khi em ra đi quá khứ còn lại gì?
Trái tim này, mắt môi này trót trao người nào hay
Khi em ra đi quá khứ còn lại gì nữa đâu?
(Chỉ riêng mình anh, nhìn lại xem quá khứ còn lại gì)
Hôm nay anh mơ ánh nắng về tình cờ
Phút mong chờ có bao giờ đến như ngày còn thơ?
Cho đôi ta sẽ không phai nhanh
Như màu lá của ngày hôm qua

[Bridge: It''s CHARLES, Đinh Mạnh Ninh, Đại Nghĩa, All]
Anh học cách gọi tên nỗi nhớ
Như gọi tên một mùa đã qua
Khi anh thôi tìm em giữa đám đông
Khi ta thôi tìm nhau trong giấc mộng, oh-woah
Cho anh quên đi cơn mơ mà anh đã từng nhớ
Cho anh quên đi bao nhiêu lần ta đã vụn vỡ
Cho tháng năm kia ngủ yên, một lần này và mãi mãi

[Chorus: All]
Khi em ra đi quá khứ còn lại gì?
Trái tim này, mắt môi này trót trao người nào hay
Khi em ra đi quá khứ còn lại gì nữa đâu?
Hôm nay anh mơ ánh nắng về tình cờ
Phút mong chờ có bao giờ đến như ngày còn thơ?
Cho đôi ta sẽ không phai nhanh
Như màu lá của ngày hôm qua

[Outro: All]
Quá khứ còn lại gì?
Quá khứ còn lại gì?
(Của ngày hôm qua)
Quá khứ còn lại gì?
Quá khứ còn lại gì?
(Của ngày hôm qua)' where slug = 'qua-khu-con-lai-gi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and (lyrics is null or lyrics = '');
update public.performances set karaoke_url = 'https://www.youtube.com/watch?v=L2T0esRfV0w' where slug = 'qua-khu-con-lai-gi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = '*Lọc cà lọc cà lọc, lọc cà nhong nhong nhong
Lọc cà lọc cà lọc, lọc cà nhong nhong nhong

Thái Lê Minh Hiếu:
Nhong nhong nhong cha làm con ngựa
Để cho con vui cưỡi trên lưng
Nhong nhong nhong cha làm con ngựa
Để cho con vui thỏa tiếng cười

Thái VG:
Nhong nhong nhong
Ba đã không còn là thằng bé long nhong
Ngày đầu tiên ba thấy mặt con
You know I’ll never leave you alone
Nhong nhong nhong
Mới làm ba nên ba chẳng biết đâu
Biết cái gì cần thiết đâu
Learning as I go through
Đau đầu đau đầu đau đầu
Ba chẳng biết tương lai sau này
Kiếm cho ví ba thật mau đầy
Sắp xếp cho thật ngay ngắn
Có ba, con đừng lo lắng
(Ba con làm mạnh)
Tiền nước, tiền điện, tiền tăng, tiền xăng, tiền ăn, tiền nhà
(Ba con làm mạnh)
Ba rap ba bán ba kiếm dollar ba chi tiền nhà
(Gia đình làm mạnh)
Biết là không dễ hy vọng to lớn đặt vào con
Không ngại vất vả, ba làm tất cả
chỉ để nuôi lớn mặt trời con
Ba chẳng có sao đâu (êiii)
Chẳng có sao đâu (êiii)
Không có xa đâu (êiiii)
Kho báu bé con đây (êi êi êi)

*Ba ơi con muốn mua con ngựa này

Huỳnh Lập:
Nhong nhong nhong ngựa phi thật khùng
Hai cha con cùng ngã lăn đùng…

Con biết ba chỉ là ba
Lần đầu mà ba tập làm ba
Là những lần ba phải đi làm xa
Giấu đi vất vả, mang nụ cười về nhà cùng quà trên tay

Thái Lê Minh Hiếu:
Để cho con được thấy yên lòng
Vì đời ba con đã lắm bão giông

Huỳnh Lập:
Thế giới của con là trắng xanh vàng đỏ
Thế giới của ba là trầy xát đôi tay
Để con chẳng thua ai được thắt khăn quàng đỏ
Ba con phải làm lụng quên mất đêm ngày
Ba ơi ba đói nhưng sao ba không nói
Khi đèn đường le lói thì ba con mới tan ca
Ba con mua bánh
Ba con mua quà
Ba mua cho con sao không mua cho ba

*Ba ơi

Thái Lê Minh Hiếu:
Biết bao sương gió trên vai gầy
Mà con thơ nào đâu thấy
Phải đến khi con làm cha như cha rồi
Thì con mới hiểu là

Huỳnh Lập:
Con ăn những món ba con chưa thử
Quần áo con tươm tất, ba con lấm lem
Cho con yên giấc kể cả những ngày mưa phủ
Ngập lặn giữa thành phố ba như cái chấm đen

Thái Lê Minh Hiếu:
Là bình minh tựa đầu nơi con dựa vào
Bình yên đằng sau tấm lưng
Là dịu êm ngày đầu lo lắng mai sau
Đời cha nào đâu dễ

*Nhong nhong nhong cha làm con ngựa
Để cho con lên cưỡi trên lưng
Nhong nhong nhong cha làm con ngựa
Để cho con vui thỏa tiếng cười

Huỳnh Lập:
Ba ơi mệt không?
Thái Lê Minh Hiếu:
Ba cười không nói
Huỳnh Lập:
Hay mình đi chơi?
Thái Lê Minh Hiếu:
Ba lười nên thôi
Huỳnh Lập:
Ba muốn gì không?
Thái Lê Minh Hiếu:
Ba cười ba nói
Huỳnh Lập:
Ba chỉ muốn bên gia đình ba thôi

Thái Lê Minh Hiếu:
Phải đến khi con làm ba như ba rồi
Huỳnh Lập:
Thì ba ơi, ba mệt lắm đúng hông?
…

*Nhong nhong nhong cha làm con ngựa
Để cho con lên cưỡi trên lưng
Nhong nhong nhong cha làm con ngựa
Để cho con vui thỏa tiếng cười
Nhong nhong nhong ngựa cha mệt quá
Con không biết con nói ngựa phi
Nhong nhong nhong ngựa phi thật khùng
Hai cha con cùng ngã lăn đùng…

*Nhong nhong nhong cha làm con ngựa
Để cho con lên cưỡi trên lưng
Nhong nhong nhong cha làm con ngựa
Để cho con vui thỏa tiếng cười
Nhong nhong nhong ngựa cha mệt quá
Con không biết con nói ngựa phi
Nhong nhong nhong ngựa phi thật khùng
Hai cha con cùng ngã lăn đùng…

Thái Lê Minh Hiếu:
Người là bình minh tựa đầu nơi con dựa vào
Bình yên đằng sau tấm lưng
Là dịu êm ngày đầu lo lắng mai sau
Đời cha nào đâu dễ

Huỳnh Lập:
Nhong nhong nhong cha làm con ngựa
Mong cho con hạnh phúc con ơi
Nhong nhong nhong cha làm con ngựa
Để cho con nương tựa suốt đời

Thái Lê Minh Hiếu:
Để cho con được thấy yên lòng
Vì đời cha con chỉ còn tấm lưng còng

Huỳnh Lập:
Nhong nhong nhong cha làm con ngựa
Mong cho con hạnh phúc con ơi
Nhong nhong nhong cha làm con ngựa

Thái Lê Minh Hiếu:
Để cho con nương tựa suốt đời…

*Nhong nhong nhong cha làm con ngựa
Để cho con lên cưỡi trên lưng
Nhong nhong nhong cha làm con ngựa
Để cho con vui thỏa tiếng cười
Nhong nhong nhong ngựa cha mệt quá
Con không biết con nói ngựa phi
Nhong nhong nhong ngựa phi thật khùng
Hai cha con cùng ngã lăn đùng…' where slug = 'nhong-nhong-nhong' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and (lyrics is null or lyrics = '');
update public.performances set karaoke_url = 'https://youtu.be/Ed993YKUY-U?si=f7sDHyTsDC8LyaF7' where slug = 'nhong-nhong-nhong' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = '🪭 Thanh Duy:
[Hò] Vó ngựa vỗ về nước non
(Fansub: Ah Ahhh Ahhh Ahhhh Ahhhh
Chứ vó ngựa chứ vó ngựa vỗ về nướccc áaa nonnnn)

😺 Mew Amazing:
[Rap] Nghe này
Bốn bề đông tây hai bên giao thoa
Muốn về thăm nơi xưa khi trao hoa
Có rồi! Vinh quang trong tay ta
Dát vàng quê hương bằng triệu ngọc ngà
Chiến mã xé gió anh lao muôn phương
Dẫu ngày mưa nắng không buông dây cương
Nhớ ngày cậu bé còn non chân đi
Cuối cùng anh ấy hôm nay vinh quy!

🐰 Jun Phạm:
Vó ngựa rung mặt đất ngàn cân
Đi tựa mây chiều theo phong vận
Quyết thành danh nhưng cũng phải thành nhân
Sức trai tráng thỏa chí tang bồng
Phi thật nhanh trời sắp hừng đông
Mau về ngay người ấy còn trông
Hey!
Vượt ngàn dặm từ xa
Về đây nghe hát bên dòng Hương giang

🪭 Thanh Duy:
Ngựa ô ý a ngựa ô (Fansub: Ngựa ô a í a ngựa ô)
Đang tắm dưới hồ bắt lên mà thắng
Tình tang nọn tang tính
Tính tang nọn tang tình
Thiếp theo chàng ý là về dinh
Thiếp theo chàng ý là về dinh

Nhà Vinh Quy Bái Tổ:
Bữa ni vinh quy bái tổ
Để anh vu quy đón cổ
Bữa ni vinh quy bái tổ
Để anh vu quy đón cổ

😺 Mew Amazing:
Công thì khéo thế này

🐰 Jun Phạm: (Chuẩn luôn!)

🪭 Thanh Duy:
Dung nhan thật mê say

🐰 Jun Phạm: (Hey)

😺 Mew Amazing:
Ngôn hành duyên dáng vậy

🐰 Jun Phạm: (Chả điêu)

🪭 Thanh Duy:
Hạnh đức người thẳng ngay

😺 Mew Amazing:
Úi xời!
Sao cứ say say
anh tao nhân mặc khách
Em cứ xoay xoay
đôi chân theo nhịp phách
Em chớ loay hoay
em luôn là đặc cách
Ta nói yêu em
tuôn ra vanh vách

🐰 Jun Phạm:
Trước đám đông xưng danh anh tài
Khiến các em tương tư đêm dài
Nói thế thôi anh không yêu sơ sài
Hứa với em anh sẽ yêu em hoài

😺 🪭 Mew Amazing + Thanh Duy:
Trước mắt anh 33 anh tài
Bất ngờ vì giọng anh đang ngân nga

🪭 Thanh Duy: (Ah Ahhhhhh)

Nhà Vinh Quy Bái Tổ:
Nguyện đồng vợ đồng chồng suốt kiếp
Kết duyên phu thê tát cạn biển đông
Nguyện ngày ngày dùi mài ý chí
Quyết mang thân trai đáp đền non sông

Nguyện đồng vợ đồng chồng suốt kiếp
Kết duyên phu thê tát cạn biển đông
Nguyện ngày ngày dùi mài ý chí
Quyết mang thân trai đáp đền non sông

Ngựa ô ý a ngựa ô (Fansub: Ngựa ô a í a ngựa ô)
Đang tắm dưới hồ bắt lên mà thắng
Tình tang nọn tang tính
Tính tang nọn tang tình
Thiếp theo chàng ý là về dinh
Thiếp theo chàng ý là về dinh

Bữa ni vinh quy bái tổ
Để anh vu quy đón cổ
Dinh lại về dinh
Bữa ni vinh quy bái tổ
Để anh vu quy đón cổ
DINH LẠI VỀ DINH' where slug = 'ly-ngua-o-hue' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and (lyrics is null or lyrics = '');
update public.performances set karaoke_url = 'https://youtu.be/6mFwHOyi5f8?si=WonAJgbYRV5NAGj0' where slug = 'ly-ngua-o-hue' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = '[Verse 1: Nguyễn Văn Chung, Neko, Phùng Minh Cương & Tùng Mint]
Chắc em còn buồn lắm
Từ ngày tôi đi người chẳng nói năng câu gì
Đôi bài ca gửi đến cuộc đời cũng chẳng bằng đôi lời em nói ra
Chắc em còn đau lắm
Gục đầu trên vai rồi nước mắt rơi đôi dòng
Và nước mắt cứ thế lang thang đi dọc nhân gian
Này người yêu ơi, sẽ có những hôm trái gió trở trời
Hãy mặc thật ấm
Đường về khuya ngoại ô sớm vãn ánh đèn
Khi sương lên em hãy về nhà sớm
Dù rằng anh biết cũng có những khi em khóc nấc không thành lời
Lúc nhớ đến kỉ niệm xưa
Hãy cứ khóc thật to nếu như em thấy buồn
Trong cơn mơ rồi ngày kia tới

[Chorus: All]
Vào một ngày mưa rơi thành phố lấp lánh ánh sáng của cầu vồng
Và đoàn tàu phương xa về ghé đến phía trước bến tàu bềnh bồng
Rồi tôi sẽ bước, sẽ bước đến bên người tôi yêu
Tặng em câu hát xua hết đìu hiu
Vào một ngày mưa rơi thành phố lấp lánh ánh sáng của cầu vồng
Và đoàn tàu phương xa về ghé đến phía trước lúc trời hừng đông
Rồi ta bên nhau, bên nhau nhảy múa như là mơ, như là mơ, như là mơ
Hãy nhớ rằng anh sẽ đến cùng cơn mưa

[Verse 2: Nguyễn Văn Chung & Neko]
Không thể khiến đoá hoa tàn lại nở
Không thể gắn chiếc ly từ nhiều mảnh vỡ
Chỉ có thể trân trọng nhau từng phút từng giờ
Yêu nhau khi ta còn thở
Ta tìm nhau qua niềm đau
Phải chấp nhận thực tế mọi thứ đã chìm sâu
Mùa mưa đã qua thật mau
Dù chưa thể xa rời nhau
Còn gì đâu khi nắng lên rồi
Trắng bên đồi, vắng tên người
Góc ta ngồi giờ đây chẳng ai cười
Chẳng còn đâu nữa

[Chorus: All]
Vào một ngày mưa rơi thành phố lấp lánh ánh sáng của cầu vồng
Và đoàn tàu phương xa về ghé đến phía trước bến tàu bềnh bồng
Rồi tôi sẽ bước, sẽ bước đến bên người tôi yêu
Tặng em câu hát xua hết đìu hiu
Vào một ngày mưa rơi thành phố lấp lánh ánh sáng của cầu vồng
Và đoàn tàu phương xa về ghé đến phía trước lúc trời hừng đông
Rồi ta bên nhau, bên nhau nhảy múa như là mơ, như là mơ, như là mơ
Hãy nhớ rằng anh sẽ đến cùng cơn mưa

[Bridge: Tùng Mint]
Anh biết dù thời gian chẳng thể quay lại
Tình yêu của anh vẫn luôn tồn tại
Và anh xin em thay anh đi về tương lai

[Interlude: Bé Audi]
Ba đừng đi!

[Outro: Nguyễn Văn Chung, Tùng Mint, Neko & Phùng Minh Cương]
Vào một ngày mưa rơi thành phố lấp lánh ánh sáng của cầu vồng
Và đoàn tàu phương xa về ghé đến phía trước lúc trời hừng đông
Rồi ta bên nhau, bên nhau nhảy múa như là mơ, như là mơ, như là mơ
Hãy nhớ rằng anh sẽ đến cùng cơn mưa
Hãy nhớ rằng anh sẽ đến cùng cơn mưa' where slug = 'anh-se-den-cung-con-mua' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and (lyrics is null or lyrics = '');
update public.performances set karaoke_url = 'https://youtu.be/R3Hw2zwfRTE?si=KIxf-DTHISf13oHn' where slug = 'anh-se-den-cung-con-mua' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = '[Intro: Hoàng Tôn]
Woah, oh oh oh

[Verse 1: Hồ Đông Quan, Hà An Huy, OSAD & Thỏ]
Lúc kết thúc đêm nay là hai chúng ta
Một người bước về phía mặt trời
Một người đứng nhìn về xa xôi
Đã hứa mãi bên nhau tìm bình yên ấy
Giọt nước mắt em rơi ướt đôi vai gầy
Lòng anh vẫn bồi hồi nơi đây
Xin em cười lên và quên đi
Lau sạch đôi hàng mi, xin đừng mang nhiều suy nghĩ
Sao đôi môi lặng im chẳng nói?
Anh đang hi vọng ở nơi góc tối
Mai đây, mình anh và mênh mông
Sương lạnh đêm mùa đông căn phòng trống
Dòng nhật kí, nhớ em

[Chorus: Hoàng Tôn]
Baby I believe in you, baby I believe in you
Dù cho bao đớn đau, em sẽ mau vượt qua
Baby I believe in you, baby I believe in you
Hàng cây vẫn bồi hồi, ngày ta bước chung đôi với nhau

[Verse 2: OSAD, Hồ Đông Quan, Hà An Huy & Hoàng Tôn]
Rồi ngày mai ở cạnh em chỉ còn một khoảng trống
Chẳng còn vòng tay nào ôm lấy vào từng chiều mùa đông
Nơi anh con tim đã từng ngày héo mòn chẳng còn sự sống
Và đoạn đường này cuối cùng thì chẳng còn một người đợi mong
Baby em phải quên đi, đau thương đang vương ở trên mi
Mau qua thôi em từng đêm suy, khi xung quanh em chẳng còn người tên Huy
Anh sẽ nhớ mãi chiều hôm ấy, tương tư anh lưu đầy trang giấy
Nụ cười ngày nào còn đây, vậy mà giờ lưu biệt trời mây
Sẽ có nước mắt lăn thật dài
Sẽ có những phút giây mệt nhoài
Bóng tối trống vắng ôm bờ vai
Don''t you worry I''m alright
Mai sau dù cho ở bên ai chỉ mong rằng em vui và luôn được yêu thương
Ở một nơi nào xa xôi anh chỉ mong rằng hoa rơi ngập trời nơi em tới

[Chorus: Hồ Đông Quan, Hoàng Tôn & Hà An Huy]
Baby I believe in you (I believe in you)
Baby I believe in you (I believe in you)
Dù cho bao đớn đau, em sẽ mau vượt qua (Oh-oh-oh-ooh)
Baby I believe in you (I believe in you)
Baby I beliеve in you
Hàng cây vẫn bồi hồi, ngày ta bước chung đôi với nhau

[Bridge: Thỏ]
Những khoảnh khắc mà ta từng bên cạnh nhau
Sẽ chẳng bao giờ quên dù lòng thêm đau
Anh đã kiếm tìm em khắp chốn tinh cầu
Muôn kiếp sau vẫn không bớt mối tình sầu
Tâm hồn anh là nơi màn đêm phủ lối
Em tựa như vầng trăng lạc vào đây thôi
Rực rỡ, ngỡ như trong giấc mơ

[Outro: Hoàng Tôn & Hà An Huy]
Ngày mai anh phải xa nơi này (anh phải xa nơi này)
Để lại bao dấu yêu ở đây (ooh-ooh-ooh)
Dù cho bao đắng cay, em sẽ quên được thôi, yеah
Thật lòng anh chẳng muốn xa rời (anh chẳng muốn xa rời)
Và tiếc nuối vẫn luôn đầy vơi
Nợ em cả bầu trời, nợ em cả một đời' where slug = 'no-em-ca-bau-troi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and (lyrics is null or lyrics = '');
update public.performances set karaoke_url = 'https://youtu.be/a3Z2Oa3o0UM?si=QdX4YbM9HtaOeol7' where slug = 'no-em-ca-bau-troi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = '(Let me go)

[THƠM (Da LAB)]
Còn chi em tiếc nuối
Và đây là phút cuối cùng
Có nói gì cũng thế thôi em à~
Chẳng được chi

[HOÀNG DŨNG]
Chắc chắn là chấm hết
Con tim này đã chết chết chết chết từ lâu
Tình này trao em từ phút giây ban đầu
Em chẳng thiết tha mong cầu I know wow
(Em em à ah~)

[CHENG]
Anh vốn chẳng là gì trong mắt em
Em chẳng cần nói đâu
Trước kia trái tim em sắt đá
Em vứt trong hố sâu
Trò chơi giờ là hồi kết
Nên em vội quay lại phía sau
Chuyện mình chẳng còn gì đâu
Nên em đừng mong phút ban đầu

[HOÀNG DŨNG]
Vì mọi chuyện giờ đã khác
Anh cũng chẳng mong một cảm giác yêu đương gì đâu
YAH you know oh~
Chẳng còn điều gì cần thiết ngay bây giờ
Anh cũng chẳng biết đâu em à, Bae let me go oh~

[VƯƠNG ANH TÚ]
Trên lưng ngựa mang theo khát khao
Muốn chiếm em nhưng phải breakdown
Em đang không muốn làm gì có cách nào
Tình duyên lận đận biết sao?
Yêu em lúc não không tỉnh táo
Đâu ngờ sau lớp áo em rắp tâm ngụy tạo
Hiện thân trong em là con cáo
Anh là thỏ trốn em bằng cách nào?!

[HOÀNG ROB]
Anh tiến về thế giới mới
Trên thảo nguyên rực cháy khúc tráng ca
Có hoa lửa bùng trong ánh mắt
Set me free, set me free
Căng buồm đến đại dương xa xôi
Hải đăng vẫn khiêu vũ nơi bóng tối
Nước mắt rơi hoang mạc không lời
Đâm chồi vươn lên một nhành hoa

[HOÀNG DŨNG]
Anh vốn chẳng là gì trong mắt em
Em chẳng cần nói đâu

[THƠM (Da LAB)]
Trước kia trái tim em sắt đá em vứt trong hố sâu bae

[HOÀNG ROB]
Trò chơi giờ là hồi kết nên em vội quay lại phía sau

[CHENG]
Chuyện mình chẳng còn gì đâu
Nên em đừng mong gì hơn nữa

[VƯƠNG ANH TÚ]
Vì mọi chuyện giờ đã khác
Anh cũng chẳng mong một cảm giác yêu đương gì đâu
YAH you know oh oh oh~
Chẳng còn điều gì cần thiết ngay bây giờ
Anh cũng chẳng biết đâu em à Bae let me go oh oh oh~

[THƠM (Da LAB)]
Chẳng còn điều gì để

[HOÀNG DŨNG]
Cố níu kéo thêm nữa đâu

[HOÀNG ROB]
Vì một sự thật là

[HOÀNG DŨNG]
Anh chẳng thể nào cứ mang khổ đau như vậy

[THƠM (Da LAB)]
Chẳng còn điều gì để

[HOÀNG DŨNG]
Cố phải níu nên thế em cứ đi

[THƠM (Da LAB)]
Vì một sự thật là

[HOÀNG DŨNG]
Anh đã cố mà cố lại càng đau em à

[THƠM (Da LAB)]
Là đúng hay là sai tình yêu không phải sai lầm
Tình đẹp giống như là hoa mà đau như ngàn gai đâm
Anh vẫn sẽ phải thoát ra
(vì mọi chuyện giờ đã)
You got to let me go
(vì mọi chuyện giờ đã)
Anh vẫn sẽ phải thoát ra
(vì mọi chuyện giờ đã)
Ye~~~~~

(VÌ MỌI CHUYỆN GIỜ ĐÃ) x3

[HOÀNG DŨNG]
KHÁCCCCC
Ta chẳng còn quen như phút đầu

[CHENG]
Chẳng còn điều gì cần thiết ngay bây giờ
Anh cũng chẳng biết đâu em à bae let me go

[THƠM (Da LAB)]
Chẳng còn điều gì để

[NHÀ HOA LỬA]
CỐ NÍU KÉO THÊM NỮA ĐÂU
VÌ MỘT SỰ THẬT LÀ
ANH CHẲNG THỂ NÀO CỨ MANG KHỔ ĐAU NHƯ VẬY
CHẲNG CÒN ĐIỀU GÌ ĐỂ
CỐ PHẢI NÍU NÊN THẾ EM CỨ ĐI
VÌ MỘT SỰ THẬT LÀ
ANH ĐÃ CỐ MÀ CỐ LẠI CÀNG ĐAU EM À' where slug = 'let-me-go' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and (lyrics is null or lyrics = '');
update public.performances set karaoke_url = 'https://youtu.be/Oq6fu24I_LI?si=u-g8dyA8s5T6bWPV' where slug = 'let-me-go' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = 'Cô đơn cô đơn nỗi đau
Cõi đời lạc lõng như vô tình
Sao quên đi những tháng năm
Êm đềm hạnh phúc trong tầm tay
Tha phương xa trông cố hương
Tiếng còi tàu xé tan cõi lòng
Xót xa khi mảnh đời về đâu đêm tối
Mong manh mong manh khói sương
Vẫn là ngọn gió hay vô tình
Mơ xa xôi trong giấc mơ
Bỗng người chợt đến ta nào hay
Đôi khi nghe bao xót xa
Tiếc thời gian đã trôi quá mau
Hãy quên đi ngày xưa
Chợt bừng tỉnh giữa cơn mơ

Giã từ dĩ vãng quay lưng còn vương chi kiếp tội tình
Giã từ dĩ vãng mây trôi đã xa rời xa quê nhà
Giã từ quên đi cay đắng, quên đi giọt nước mắt rơi
Giã từ, giã từ dĩ vãng xưa qua trong mơ

Mong manh mong manh khói sương
Vẫn là ngọn gió hay vô tình
Mơ xa xôi trong giấc mơ
Bỗng người chợt đến ta nào hay
Đôi khi nghe bao xót xa
Tiếc thời xuân đã trôi quá mau
Hãy quên đi ngày xưa
Chợt bừng tỉnh giữa cơn mơ

Giã từ dĩ vãng qua đi mùa xuân nắng ấm tình nồng
Giã từ dĩ vãng xa xôi lỡ gieo sầu vương mắt ai
Giã từ cho ta mong nhớ yêu thương người mãi mãi thôi
Giã từ, giã từ dĩ vãng xưa qua trong mơ

~

Giã từ, giã từ dĩ vãng
Giã từ cho ta mong nhớ yêu thương người mãi mãi thôi
Giã từ, giã từ dĩ vãng xưa qua trong mơ' where slug = 'gia-tu-di-vang' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (lyrics is null or lyrics = '');
update public.performances set karaoke_url = 'https://youtu.be/DVkYJX3wd5E?si=_2wk-E_gPVtSENYj' where slug = 'gia-tu-di-vang' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = 'Hoa vẫn hồng trước sân nhà tôi
Chim vẫn hót sau vườn nhà tôi
Giọt nắng bâng khuâng
Giọt nắng rơi rơi bên thềm
Bài hát bâng khuâng
Bài hát mang bao kỷ niệm
Những ngày đã qua
Lâu lắm rồi em không đến chơi
Cây sen đã lá bạc như vôi
Sỏi đá rêu phong
Sỏi đá chưa quên chân người
Bài hát rêu phong
Bài hát viết không nên lời
Đã vội lãng quên

Bài hát tìm trong nỗi nhớ từng ngày bình yên
Bài hát tìm trong ký ức cuộc tình đầu tiên
Trả lại cho tôi, trả lại cho em
Trả về hư không giọt nắng bên thềm

Khi thấy buồn em cứ đến chơi
Chim vẫn hót trong vườn đấy thôi
Chỉ có trong tôi ngày đã sang đêm lâu rồi
Bài hát cho em giờ đã hát cho mọi người
Để rồi lãng quên

Bài hát tìm trong nỗi nhớ từng ngày bình yên
Bài hát tìm trong ký ức cuộc tình đầu tiên
Trả lại cho tôi, trả lại cho em
Trả về hư không giọt nắng bên thềm
Ooh-woah-ooh-woah, hah
Bài hát tìm trong khói thuốc từng giờ bình yên
Bài hát tìm trong lá biếc từng chiều hoàng hôn
Còn lại trong tôi, còn lại trong em
Chỉ là lung linh giọt nắng bên thềm, hah-ooh-hah, hah' where slug = 'giot-nang-ben-them' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (lyrics is null or lyrics = '');
update public.performances set karaoke_url = 'https://youtu.be/h7dkFNohnyA?si=E3sIaxgWqeAeVjRG' where slug = 'giot-nang-ben-them' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = 'Anh đã từng nghe nhiều người ngăn cản (Ngăn cản)
Họ nói rằng anh không có căn bản (Căn bản)
Họ thấy anh làm họ lại bàn tán (Oh)
Họ nói rằng thứ âm nhạc này nhàm chán
Anh vẫn rap vì anh biết
Ở đâu đó ngoài kia vẫn có người thích những gì anh viết
Cuộc đời anh cứ để anh quyết (Yah)
Số lần anh on top vote kể không xiết
Yeah, từ khi anh học toán họ đã biết thế nào là nam tính
Anh đi đóng phim và từ đó họ có vai nam chính
Từ khi mới đẻ anh đã mang dáng vẻ một nam nhi
Tứ mã nan truy là khi chưa gặp con ngựa của Nam phi
Đường anh đi quá khó
Mà để trèo lên cao anh phải trả cái giá đó
Họ cho anh không được mấy lời hay ho
Mà nếu anh nghe họ thì chắc là gay to

Sau bao nhiêu lần sai
Nhiều lần con tim như sờn chai
But things are gonna be alright
Everything′s gonna be alright alright
Dẫu chẳng biết đến hồi kết sẽ về đâu
Lên thật cao hay là rơi xuống vực sâu
Những gì qua rồi let it go go go (Woah-ooh-woah-ooh-woah)

Sao phải xoắn, sao phải xoắn nhờ
Sao phải lăn tăn em ơi sao phải xoắn (Sao phải xoắn)
Sao phải xoắn, sao phải xoắn nhờ
Đâu sẽ có đó sao phải xoắn
Dù ngày nắng hay ngày mưa
Dù là thắng hay là thua
Dù là đắng hay là chua
Làm sao phải xoắn, làm sao phải xoắn (Anh Sơn)

Mấy năm đi làm idol (Idol)
Chẳng kiếm được bài nào viral (Viral)
Tiêu cực lại bảo là tại số
Nhưng mà không cam nên là lại cố
Đã từng cùng 5 thằng bạn chạy show
Nhưng mà giờ solo mỗi thằng ở một chỗ
Cả đống ngành nghề đã từng đụng chạm vô
Mà anh chỉ mê đồ rê mi fa sol la si đố
Now I''m back (Back)
Trên con track (Track)
Anh dẫn con flow, trên từng nhịp phách
Cửa có hẹp thì anh vẫn lách (Huh, vẫn lách)
Dù khó đến đâu, anh biết là sẽ có cách
Từng gào thét trong phòng thu miệt mài bao đêm ngày
Để họ biết 100% anh dành cho game này
Nhiều lần ngã nhưng mà anh vẫn tìm cách đứng dậy
K.O vẫn cứ là O.K

Sau bao nhiêu lần sai
Nhiều lần con tim như sờn chai
But things are gonna be alright
Everything′s gonna be alright alright
Dẫu chẳng biết đến hồi kết sẽ về đâu
Lên thật cao hay là rơi xuống vực sâu
Những gì qua rồi let it go go go (Woah-ooh-woah-ooh-woah)

Sao phải xoắn, sao phải xoắn nhờ
Sao phải lăn tăn em ơi sao phải xoắn
Sao phải xoắn, sao phải xoắn nhờ
Đâu rồi sẽ có đó sao phải xoắn
Dù ngày nắng hay ngày mưa
Dù là thắng hay là thua
Dù là đắng hay là chua
Sao phải xoắn, làm sao phải xoắn

Nếu muốn thì cứ làm đi
Tại sao phải xoắn làm gì em ơi
Cuộc đời hay là cuộc chơi
Chỉ cần nhiệt huyết đừng với trong lòng
Đàn ông không nói dài dòng
Có làm có chịu vừa lòng các em
Chông gai anh đã quá quen
Chỉ cần đừng xoắn là game easy

(Sao phải, sao phải)
Sao phải xoắn, xoắn xoắn, sao phải xoắn nhở
Sao phải xoắn, xoắn xoắn, sao phải xoắn
Sao phải xoắn, xoắn xoắn, sao phải xoắn nhở
Sao nhở, sao nhở, sao nhở, sao nhở
Sao phải xoắn, xoắn xoắn, sao phải xoắn nhở
Sao phải xoắn, xoắn xoắn, sao phải xoắn
Sao phải xoắn, xoắn xoắn, sao phải xoắn nhở
Sao phải xoắn, sao phải xoắn' where slug = 'sao-phai-xoan' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (lyrics is null or lyrics = '');
update public.performances set karaoke_url = 'https://youtu.be/NThSQn9pdQM?si=Fxh2QPdPg85p4rDS' where slug = 'sao-phai-xoan' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = 'Đôi khi anh không biết vì sao
Đang cùng nhau ở nơi tầng cao
Sau vài ba câu nói
Lại khiến em nhói
Rồi tâm trạng em lại down
Đôi khi anh không biết mình sai
But baby I don′t wanna fight
Anh chỉ muốn ngủ say
Ở trong vòng tay của baby everynight
Baby anh không có ý gì tồi
Chỉ là bận nghĩ suy thôi
Đã qua bao nhiêu ngày rồi
Và rồi lại mấy đêm trôi
Khiến anh hết đứng lại ngồi
Chẳng hiểu được ý em sao
Muốn biết em đi đường nào
Nhưng mà em không nói gì em chỉ im lặng

Move, move body close to me
Move your body close to me tonight
Move, move body close to me
Move your body close to me tonight
Từng ngày từng ngày hỏi dò để biết ý em sao
Đoạn đường mật vụ này gian nan biết nhường nào
Mọi điều kiện nàng cần anh sẽ đáp ứng cho em
Nhưng em không cần, em không cần

Son môi đì-o em cũng không cần
Siêu xe xì po em cũng không cần
Đưa đi Kỳ Co em cũng không cần
Đưa phong bì to em cũng không cần
Đưa em đồ ăn em cũng không cần
Đưa em vào chăn em cũng không cần
Bao nhiêu lời văn em cũng không cần
Em không muốn phân trần

Move, move body close to me
Move your body close to me tonight
Move, move body close to me
Move your body close to me tonight

Chẳng biết ý em đang làm sao
Thật sự chẳng biết em đang muốn thế nào
Chỉ cần giải đáp cho anh chỉ một câu
Em im lặng, em im lặng
Baby em quá nhập tâm
Chắc em đang đóng kịch câm
Thứ 3, thứ 4, thứ 5, anh cứ luyên thuyên trông giống thằng hâm
Chờ im lặng đến sang năm
Bé ơi anh chẳng cam tâm
Lỗi do chính anh ngáo ngơ
Lỗi do chính anh nhảy số chậm
Anh sẽ đưa em vi vu
Nếu em muốn gì anh sẽ làm tất
Anh thề sẽ ngoan như Milu
Môi xinh hãy mở lời đi
Xin đừng bắt anh chờ đợi chi
Môi xinh hãy mở lời đi
Hay em muốn anh nhòe hàng mi?
Ánh mắt em làm cho mọi thứ cuồng quay đó
Rơi vào một thế giới ảo giác chìm đắm trong mật ngọt
Baby nói anh nghe cảm xúc từ lâu được chôn giấu

Move your body close to me tonight
Tonight, tonight, tonight, tonight, tonight, tonight
Close to me

Move, move body close to me
Move, move body close to me
Move your body close to me tonight
Move, move body close to me
Move your body close to, close to, close to me tonight' where slug = 'em-chi-im-lang' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (lyrics is null or lyrics = '');
update public.performances set karaoke_url = 'https://youtu.be/ygzzAhZge34?si=8-wMvZIcJaLVYI-b' where slug = 'em-chi-im-lang' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = 'Em đã cất bước quay mặt đi vội vàng
Chuyện hôm qua khiến cho lòng ta ngỡ ngàng
Giữa căn phòng im tiếng người
Ngoài kia gió gào mưa vẫn rơi
Mong em sẽ thứ tha lời nói vô tình
Giờ đây giữa trái tim còn in bóng hình
Có em kề bên nói cười
Người là ánh sáng của đời tôi

Khi em đã bước đi chẳng quay trở về
Nghe như trong lòng anh băng giá tái tê
Anh mới hay rằng trái tim đã hiến dâng người
Đời anh vô nghĩa khi lìa xa người ơi
Cơn giông tố nhỏ nhoi rồi sẽ phai tàn
Xin bao dung để tình yêu mãi chứa chan
Cõi thiên đường sẽ hoang tàn nếu vắng em
Ngàn trăng sao nhớ em đêm đêm
La-da-da-di-da
La-da-da-di-da
La-da-da-di-da-da-da-da-da-da

Anh gửi tâm sự qua trời cao xuống nới em ngồi
Mang bình minh này thay nụ hôn sưởi ấm đơn côi
Chỉ cần dù một khắc khi ngước nhìn trời em thấy vui
Một chút ánh sáng nhỏ nhoi sẽ thắp trong màn đêm anh lẻ loi
Người hỡi

Khi em đã bước đi chẳng quay trở về

(Hỡi)
Nghe như trong lòng anh băng giá tái tê
Anh mới hay rằng trái tim đã hiến dâng người
Đời anh vô nghĩa khi lìa xa người ơi
Cơn giông tố nhỏ nhoi rồi sẽ phai tàn
Xin bao dung để tình yêu mãi chứa chan
Cõi thiên đường sẽ hoang tàn nếu vắng em
Ngàn trăng sao nhớ em đêm đêm

Từng đêm anh thức, trong màn mưa rơi ngoài hiên
Bao nhiêu tổn thương mình giữ trong lòng riêng
Có những lúc muốn đi thật xa khỏi nơi này
Nhưng trái tim kéo anh quay về đây (Mình từng cãi vã)
Làm đau nhau rất nhiều (Nhưng sau tất cả)
Và anh vẫn không muốn mất điều mà hai đứa đã xây
Bằng ánh sáng và bóng tối
Dù tình yêu đau anh vẫn muốn bên em mà thôi
I′m tired of pretending that the damage ain''t deep
Some nights I lose myself, some nights I can′t sleep
If our love is a fire then we''re walking through flames
Holding on together while we breaking through the pain

Khi em đã bước đi chẳng quay trở về
Nghe như trong lòng anh băng giá tái tê
Anh mới hay rằng trái tim đã hiến dâng người
Đời anh vô nghĩa khi lìa xa người ơi
Cơn giông tố nhỏ nhoi rồi sẽ phai tàn

(Ơi)
Xin bao dung để tình yêu mãi chứa chan

(Huh-oh)
Cõi thiên đường sẽ hoang tàn nếu vắng em

(Got to be love, got to be love)
Ngàn trăng sao nhớ em đêm đêm
Ngàn trăng sao nhớ em' where slug = 'anh-sang-cua-doi-toi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (lyrics is null or lyrics = '');
update public.performances set karaoke_url = 'https://youtu.be/KvDvB1exvwc?si=3cxydDVe_vAhKhY2' where slug = 'anh-sang-cua-doi-toi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = 'Ngày sương gió, quấn áo ấm quanh thân mà đi
Mấy lúc ấy anh hay thầm nghĩ
Làm sao sống sót qua đông này
Ngày em tới sức sống cứ trong anh nhẹ nâng
Sức sống ấy theo em trào dâng
Làm đơm hoa ngập tràn bao vô vàn, vô vàn

Dường như trước khi em tồn tại
Nắng sớm hay mặt trời chưa từng có lý do ở lại
Nắng sinh ra để lại những gì trong vắt trong mắt em
Trong vắt trong mắt em thêm nhiệm màu
Và dường như trước khi em tồn tại
Ánh sao đêm chỉ là những giọt nước cơn mưa để lại
Trước khi em tồn tại anh tìm em khắp nơi đó đây
Theo gió Đông, gió Tây, em ở đâu?
Hóa ra em ở đây (Ở đây)
Hóa ra em ở đây
Hóa ra em ở đây

Thế giới nếu có em bên anh cùng tạc tạo
Vậy thì, có lẽ nước mắt sẽ không rơi một lần nào (Ooh)
Giữa hằng hà sa số kết cục ta lại va lấy nhau
Vươn lên mầm xanh từ đất sâu, yeah
Anh đã chờ em từ rất lâu, yeah
Em mang tia sáng rọi vào đêm tối
Cho sức sống căng tràn muôn lối
Cơn mơ anh đặt lên gối
Mơ ngày đôi ta hóa sao trời
Em ơi cái thuở hồng hoang
Cô đơn giữa dòng thời gian
Anh buông phím đàn tình tang
Mong một ngày em nghe thấy những yếu đuối trong lòng anh

Dường như trước khi em tồn tại
Ánh sao đêm chỉ là những giọt nước cơn mưa để lại
Trước khi em tồn tại anh tìm em khắp nơi đó đây
Theo gió Đông, gió Tây, em ở đâu?

Neko Lê
Người ơi em đang ngụ nơi đâu
Nơi thoải sâu hay thượng ngàn
Tâm can anh hoang mang lên đàn U Minh
Một đời nhân sinh
Em như vạn tinh linh hiện ra
Làm anh ngộ ra tối tăm trường dạ
Đời không em, đời không em ta chỉ sống
Kiếp phù hoa ta bà xa hoa
Người ơi em đang ngụ nơi đâu
Nơi thoải sâu hay thượng ngàn
Tâm can anh hoang mang lên đàn U Minh
Một đời nhân sinh
Em như vạn tinh linh hiện ra
Làm anh ngộ ra tối tăm trường dạ
Đời không em, đời không em ta chỉ sống
Kiếp phù hoa ta bà xa hoa

Dường như trước khi em tồn tại
Nắng sớm hay mặt trời chưa từng có lý do ở lại
Nắng sinh ra là để những gì trong vắt trong mắt em
Trong vắt trong mắt em thêm nhiệm màu, oh-woah-oh-woah
Và dường như trước khi em tồn tại
Ánh sao đêm chỉ là những giọt nước cơn mưa để lại
Trước khi em tồn tại anh tìm em khắp nơi đó đây
Theo gió Đông, gió Tây, em ở đâu?

Người ơi em đang ngụ nơi đâu?
Người ơi em đang ngụ nơi đâu?
Người ơi em đang ngụ nơi đâu?
Huh, hóa ra em ở đây' where slug = 'truoc-khi-em-ton-tai' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (lyrics is null or lyrics = '');
update public.performances set karaoke_url = 'https://youtu.be/mJx3xf9_Diw?si=Mt8Ml_d01iCOYLi7' where slug = 'truoc-khi-em-ton-tai' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = '[Intro: Đông Hùng, It''s CHARLES]

Welcome home, sadness
I don''t wanna be alone anymore
I don''t wanna be alone anymore
I don''t wanna be sad anymore
I don''t wanna be alone anymore

[Verse 1: Đông Hùng, Tùng Mint, Mew Amazing, It''s CHARLES]

Chẳng nhận ra đôi bàn tay, cảm xúc chợt tan nào hay
Những lúc giật mình hét lên vài lần rồi thôi
Nhìn thời gian trôi vậy thôi, sợ nhớ những khi đầu môi
Đến lúc dừng lại xé những ngọt ngào làm đôi
Dù là hàng vạn lời thở than, dù là hàng triệu dòng ngổn ngang
Cũng chẳng bày tỏ ra được, bởi em bận chìm đắm trong vết thương
Dù là hàng vạn lời hỏi han, dù là hàng triệu lời ủi an
Cũng chẳng bằng một người, nói "anh xin lỗi, anh đã biết sai rồi"
Nói "anh xin lỗi, anh đã biết sai rồi"

[Chorus: Đông Hùng & All]

Buồn không nói, chẳng một ai biết
Buồn em giấu vào góc em riêng
Buồn len lỏi lấp đầy tâm trí, oà khóc như điên
Một hôm chẳng thấy buồn lui tới
Buồn đi đâu chẳng ghé sang chơi
Buồn đến nỗi nỗi buồn ơi xin đừng bỏ rơi tôi

[Refrain: All]

Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn

[Verse 2: Tùng Mint, It''s CHARLES, Mew Amazing & Đông Hùng]

Có nỗi buồn gặp gió, kể nó bắt đầu từ đâu?
Buồn bắt đầu từ những cảm xúc đôi lúc không thể thành câu
Giữa một triệu content hạnh phúc, ai là người dám khoe nỗi sầu?
Giữa muôn hình hài cảm xúc, sao nụ cười phải luôn dẫn đầu?
Ayo anh Charles đây, chúc câu lạc bộ những người suy suy
Cứ sống cảm xúc, ay
Buồn thì cũng có lúc cần tự do
Esta pena que loco, lloro solo que loco
Tại sao ta cần phải cố, tại sao phải cố
Giấu nước mắt vào làm chi?
Anh van xin em đừng thế mà
Cứ trút hết khỏi người đi
Cho cơn đau được ngắm thế gian
Nắm lấy nỗi buồn đang bơ vơ
Mời vào vòng tay thơ, để lòng mình nguyên sơ, tỉnh dậy khỏi cơn mơ
Dù rằng là dẫu cho anh mạnh mẽ
Anh không lùi bước, anh đây "anh tài"
Cũng có đôi ba lần thấy cô đơn chạm đáy, đôi khi bi hài
Một phút đông vui rồi chớp mắt xong lại thấy ta không còn ai
Còn nỗi buồn để làm bạn thôi

[Chorus: All]

Buồn không nói, chẳng một ai biết
Buồn em giấu vào góc em riêng
Buồn len lỏi lấp đầy tâm trí, oà khóc như điên
Một hôm chẳng thấy buồn lui tới
Buồn đi đâu chẳng ghé sang chơi
Buồn đến nỗi nỗi buồn ơi xin đừng bỏ rơi tôi

[Bridge: Đông Hùng, Mew Amazing, It''s CHARLES & Tùng Mint]

Anh mở khoá căn phòng trong tim
Để buồn theo bước chân anh tìm
Tìm một lối thoát cho những đêm mênh mông
Không còn ôm chặt ký ức
Hoá ra bấy lâu mình đã lướt qua nhau
Buồn lặng im đợi chờ nơi góc tối
Hẹn buồn rong chơi cùng anh như chưa cách xa

[Refrain: All]

Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn

[Outro: Mew Amazing & All]

Nếu đang -
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn' where slug = 'moi-buon-sang-choi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (lyrics is null or lyrics = '');
update public.performances set youtube_url = 'https://youtu.be/1f8mG7L2SZw?si=r4y0oYY_bihCXUHC' where slug = 'moi-buon-sang-choi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (youtube_url is null or youtube_url = '');
update public.performances set karaoke_url = 'https://youtu.be/O9woj94_54E?si=e88vXBLgC4uNYGrC' where slug = 'moi-buon-sang-choi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = '[Verse 1: Thơm (Da LAB), Lê Xuân Tiền]

Nói đi em, đã quên anh
Để anh biết rằng em sẽ quên
Để anh biết tình yêu đã qua
Hỡi cô đơn, đã bao đêm
Ở bên những kỷ niệm
Em đã bỏ lại nơi đây
Cùng tình yêu anh

Chorus: [Hoàng Tôn, Thỏ (Da LAB)]

Người yêu em hỡi
Giờ này em có biết anh nơi phương trời
Tìm tình yêu đã lỡ bên nhau hôm nào
Để rồi những đắm say chỉ là những phút giây qua
Lời yêu em nói
Và lời em đã hứa bên anh thật lâu
Giờ chỉ nghe thấy tiếng lá rơi bên thềm
Tiếng bước chân êm đềm đã đi xa thật xa
Người về nơi đâu?

[Verse 2: Thơm (Da LAB), Thỏ (Da LAB) & Hoàng Tôn]

Lại thế nữa rồi, tựa kiếp luân hồi
Anh cứ mơ đi và mơ lại
Em đến bên anh, ta ghì lấy nhau
Đốt cháy bóng tối bên trong mình
Khi đôi tay ta đan vào nhau
Môi em mang anh tan vào hố sâu
Tỉnh giấc anh lại thấy anh lẻ loi nơi miền u sầu
Một nỗi đau chẳng bao giờ kết thúc
Anh chẳng biết đến khi nào
Tình yêu mở lối cho anh đi vào
Để anh có thể thôi tìm kiếm em
Trong những giấc mơ dài mỗi đêm, em

[Chorus: Lê Xuân Tiền & Hoàng Tôn]

Người yêu em hỡi
Giờ này em có biết anh nơi phương trời
Tìm tình yêu đã lỡ bên nhau hôm nào
Để rồi những đắm say chỉ là những phút giây qua
Lời yêu em nói
Và lời em đã hứa bên anh thật lâu
Giờ chỉ nghe thấy tiếng lá rơi bên thềm
Tiếng bước chân êm đềm đã đi xa thật xa
Người về nơi đâu?

[Bridge: Thơm (Da LAB) & Hoàng Tôn]

Chẳng cần em đến với anh
Chỉ cần anh thấy bóng em là dấu yêu, woah
Vì lời em đã lãng quên để giờ sao đi mãi?

[Chorus: Thỏ (Da LAB), Lê Xuân Tiền, Hoàng Tôn & Thơm (Da LAB)]

Người yêu em hỡi
Giờ này em có biết anh nơi phương trời
Tìm tình yêu đã lỡ bên nhau hôm nào
Để rồi những đắm say chỉ là những phút giây qua
Lời yêu em nói
Và lời em đã hứa bên anh thật lâu
Giờ chỉ nghe thấy tiếng lá rơi bên thềm
Tiếng bước chân êm đềm đã đi xa thật xa
Người về nơi đâu?' where slug = 'nguoi-ve-noi-dau' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (lyrics is null or lyrics = '');
update public.performances set youtube_url = 'https://youtu.be/abzCO3X2Mxw?si=jFWKtWQ_IWl8ENZg' where slug = 'nguoi-ve-noi-dau' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (youtube_url is null or youtube_url = '');
update public.performances set karaoke_url = 'https://youtu.be/_wBpfY_fbgk?si=9fO05w62HQ9GvO68' where slug = 'nguoi-ve-noi-dau' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = '[Intro]
Từng ngày nhìn mưa vội vàng nụ cười ai ngập tràn

[Verse 1: Đinh Mạnh Ninh, Will, Duy Khánh Zhouzhou]

Khi sương tan mau chút ánh sáng nhạt màu
Con đường xa khuất nhau
Từng ngày đợi chờ thêm bao nhiêu bỡ ngỡ
Chắc có lẽ thôi mộng mơ, ooh-ah
Bao năm qua đi cố giữ lấy được gì
Thôi đành cay khóe mi
Hay là cơn mưa phương xa vui hơn nơi đây gió lớn
Sớm mai em thường nhớ ai?
Ngày nào em gót chân lạnh giá mưa dần khuất xa (No, no, no, no)
Ngày nào anh trái tim vụn vỡ trong từng giấc mơ, yêu thương đã lỡ

[Chorus: Đinh Mạnh Ninh, Toki Thành Thỏ]

Từng ngày nhìn mưa vội vàng nụ cười ai ngập tràn
Nghe bao nhiêu suy tư như đang khóc òa
Giờ bên em tuyết trắng hay ngày đang có nắng
Liệu rằng em có nhớ mưa này chăng?
Từng ngày chờ mong điều gì nụ cười ai diệu kỳ
Em ngày nào thật hiền dần dần tan biến
Theo mưa bao nhiêu muộn phiền
Vỡ tan như chiều vàng chờ cơn mưa dịu dàng
Đến bên hiên nhẹ nhàng

[Verse 2: Đinh Mạnh Ninh & Will]

Nếu em chợt hay lạnh lùng, xin đừng quên hơi ấm ta đã từng
Những giấc mộng không ngày mai, em giờ vẫn mang hay là đã phôi phai?
Làm sao để anh có thể đuổi kịp theo với thế giới
Vì người chẳng còn cạnh bên mỗi mình anh chơi vơi
Làn mây bay nơi phương xa có hay rằng mưa đang vấn vương
Ngồi giữa đêm hàn huyền với màn sương

[Verse 3: Toki Thành Thỏ]

Chiều hôm ấy em đã nói với anh
"Chuyện mình chỉ là thoáng qua"
Ký ức như thước phim tua nhanh mà anh không thể nào thoát ra
Che đi cơn đau đằng sau nụ cười
Sâu trong tâm can làm sao quên mau một người?
Dẫu anh biết hai ta chẳng ai muốn buông lơi
Vẫn không thể tin được rằng mình đã xa rồi

[Chorus: Duy Khánh Zhouzhou, Toki Thành Thỏ]

Từng ngày nhìn mưa vội vàng nụ cười ai ngập tràn
Nghe bao nhiêu suy tư như đang khóc òa
Giờ bên em tuyết trắng hay ngày đang có nắng
Liệu rằng em có nhớ mưa này chăng?
Từng ngày chờ mong điều gì nụ cười ai diệu kỳ
Em ngày nào thật hiền dần dần tan biến
Theo mưa bao nhiêu muộn phiền
Vỡ tan như chiều vàng chờ cơn mưa dịu dàng
Đến bên hiên nhẹ nhàng

[Bridge: Will & Đinh Mạnh Ninh]

Nỗi nhớ vẫn cứ âm thầm đi bên cạnh
Cứ mãi dằn vặt tâm trí anh
Mỗi đêm về tim anh vỡ nát
Bao kỷ niệm đã biến tan
Mọi thứ đã dần đi vào quên lãng
Từng ngày nhìn mưa vội vàng

[Chorus: All & Đinh Mạnh Ninh]

Từng ngày nhìn mưa vội vàng nụ cười ai ngập tràn
Nghe bao nhiêu suy tư như đang khóc òa
Giờ bên em tuyết trắng hay ngày đang có nắng
Liệu rằng em có nhớ mưa này chăng?
Từng ngày chờ mong điều gì nụ cười ai diệu kỳ
(Nụ cười ai diệu kì, dần tan biến)
Em ngày nào thật hiền dần dần tan biến
Theo mưa bao nhiêu muộn phiền
Vỡ tan như chiều vàng chờ cơn mưa dịu dàng
Đến bên hiên nhẹ nhàng, hey woo' where slug = 'tan-bien' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (lyrics is null or lyrics = '');
update public.performances set youtube_url = 'https://youtu.be/Ah3HTra6VVs?si=EiZIxWMicNgVAdRo' where slug = 'tan-bien' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (youtube_url is null or youtube_url = '');
update public.performances set karaoke_url = 'https://youtu.be/oyzcN7uUSYU?si=BNUY06mhzHEsL6N3' where slug = 'tan-bien' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (karaoke_url is null or karaoke_url = '');
update public.performances set lyrics = '[Intro: Đại Nghĩa]

Sáo bay bay mãi không về
Quên câu hẹn ước nguyện thề ngày xưa
Trăng tàn, hiên lạnh, song thưa
Mình anh gối chiếc, gió đưa nỗi sầu

[Verse 1: Đại Nghĩa, Nguyễn Văn Chung, Thanh Duy & BB Trần]

Ngày xưa em như chim sáo
Sống vô tư hay mộng mơ nhiều
Nhìn em đi qua cuối xóm
Làn tóc mây bay má ửng hồng
Chiều nay theo em anh bước
Bước bên em trên con đường làng
Nhìn em anh như muốn nói
Này cô bé kia chờ anh đi cùng

[Chorus: Đại Nghĩa, Thanh Duy, BB Trần]

Ô hay, em này kỳ ghê
Người ta đi về chung đường, thời kệ người ta
Cớ sao em vội đi mau
Để khi ngoảnh lại, nhìn nhau em thẹn thùng?
Em ơi, đường về còn xa
Để anh đưa về, đưa về anh chẳng tính công
Dẫu mai em có lấy chồng
Anh xin làm người, làm người đưa sáo qua sông

[Verse 2: Nguyễn Văn Chung, Thanh Duy & All]

Vắng tiếng sáo chốn ấy có một người
Ngồi đành cất hết những nỗi nhớ chẳng biết nói thành lời
Dù lòng mình giờ là buồn hay vui
Thì vẫn cứ muốn viết tiếp những khúc ca yêu đời
Từng làn điệu rộn ràng dân ca
Từng giọng hò ngọt ngào ngân nga
Cho những con người đang ở phương xa
Cũng nhìn thấy ấm áp hình bóng quê nhà
Cất tiếng hót vang trên bầu trời
Nằm lòng son mãi sáo ơi?
Qua đếm tối ban mai rực vàng
Là ngày sáo hoá phượng hoàng

[Chorus: Đại Nghĩa & Thanh Duy]

Sáo ơi bây chừ ngồi đây chờ ai ai chờ
Thôi rồi hết đợi hết trông
Trách cho số kiếp bọt bèo
Duyên kia chẳng đặng
Thì đành nhìn sáo sang sông

[Breakdown: All & Thanh Duy]

Ngày xưa em như chim sáo
Sống vô tư hay mộng mơ nhiều
(Em như chim sáo)
Ngày xưa em như chim sáo
Ai đem con sáo đi rồi

[Outro: All & Thanh Duy]

Cất tiếng hót vang trên bầu trời
Nằm lòng son mãi sáo ơi?
(Ai đem vang sáo)
Qua đếm tối ban mai rực vàng
Là ngày sáo hoá phượng hoàng
(Sổ lồng)' where slug = 'chim-sao-ngay-xua' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (lyrics is null or lyrics = '');
update public.performances set youtube_url = 'https://youtu.be/2p89byK07mY?si=E-O3qB455zOl-NqF' where slug = 'chim-sao-ngay-xua' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (youtube_url is null or youtube_url = '');
update public.performances set karaoke_url = 'https://youtu.be/3YhOselPMQI?si=SBKKIMSGstOMMkop' where slug = 'chim-sao-ngay-xua' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and (karaoke_url is null or karaoke_url = '');

-- 5. Inside Joke từ kho cộng đồng (bỏ qua câu đã có)
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Mời Buồn Sáng Chói', 'Thái VG', 'Tập 7', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 7 | Khởi Tranh bằng những MÀN ĐẤU ĐỐI KHÁNG 2 BÙNG NỔ', 'https://youtu.be/pA3Orr6rrAM?si=h2PFFvZ5WyP3xAFT', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Mời Buồn Sáng Chói')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thai-vg');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Ngựa non đá ngựa già', 'Phùng Minh Cương', 'Tập 6 (1:22:06)', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Ngựa non đá ngựa già')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('phung-minh-cuong');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Bộ phim Hành Ngò', 'Hồ Đông Quan - OSAD', 'Tập 7 Why Call Me By Fire', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Bộ phim Hành Ngò')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('osad', 'ho-dong-quan');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Nhảy rất mượt nhưng không đều', 'Thỏ Da LAB', 'Tập 7 Why Call Me By Fire (31:13)', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Nhảy rất mượt nhưng không đều')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('tho-da-lab');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Mặc dù chủ đề là con ngựa nhưng cảm giác tụi mình giống như những con bò hơn', 'It''s CHARLES.', 'Tập 8', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Mặc dù chủ đề là con ngựa nhưng cảm giác tụi mình giống như những con bò hơn')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('its-charles');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Chạc ơi em đã mua bảo hiểm nhân thọ chưa', 'Đinh Mạnh Ninh', 'Tập 8 (0:42:16)', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Chạc ơi em đã mua bảo hiểm nhân thọ chưa')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dinh-manh-ninh');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Vậy mới là chương trình sống còn', 'Mew Amazing', 'Tập 8 (0:42:40)', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Vậy mới là chương trình sống còn')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('mew-amazing');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'ballad dân gian', 'K.O - Cheng', null, null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'ballad dân gian')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ko', 'cheng');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Chủ đề công diễn là "Vòng xoay ngựa gỗ" nhưng chúng tôi như những con bò=)))', 'It''s CHARLES.', 'Tập 8', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Chủ đề công diễn là "Vòng xoay ngựa gỗ" nhưng chúng tôi như những con bò=)))')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('its-charles');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select '"Vẫn là bố"', 'Toki Thành Thỏ', 'Tập 7 Why Call Me By Fire', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = '"Vẫn là bố"')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('toki-thanh-tho');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Đi tìm Hoàng Tôn', 'Vở diễn của Huỳnh Lập x Thơm Da LAB', 'Tập 8 Why Call Me By Fire', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Đi tìm Hoàng Tôn')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('huynh-lap', 'thom-da-lab');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Tao hát nhép đấy', 'Đông Hùng', 'Tập 9', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Tao hát nhép đấy')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dong-hung');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Vì em quá thích tình yêu của 2 người họ (Sơn Tinh & Mỵ Nương) nên em chọn làm thần cupid', 'Hà An Huy', 'Tập 9', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Vì em quá thích tình yêu của 2 người họ (Sơn Tinh & Mỵ Nương) nên em chọn làm thần cupid')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ha-an-huy');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Dầu mỏ = mỏ một đồng dầu', 'Đại Nghĩa', 'Tập 9 Why Call Me By Fire', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Dầu mỏ = mỏ một đồng dầu')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dai-nghia');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Con thua cha là nhà không có phúc - Con thua cha là nhà có lộc', 'Hà An Huy - Thỏ (Da LAB)', 'Reaction Công diễn 3 (0:3:37)', 'REACTION ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 | XẢ SOURCE SINH NHẬT "ỒN ĐIÊNG", NỔI DA GÀ VÌ VOCAL XỊN', 'https://www.youtube.com/watch?v=WPikXigZSKk&t=42s', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Con thua cha là nhà không có phúc - Con thua cha là nhà có lộc')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ha-an-huy', 'tho-da-lab');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Rap cải lương', 'Thái VG', 'Tập 10', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Rap cải lương')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thai-vg');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Quê -> Quê quá -> QUÁ - TRỜI - QUÊ', 'Nhà "Trấn Yểm" (K24) (Bùi Công Nam - Liên Bỉnh Phát - Tăng Phúc)', 'Tập 10', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 10 | 3 Anh Tài K24 TÁI NGỘ & Công Diễn 4 CHÍNH THỨC KHAI MÀN', 'https://youtu.be/WS453nhIJ7g?si=NSnDUgXL07NuXJpX', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Quê -> Quê quá -> QUÁ - TRỜI - QUÊ')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Mau vác cọc ra sông
Nước còn đang nông anh chị em ơi
Ta đánh cho tơi bời máu đào có rơi sử lưu ngàn đời
Trông thấy giặc ngoài khơi anh tài quy tụ khắp tự muôn nơi
Ta đánh cho tơi bời lá cờ khải hoàn phất tung rợp trời', '13 Dũng Sĩ', 'Tập 10', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Mau vác cọc ra sông
Nước còn đang nông anh chị em ơi
Ta đánh cho tơi bời máu đào có rơi sử lưu ngàn đời
Trông thấy giặc ngoài khơi anh tài quy tụ khắp tự muôn nơi
Ta đánh cho tơi bời lá cờ khải hoàn phất tung rợp trời')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'chịu khó / khó chịu', 'Đinh Mạnh Ninh, Hoàng Rob, Thái VG', 'Why Call Me By Fire Tập 10', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'chịu khó / khó chịu')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-rob', 'thai-vg', 'dinh-manh-ninh');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Chỉ cần bạn cố gắng, thì bạn... chưa chắc đã làm được', 'Thơm (Da LAB)', 'Why Call Me By Fire Tập 10', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Chỉ cần bạn cố gắng, thì bạn... chưa chắc đã làm được')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thom-da-lab');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Vớ quá cũ mà làm không được hả mày', 'It''s CHARLES.', 'Why Call Me By Fire Tập 10', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Vớ quá cũ mà làm không được hả mày')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('its-charles');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Ô Đà Điểu', 'Đông Hùng - OSAD', 'Reaction Công diễn 4', 'REACTION ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026| TỪ CUỒNG NHIỆT ĐẾN DA DIẾT, LỚP LUYỆN THANH GÂY NÁO ĐỘNG', 'https://youtu.be/QjB3V5HNoMc?si=ihRHcccu11ECr7br', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Ô Đà Điểu')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dong-hung', 'osad');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Tiếng Ru Cội Nguồn: Lên Bờ Xuống Ruộng - Cội Nguồn Nguyên Chất - Lên Thác Xuống Ghềnh - Anh Em Mình Là Một Gia Đình - Lời Ru Cội Nguồn', 'Nguyên Tố Mỹ Mãn', 'Tập 11', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Tiếng Ru Cội Nguồn: Lên Bờ Xuống Ruộng - Cội Nguồn Nguyên Chất - Lên Thác Xuống Ghềnh - Anh Em Mình Là Một Gia Đình - Lời Ru Cội Nguồn')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Ô Đông Quan', 'Thuận Nguyễn', 'Tập 11', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Ô Đông Quan')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thuan-nguyen');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select '"Này nhá, con Cá (con gái anh Ninh) bây giờ nó cũng không ăn cháo"', 'Đinh Mạnh Ninh', 'Tâp 11', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = '"Này nhá, con Cá (con gái anh Ninh) bây giờ nó cũng không ăn cháo"')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dinh-manh-ninh');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Thôi không sao đâu anh em, mọi chuyện rồi sẽ không ổn thôi', 'Thơm (Da LAB)', 'Tâp 11', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Thôi không sao đâu anh em, mọi chuyện rồi sẽ không ổn thôi')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thom-da-lab');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Bài này mà không hạng nhất thì... bài khác hạng nhất', 'Jun Phạm - Mew Amazing', 'Tâp 11', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Bài này mà không hạng nhất thì... bài khác hạng nhất')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('mew-amazing', 'jun-pham');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'nắng chiếu tới ai thì người đó đen', 'thông điệp bữa sáng (tờ của Huỳnh Lập)', 'Tâp 11', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'nắng chiếu tới ai thì người đó đen')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('huynh-lap');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'đứng trước ngã ba đường đi đường nào cũng vậy', 'thông điệp bữa sáng (tờ của Anh Thái VG)', 'Tâp 12', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'đứng trước ngã ba đường đi đường nào cũng vậy')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thai-vg');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Cuộc sống mà...làm gì có lựa chọn', 'thông điệp bữa sáng (tờ của Đinh Mạnh Ninh)', 'Tâp 11', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Cuộc sống mà...làm gì có lựa chọn')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dinh-manh-ninh');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Muốn chiến thì chiến - không chiến thì thôi', 'BB Trần', 'Tập 12', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Muốn chiến thì chiến - không chiến thì thôi')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('bb-tran');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Khôn ngoan đối đáp người ngoài, mình cùng gai mẹ chớ hoài đá nha', 'Nhà Lục Lạc', 'Tập 12', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Khôn ngoan đối đáp người ngoài, mình cùng gai mẹ chớ hoài đá nha')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Khôn ngoan đối đáp người ngoài, gà cùng một mẹ thì cũng là gà', 'BB Trần', 'Reaction Công diễn 5', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Khôn ngoan đối đáp người ngoài, gà cùng một mẹ thì cũng là gà')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('bb-tran');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Để mà nói một cách khiêm tốn, thì tôi nghĩ nhà chúng tôi sẽ nhất (và lần nào cũng thua)', 'Đông Hùng từ ngày chung team với OSAD', null, null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Để mà nói một cách khiêm tốn, thì tôi nghĩ nhà chúng tôi sẽ nhất (và lần nào cũng thua)')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dong-hung', 'osad');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'nhà chúng em như một bát canh, nếu thấy ngon thì chan đê', 'OSAD', 'Tập 12', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'nhà chúng em như một bát canh, nếu thấy ngon thì chan đê')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('osad');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Giọng Hát Anh Tài', 'Nhà Thăng Hoa', 'Tập 13', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Giọng Hát Anh Tài')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Muốn chiến thì tránh - hơi ngại chông gai', 'OSAD', 'Tập 13', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Muốn chiến thì tránh - hơi ngại chông gai')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('osad');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Muốn chiến thì chiến - chiến là phải thắng - không thắng thì thua', 'OSAD', 'Reaction tập 13', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Muốn chiến thì chiến - chiến là phải thắng - không thắng thì thua')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('osad');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Chuyện Chạc cô đơn - Chuyện nàng cô Lập', 'Huỳnh Lập', 'Reaction Công diễn 5', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Chuyện Chạc cô đơn - Chuyện nàng cô Lập')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('huynh-lap');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Chương trình dồn chúng tôi vào bước đường cùng để chứng minh được rằng chúng tôi không làm được', 'Mew Amazing', 'Series Why Call me by Fire tập 13', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Chương trình dồn chúng tôi vào bước đường cùng để chứng minh được rằng chúng tôi không làm được')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('mew-amazing');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select '(Cồn Ca)
Cùng vượt qua chông gai bên nhau mình nâng cốc
Vì tình anh em ta bao năm mình uống hết
Dù cuộc chơi có thắng có bại, vẫn cứ yêu thương nhau lâu dài
Sẽ giúp cho anh em chúng mình vượt chông gai', 'OSAD hát
(bản gốc là của người ấy)', 'Tập 13', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = '(Cồn Ca)
Cùng vượt qua chông gai bên nhau mình nâng cốc
Vì tình anh em ta bao năm mình uống hết
Dù cuộc chơi có thắng có bại, vẫn cứ yêu thương nhau lâu dài
Sẽ giúp cho anh em chúng mình vượt chông gai')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('osad');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'mình không biết là Cường có thật sự hiểu bản thân mình không', 'Hoàng Dũng nói về 14 Casper', 'Tập14', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'mình không biết là Cường có thật sự hiểu bản thân mình không')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('14-casper', 'hoang-dung');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'nghi thức chào mừng (tặng con 🔪)', null, 'Tập 14', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'nghi thức chào mừng (tặng con 🔪)')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Đừng áp lực tao', 'Hoàng Dũng', 'Tập 14', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Đừng áp lực tao')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-dung');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Ngựa ngựa', 'Hồ Đông Quan chỉ Thái Lê Minh Hiếu trong game', 'Tập 14', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Ngựa ngựa')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thai-le-minh-hieu', 'ho-dong-quan');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Và tôi là MC Trần Cheng!', 'Cheng', 'Tập 14', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Và tôi là MC Trần Cheng!')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('cheng');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Anh đi chợ mua Yeah1', 'Hoàng Tôn', 'Tập 13', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Anh đi chợ mua Yeah1')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-ton');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select '(Fanchant Nhà Hào Môn)
Hàooo mônnn ố ồ ônn, Hoàng Tôn ố ồ ônn
Mew Amazing, Trịnh Thăng Bình, Thái Lê Minh Hiếu, Đinh Mạnh Ninh
Còn BB nhét ở đâu,
BB nhét ở đây', 'Đinh Mạnh Ninh', 'Tập 14', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = '(Fanchant Nhà Hào Môn)
Hàooo mônnn ố ồ ônn, Hoàng Tôn ố ồ ônn
Mew Amazing, Trịnh Thăng Bình, Thái Lê Minh Hiếu, Đinh Mạnh Ninh
Còn BB nhét ở đâu,
BB nhét ở đây')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dinh-manh-ninh');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Muốn chiến thì chiến, không chịu TOP 2', 'OSAD', 'Tập 15', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Muốn chiến thì chiến, không chịu TOP 2')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('osad');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Thấy chưa, BB Trần ơi', 'Mew Amazing', 'Tập 15', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Thấy chưa, BB Trần ơi')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('mew-amazing');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Aura chói lọi mấy con gà biết gì', 'Tác giả Hồ Đông Quan', 'Tập 15', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Aura chói lọi mấy con gà biết gì')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ho-dong-quan');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Ăm chã húi', 'tiếng mấy con zombie trong kịch bản của LM Khải Hoàn', 'Tập 15', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Ăm chã húi')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select '“Tiểu Bảo Bối à, sau đây ta sẽ xơi tái ngươi”. - “đọc fanfic ít thôi mau thả ta raaaaa!!!”', 'Tác giả Hoàng Dũng', 'Tập 15', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = '“Tiểu Bảo Bối à, sau đây ta sẽ xơi tái ngươi”. - “đọc fanfic ít thôi mau thả ta raaaaa!!!”')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-dung');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Cái anh em mình có với nhau nó là kỷ niệm', 'Đông Hùng', 'Tập 15', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Cái anh em mình có với nhau nó là kỷ niệm')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dong-hung');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Cha già rồi đúng không', 'Hà An Huy', 'Tập 15', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Cha già rồi đúng không')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ha-an-huy');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Cách để *bíp bíp* với nhau trong 1 giai đoạn rất dài', 'Tác giả 14 Casper', 'Tập 15', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Cách để *bíp bíp* với nhau trong 1 giai đoạn rất dài')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('14-casper');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'bà tiên không tuổi Thanh Duy hiện ra và móc họng BB', 'Tác giả Thỏ (Da LAB)', 'Tập 15', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'bà tiên không tuổi Thanh Duy hiện ra và móc họng BB')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('tho-da-lab');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'những gì em định nói thì mọi người nói hết rồi', 'Hoàng Dũng', 'Tập 15', null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'những gì em định nói thì mọi người nói hết rồi')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-dung');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Chú hàng xóm bí ẩn', 'fanfic viết bởi Cafe tự do', null, '(1) (2) (3) (4) (5) (6) (7) (8)', 'https://web.facebook.com/share/p/1GW2ZWmBdE/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Chú hàng xóm bí ẩn')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select '" Nếu cậu đến lúc bốn giờ chiều, thì từ ba giờ tớ đã bắt đầu cảm thấy hạnh phúc rồi, đến bốn giờ thì hết hạnh phúc"', 'Thỏ Da LAB', null, '@rabbitrundalab', null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = '" Nếu cậu đến lúc bốn giờ chiều, thì từ ba giờ tớ đã bắt đầu cảm thấy hạnh phúc rồi, đến bốn giờ thì hết hạnh phúc"')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('tho-da-lab');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Mùa đông Mát cơ va', 'Hoàng Dũng trong Ánh sáng của đời tôi', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Mùa đông Mát cơ va')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-dung');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Nơi có sóng ở khu nghĩ dưởng thoải mái và sung sướng', 'Mew Amazing hướng dẫn tìm gốc cây có sóng ở khu nghĩ dưỡng', null, 'clip Tik Tok mẹ Mew', 'https://vt.tiktok.com/ZSV6ncdb5/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Nơi có sóng ở khu nghĩ dưởng thoải mái và sung sướng')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('mew-amazing');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select '"anh hiếu thắng lắm đó nha"', 'Hồ Đông Quan', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = '"anh hiếu thắng lắm đó nha"')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ho-dong-quan');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select '"con Hà An Huy"', 'Hà An Huy', null, 'HÀ AN HUY ĐI XIN VIỆC | EP19', 'https://youtu.be/P7bIgDgopg8?si=2LjHdspX-N89AUIi&t=1279', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = '"con Hà An Huy"')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ha-an-huy');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Scam', 'Cheng dụ K.O về team cho hát Ballad dân gian', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Scam')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ko', 'cheng');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Cám ơn - Xin chào - Hẹn gặp lại', 'Thái VG', null, 'Tập 9 Why Call Me By Fire', null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Cám ơn - Xin chào - Hẹn gặp lại')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thai-vg');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Trung Niên Toàn Năng', '13 anh tài tập Đại Khải Hoàn', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Trung Niên Toàn Năng')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'ATVNCG giống như thuốc kích thích thực vật', 'Thỏ Da LAB', null, 'THỎ (Da LAB) ĐI XIN VIỆC | EP20', 'https://youtu.be/hODER9gkCxA?si=3VuuO8s1vvREcsDz', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'ATVNCG giống như thuốc kích thích thực vật')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('tho-da-lab');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Đã nổ là không xấu hổ', 'Slogan Nhà Soạn Nhạc - Thỏ Da LAB', null, 'BC Nhà Soạn Nhạc', null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Đã nổ là không xấu hổ')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('tho-da-lab');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Bố Thơm - con gái BB', 'Thơm Da LAB', null, 'nơi bắt đầu mqh', 'https://www.facebook.com/reel/984035814645327', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Bố Thơm - con gái BB')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thom-da-lab');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Công quá mỡ', 'Thơm - Chạc', null, 'BC Nhà Bềnh Bồng', null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Công quá mỡ')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Tuyệt vời, uống nào', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'bình luận', 'https://web.facebook.com/share/p/1BeE9k4PV5/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Tuyệt vời, uống nào')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Thay đổi kết quả công diễn 4', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'kết quả công 4', 'https://web.facebook.com/share/p/1BeE9k4PV5/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Thay đổi kết quả công diễn 4')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Quán quân OSAD', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'quán quân', 'https://web.facebook.com/share/p/1G4qGUSKrU/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Quán quân OSAD')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'K.O xác nhận rút', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'K.O', 'https://web.facebook.com/share/p/1FfLNzNTzv/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'K.O xác nhận rút')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'An Huy giám đốc, chuyên thu mua công ty, tập đoàn số lượng lớn', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'An Huy giám đốc', 'https://web.facebook.com/share/p/19EvzAhdgx/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'An Huy giám đốc, chuyên thu mua công ty, tập đoàn số lượng lớn')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Booking Duy Khánh', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'Booking', 'https://web.facebook.com/share/p/17PmJNzAmT/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Booking Duy Khánh')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'An Huy giám đốc báo giá booking', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, '11 tỷ không chia', 'https://web.facebook.com/share/p/1RDBAEPvie/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'An Huy giám đốc báo giá booking')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Chuyển nhượng danh hiệu "đẹp trai phết Việt Nam"', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'đẹp trai phết Việt Nam', 'https://web.facebook.com/share/p/1DpA3Me7ru/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Chuyển nhượng danh hiệu "đẹp trai phết Việt Nam"')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Gia tộc khí tài', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'gia tộc toàn năng', 'https://web.facebook.com/share/1HFLC5GWV9/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Gia tộc khí tài')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Anh tài đẹp trai nhất ATVNCG2026', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'Anh tài đẹp trai nhât ATVNCG2026', 'https://web.facebook.com/share/p/1EgdXvPo91/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Anh tài đẹp trai nhất ATVNCG2026')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Lightstick và Card bo góc Cheng', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'Cheng', 'https://web.facebook.com/share/p/1CCGyy3nUx/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Lightstick và Card bo góc Cheng')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Cổng concert', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'Logo Chương Trình', 'https://web.facebook.com/share/p/19Ucz8oPXN/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Cổng concert')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'P95', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'P95', 'https://web.facebook.com/share/p/1D4uefcoBu/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'P95')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Chủ tịch HĐQT mới Vũ Đức Thành', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'chủ tịch HDDQT De thị', 'https://web.facebook.com/share/p/1DV76kwqWU/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Chủ tịch HĐQT mới Vũ Đức Thành')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'công bố chỉ duyệt freebies', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'full set hình selfie NTMM', 'https://web.facebook.com/share/p/1EwfVD63sQ/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'công bố chỉ duyệt freebies')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'hệ tư tưởng Sơn Sò Nè', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'avatar nhóm', 'https://web.facebook.com/share/p/1WKVUNdo84/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'hệ tư tưởng Sơn Sò Nè')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'chiều cao của Toki', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'chiều cao của Toki', 'https://web.facebook.com/share/p/1Bn4mrUkZS/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'chiều cao của Toki')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select '200k khán giả miễn phí vào cổng day3456', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'day 3456', 'https://web.facebook.com/share/p/1EG7UaX3n1/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = '200k khán giả miễn phí vào cổng day3456')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'anh tài duy nhất trình diễn solo trong concert', '5+1 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'solo stage concert', 'https://web.facebook.com/share/p/1DAkjWA9HK/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'anh tài duy nhất trình diễn solo trong concert')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Cuộc tình ngang trái của Mew Amazing - Thuận Nguyễn - BB Trần', '5+1 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'tình ngang trái', 'https://web.facebook.com/share/p/19LUVAmZ7p/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Cuộc tình ngang trái của Mew Amazing - Thuận Nguyễn - BB Trần')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Thái tử Yeah1 real', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'thái tử De thị', 'https://web.facebook.com/share/p/1DDnXxs6nQ/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Thái tử Yeah1 real')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'CHÚNG TÔI KHÔNG TRẢ PAGE!', '5 tiếng cầm page của LM Nguyên Tố Mỹ Mãn', null, 'CHÚNG TÔI KHÔNG TRẢ PAGE!', 'https://web.facebook.com/share/p/1cR84GKCVW/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'CHÚNG TÔI KHÔNG TRẢ PAGE!')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select '4000 accclone của người dùng NHT', 'Hoàng Tôn', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = '4000 accclone của người dùng NHT')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-ton');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Phá chuyên án Trại rắn thành công Mỹ Mãn', 'GC nói về sự kiện lịch sử ngày 16/09', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Phá chuyên án Trại rắn thành công Mỹ Mãn')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Cảm ơn +.....', 'comment công chiếu Why Call Me By Fire tập 11', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Cảm ơn +.....')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Cây tre ngược', 'Hoàng Tôn', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Cây tre ngược')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-ton');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Hỏa Tâm 2 = Hi, Can I Join?', 'mẹ gai mở vote đoán xem Soạn Nhạc 2 hay Hỏa Tâm 2 sold out trước', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Hỏa Tâm 2 = Hi, Can I Join?')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Ai rảnh thì bè cho khí thế', 'excel chia lời Chiến', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Ai rảnh thì bè cho khí thế')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'xíp xíp', 'Hoàng Tôn', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'xíp xíp')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-ton');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'xíp cái gì mà xíp', 'Hoàng Tôn', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'xíp cái gì mà xíp')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-ton');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Anh Tôn đã bị nhúng chàm rồi', 'Đông Hùng nói về Hoàng Tôn sau khi vào nhà Quý Tử', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Anh Tôn đã bị nhúng chàm rồi')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-ton', 'dong-hung');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Hạt mầm ngày nào giờ đâm chồi
Đâm luôn em tôi', 'Thỏ Da LAB Comment trên Threads dưới bài đăng của K.O', null, 'rabbitrundalab', 'https://www.threads.com/share/BmnUDvNrvv/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Hạt mầm ngày nào giờ đâm chồi
Đâm luôn em tôi')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('tho-da-lab', 'ko');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Ta không thể nói hết bằng lời
Nên vì thế thôi ta đừng nói', 'K.O đáp trả Thỏ Da LAB', null, 'ko.nts.uni5', 'https://www.threads.com/share/GbV7X6-Od/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Ta không thể nói hết bằng lời
Nên vì thế thôi ta đừng nói')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('tho-da-lab', 'ko');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Tui bị bịnh', 'Gai con', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Tui bị bịnh')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'gay? gay ra su thuong nho', 'Hoàng Tôn', null, 'buổi stream khui quà', 'https://www.threads.com/share/D7GZwuVXj/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'gay? gay ra su thuong nho')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-ton');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'HOAYENL', 'Mew', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'HOAYENL')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'điểm lực công 5 của em là bao nhiêu', 'Thỏ', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'điểm lực công 5 của em là bao nhiêu')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Anh Tài Bảng Tính (X-Cel)', 'Hoàng Dũng', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Anh Tài Bảng Tính (X-Cel)')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-dung');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Kịch bản của Liên Minh Khải Hoàn', 'Liên Minh Khải Hoàn', null, 'Anh Trai Vượt Ngàn Chông Gai', 'https://www.facebook.com/share/p/19EXbVpfAA/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Kịch bản của Liên Minh Khải Hoàn')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Kịch bản của Liên Minh Kỳ Tích', null, null, 'Anh Trai Vượt Ngàn Chông Gai', 'https://www.facebook.com/share/p/1GURJRYx4q/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Kịch bản của Liên Minh Kỳ Tích')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Anh Tài Trợ', 'Hoàng Rob', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Anh Tài Trợ')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-rob');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Ạch trúa lì, ảm spai đở mén', 'Cheng', null, 'Ạch trúa lì, ảm spai đở mén', 'https://www.threads.com/share/D5liaPSTT/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Ạch trúa lì, ảm spai đở mén')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('cheng');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Ước là gió thổi mây trôi
Để cho tôi ngắm còn sợt Chông ống gai', 'Thỏ Da LAB', null, 'ghost post', null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Ước là gió thổi mây trôi
Để cho tôi ngắm còn sợt Chông ống gai')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('tho-da-lab');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Dải kẹo chupa chups', 'Gai con tặng cho các anh tài', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Dải kẹo chupa chups')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Anh ghệ Miền Tây', 'Hồ Đông Quan', null, 'Anh ghệ miền tây', 'https://www.threads.com/share/FHuhBJ79r/', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Anh ghệ Miền Tây')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ho-dong-quan');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select '5 anh em siêu nhân', 'Nhà Soạn Nhạc cosplay', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = '5 anh em siêu nhân')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Con ong', 'Vương Anh Tú', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Con ong')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('vuong-anh-tu');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Bà cô miền Tây, Pháp sư', 'Huỳnh Lập', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Bà cô miền Tây, Pháp sư')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('huynh-lap');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Khủng Long bé nhỏ', 'Thuận Nguyễn', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Khủng Long bé nhỏ')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thuan-nguyen');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Con gián', 'Tùng Mint', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Con gián')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('tung-mint');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Luffy, hoàng tử', 'K.O', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Luffy, hoàng tử')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ko');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Bà bán cá', 'Toki Thành Thỏ', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Bà bán cá')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('toki-thanh-tho');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select '"Giàu chưa chắc sướng nhưng nghèo thì chắc chắn khổ"', 'OSAD', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = '"Giàu chưa chắc sướng nhưng nghèo thì chắc chắn khổ"')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('osad');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'ăn bún bò', 'Toki Thành Thỏ', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'ăn bún bò')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('toki-thanh-tho');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Bao nhiêu cũng cân tất
Đem Day 3 ra đây
Đem Day 4 ra đây
Đem tất cả ra đây
Bao nhiêu cũng cân tất
Đem Day 3 Day 4 ra đây (x7)
Bao nhiêu cũng cân tất', 'Mew Amazing', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Bao nhiêu cũng cân tất
Đem Day 3 ra đây
Đem Day 4 ra đây
Đem tất cả ra đây
Bao nhiêu cũng cân tất
Đem Day 3 Day 4 ra đây (x7)
Bao nhiêu cũng cân tất')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('mew-amazing');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Hi, can I join?', 'Chạc', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Hi, can I join?')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'quý nam nhà Quý Tử - ái nữ nhà Hào Môn', 'Mew Amazing', null, 'Mew Amazing', 'https://www.threads.com/share/BAaHYpTejh', 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'quý nam nhà Quý Tử - ái nữ nhà Hào Môn')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('mew-amazing');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Vùng xám', 'Hoàng Tôn', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Vùng xám')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-ton');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Hào môn ố ồ ô, Hoàng Tôn ố ồ ô, Mew Amazing Trịnh Thăng Bình, TLMH, còn BB để ở đâu, BB để ở đây', 'Hoàng Tôn - OSAD', null, 'FMT nhà Hào Môn, Tập ? ATVNCG', null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Hào môn ố ồ ô, Hoàng Tôn ố ồ ô, Mew Amazing Trịnh Thăng Bình, TLMH, còn BB để ở đâu, BB để ở đây')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-ton', 'osad');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Đập tan đi tất cả "nhi nhờ"', 'Thái VG', 'MV "Hỏa Tâm" (0:26)', 'HỎA TÂM - MV Bài Hát Chủ Đề "Anh Trai Vượt Ngàn Chông Gai 2026" - YouTube', 'https://www.youtube.com/watch?v=bOlQtdf1_Cc&list=RDbOlQtdf1_Cc&start_radio=1', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Đập tan đi tất cả "nhi nhờ"')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thai-vg');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Tập thể dục thôi', 'Dũng DT', 'Reaction ATVNCG26 - 30/06 (0:15:15)', 'REACTION ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 | Cặp PK đầu tiên & Jun Pham rưng rưng nhìn WILL trở lại', 'https://youtu.be/S3Od1UCl_R4?t=915&is=cT6BMizRp3rjhjg1', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Tập thể dục thôi')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dung-dt');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Lẩu Haidilao, lẩu cá diêu hồng', 'Anh Tài Lắm Chiêu', 'Reaction ATVNCG26 - 30/06 (0:17:56)', 'REACTION ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 | Cặp PK đầu tiên & Jun Pham rưng rưng nhìn WILL trở lại', 'https://youtu.be/S3Od1UCl_R4?t=1074&is=xteWr1Ylb5IuWXjD', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Lẩu Haidilao, lẩu cá diêu hồng')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Người ta tài năng người ta để đầu đen vẫn đẹp trai, mình đã không có gì mình còn đầu xanh đầu đỏ', 'Huỳnh Lập', 'Reaction ATVNCG26 - 30/6 (0:18:26)', 'REACTION ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 | Cặp PK đầu tiên & Jun Pham rưng rưng nhìn WILL trở lại', 'https://youtu.be/S3Od1UCl_R4?si=mE63BwBLeaneFeCy&t=1106', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Người ta tài năng người ta để đầu đen vẫn đẹp trai, mình đã không có gì mình còn đầu xanh đầu đỏ')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('huynh-lap');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Tụi anh gọi là H.O.T
Mỗi khi các em nhìn thấy là cặp mắt no nê', 'Hoàng Tôn, OSAD, TLMH', 'Tập 1 (0:11:33)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://youtu.be/dXkw0uMUBYs?si=YBlYYCo2oUth8bVv&t=693', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Tụi anh gọi là H.O.T
Mỗi khi các em nhìn thấy là cặp mắt no nê')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-ton', 'osad');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Anh Tài Tokbokki', 'Will - TOKI', 'Tập 1 (0:39:58)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://youtu.be/dXkw0uMUBYs?si=1TDOSQ4ejJMKZ6io&t=2398', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Anh Tài Tokbokki')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('will');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'ĐỪNG TIN EKIP!!!!!', 'Soobin (K24)', 'Tập 1 (03:16:31)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://youtu.be/dXkw0uMUBYs?si=DKnrQHek3rclvxlw&t=19650', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'ĐỪNG TIN EKIP!!!!!')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Mình đến đây là mình để CHIẾN đúng không? Bây giờ mình chọn một nhóm để mình TRÁNH.', 'Tùng Mint', 'Tập 1 (1:18:29)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://www.youtube.com/watch?v=dXkw0uMUBYs&t=20048s', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Mình đến đây là mình để CHIẾN đúng không? Bây giờ mình chọn một nhóm để mình TRÁNH.')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('tung-mint');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Không', 'Thuận Nguyễn', 'Tập 1 (1:18:43)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://www.youtube.com/watch?v=dXkw0uMUBYs&t=20048s', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Không')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thuan-nguyen');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Mình "mỏng" hơn.', 'Lê Xuân Tiền', 'Tập 1 (1:19:04)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://www.youtube.com/watch?v=dXkw0uMUBYs&t=20048s', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Mình "mỏng" hơn.')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('le-xuan-tien');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Mình có cái gì đâu mà sợ? Không có gì đâu nên anh mới sợ á.', 'Lê Xuân Tiền - Thuận Nguyễn', 'Tập 1 (1:20:15)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://youtu.be/dXkw0uMUBYs?si=Ia0C-DWZe_xNSoUS&t=4814', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Mình có cái gì đâu mà sợ? Không có gì đâu nên anh mới sợ á.')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('le-xuan-tien', 'thuan-nguyen');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Chào mng đây là anh tài Thái VG, không cười được nhưng mà anh sẽ cố gắng cười', 'Thái VG', 'Tập 1 (1:28:30)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://www.youtube.com/watch?v=dXkw0uMUBYs&t=693s', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Chào mng đây là anh tài Thái VG, không cười được nhưng mà anh sẽ cố gắng cười')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thai-vg');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Anh em ơiiiiiiiiiiii hai ba dô - hai ba uống', 'Thơm DaLAB - Những kẻ lãng du', 'Tập 1 (1:52:03)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://youtu.be/dXkw0uMUBYs?si=8kcKnWDJhoWfNcbP&t=6723', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Anh em ơiiiiiiiiiiii hai ba dô - hai ba uống')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Ôi con vợ', 'Hoàng Tôn - Đinh Mạnh Ninh', 'Tập 1 (1:53:41)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://youtu.be/dXkw0uMUBYs?si=7eJsPPMFtj1zt_mv&t=6821', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Ôi con vợ')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-ton', 'dinh-manh-ninh');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Nhóm 9 đúng không ?
Không em nhóm 7 mà
Huy ra đây, nhóm 9 nhóm mình mà
À ừ nhở quên mất em đây', 'Hà An Huy - Thỏ (DaLab)', 'Tập 1 (1:59:08)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://www.youtube.com/watch?v=dXkw0uMUBYs&t=693s', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Nhóm 9 đúng không ?
Không em nhóm 7 mà
Huy ra đây, nhóm 9 nhóm mình mà
À ừ nhở quên mất em đây')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ha-an-huy');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Thuê nhà chung', 'Thỏ Thơm', 'Tập 1 (2:00:20)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://www.youtube.com/watch?v=dXkw0uMUBYs&t=693s', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Thuê nhà chung')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Xác nhận tham gia của anh tài vô lại', 'Anh tài vô lại', 'Tập 1 (2:02:02)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://www.youtube.com/watch?v=dXkw0uMUBYs&t=693s', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Xác nhận tham gia của anh tài vô lại')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Jet Jet', 'Vương Anh Tú', 'Tập 1 (2:25:00)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://youtu.be/dXkw0uMUBYs?si=rnpRq3y5CL_tSjg8&t=8701', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Jet Jet')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('vuong-anh-tu');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Will ơi will', 'OSAD x Thái Lê Minh Hiếu', 'Tập 1 (2:33:21)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://www.youtube.com/watch?v=dXkw0uMUBYs&t=693s', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Will ơi will')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thai-le-minh-hieu', 'osad');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Mẹ anh làm nồi thịt kho anh đem sang cho', 'OSAD', 'Tập 1 (2:35:10)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://www.youtube.com/watch?v=dXkw0uMUBYs&t=693s', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Mẹ anh làm nồi thịt kho anh đem sang cho')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('osad');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Chương trình bê được anh Hoàng Rob từ chùa ra', 'Phùng Minh Cương', 'Tập 1 (2:36:19)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://youtu.be/dXkw0uMUBYs?si=-gC87SXBlUpx-g6s&t=9379', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Chương trình bê được anh Hoàng Rob từ chùa ra')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('phung-minh-cuong');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'chương trình muốn nói bọn anh là lãng tai du đãng......', 'Dũng DT', 'Tập 1 (2:37:40)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://www.youtube.com/watch?v=dXkw0uMUBYs&t=693s', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'chương trình muốn nói bọn anh là lãng tai du đãng......')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dung-dt');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'quái kiệt mộng mơ phải nói là cái tên rất hỏi chấm, tại sao ko phải là quái vật ạ???', 'Hà An Huy', 'Tập 1 (2:38:46)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://www.youtube.com/watch?v=dXkw0uMUBYs&t=693s', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'quái kiệt mộng mơ phải nói là cái tên rất hỏi chấm, tại sao ko phải là quái vật ạ???')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ha-an-huy');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Để Tuấn xoay cho Jun nha', 'Jun Phạm - Will', 'Tập 1 (2:48:52)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://www.youtube.com/watch?v=dXkw0uMUBYs&t=20138s', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Để Tuấn xoay cho Jun nha')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('will', 'jun-pham');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Đừng làm trái ý anh Chung, ảnh đem lên mxh ảnh nói không ra cái gì hết, phiền lắm', 'Vương Anh Tú - Cụ Chung', 'Tập 1 (3:06:45)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://youtu.be/dXkw0uMUBYs?si=DXL1uFVIIMaVy40i&t=11205', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Đừng làm trái ý anh Chung, ảnh đem lên mxh ảnh nói không ra cái gì hết, phiền lắm')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('vuong-anh-tu');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Tổ đội sống "nhầm"', 'Tổ đội sóng ngầm', 'Tập 1 (3:13:06)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://youtu.be/dXkw0uMUBYs?si=puCohijE6ZU7yu6M&t=11586', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Tổ đội sống "nhầm"')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Fanchant Vỡ tan:
HAH: "Đấy..."
Gaicon: "Đúng rồi"
HAH: "Vỡ tan là như thế đấy"
Gaicon: "Nó đó em ơi"', 'Hà An Huy & Trịnh Thăng Bình', 'Tập 1 (4:31:55)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://youtu.be/dXkw0uMUBYs?si=Y8z4tgx2DN8uMpGF&t=16315', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Fanchant Vỡ tan:
HAH: "Đấy..."
Gaicon: "Đúng rồi"
HAH: "Vỡ tan là như thế đấy"
Gaicon: "Nó đó em ơi"')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ha-an-huy', 'trinh-thang-binh');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Nhóm của tôi chưa bao giờ ôm nhau như này cả
Đây là lần đầu tiên tôi có cảm giác tôi được ở trong 1 nhóm nhạc', 'Thỏ Da LAB', 'Tập 1 (4:33:30)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://www.youtube.com/watch?v=dXkw0uMUBYs&t=693s', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Nhóm của tôi chưa bao giờ ôm nhau như này cả
Đây là lần đầu tiên tôi có cảm giác tôi được ở trong 1 nhóm nhạc')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('tho-da-lab');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Hai anh như kiểu người cha của em luôn í', 'Hà An Huy', 'Tập 1 (4:53:20)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://www.youtube.com/watch?v=dXkw0uMUBYs&t=693s', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Hai anh như kiểu người cha của em luôn í')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ha-an-huy');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select '"Dũng à,…"', 'Trông Anh Ngược - Dũng DT', 'Tập 1 (5:11:13)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://www.youtube.com/watch?v=dXkw0uMUBYs&t=693s', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = '"Dũng à,…"')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dung-dt');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Xin lỗi nhé, đội em thua rồi', 'Dũng DT', 'Tập 1 (5:33:11)', 'ANH TRAI VƯỢT NGÀN CHÔNG GAI 2026 - Tập 1 | 34 Anh Tài - Hành Trình Cổ Tích Của Người Hùng bắt đầu', 'https://youtu.be/dXkw0uMUBYs?si=UiKEdnpt1NPAl1uI&t=19991', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Xin lỗi nhé, đội em thua rồi')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dung-dt');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Gel gel', 'Đại Nghĩa', 'Why call me by fire Tập 1 (time)', 'SERIES WHY CALL ME BY FIRE 2026 [ TẬP 1 ] | WILL TÁ HOẢ "VẬT LẠ" CỦA NỤI VÀ MÀN TỔNG DUYỆT KÌ QUẶC', 'https://www.youtube.com/watch?v=ymotvy60ku8', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Gel gel')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dai-nghia');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Bước xuống thang', 'Cheng', 'Why call me by fire Tập 1 (0:03:55)', 'SERIES WHY CALL ME BY FIRE 2026 [ TẬP 1 ] | WILL TÁ HOẢ "VẬT LẠ" CỦA NỤI VÀ MÀN TỔNG DUYỆT KÌ QUẶC - YouTube', 'https://www.youtube.com/watch?v=ymotvy60ku8', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Bước xuống thang')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('cheng');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Dõng dạc đi lên', 'Chú Thư x Hà An Huy', 'Why call me by fire Tập 1 (1:42:06)', 'SERIES WHY CALL ME BY FIRE 2026 [ TẬP 1 ] | WILL TÁ HOẢ "VẬT LẠ" CỦA NỤI VÀ MÀN TỔNG DUYỆT KÌ QUẶC', 'https://youtu.be/ymotvy60ku8?si=4d_ElCAOQ9HIK6_l&t=6126', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Dõng dạc đi lên')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ha-an-huy');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Hát dối dối thôi, trời ơiii', 'Chú Thư - Rehearsal tiết mục nhóm Quái Kiệt Mộng Mơ', 'Why call me by fire Tập 1 (1:42:17)', 'SERIES WHY CALL ME BY FIRE 2026 [ TẬP 1 ] | WILL TÁ HOẢ "VẬT LẠ" CỦA NỤI VÀ MÀN TỔNG DUYỆT KÌ QUẶC', 'https://youtu.be/ymotvy60ku8?si=QTIghbU7cqTZyltu&t=6137', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Hát dối dối thôi, trời ơiii')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'CHƯAAAAA', 'Chú Thư - Rehearsal tiết mục nhóm Quái Kiệt Mộng Mơ', 'Why call me by fire Tập 1 (1:44:40)', 'SERIES WHY CALL ME BY FIRE 2026 [ TẬP 1 ] | WILL TÁ HOẢ "VẬT LẠ" CỦA NỤI VÀ MÀN TỔNG DUYỆT KÌ QUẶC', 'https://youtu.be/ymotvy60ku8?si=1uT7X3sIDkf3f5o8&t=6280', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'CHƯAAAAA')
  returning id
)
select count(*) from j;
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Đừng nói thầm nữa, 1 là nói xấu, 2 là mượn tiền', 'Đinh Mạnh Ninh', 'Why call me by fire Tập 1 (2:12:08)', 'SERIES WHY CALL ME BY FIRE 2026 [ TẬP 1 ] | WILL TÁ HOẢ "VẬT LẠ" CỦA NỤI VÀ MÀN TỔNG DUYỆT KÌ QUẶC', 'https://www.youtube.com/watch?v=ymotvy60ku8', 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Đừng nói thầm nữa, 1 là nói xấu, 2 là mượn tiền')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dinh-manh-ninh');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'VŨ THU PHƯƠNG SẴN SÀNG NGHÊNH CHIẾNNN', 'Hoàng Rob', null, null, null, 'program', coalesce((select max(sort_order) from public.inside_jokes where category = 'program'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'VŨ THU PHƯƠNG SẴN SÀNG NGHÊNH CHIẾNNN')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-rob');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Nụi, Selena', 'Biệt danh của Đại Nghĩa', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Nụi, Selena')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dai-nghia');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Kính lão đắc Nụi
Phú quý sinh Đại Nghĩa
Tình sâu NGHĨA nặng', 'Slogan không chính thức của Đại Nghĩa', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Kính lão đắc Nụi
Phú quý sinh Đại Nghĩa
Tình sâu NGHĨA nặng')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dai-nghia');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Giáo sư Xoay, Cù Trọng Xoay, Dũng Điên Tệ, Dũng Đê Tiện(Tê), Cục trưởng Cục Phòng chống Thỏ Ngọc, Kẻ mà ai cũng biết là ai, Voldemort, Giáo sư X, (Thần) Định Mệnh, Anh già', 'Biệt danh của Dũng DT', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Giáo sư Xoay, Cù Trọng Xoay, Dũng Điên Tệ, Dũng Đê Tiện(Tê), Cục trưởng Cục Phòng chống Thỏ Ngọc, Kẻ mà ai cũng biết là ai, Voldemort, Giáo sư X, (Thần) Định Mệnh, Anh già')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dung-dt');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Cụ Chung, Heo May', 'Biệt danh của Nguyễn Văn Chung', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Cụ Chung, Heo May')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('nguyen-van-chung');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Một kho tài mọn không bằng một chọn VĂN CHUNG
Tiên học lễ, hậu học Văn Chung
Ăn được là Chung', 'Slogan không chính thức của Nguyễn Văn Chung', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Một kho tài mọn không bằng một chọn VĂN CHUNG
Tiên học lễ, hậu học Văn Chung
Ăn được là Chung')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('nguyen-van-chung');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Thái Vượt Gai, Thái Viên Chiên', 'Biệt danh của Thái VG', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Thái Vượt Gai, Thái Viên Chiên')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thai-vg');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Công cha như núi THÁI VG', 'Slogan không chính thức của Thái VG', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Công cha như núi THÁI VG')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thai-vg');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Dương đá tảng, Ông chủ tiệm Miến, Tùng Bạc Hà', 'Biệt danh của Tùng Mint', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Dương đá tảng, Ông chủ tiệm Miến, Tùng Bạc Hà')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('tung-mint');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Tùng MINT MINT Tùng Tùng Tùng MINT MINT', 'Slogan không chính thức của Tùng Mint', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Tùng MINT MINT Tùng Tùng Tùng MINT MINT')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('tung-mint');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Kim Anh, Delilah, CEO Tập đoàn Bán chiếu, Út Lý, Máy hát', 'Biệt danh của Thanh Duy', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Kim Anh, Delilah, CEO Tập đoàn Bán chiếu, Út Lý, Máy hát')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thanh-duy');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Nước sông không PHẠM TRẦN THANH DUY
Trăm năm trong cõi người ta - Chữ Trần chữ Phạm khéo là Thanh Duy

Kim Ăn không hát là Kim Ăn trekkk... xem thêm', 'Slogan không chính thức của Thanh Duy', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Nước sông không PHẠM TRẦN THANH DUY
Trăm năm trong cõi người ta - Chữ Trần chữ Phạm khéo là Thanh Duy

Kim Ăn không hát là Kim Ăn trekkk... xem thêm')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thanh-duy');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Rabbit Run, Thỏ Rolls Royce Phantom lướt đi như một bóng ma, T.O.P, Thor thúc thúc. Thỏ tụt đường, Vua chống đối, Thỏ ensure', 'Biệt danh của Thỏ (Da LAB)', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Rabbit Run, Thỏ Rolls Royce Phantom lướt đi như một bóng ma, T.O.P, Thor thúc thúc. Thỏ tụt đường, Vua chống đối, Thỏ ensure')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('tho-da-lab');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Tôn sư - TRỌNG ĐỨC
Đức Nhân Tâm
Lấy Đức làm Trọng
Bán anh em xa mua Rá bịt rần (Rabbitrun)
Đức cao vọng Trọng', 'Slogan không chính thức của Thỏ (Da LAB)', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Tôn sư - TRỌNG ĐỨC
Đức Nhân Tâm
Lấy Đức làm Trọng
Bán anh em xa mua Rá bịt rần (Rabbitrun)
Đức cao vọng Trọng')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('tho-da-lab');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'ttb (TTB), anh Bịnh Thăng Trầm, Trịnh tổng, công chúa, GD, Trịnh Thăng Bằng (balance), Thăng Bình các lão', 'Biệt danh của Trịnh Thăng Bình', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'ttb (TTB), anh Bịnh Thăng Trầm, Trịnh tổng, công chúa, GD, Trịnh Thăng Bằng (balance), Thăng Bình các lão')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('trinh-thang-binh');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Vô tư hưởng THĂNG BÌNH
Đời có lúc Thăng lúc Bình', 'Slogan không chính thức của Trịnh Thăng Bình', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Vô tư hưởng THĂNG BÌNH
Đời có lúc Thăng lúc Bình')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('trinh-thang-binh');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Tồn Hoang, Hồn Toang, Tôn Hoa Sen, Tôn Lão Anh Hùng, Tôn Mã Ý, Hoàng Tune, Tiểu bảo bối, Thủ lĩnh nơ hồng, Tôn nơ, Omaga Dracula', 'Biệt danh của Hoàng Tôn', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Tồn Hoang, Hồn Toang, Tôn Hoa Sen, Tôn Lão Anh Hùng, Tôn Mã Ý, Hoàng Tune, Tiểu bảo bối, Thủ lĩnh nơ hồng, Tôn nơ, Omaga Dracula')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-ton');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Đi một ngày đàng - Học một HOÀNG TÔN
Thiên thượng thiên hạ - Duy ngã HOÀNG TÔN
Làm ngày không đủ tranh thủ HOÀNG TÔN', 'Slogan không chính thức của Hoàng Tôn', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Đi một ngày đàng - Học một HOÀNG TÔN
Thiên thượng thiên hạ - Duy ngã HOÀNG TÔN
Làm ngày không đủ tranh thủ HOÀNG TÔN')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-ton');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Quách Văn Thơm, JGKiD, Anh Thơm Dẩm, anh Thơm Phức, Chớm Thu, Khóm, Thơm Quách, Mr Smell, Dứa', 'Biệt danh của Thơm (Da LAB)', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Quách Văn Thơm, JGKiD, Anh Thơm Dẩm, anh Thơm Phức, Chớm Thu, Khóm, Thơm Quách, Mr Smell, Dứa')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thom-da-lab');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Đói cho sạch - QUÁCH VĂN THƠM
Đói cho sạch, rạch is THƠM
Bụng làm, dạ anh THƠM /PHƯƠNG châm sống', 'Slogan không chính thức của Thơm (Da LAB)', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Đói cho sạch - QUÁCH VĂN THƠM
Đói cho sạch, rạch is THƠM
Bụng làm, dạ anh THƠM /PHƯƠNG châm sống')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thom-da-lab');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Con Cưng, Chú 6, Thỏ Trắng, cọc trưởng, Chun Chíp, Bún Je, Bún Jô, Khu tự trị, Thỏ Wheey', 'Biệt danh của Jun Phạm', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Con Cưng, Chú 6, Thỏ Trắng, cọc trưởng, Chun Chíp, Bún Je, Bún Jô, Khu tự trị, Thỏ Wheey')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('jun-pham');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Đẹp trai nhất Việt Nam', 'Slogan không chính thức của Jun Phạm', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Đẹp trai nhất Việt Nam')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('jun-pham');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Đinh Mạnh Liêm, Đờ Mờ Nờ, Đinh Mạnh Khoẻ, Ninh "dép", thư ký Ninh, Ninh Ninh, Đinh Mạnh Miệng, Nynk Nynk, Robot hút bụi, Phạm Thành Khương, Đinh Mộng Ninh (Linh)', 'Biệt danh của Đinh Mạnh Ninh', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Đinh Mạnh Liêm, Đờ Mờ Nờ, Đinh Mạnh Khoẻ, Ninh "dép", thư ký Ninh, Ninh Ninh, Đinh Mạnh Miệng, Nynk Nynk, Robot hút bụi, Phạm Thành Khương, Đinh Mộng Ninh (Linh)')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dinh-manh-ninh');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Trúc xinh trúc mọc đầu đình - Đinh Mạnh Ninh đứng một mình cũng xinh
ĐINH NINH nhức óc', 'Slogan không chính thức của Đinh Mạnh Ninh', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Trúc xinh trúc mọc đầu đình - Đinh Mạnh Ninh đứng một mình cũng xinh
ĐINH NINH nhức óc')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dinh-manh-ninh');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'VAT, thuế Giá trị Gia tăng, Jet Jet chúa, Jet Jet đại ca, Sting dâu, Jet Đại Bàng,..', 'Biệt danh của Vương Anh Tú', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'VAT, thuế Giá trị Gia tăng, Jet Jet chúa, Jet Jet đại ca, Sting dâu, Jet Đại Bàng,..')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('vuong-anh-tu');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Bỏ thì thương - VƯƠNG ANH TÚ', 'Slogan không chính thức của Vương Anh Tú', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Bỏ thì thương - VƯƠNG ANH TÚ')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('vuong-anh-tu');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Quiu', 'Biệt danh của Will', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Quiu')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('will');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Mẹ, Miu', 'Biệt danh của Mew Amazing', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Mẹ, Miu')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('mew-amazing');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Đầu lòng hai ả tố nga - Thuý Kiều là chị, MEW AMAZING
Nghĩa mẹ như chú Miu Ờ Mây Zing', 'Slogan không chính thức của Mew Amazing', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Đầu lòng hai ả tố nga - Thuý Kiều là chị, MEW AMAZING
Nghĩa mẹ như chú Miu Ờ Mây Zing')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('mew-amazing');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Đại đế, (Anh) hai, Mèo, CEO tập đoàn TTB', 'Biệt danh của Neko Lê', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Đại đế, (Anh) hai, Mèo, CEO tập đoàn TTB')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('neko-le');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Neko Lê đông, Neko Lê tây
Bên nắng đốt, bên mưa quây', 'Slogan không chính thức của Neko Lê', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Neko Lê đông, Neko Lê tây
Bên nắng đốt, bên mưa quây')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('neko-le');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Má Bảo, BB Chan, Thái Tử', 'Biệt danh của BB Trần', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Má Bảo, BB Chan, Thái Tử')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('bb-tran');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Dập dìu tài tử giai nhân
Ngựa xe như nước, áo quần BI BI
Quốc Bảo, Châu Đốc, An Giang
Quốc có QUỐC BẢO, gia có gia quy', 'Slogan không chính thức của BB Trần', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Dập dìu tài tử giai nhân
Ngựa xe như nước, áo quần BI BI
Quốc Bảo, Châu Đốc, An Giang
Quốc có QUỐC BẢO, gia có gia quy')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('bb-tran');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Trụ trì Chùa, Hoàng Quý Phi, Namaste, Hoàng Wifi, Anh tài trợ', 'Biệt danh của Hoàng Rob', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Trụ trì Chùa, Hoàng Quý Phi, Namaste, Hoàng Wifi, Anh tài trợ')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-rob');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'HOÀNG thân ROB thích', 'Slogan không chính thức của Hoàng Rob', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'HOÀNG thân ROB thích')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-rob');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Bờ a, (chú) Khủng Long (bé nhỏ)', 'Biệt danh của Thuận Nguyễn', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Bờ a, (chú) Khủng Long (bé nhỏ)')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thuan-nguyen');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Thuận buồm xuôi Nguyễn', 'Slogan không chính thức của Thuận Nguyễn', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Thuận buồm xuôi Nguyễn')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thuan-nguyen');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'cô Lập, Lập Lờ', 'Biệt danh của Huỳnh Lập', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'cô Lập, Lập Lờ')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('huynh-lap');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Sông có lúc, Lập có khúc
Có thân phải HUỲNH LẬP thân                                Nhất quỷ nhì ma thứ ba Huỳnh Lập
An cư Huỳnh Lập', 'Slogan không chính thức của Huỳnh Lập', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Sông có lúc, Lập có khúc
Có thân phải HUỲNH LẬP thân                                Nhất quỷ nhì ma thứ ba Huỳnh Lập
An cư Huỳnh Lập')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('huynh-lap');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Cán bộ, Hình sự thôn, Hùng bự đùng, Hùng bé nhỏ, Hùng treo gió, Hùng Misa, Hùng gác bếp, Mặt trời nhỏ, Mặt trời bự đùng', 'Biệt danh của Đông Hùng', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Cán bộ, Hình sự thôn, Hùng bự đùng, Hùng bé nhỏ, Hùng treo gió, Hùng Misa, Hùng gác bếp, Mặt trời nhỏ, Mặt trời bự đùng')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dong-hung');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Thời thế tạo ĐÔNG HÙNG
Xuân Mai - Hạ Trúc - Thu Cúc - Đông Hùng', 'Slogan không chính thức của Đông Hùng', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Thời thế tạo ĐÔNG HÙNG
Xuân Mai - Hạ Trúc - Thu Cúc - Đông Hùng')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('dong-hung');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Tô ki tố kì, Kí Tồ, Thỏ mắt nước, Bèo nhi, Toki Thành Phổi, Kiki, Toki Thành Thọ, Thỏ sữa bột', 'Biệt danh của Toki Thành Thỏ', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Tô ki tố kì, Kí Tồ, Thỏ mắt nước, Bèo nhi, Toki Thành Phổi, Kiki, Toki Thành Thọ, Thỏ sữa bột')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('toki-thanh-tho');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Góp gió THÀNH THỎ
Cá chép vượt Vũ Đức Thành
Không thành công cũng THÀNH THỎ
Thất bại là mẹ THÀNH THỎ                                        Con ơi toxic thì đừng,                                                 Toki Thành Thỏ mẹ mừng cho con', 'Slogan không chính thức của Toki Thành Thỏ', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Góp gió THÀNH THỎ
Cá chép vượt Vũ Đức Thành
Không thành công cũng THÀNH THỎ
Thất bại là mẹ THÀNH THỎ                                        Con ơi toxic thì đừng,                                                 Toki Thành Thỏ mẹ mừng cho con')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('toki-thanh-tho');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Anh Chạccccc, CEO tập đoàn bán vớ, Steve', 'Biệt danh của It''s CHARLES.', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Anh Chạccccc, CEO tập đoàn bán vớ, Steve')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('its-charles');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Chông Gai mảnh đất hữu tình
Có anh Ít Chạc một mình bơ vơ
Một cây làm chẳng nên non
3 cây chụm lại thừa ra Ít Chạc', 'Slogan không chính thức của It''s CHARLES.', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Chông Gai mảnh đất hữu tình
Có anh Ít Chạc một mình bơ vơ
Một cây làm chẳng nên non
3 cây chụm lại thừa ra Ít Chạc')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('its-charles');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Chập Cheng, Cá Nóc, Nguyễn Quang Cheng, Nguyễn Văn Cheng, Tạ Đình Cheng, Vương Anh Cheng, MC Trần Cheng', 'Biệt danh của Cheng', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Chập Cheng, Cá Nóc, Nguyễn Quang Cheng, Nguyễn Văn Cheng, Tạ Đình Cheng, Vương Anh Cheng, MC Trần Cheng')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('cheng');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Có làm thì mới có CHENG
Nổi lửa lên CHENG
Ăn được ngủ được là CHENG', 'Slogan không chính thức của Cheng', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Có làm thì mới có CHENG
Nổi lửa lên CHENG
Ăn được ngủ được là CHENG')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('cheng');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Sơn Sò, Chó cỏ, Quàng tửuu, Hoàng Tử Khây Ô', 'Biệt danh của K.O', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Sơn Sò, Chó cỏ, Quàng tửuu, Hoàng Tử Khây Ô')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ko');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Ở hiền gặp SƠN SÒ
Cây Ô không sợ chết đứng
Vô tri hưởng Thái Sơn
Phép vua thua lệ Sò', 'Slogan không chính thức của K.O', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Ở hiền gặp SƠN SÒ
Cây Ô không sợ chết đứng
Vô tri hưởng Thái Sơn
Phép vua thua lệ Sò')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ko');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Kevin Nguyễn, Bí, Mùa hè Malaysia, Trụ trì thiền viện Mã Lai, Mùa đông Matxcova, Anh Tày', 'Biệt danh của Hoàng Dũng', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Kevin Nguyễn, Bí, Mùa hè Malaysia, Trụ trì thiền viện Mã Lai, Mùa đông Matxcova, Anh Tày')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-dung');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Con ơi xoay nợ thì đừng
Xoay như Hoàng Dũng mẹ mừng cho con', 'Slogan không chính thức của Hoàng Dũng', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Con ơi xoay nợ thì đừng
Xoay như Hoàng Dũng mẹ mừng cho con')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('hoang-dung');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Money', 'Biệt danh của Lê Xuân Tiền', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Money')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('le-xuan-tien');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Giàu vì bạn, sang vì TIỀN', 'Slogan không chính thức của Lê Xuân Tiền', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Giàu vì bạn, sang vì TIỀN')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('le-xuan-tien');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Mỹ Nam, Mỳ Quảng Nam, Ô Buồn, Thịt kho dưa, Thịt kho, Ô Sát thủ, Mỹ Nam công tử, Mai Cát Lượng , OLAD, O Buồn, Buồn, Chủ kho dầu mỏ, Ô Đà Điểu, Osiet, Osit, Oladin, Chủ tịch Mai', 'Biệt danh của OSAD', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Mỹ Nam, Mỳ Quảng Nam, Ô Buồn, Thịt kho dưa, Thịt kho, Ô Sát thủ, Mỹ Nam công tử, Mai Cát Lượng , OLAD, O Buồn, Buồn, Chủ kho dầu mỏ, Ô Đà Điểu, Osiet, Osit, Oladin, Chủ tịch Mai')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('osad');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Cần cù bù OSAD
Anh hùng khó qua ải Mai Quang Nam
O tròn như quả trứng gà - Ô buồn đội mũ, Ơ ai lấy mất quả ớt chuông của em òi', 'Slogan không chính thức của OSAD', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Cần cù bù OSAD
Anh hùng khó qua ải Mai Quang Nam
O tròn như quả trứng gà - Ô buồn đội mũ, Ơ ai lấy mất quả ớt chuông của em òi')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('osad');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Handongwoo, Tổng tài, Bông tuyết, Hàn Đông Quô, bé 2k9, ox, Đông Quan Thái Tử', 'Biệt danh của Hồ Đông Quan', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Handongwoo, Tổng tài, Bông tuyết, Hàn Đông Quô, bé 2k9, ox, Đông Quan Thái Tử')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ho-dong-quan');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Muốn sang thì bắc cầu kiều - Muốn nghe hiếu thắng nhắc Hồ Đông Quan
Có bột mới gột nên Hồ Đông Quan
Một Hồ Đông Quan, cả họ được nhờ', 'Slogan không chính thức của Hồ Đông Quan', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Muốn sang thì bắc cầu kiều - Muốn nghe hiếu thắng nhắc Hồ Đông Quan
Có bột mới gột nên Hồ Đông Quan
Một Hồ Đông Quan, cả họ được nhờ')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ho-dong-quan');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Hiếu hjhj, Thiếu gia Minh Hiếu, chuông bé, Thiếu Lê Minh Hái, bx, Thái Dê Minh Hiếu', 'Biệt danh của Thái Lê Minh Hiếu', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Hiếu hjhj, Thiếu gia Minh Hiếu, chuông bé, Thiếu Lê Minh Hái, bx, Thái Dê Minh Hiếu')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thai-le-minh-hieu');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Một con Hiếu say, cả tàu bỏ m*
Một lòng thờ mẹ kính cha - Cho tròn Minh Hiếu mới là đạo con
Thắng làm vua - thua Thái Lê Minh Hiếu', 'Slogan không chính thức của Thái Lê Minh Hiếu', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Một con Hiếu say, cả tàu bỏ m*
Một lòng thờ mẹ kính cha - Cho tròn Minh Hiếu mới là đạo con
Thắng làm vua - thua Thái Lê Minh Hiếu')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('thai-le-minh-hieu');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Huy ung dung, Mít Tơ Huy, Mít, Rái cá, HAHaaaaa, An Hy, Cáo Tây Tạng, xe đua F1, Hề An Huy, An Huy công tử, Hà An Tuê, Hà An Hâm, Xiêm, Hì Hê Hê, Hý, An Huy giám đốc, Hà Haha, Huy Suzy', 'Biệt danh của Hà An Huy', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Huy ung dung, Mít Tơ Huy, Mít, Rái cá, HAHaaaaa, An Hy, Cáo Tây Tạng, xe đua F1, Hề An Huy, An Huy công tử, Hà An Tuê, Hà An Hâm, Xiêm, Hì Hê Hê, Hý, An Huy giám đốc, Hà Haha, Huy Suzy')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ha-an-huy');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Anh đi anh nhớ quê nhà - Nhớ canh rau muống nhớ HÀ AN HUY
An Huy thịnh vượng
Có công mài sắt, có Hà An Huy
Đủ nắng hoa sẽ nở, đủ rồi Hà An Huy', 'Slogan không chính thức của Hà An Huy', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Anh đi anh nhớ quê nhà - Nhớ canh rau muống nhớ HÀ AN HUY
An Huy thịnh vượng
Có công mài sắt, có Hà An Huy
Đủ nắng hoa sẽ nở, đủ rồi Hà An Huy')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('ha-an-huy');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Hoả thần, Út cưng, Sâu, Phường Minh Cung, Cường Minh Phung, Cương Phổi Bạn', 'Biệt danh của Phùng Minh Cương', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Hoả thần, Út cưng, Sâu, Phường Minh Cung, Cường Minh Phung, Cương Phổi Bạn')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('phung-minh-cuong');
with j as (
  insert into public.inside_jokes (joke, context, location, source_label, source_url, category, sort_order)
  select 'Áp lực tạo MINH CƯƠNG', 'Slogan không chính thức của Phùng Minh Cương', null, null, null, 'community', coalesce((select max(sort_order) from public.inside_jokes where category = 'community'), 0) + 1
  where not exists (select 1 from public.inside_jokes where joke = 'Áp lực tạo MINH CƯƠNG')
  returning id
)
insert into public.artist_inside_joke (artist_id, inside_joke_id)
select a.id, j.id from j cross join public.artists a where a.slug in ('phung-minh-cuong');

-- 6. Công diễn mới: nhà / liên minh, tiết mục, thành viên, điểm nhóm
insert into public.performance_rounds (number, slug, name, theme, status, sort_order)
select 3, 'cong-dien-3', 'Công diễn 3', 'Vòng xoay ngựa gỗ', 'completed', 3
where not exists (select 1 from public.performance_rounds where number = 3);
insert into public.performance_rounds (number, slug, name, theme, status, sort_order)
select 4, 'cong-dien-4', 'Công diễn 4', 'Đầu đội trời chân đạp đất', 'completed', 4
where not exists (select 1 from public.performance_rounds where number = 4);
insert into public.performance_rounds (number, slug, name, theme, status, sort_order)
select 5, 'cong-dien-5', 'Công diễn 5', 'Bập bùng bập bùng', 'completed', 5
where not exists (select 1 from public.performance_rounds where number = 5);
insert into public.performance_rounds (number, slug, name, theme, status, sort_order)
select 6, 'chung-ket', 'Chung kết', 'Và từ đó', 'completed', 6
where not exists (select 1 from public.performance_rounds where number = 6);
update public.performances set group_score = 1650 where slug = 'u-thi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and group_score is null;
update public.performances set group_score = 1350 where slug = 'rac-roi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and group_score is null;
update public.performances set group_score = 1450 where slug = 'ban-tinh-ca-khong-ten' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and group_score is null;
update public.performances set group_score = 1510 where slug = 'xe-dap' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and group_score is null;
update public.performances set group_score = 1300 where slug = 'keep-me-in-love' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and group_score is null;
update public.performances set group_score = 1680 where slug = 'cho-nguoi-noi-ay' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and group_score is null;
update public.performances set group_score = 1500 where slug = 'dang-yeu' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and group_score is null;
update public.performances set group_score = 1480 where slug = 'zung-zang-zung-ze' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and group_score is null;
update public.performances set group_score = 1660 where slug = 'do-u-see' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and group_score is null;
update public.performances set group_score = 1340 where slug = 'mot-doi-nguoi-tot-nhat-cho-em' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and group_score is null;
update public.performances set group_score = 2110 where slug = 'buong-tay' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and group_score is null;
update public.performances set group_score = 2150 where slug = 'ly-ngua-o-hue' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and group_score is null;
update public.performances set group_score = 2040 where slug = 'gia-tu-di-vang' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and group_score is null;
update public.performances set group_score = 1390 where slug = 'giot-nang-ben-them' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and group_score is null;
update public.performances set group_score = 930 where slug = 'sao-phai-xoan' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and group_score is null;
update public.performances set group_score = 2500 where slug = 'em-chi-im-lang' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and group_score is null;
update public.performances set group_score = 2230 where slug = 'anh-sang-cua-doi-toi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and group_score is null;
update public.performances set group_score = 1200 where slug = 'truoc-khi-em-ton-tai' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and group_score is null;
update public.performances set group_score = 1710 where slug = 'moi-buon-sang-choi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and group_score is null;
update public.performances set group_score = 1690 where slug = 'nguoi-ve-noi-dau' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and group_score is null;
update public.performances set group_score = 1710 where slug = 'chim-sao-ngay-xua' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and group_score is null;
update public.performances set group_score = 1680 where slug = 'tan-bien' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and group_score is null;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 3), 'nha-nguyen-to', 'Nhà Nguyên Tố', 1
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-nguyen-to');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-nguyen-to'), a.id, false, 1 from public.artists a where a.slug = 'cheng'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-nguyen-to'), a.id, false, 2 from public.artists a where a.slug = 'ko'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-nguyen-to'), a.id, false, 3 from public.artists a where a.slug = 'toki-thanh-tho'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-nguyen-to'), a.id, false, 4 from public.artists a where a.slug = 'duy-khanh'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-nguyen-to'), a.id, false, 5 from public.artists a where a.slug = 'phung-minh-cuong'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 3), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-nguyen-to'), 'We Win This Game', 'we-win-this-game', 'Vòng 1: Truy Kích', 'https://youtu.be/9tRo8U0-A1s?si=1rTktwQaF3M5EHTV', 'https://youtu.be/njqviv4ZW_o?si=gD3nTFtn5WCyo09i', 2290, 1
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'we-win-this-game');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'we-win-this-game'), a.id, 1 from public.artists a where a.slug = 'cheng'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'we-win-this-game'), a.id, 2 from public.artists a where a.slug = 'ko'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'we-win-this-game'), a.id, 3 from public.artists a where a.slug = 'toki-thanh-tho'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'we-win-this-game'), a.id, 4 from public.artists a where a.slug = 'duy-khanh'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'we-win-this-game'), a.id, 5 from public.artists a where a.slug = 'phung-minh-cuong'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 3), 'nha-quy-tu', 'Nhà Quý Tử', 2
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-quy-tu');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-quy-tu'), a.id, false, 1 from public.artists a where a.slug = 'mew-amazing'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-quy-tu'), a.id, false, 2 from public.artists a where a.slug = 'hoang-ton'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-quy-tu'), a.id, false, 3 from public.artists a where a.slug = 'bb-tran'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-quy-tu'), a.id, false, 4 from public.artists a where a.slug = 'thai-le-minh-hieu'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-quy-tu'), a.id, false, 5 from public.artists a where a.slug = 'neko-le'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 3), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-quy-tu'), 'Một Đêm Duy Nhất', 'mot-dem-duy-nhat', 'Vòng 1: Truy Kích', 'https://youtu.be/DOceyOin88Q?si=Msz9c6kEZEW4jGw1', 'https://youtu.be/OK-4hC5Cb50?si=I1yOqRtXTZWtcleE', 1940, 2
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'mot-dem-duy-nhat');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'mot-dem-duy-nhat'), a.id, 1 from public.artists a where a.slug = 'mew-amazing'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'mot-dem-duy-nhat'), a.id, 2 from public.artists a where a.slug = 'hoang-ton'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'mot-dem-duy-nhat'), a.id, 3 from public.artists a where a.slug = 'bb-tran'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'mot-dem-duy-nhat'), a.id, 4 from public.artists a where a.slug = 'thai-le-minh-hieu'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'mot-dem-duy-nhat'), a.id, 5 from public.artists a where a.slug = 'neko-le'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 3), 'nha-benh-bong', 'Nhà Bềnh Bồng', 3
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-benh-bong');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-benh-bong'), a.id, false, 1 from public.artists a where a.slug = 'huynh-lap'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-benh-bong'), a.id, false, 2 from public.artists a where a.slug = 'its-charles'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-benh-bong'), a.id, false, 3 from public.artists a where a.slug = 'jun-pham'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-benh-bong'), a.id, false, 4 from public.artists a where a.slug = 'ho-dong-quan'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-benh-bong'), a.id, false, 5 from public.artists a where a.slug = 'thom-da-lab'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 3), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-benh-bong'), 'Nhỏ Xíu Nhỏ Xiu', 'nho-xiu-nho-xiu', 'Vòng 1: Truy Kích', 'https://youtu.be/mpduH7v8Zhg?si=xJDrLVirJTV2j9Ie', 'https://youtu.be/i1BVX2jc_ME?si=E4Tz3rEcDf6_X83q', 2840, 3
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nho-xiu-nho-xiu');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nho-xiu-nho-xiu'), a.id, 1 from public.artists a where a.slug = 'huynh-lap'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nho-xiu-nho-xiu'), a.id, 2 from public.artists a where a.slug = 'its-charles'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nho-xiu-nho-xiu'), a.id, 3 from public.artists a where a.slug = 'jun-pham'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nho-xiu-nho-xiu'), a.id, 4 from public.artists a where a.slug = 'ho-dong-quan'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nho-xiu-nho-xiu'), a.id, 5 from public.artists a where a.slug = 'thom-da-lab'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 3), 'nha-hop-luc', 'Nhà Hợp Lực', 4
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-hop-luc');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-hop-luc'), a.id, false, 1 from public.artists a where a.slug = 'thai-vg'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-hop-luc'), a.id, false, 2 from public.artists a where a.slug = 'dinh-manh-ninh'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-hop-luc'), a.id, false, 3 from public.artists a where a.slug = 'trinh-thang-binh'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-hop-luc'), a.id, false, 4 from public.artists a where a.slug = 'nguyen-van-chung'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-hop-luc'), a.id, false, 5 from public.artists a where a.slug = 'tung-mint'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 3), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-hop-luc'), 'Những Năm Tháng Ấy', 'nhung-nam-thang-ay', 'Vòng 1: Truy Kích', 'https://youtu.be/WX1hKljVUEs?si=cs6boCb69_qXFvKz', 'https://youtu.be/mBh3dT4eGjc?si=N-fRHPHSJDPfwKaj', 2000, 4
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nhung-nam-thang-ay');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nhung-nam-thang-ay'), a.id, 1 from public.artists a where a.slug = 'thai-vg'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nhung-nam-thang-ay'), a.id, 2 from public.artists a where a.slug = 'dinh-manh-ninh'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nhung-nam-thang-ay'), a.id, 3 from public.artists a where a.slug = 'trinh-thang-binh'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nhung-nam-thang-ay'), a.id, 4 from public.artists a where a.slug = 'nguyen-van-chung'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nhung-nam-thang-ay'), a.id, 5 from public.artists a where a.slug = 'tung-mint'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 3), 'nha-ruc-ro', 'Nhà Rực Rỡ', 5
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-ruc-ro');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-ruc-ro'), a.id, false, 1 from public.artists a where a.slug = 'hoang-dung'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-ruc-ro'), a.id, false, 2 from public.artists a where a.slug = 'hoang-rob'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-ruc-ro'), a.id, false, 3 from public.artists a where a.slug = 'thanh-duy'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-ruc-ro'), a.id, false, 4 from public.artists a where a.slug = 'will'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-ruc-ro'), a.id, false, 5 from public.artists a where a.slug = 'tho-da-lab'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 3), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-ruc-ro'), 'Chiến', 'chien', 'Vòng 1: Truy Kích', 'https://youtu.be/TWvE0YJMWUo?si=g5hcxt4SJkYBsyyO', 'https://youtu.be/9uLU9MLMOcg?si=xv7U4jWGxgN0Z7pO', 2710, 5
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'chien');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'chien'), a.id, 1 from public.artists a where a.slug = 'hoang-dung'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'chien'), a.id, 2 from public.artists a where a.slug = 'hoang-rob'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'chien'), a.id, 3 from public.artists a where a.slug = 'thanh-duy'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'chien'), a.id, 4 from public.artists a where a.slug = 'will'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'chien'), a.id, 5 from public.artists a where a.slug = 'tho-da-lab'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 3), 'nha-my-man', 'Nhà Mỹ Mãn', 6
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-my-man');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-my-man'), a.id, false, 1 from public.artists a where a.slug = 'ha-an-huy'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-my-man'), a.id, false, 2 from public.artists a where a.slug = 'osad'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-my-man'), a.id, false, 3 from public.artists a where a.slug = 'thuan-nguyen'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-my-man'), a.id, false, 4 from public.artists a where a.slug = 'dai-nghia'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-my-man'), a.id, false, 5 from public.artists a where a.slug = 'dong-hung'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 3), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-my-man'), 'Khắp Chốn Thiên Hà', 'khap-chon-thien-ha', 'Vòng 1: Truy Kích', 'https://youtu.be/csgufUMzsGc?si=nCp_rJzTYhgAgoYQ', 'https://youtu.be/Rw3IO16lZFA?si=h41qsm4mof-HCDjY', 2310, 6
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'khap-chon-thien-ha');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'khap-chon-thien-ha'), a.id, 1 from public.artists a where a.slug = 'ha-an-huy'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'khap-chon-thien-ha'), a.id, 2 from public.artists a where a.slug = 'osad'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'khap-chon-thien-ha'), a.id, 3 from public.artists a where a.slug = 'thuan-nguyen'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'khap-chon-thien-ha'), a.id, 4 from public.artists a where a.slug = 'dai-nghia'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'khap-chon-thien-ha'), a.id, 5 from public.artists a where a.slug = 'dong-hung'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 3), 'lien-minh-1-nha-nguyen-to-nha-benh-bong-nha-ruc-ro', 'Liên Minh 1 (Nhà Nguyên Tố + Nhà Bềnh Bồng + Nhà Rực Rỡ)', 7
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-1-nha-nguyen-to-nha-benh-bong-nha-ruc-ro');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-1-nha-nguyen-to-nha-benh-bong-nha-ruc-ro'), a.id, false, 1 from public.artists a where a.slug = 'its-charles'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-1-nha-nguyen-to-nha-benh-bong-nha-ruc-ro'), a.id, false, 2 from public.artists a where a.slug = 'will'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-1-nha-nguyen-to-nha-benh-bong-nha-ruc-ro'), a.id, false, 3 from public.artists a where a.slug = 'ko'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 3), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-1-nha-nguyen-to-nha-benh-bong-nha-ruc-ro'), 'Buồn Thì Cứ Khóc Đi', 'buon-thi-cu-khoc-di', 'Vòng 2: Kết hợp', 'https://youtu.be/_OeDb2xHitE?si=XSAL2ZYPwN7JfYw6', 'https://youtu.be/wVG0D8EhR5Y?si=h__AAtlQUD8fbd2g', 2530, 7
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'buon-thi-cu-khoc-di');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'buon-thi-cu-khoc-di'), a.id, 1 from public.artists a where a.slug = 'its-charles'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'buon-thi-cu-khoc-di'), a.id, 2 from public.artists a where a.slug = 'will'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'buon-thi-cu-khoc-di'), a.id, 3 from public.artists a where a.slug = 'ko'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 3), 'lien-minh-2-nha-quy-tu-nha-my-man-nha-hop-luc', 'Liên Minh 2 (Nhà Quý Tử + Nhà Mỹ Mãn + Nhà Hợp Lực)', 8
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-2-nha-quy-tu-nha-my-man-nha-hop-luc');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-2-nha-quy-tu-nha-my-man-nha-hop-luc'), a.id, false, 1 from public.artists a where a.slug = 'dong-hung'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-2-nha-quy-tu-nha-my-man-nha-hop-luc'), a.id, false, 2 from public.artists a where a.slug = 'hoang-ton'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-2-nha-quy-tu-nha-my-man-nha-hop-luc'), a.id, false, 3 from public.artists a where a.slug = 'tung-mint'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 3), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-2-nha-quy-tu-nha-my-man-nha-hop-luc'), 'Xuân Thì', 'xuan-thi', 'Vòng 2: Kết hợp', 'https://youtu.be/30g86GTdRpM?si=22s7Q0RGG2CNr0SY', 'https://youtu.be/N4Sevgb68mA?si=xTb7KBfJnFlXi2E6', 2580, 8
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'xuan-thi');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'xuan-thi'), a.id, 1 from public.artists a where a.slug = 'dong-hung'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'xuan-thi'), a.id, 2 from public.artists a where a.slug = 'hoang-ton'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'xuan-thi'), a.id, 3 from public.artists a where a.slug = 'tung-mint'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 4), 'lien-minh-hop-luc-ruc-ro', 'Liên Minh Hợp Lực Rực Rỡ', 1
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro'), a.id, false, 1 from public.artists a where a.slug = 'hoang-rob'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro'), a.id, false, 2 from public.artists a where a.slug = 'thanh-duy'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro'), a.id, false, 3 from public.artists a where a.slug = 'thai-vg'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro'), a.id, false, 4 from public.artists a where a.slug = 'dinh-manh-ninh'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro'), a.id, false, 5 from public.artists a where a.slug = 'trinh-thang-binh'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 4), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro'), 'Đi Tìm Lời Ru Nữ Thần Mặt Trời', 'di-tim-loi-ru-nu-than-mat-troi', 'Vòng 1: Vocal', 'https://youtu.be/RtXzU2BBKs4?si=Yf00EcHLyi-Sf5xU', 'https://youtu.be/AALbXtUdGvo?si=S1CZuOz57dvqjzMw', 2580, 1
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'di-tim-loi-ru-nu-than-mat-troi');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'di-tim-loi-ru-nu-than-mat-troi'), a.id, 1 from public.artists a where a.slug = 'hoang-rob'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'di-tim-loi-ru-nu-than-mat-troi'), a.id, 2 from public.artists a where a.slug = 'thanh-duy'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'di-tim-loi-ru-nu-than-mat-troi'), a.id, 3 from public.artists a where a.slug = 'thai-vg'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'di-tim-loi-ru-nu-than-mat-troi'), a.id, 4 from public.artists a where a.slug = 'dinh-manh-ninh'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'di-tim-loi-ru-nu-than-mat-troi'), a.id, 5 from public.artists a where a.slug = 'trinh-thang-binh'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 4), 'lien-minh-quy-tu-benh-bong', 'Liên Minh Quý Tử Bềnh Bồng', 2
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong'), a.id, false, 1 from public.artists a where a.slug = 'thai-le-minh-hieu'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong'), a.id, false, 2 from public.artists a where a.slug = 'its-charles'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong'), a.id, false, 3 from public.artists a where a.slug = 'ho-dong-quan'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong'), a.id, false, 4 from public.artists a where a.slug = 'thom-da-lab'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong'), a.id, false, 5 from public.artists a where a.slug = 'hoang-ton'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 4), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong'), 'Vùng Xám', 'vung-xam', 'Vòng 1: Vocal', 'https://youtu.be/a8ue-TndDAM?si=TK4CKtUSadeoSY3H', 'https://youtu.be/UBU2gmP3LjU?si=Afd7IIu3RkCntkcq', 2660, 2
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'vung-xam');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'vung-xam'), a.id, 1 from public.artists a where a.slug = 'thai-le-minh-hieu'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'vung-xam'), a.id, 2 from public.artists a where a.slug = 'its-charles'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'vung-xam'), a.id, 3 from public.artists a where a.slug = 'ho-dong-quan'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'vung-xam'), a.id, 4 from public.artists a where a.slug = 'thom-da-lab'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'vung-xam'), a.id, 5 from public.artists a where a.slug = 'hoang-ton'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 4), 'lien-minh-nguyen-to-my-man', 'Liên Minh Nguyên Tố Mỹ Mãn', 3
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man'), a.id, false, 1 from public.artists a where a.slug = 'dong-hung'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man'), a.id, false, 2 from public.artists a where a.slug = 'toki-thanh-tho'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man'), a.id, false, 3 from public.artists a where a.slug = 'cheng'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man'), a.id, false, 4 from public.artists a where a.slug = 'ha-an-huy'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man'), a.id, false, 5 from public.artists a where a.slug = 'thuan-nguyen'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 4), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man'), 'Giọt Buồn Để Lại', 'giot-buon-de-lai', 'Vòng 1: Vocal', 'https://youtu.be/qaqpHO0BfhI?si=luhfmKe8i3hqmhqG', 'https://youtu.be/yZ4XmAc8Jkc?si=b5gWsGW0kTsKL7Oj', 2440, 3
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'giot-buon-de-lai');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'giot-buon-de-lai'), a.id, 1 from public.artists a where a.slug = 'dong-hung'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'giot-buon-de-lai'), a.id, 2 from public.artists a where a.slug = 'toki-thanh-tho'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'giot-buon-de-lai'), a.id, 3 from public.artists a where a.slug = 'cheng'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'giot-buon-de-lai'), a.id, 4 from public.artists a where a.slug = 'ha-an-huy'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'giot-buon-de-lai'), a.id, 5 from public.artists a where a.slug = 'thuan-nguyen'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro'), a.id, false, 6 from public.artists a where a.slug = 'tho-da-lab'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro'), a.id, false, 7 from public.artists a where a.slug = 'tung-mint'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro'), a.id, false, 8 from public.artists a where a.slug = 'will'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro'), a.id, false, 9 from public.artists a where a.slug = 'hoang-dung'
on conflict (house_id, artist_id) do nothing;
update public.performances set title = 'Tích Tịch Tình Tang', slug = 'tich-tich-tinh-tang',
  image = case when image = 'images/congdien/congdien4/tietmuc/thach-sanh.webp' then 'images/congdien/congdien4/tietmuc/tich-tich-tinh-tang.webp' else image end
where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'thach-sanh' and title = 'Thạch Sanh'
  and not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang');
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 4), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro'), 'Tích Tịch Tình Tang', 'tich-tich-tinh-tang', 'Vòng 2: X-Song', 'https://youtu.be/ie2mygRYU9Y?si=B8Pg7swDfje8WVjf', 'https://youtu.be/Zc9EM1K7_A8?si=io6CbpMw7vCky1J1', 2590, 4
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang')
  and not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'thach-sanh');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang'), a.id, 1 from public.artists a where a.slug = 'tho-da-lab' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tich-tich-tinh-tang-tho-da-lab.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang') and artist_id = (select id from public.artists where slug = 'tho-da-lab') and image = 'images/congdien/congdien4/thanhvien/thach-sanh-tho-da-lab.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang'), a.id, 2 from public.artists a where a.slug = 'tung-mint' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tich-tich-tinh-tang-tung-mint.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang') and artist_id = (select id from public.artists where slug = 'tung-mint') and image = 'images/congdien/congdien4/thanhvien/thach-sanh-tung-mint.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang'), a.id, 3 from public.artists a where a.slug = 'will' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tich-tich-tinh-tang-will.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang') and artist_id = (select id from public.artists where slug = 'will') and image = 'images/congdien/congdien4/thanhvien/thach-sanh-will.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang'), a.id, 4 from public.artists a where a.slug = 'hoang-rob' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tich-tich-tinh-tang-hoang-rob.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang') and artist_id = (select id from public.artists where slug = 'hoang-rob') and image = 'images/congdien/congdien4/thanhvien/thach-sanh-hoang-rob.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang'), a.id, 5 from public.artists a where a.slug = 'hoang-dung' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tich-tich-tinh-tang-hoang-dung.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang') and artist_id = (select id from public.artists where slug = 'hoang-dung') and image = 'images/congdien/congdien4/thanhvien/thach-sanh-hoang-dung.webp';
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man'), a.id, false, 6 from public.artists a where a.slug = 'ko'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man'), a.id, false, 7 from public.artists a where a.slug = 'osad'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man'), a.id, false, 8 from public.artists a where a.slug = 'duy-khanh'
on conflict (house_id, artist_id) do nothing;
update public.performances set title = 'Tiếng Ru Cội Nguồn', slug = 'tieng-ru-coi-nguon',
  image = case when image = 'images/congdien/congdien4/tietmuc/lac-long-quan-au-co.webp' then 'images/congdien/congdien4/tietmuc/tieng-ru-coi-nguon.webp' else image end
where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lac-long-quan-au-co' and title = 'Lạc Long Quân - Âu Cơ'
  and not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon');
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 4), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man'), 'Tiếng Ru Cội Nguồn', 'tieng-ru-coi-nguon', 'Vòng 2: X-Song', 'https://youtu.be/KyZHbM_zC0I?si=qL036Kbb0krU6_Q2', 'https://youtu.be/NDhxHqg9YKE?si=zU0GPzyHx1MeDKpb', 2720, 5
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon')
  and not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lac-long-quan-au-co');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon'), a.id, 1 from public.artists a where a.slug = 'dong-hung' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tieng-ru-coi-nguon-dong-hung.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') and artist_id = (select id from public.artists where slug = 'dong-hung') and image = 'images/congdien/congdien4/thanhvien/lac-long-quan-au-co-dong-hung.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon'), a.id, 2 from public.artists a where a.slug = 'toki-thanh-tho' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tieng-ru-coi-nguon-toki-thanh-tho.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') and artist_id = (select id from public.artists where slug = 'toki-thanh-tho') and image = 'images/congdien/congdien4/thanhvien/lac-long-quan-au-co-toki-thanh-tho.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon'), a.id, 3 from public.artists a where a.slug = 'cheng' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tieng-ru-coi-nguon-cheng.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') and artist_id = (select id from public.artists where slug = 'cheng') and image = 'images/congdien/congdien4/thanhvien/lac-long-quan-au-co-cheng.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon'), a.id, 4 from public.artists a where a.slug = 'thuan-nguyen' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tieng-ru-coi-nguon-thuan-nguyen.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') and artist_id = (select id from public.artists where slug = 'thuan-nguyen') and image = 'images/congdien/congdien4/thanhvien/lac-long-quan-au-co-thuan-nguyen.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon'), a.id, 5 from public.artists a where a.slug = 'ko' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tieng-ru-coi-nguon-ko.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') and artist_id = (select id from public.artists where slug = 'ko') and image = 'images/congdien/congdien4/thanhvien/lac-long-quan-au-co-ko.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon'), a.id, 6 from public.artists a where a.slug = 'osad' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tieng-ru-coi-nguon-osad.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') and artist_id = (select id from public.artists where slug = 'osad') and image = 'images/congdien/congdien4/thanhvien/lac-long-quan-au-co-osad.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon'), a.id, 7 from public.artists a where a.slug = 'duy-khanh' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tieng-ru-coi-nguon-duy-khanh.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') and artist_id = (select id from public.artists where slug = 'duy-khanh') and image = 'images/congdien/congdien4/thanhvien/lac-long-quan-au-co-duy-khanh.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon'), a.id, 8 from public.artists a where a.slug = 'ha-an-huy' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tieng-ru-coi-nguon-ha-an-huy.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') and artist_id = (select id from public.artists where slug = 'ha-an-huy') and image = 'images/congdien/congdien4/thanhvien/lac-long-quan-au-co-ha-an-huy.webp';
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong'), a.id, false, 6 from public.artists a where a.slug = 'mew-amazing'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong'), a.id, false, 7 from public.artists a where a.slug = 'huynh-lap'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong'), a.id, false, 8 from public.artists a where a.slug = 'bb-tran'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong'), a.id, false, 9 from public.artists a where a.slug = 'jun-pham'
on conflict (house_id, artist_id) do nothing;
update public.performances set title = 'Trên Đất Mình', slug = 'tren-dat-minh',
  image = case when image = 'images/congdien/congdien4/tietmuc/thanh-giong.webp' then 'images/congdien/congdien4/tietmuc/tren-dat-minh.webp' else image end
where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'thanh-giong' and title = 'Thánh Gióng'
  and not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh');
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 4), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong'), 'Trên Đất Mình', 'tren-dat-minh', 'Vòng 2: X-Song', 'https://youtu.be/q7BzdXGUodg?si=b-lj8E832PtNE9rc', 'https://www.youtube.com/watch?v=YhWlYKuniyw&list=PLV-EtP4gjToI', 2860, 6
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh')
  and not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'thanh-giong');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh'), a.id, 1 from public.artists a where a.slug = 'mew-amazing' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-mew-amazing.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'mew-amazing') and image = 'images/congdien/congdien4/thanhvien/thanh-giong-mew-amazing.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh'), a.id, 2 from public.artists a where a.slug = 'ho-dong-quan' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-ho-dong-quan.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'ho-dong-quan') and image = 'images/congdien/congdien4/thanhvien/thanh-giong-ho-dong-quan.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh'), a.id, 3 from public.artists a where a.slug = 'huynh-lap' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-huynh-lap.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'huynh-lap') and image = 'images/congdien/congdien4/thanhvien/thanh-giong-huynh-lap.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh'), a.id, 4 from public.artists a where a.slug = 'its-charles' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-its-charles.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'its-charles') and image = 'images/congdien/congdien4/thanhvien/thanh-giong-its-charles.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh'), a.id, 5 from public.artists a where a.slug = 'bb-tran' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-bb-tran.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'bb-tran') and image = 'images/congdien/congdien4/thanhvien/thanh-giong-bb-tran.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh'), a.id, 6 from public.artists a where a.slug = 'hoang-ton' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-hoang-ton.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'hoang-ton') and image = 'images/congdien/congdien4/thanhvien/thanh-giong-hoang-ton.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh'), a.id, 7 from public.artists a where a.slug = 'jun-pham' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-jun-pham.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'jun-pham') and image = 'images/congdien/congdien4/thanhvien/thanh-giong-jun-pham.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh'), a.id, 8 from public.artists a where a.slug = 'thom-da-lab' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-thom-da-lab.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'thom-da-lab') and image = 'images/congdien/congdien4/thanhvien/thanh-giong-thom-da-lab.webp';
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh'), a.id, 9 from public.artists a where a.slug = 'thai-le-minh-hieu' and (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') is not null
on conflict (performance_id, artist_id) do nothing;
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-thai-le-minh-hieu.webp'
where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'thai-le-minh-hieu') and image = 'images/congdien/congdien4/thanhvien/thanh-giong-thai-le-minh-hieu.webp';
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 4), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man'), 'Đại Khải Hoàn', 'dai-khai-hoan', 'Vòng Dũng sĩ', 'https://youtu.be/j7_nNGy80GE?si=VtQ4i0YTLEDuU-7Y', 'https://youtu.be/4xo74193Tis?si=YIEnYJ-7KMs-6K70', 1330, 7
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'dai-khai-hoan');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'dai-khai-hoan'), a.id, 1 from public.artists a where a.slug = 'osad'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 5), 'nha-luc-lac', 'Nhà Lục Lạc', 1
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-luc-lac');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-luc-lac'), a.id, false, 1 from public.artists a where a.slug = 'will'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-luc-lac'), a.id, false, 2 from public.artists a where a.slug = 'tho-da-lab'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-luc-lac'), a.id, false, 3 from public.artists a where a.slug = 'thanh-duy'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-luc-lac'), a.id, false, 4 from public.artists a where a.slug = 'cheng'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-luc-lac'), a.id, false, 5 from public.artists a where a.slug = 'ko'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-luc-lac'), a.id, false, 6 from public.artists a where a.slug = 'duy-khanh'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 5), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-luc-lac'), 'Chuyện Chàng Cô Đơn', 'chuyen-chang-co-don', 'Vòng Khởi Lửa', 'https://youtu.be/K-I7E83nlo0?si=RoJV2QJkljiqk69z', 'https://youtu.be/yYouAssl0aw?si=-MZ1PkDTodn3yjta', 2500, 1
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'chuyen-chang-co-don');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'chuyen-chang-co-don'), a.id, 1 from public.artists a where a.slug = 'will'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'chuyen-chang-co-don'), a.id, 2 from public.artists a where a.slug = 'tho-da-lab'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'chuyen-chang-co-don'), a.id, 3 from public.artists a where a.slug = 'thanh-duy'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'chuyen-chang-co-don'), a.id, 4 from public.artists a where a.slug = 'cheng'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'chuyen-chang-co-don'), a.id, 5 from public.artists a where a.slug = 'ko'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'chuyen-chang-co-don'), a.id, 6 from public.artists a where a.slug = 'duy-khanh'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 5), 'nha-hao-mon', 'Nhà Hào Môn', 2
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-hao-mon');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-hao-mon'), a.id, false, 1 from public.artists a where a.slug = 'mew-amazing'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-hao-mon'), a.id, false, 2 from public.artists a where a.slug = 'bb-tran'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-hao-mon'), a.id, false, 3 from public.artists a where a.slug = 'thai-le-minh-hieu'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-hao-mon'), a.id, false, 4 from public.artists a where a.slug = 'hoang-ton'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-hao-mon'), a.id, false, 5 from public.artists a where a.slug = 'dinh-manh-ninh'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-hao-mon'), a.id, false, 6 from public.artists a where a.slug = 'trinh-thang-binh'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 5), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-hao-mon'), 'Lỗi Tại Mưa', 'loi-tai-mua', 'Vòng Khởi Lửa', 'https://youtu.be/Pkiwm8pmHSA?si=l_0Gqiw58vJwa1GL', 'https://youtu.be/7dXPBUhdrZo?si=kovByBeT4aYuS5jY', 2280, 2
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'loi-tai-mua');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'loi-tai-mua'), a.id, 1 from public.artists a where a.slug = 'mew-amazing'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'loi-tai-mua'), a.id, 2 from public.artists a where a.slug = 'bb-tran'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'loi-tai-mua'), a.id, 3 from public.artists a where a.slug = 'thai-le-minh-hieu'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'loi-tai-mua'), a.id, 4 from public.artists a where a.slug = 'hoang-ton'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'loi-tai-mua'), a.id, 5 from public.artists a where a.slug = 'dinh-manh-ninh'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'loi-tai-mua'), a.id, 6 from public.artists a where a.slug = 'trinh-thang-binh'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 5), 'nha-thang-hoa', 'Nhà Thăng Hoa', 3
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-thang-hoa');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-thang-hoa'), a.id, false, 1 from public.artists a where a.slug = 'osad'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-thang-hoa'), a.id, false, 2 from public.artists a where a.slug = 'ha-an-huy'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-thang-hoa'), a.id, false, 3 from public.artists a where a.slug = 'dong-hung'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-thang-hoa'), a.id, false, 4 from public.artists a where a.slug = 'thuan-nguyen'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-thang-hoa'), a.id, false, 5 from public.artists a where a.slug = 'hoang-dung'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-thang-hoa'), a.id, false, 6 from public.artists a where a.slug = 'hoang-rob'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 5), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-thang-hoa'), 'Cảm Ơn Tình Yêu Tôi', 'cam-on-tinh-yeu-toi', 'Vòng Khởi Lửa', 'https://youtu.be/7rWEqGTE4YY?si=xDT3T0xcm67h-ZzJ', 'https://youtu.be/UNmMHoyVTyM?si=X2weslMsvraQpLLR', 2040, 3
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'cam-on-tinh-yeu-toi');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'cam-on-tinh-yeu-toi'), a.id, 1 from public.artists a where a.slug = 'osad'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'cam-on-tinh-yeu-toi'), a.id, 2 from public.artists a where a.slug = 'ha-an-huy'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'cam-on-tinh-yeu-toi'), a.id, 3 from public.artists a where a.slug = 'dong-hung'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'cam-on-tinh-yeu-toi'), a.id, 4 from public.artists a where a.slug = 'thuan-nguyen'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'cam-on-tinh-yeu-toi'), a.id, 5 from public.artists a where a.slug = 'hoang-dung'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'cam-on-tinh-yeu-toi'), a.id, 6 from public.artists a where a.slug = 'hoang-rob'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 5), 'nha-lay-lung', 'Nhà Lẫy Lừng', 4
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-lay-lung');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-lay-lung'), a.id, false, 1 from public.artists a where a.slug = 'huynh-lap'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-lay-lung'), a.id, false, 2 from public.artists a where a.slug = 'thom-da-lab'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-lay-lung'), a.id, false, 3 from public.artists a where a.slug = 'its-charles'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-lay-lung'), a.id, false, 4 from public.artists a where a.slug = 'ho-dong-quan'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-lay-lung'), a.id, false, 5 from public.artists a where a.slug = 'jun-pham'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-lay-lung'), a.id, false, 6 from public.artists a where a.slug = 'thai-vg'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 5), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-lay-lung'), 'Xinh', 'xinh', 'Vòng Khởi Lửa', 'https://youtu.be/UxjinM2s7L8?si=e34xtn5tgsS4x2uw', 'https://youtu.be/qePWly5AiCk?si=qwxBPxJ6FKsN7bkU', 2720, 4
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'xinh');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'xinh'), a.id, 1 from public.artists a where a.slug = 'huynh-lap'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'xinh'), a.id, 2 from public.artists a where a.slug = 'thom-da-lab'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'xinh'), a.id, 3 from public.artists a where a.slug = 'its-charles'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'xinh'), a.id, 4 from public.artists a where a.slug = 'ho-dong-quan'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'xinh'), a.id, 5 from public.artists a where a.slug = 'jun-pham'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'xinh'), a.id, 6 from public.artists a where a.slug = 'thai-vg'
on conflict (performance_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 5), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-hao-mon'), 'Tìm Lại', 'tim-lai', 'Vòng Chốt hạ', 'https://youtu.be/ik4izz3qtGk?si=3TW_TWZVtrG8OvLt', 'https://youtu.be/Z9E1dWNsE7s?si=Ru9MZwIYb-ytWe2x', 2580, 5
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'tim-lai');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'tim-lai'), a.id, 1 from public.artists a where a.slug = 'mew-amazing'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'tim-lai'), a.id, 2 from public.artists a where a.slug = 'bb-tran'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'tim-lai'), a.id, 3 from public.artists a where a.slug = 'thai-le-minh-hieu'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'tim-lai'), a.id, 4 from public.artists a where a.slug = 'hoang-ton'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'tim-lai'), a.id, 5 from public.artists a where a.slug = 'dinh-manh-ninh'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'tim-lai'), a.id, 6 from public.artists a where a.slug = 'trinh-thang-binh'
on conflict (performance_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 5), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-luc-lac'), 'Có Khi', 'co-khi', 'Vòng Chốt hạ', 'https://youtu.be/apQbAiyXIm0?si=dt7f8XHY_M2WFEZK', 'https://youtu.be/hfz2f8HgdUc?si=AIi4xs7xnFCisZ_8', 2210, 6
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'co-khi');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'co-khi'), a.id, 1 from public.artists a where a.slug = 'will'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'co-khi'), a.id, 2 from public.artists a where a.slug = 'tho-da-lab'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'co-khi'), a.id, 3 from public.artists a where a.slug = 'thanh-duy'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'co-khi'), a.id, 4 from public.artists a where a.slug = 'cheng'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'co-khi'), a.id, 5 from public.artists a where a.slug = 'ko'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'co-khi'), a.id, 6 from public.artists a where a.slug = 'duy-khanh'
on conflict (performance_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 5), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-lay-lung'), 'Như Ngày Đầu', 'nhu-ngay-dau', 'Vòng Chốt hạ', 'https://youtu.be/h2uI50j91h8?si=ZdQN2H9HFAialyYu', 'https://youtu.be/XVzllw32v9I?si=qDLVTm96eahtflHP', 2740, 7
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nhu-ngay-dau');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nhu-ngay-dau'), a.id, 1 from public.artists a where a.slug = 'huynh-lap'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nhu-ngay-dau'), a.id, 2 from public.artists a where a.slug = 'thom-da-lab'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nhu-ngay-dau'), a.id, 3 from public.artists a where a.slug = 'its-charles'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nhu-ngay-dau'), a.id, 4 from public.artists a where a.slug = 'ho-dong-quan'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nhu-ngay-dau'), a.id, 5 from public.artists a where a.slug = 'jun-pham'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nhu-ngay-dau'), a.id, 6 from public.artists a where a.slug = 'thai-vg'
on conflict (performance_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 5), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-thang-hoa'), 'Và Tôi Cũng Yêu Em', 'va-toi-cung-yeu-em', 'Vòng Chốt hạ', 'https://youtu.be/YdCHhice7EQ?si=omRaHxFPpdBbZE8v', 'https://youtu.be/m3olBnzBMtQ?si=4UM4MkoMLVkUgLlH', 2410, 8
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'va-toi-cung-yeu-em');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'va-toi-cung-yeu-em'), a.id, 1 from public.artists a where a.slug = 'osad'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'va-toi-cung-yeu-em'), a.id, 2 from public.artists a where a.slug = 'ha-an-huy'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'va-toi-cung-yeu-em'), a.id, 3 from public.artists a where a.slug = 'dong-hung'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'va-toi-cung-yeu-em'), a.id, 4 from public.artists a where a.slug = 'thuan-nguyen'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'va-toi-cung-yeu-em'), a.id, 5 from public.artists a where a.slug = 'hoang-dung'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'va-toi-cung-yeu-em'), a.id, 6 from public.artists a where a.slug = 'hoang-rob'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 6), 'lien-minh-khai-hoan', 'Liên Minh Khải Hoàn', 1
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan'), a.id, false, 1 from public.artists a where a.slug = 'huynh-lap'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan'), a.id, false, 2 from public.artists a where a.slug = 'osad'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 6), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan'), 'Trốn Tìm', 'tron-tim', 'Vòng Tiên Phong', 'https://youtu.be/0OrTzU2jfo0?si=aTC-VheGq-N3T0fA', 'https://www.youtube.com/watch?v=Spm64LckuHs', 2260, 1
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'tron-tim');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'tron-tim'), a.id, 1 from public.artists a where a.slug = 'huynh-lap'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'tron-tim'), a.id, 2 from public.artists a where a.slug = 'osad'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 6), 'lien-minh-ky-tich', 'Liên Minh Kỳ Tích', 2
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich'), a.id, false, 1 from public.artists a where a.slug = 'thanh-duy'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich'), a.id, false, 2 from public.artists a where a.slug = 'mew-amazing'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 6), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich'), 'Bầu Trời Mới', 'bau-troi-moi', 'Vòng Tiên Phong', 'https://youtu.be/G00qL3JT874?si=1k4_N35lx7XORoRQ', 'https://www.youtube.com/watch?v=BASR4HwXZDM', 2720, 2
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'bau-troi-moi');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'bau-troi-moi'), a.id, 1 from public.artists a where a.slug = 'thanh-duy'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'bau-troi-moi'), a.id, 2 from public.artists a where a.slug = 'mew-amazing'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich'), a.id, false, 3 from public.artists a where a.slug = 'tho-da-lab'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich'), a.id, false, 4 from public.artists a where a.slug = 'hoang-ton'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich'), a.id, false, 5 from public.artists a where a.slug = 'dinh-manh-ninh'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich'), a.id, false, 6 from public.artists a where a.slug = 'cheng'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich'), a.id, false, 7 from public.artists a where a.slug = '14-casper'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 6), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich'), 'Em Tôi', 'em-toi', 'Vòng Tiến Công', 'https://youtu.be/RKd3P1R2G0Q?si=wFggZPj5rULK8R_Z', 'https://www.youtube.com/watch?v=nDN_vlDk49E', 1530, 3
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'em-toi');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'em-toi'), a.id, 1 from public.artists a where a.slug = 'thanh-duy'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'em-toi'), a.id, 2 from public.artists a where a.slug = 'tho-da-lab'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'em-toi'), a.id, 3 from public.artists a where a.slug = 'hoang-ton'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'em-toi'), a.id, 4 from public.artists a where a.slug = 'dinh-manh-ninh'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'em-toi'), a.id, 5 from public.artists a where a.slug = 'cheng'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'em-toi'), a.id, 6 from public.artists a where a.slug = '14-casper'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan'), a.id, false, 3 from public.artists a where a.slug = 'thai-vg'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan'), a.id, false, 4 from public.artists a where a.slug = 'thom-da-lab'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan'), a.id, false, 5 from public.artists a where a.slug = 'dong-hung'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan'), a.id, false, 6 from public.artists a where a.slug = 'toki-thanh-tho'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan'), a.id, false, 7 from public.artists a where a.slug = 'its-charles'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 6), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan'), 'Cơm Nhà', 'com-nha', 'Vòng Tiến Công', 'https://youtu.be/prncVbdhfI4?si=nLemPd13fS-36hhU', 'https://www.youtube.com/watch?v=je1UV1I-pWY', 1540, 4
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'com-nha');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'com-nha'), a.id, 1 from public.artists a where a.slug = 'thai-vg'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'com-nha'), a.id, 2 from public.artists a where a.slug = 'thom-da-lab'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'com-nha'), a.id, 3 from public.artists a where a.slug = 'dong-hung'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'com-nha'), a.id, 4 from public.artists a where a.slug = 'toki-thanh-tho'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'com-nha'), a.id, 5 from public.artists a where a.slug = 'its-charles'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich'), a.id, false, 8 from public.artists a where a.slug = 'trinh-thang-binh'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich'), a.id, false, 9 from public.artists a where a.slug = 'bb-tran'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich'), a.id, false, 10 from public.artists a where a.slug = 'duy-khanh'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich'), a.id, false, 11 from public.artists a where a.slug = 'ko'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich'), a.id, false, 12 from public.artists a where a.slug = 'thai-le-minh-hieu'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 6), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich'), '60 Năm Cuộc Đời', '60-nam-cuoc-doi', 'Vòng Tiến Công', 'https://youtu.be/UfcYWiBVPYg?si=_a0ZOxRMznUfLIl5', 'http://youtube.com/watch?v=m-sZU0BGh2A&feature=youtu.be', 1370, 5
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = '60-nam-cuoc-doi');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = '60-nam-cuoc-doi'), a.id, 1 from public.artists a where a.slug = 'trinh-thang-binh'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = '60-nam-cuoc-doi'), a.id, 2 from public.artists a where a.slug = 'mew-amazing'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = '60-nam-cuoc-doi'), a.id, 3 from public.artists a where a.slug = 'bb-tran'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = '60-nam-cuoc-doi'), a.id, 4 from public.artists a where a.slug = 'duy-khanh'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = '60-nam-cuoc-doi'), a.id, 5 from public.artists a where a.slug = 'ko'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = '60-nam-cuoc-doi'), a.id, 6 from public.artists a where a.slug = 'thai-le-minh-hieu'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan'), a.id, false, 8 from public.artists a where a.slug = 'jun-pham'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan'), a.id, false, 9 from public.artists a where a.slug = 'hoang-rob'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan'), a.id, false, 10 from public.artists a where a.slug = 'hoang-dung'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan'), a.id, false, 11 from public.artists a where a.slug = 'ho-dong-quan'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan'), a.id, false, 12 from public.artists a where a.slug = 'ha-an-huy'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 6), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan'), 'Tóc ngắn', 'toc-ngan', 'Vòng Tiến Công', 'https://youtu.be/YwmKQ86hHUM?si=zcHHcJbFS4y4jCLq', 'https://www.youtube.com/watch?v=3RJMEAKjnUo', 1680, 6
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'toc-ngan');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'toc-ngan'), a.id, 1 from public.artists a where a.slug = 'jun-pham'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'toc-ngan'), a.id, 2 from public.artists a where a.slug = 'hoang-rob'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'toc-ngan'), a.id, 3 from public.artists a where a.slug = 'huynh-lap'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'toc-ngan'), a.id, 4 from public.artists a where a.slug = 'hoang-dung'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'toc-ngan'), a.id, 5 from public.artists a where a.slug = 'osad'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'toc-ngan'), a.id, 6 from public.artists a where a.slug = 'ho-dong-quan'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'toc-ngan'), a.id, 7 from public.artists a where a.slug = 'ha-an-huy'
on conflict (performance_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 6), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich'), 'Ngầu đét', 'ngau-det', 'Vòng Đại Chiến', 'https://www.youtube.com/watch?v=qLo_id5UmNU', 'https://www.youtube.com/watch?v=RB_YQ3JF054', 2270, 7
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det'), a.id, 1 from public.artists a where a.slug = 'tho-da-lab'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det'), a.id, 2 from public.artists a where a.slug = 'thanh-duy'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det'), a.id, 3 from public.artists a where a.slug = 'trinh-thang-binh'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det'), a.id, 4 from public.artists a where a.slug = 'hoang-ton'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det'), a.id, 5 from public.artists a where a.slug = 'dinh-manh-ninh'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det'), a.id, 6 from public.artists a where a.slug = 'mew-amazing'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det'), a.id, 7 from public.artists a where a.slug = 'bb-tran'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det'), a.id, 8 from public.artists a where a.slug = 'cheng'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det'), a.id, 9 from public.artists a where a.slug = 'duy-khanh'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det'), a.id, 10 from public.artists a where a.slug = 'ko'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det'), a.id, 11 from public.artists a where a.slug = '14-casper'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det'), a.id, 12 from public.artists a where a.slug = 'thai-le-minh-hieu'
on conflict (performance_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 6), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan'), 'Thăng hoa', 'thang-hoa', 'Vòng Đại Chiến', 'https://www.youtube.com/watch?v=ojJCD4ECt0c', 'https://www.youtube.com/watch?v=D-LeNhK2qrs', 2070, 8
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa'), a.id, 1 from public.artists a where a.slug = 'thai-vg'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa'), a.id, 2 from public.artists a where a.slug = 'thom-da-lab'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa'), a.id, 3 from public.artists a where a.slug = 'jun-pham'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa'), a.id, 4 from public.artists a where a.slug = 'hoang-rob'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa'), a.id, 5 from public.artists a where a.slug = 'huynh-lap'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa'), a.id, 6 from public.artists a where a.slug = 'dong-hung'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa'), a.id, 7 from public.artists a where a.slug = 'toki-thanh-tho'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa'), a.id, 8 from public.artists a where a.slug = 'its-charles'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa'), a.id, 9 from public.artists a where a.slug = 'hoang-dung'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa'), a.id, 10 from public.artists a where a.slug = 'osad'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa'), a.id, 11 from public.artists a where a.slug = 'ho-dong-quan'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa'), a.id, 12 from public.artists a where a.slug = 'ha-an-huy'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 6), 'lien-minh-tro-lai', 'Liên Minh Trở Lại', 3
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai'), a.id, false, 1 from public.artists a where a.slug = 'nguyen-van-chung'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai'), a.id, false, 2 from public.artists a where a.slug = 'dai-nghia'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai'), a.id, false, 3 from public.artists a where a.slug = 'phung-minh-cuong'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai'), a.id, false, 4 from public.artists a where a.slug = 'neko-le'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai'), a.id, false, 5 from public.artists a where a.slug = 'le-xuan-tien'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai'), a.id, false, 6 from public.artists a where a.slug = 'thuan-nguyen'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai'), a.id, false, 7 from public.artists a where a.slug = 'tung-mint'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai'), a.id, false, 8 from public.artists a where a.slug = 'will'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai'), a.id, false, 9 from public.artists a where a.slug = 'vuong-anh-tu'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 6), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai'), 'Mùa hè rực rỡ năm ấy', 'mua-he-ruc-ro-nam-ay', 'Outro', 'https://www.youtube.com/watch?v=BcbqerO4AUk', 'https://www.youtube.com/watch?v=1DNYJspAB-Y', null, 9
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay'), a.id, 1 from public.artists a where a.slug = 'nguyen-van-chung'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay'), a.id, 2 from public.artists a where a.slug = 'dai-nghia'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay'), a.id, 3 from public.artists a where a.slug = 'phung-minh-cuong'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay'), a.id, 4 from public.artists a where a.slug = 'neko-le'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay'), a.id, 5 from public.artists a where a.slug = 'le-xuan-tien'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay'), a.id, 6 from public.artists a where a.slug = 'thuan-nguyen'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay'), a.id, 7 from public.artists a where a.slug = 'tung-mint'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay'), a.id, 8 from public.artists a where a.slug = 'will'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay'), a.id, 9 from public.artists a where a.slug = 'vuong-anh-tu'
on conflict (performance_id, artist_id) do nothing;
insert into public.houses (performance_round_id, slug, name, sort_order)
select (select id from public.performance_rounds where number = 6), 'gia-toc-anh-tai', 'Gia tộc anh tài', 4
where not exists (select 1 from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai');
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 1 from public.artists a where a.slug = 'dai-nghia'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 2 from public.artists a where a.slug = 'dung-dt'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 3 from public.artists a where a.slug = 'nguyen-van-chung'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 4 from public.artists a where a.slug = 'thai-vg'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 5 from public.artists a where a.slug = 'tung-mint'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 6 from public.artists a where a.slug = 'thanh-duy'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 7 from public.artists a where a.slug = 'tho-da-lab'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 8 from public.artists a where a.slug = 'trinh-thang-binh'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 9 from public.artists a where a.slug = 'hoang-ton'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 10 from public.artists a where a.slug = 'thom-da-lab'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 11 from public.artists a where a.slug = 'jun-pham'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 12 from public.artists a where a.slug = 'dinh-manh-ninh'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 13 from public.artists a where a.slug = 'vuong-anh-tu'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 14 from public.artists a where a.slug = 'will'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 15 from public.artists a where a.slug = 'mew-amazing'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 16 from public.artists a where a.slug = 'neko-le'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 17 from public.artists a where a.slug = 'bb-tran'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 18 from public.artists a where a.slug = 'hoang-rob'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 19 from public.artists a where a.slug = 'thuan-nguyen'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 20 from public.artists a where a.slug = 'huynh-lap'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 21 from public.artists a where a.slug = 'dong-hung'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 22 from public.artists a where a.slug = 'toki-thanh-tho'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 23 from public.artists a where a.slug = 'its-charles'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 24 from public.artists a where a.slug = 'duy-khanh'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 25 from public.artists a where a.slug = 'cheng'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 26 from public.artists a where a.slug = 'ko'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 27 from public.artists a where a.slug = 'le-xuan-tien'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 28 from public.artists a where a.slug = 'osad'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 29 from public.artists a where a.slug = '14-casper'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 30 from public.artists a where a.slug = 'ho-dong-quan'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 31 from public.artists a where a.slug = 'phung-minh-cuong'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 32 from public.artists a where a.slug = 'thai-le-minh-hieu'
on conflict (house_id, artist_id) do nothing;
insert into public.artist_house (house_id, artist_id, is_leader, sort_order)
select (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), a.id, false, 33 from public.artists a where a.slug = 'ha-an-huy'
on conflict (house_id, artist_id) do nothing;
insert into public.performances (performance_round_id, house_id, title, slug, type, youtube_url, karaoke_url, group_score, sort_order)
select (select id from public.performance_rounds where number = 6), (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai'), 'Hỏa tâm', 'hoa-tam', 'Outro', 'https://www.youtube.com/watch?v=xYZ8Dbusew8', 'https://www.youtube.com/watch?v=BTHOixfi0FE', null, 10
where not exists (select 1 from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam');
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 1 from public.artists a where a.slug = 'dai-nghia'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 2 from public.artists a where a.slug = 'dung-dt'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 3 from public.artists a where a.slug = 'nguyen-van-chung'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 4 from public.artists a where a.slug = 'thai-vg'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 5 from public.artists a where a.slug = 'tung-mint'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 6 from public.artists a where a.slug = 'thanh-duy'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 7 from public.artists a where a.slug = 'tho-da-lab'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 8 from public.artists a where a.slug = 'trinh-thang-binh'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 9 from public.artists a where a.slug = 'hoang-ton'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 10 from public.artists a where a.slug = 'thom-da-lab'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 11 from public.artists a where a.slug = 'jun-pham'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 12 from public.artists a where a.slug = 'dinh-manh-ninh'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 13 from public.artists a where a.slug = 'vuong-anh-tu'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 14 from public.artists a where a.slug = 'will'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 15 from public.artists a where a.slug = 'mew-amazing'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 16 from public.artists a where a.slug = 'neko-le'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 17 from public.artists a where a.slug = 'bb-tran'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 18 from public.artists a where a.slug = 'hoang-rob'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 19 from public.artists a where a.slug = 'thuan-nguyen'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 20 from public.artists a where a.slug = 'huynh-lap'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 21 from public.artists a where a.slug = 'dong-hung'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 22 from public.artists a where a.slug = 'toki-thanh-tho'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 23 from public.artists a where a.slug = 'its-charles'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 24 from public.artists a where a.slug = 'duy-khanh'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 25 from public.artists a where a.slug = 'cheng'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 26 from public.artists a where a.slug = 'ko'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 27 from public.artists a where a.slug = 'le-xuan-tien'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 28 from public.artists a where a.slug = 'osad'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 29 from public.artists a where a.slug = '14-casper'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 30 from public.artists a where a.slug = 'ho-dong-quan'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 31 from public.artists a where a.slug = 'phung-minh-cuong'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 32 from public.artists a where a.slug = 'thai-le-minh-hieu'
on conflict (performance_id, artist_id) do nothing;
insert into public.artist_performance (performance_id, artist_id, sort_order)
select (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam'), a.id, 33 from public.artists a where a.slug = 'ha-an-huy'
on conflict (performance_id, artist_id) do nothing;

-- 7. Điểm Hỏa Lực cá nhân các công diễn chưa có điểm
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 200, 19 from public.artists a where a.slug = 'thai-vg'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 260, 23 from public.artists a where a.slug = 'thai-vg'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 170, 24 from public.artists a where a.slug = 'thai-vg'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 250, 19 from public.artists a where a.slug = 'thai-vg'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 600, 6 from public.artists a where a.slug = 'thanh-duy'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 450, 3 from public.artists a where a.slug = 'thanh-duy'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 320, 16 from public.artists a where a.slug = 'thanh-duy'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 300, 14 from public.artists a where a.slug = 'thanh-duy'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 100, 28 from public.artists a where a.slug = 'tho-da-lab'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 290, 17 from public.artists a where a.slug = 'tho-da-lab'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 490, 7 from public.artists a where a.slug = 'tho-da-lab'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 800, 1 from public.artists a where a.slug = 'tho-da-lab'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 330, 12 from public.artists a where a.slug = 'trinh-thang-binh'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 320, 13 from public.artists a where a.slug = 'trinh-thang-binh'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 510, 6 from public.artists a where a.slug = 'trinh-thang-binh'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 490, 6 from public.artists a where a.slug = 'trinh-thang-binh'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 150, 25 from public.artists a where a.slug = 'hoang-ton'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 390, 9 from public.artists a where a.slug = 'hoang-ton'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 250, 20 from public.artists a where a.slug = 'hoang-ton'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 620, 3 from public.artists a where a.slug = 'hoang-ton'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 320, 13 from public.artists a where a.slug = 'thom-da-lab'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 410, 4 from public.artists a where a.slug = 'thom-da-lab'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 390, 12 from public.artists a where a.slug = 'thom-da-lab'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 450, 7 from public.artists a where a.slug = 'thom-da-lab'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 840, 1 from public.artists a where a.slug = 'jun-pham'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 680, 1 from public.artists a where a.slug = 'jun-pham'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 800, 1 from public.artists a where a.slug = 'jun-pham'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 630, 2 from public.artists a where a.slug = 'jun-pham'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 460, 8 from public.artists a where a.slug = 'dinh-manh-ninh'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 320, 13 from public.artists a where a.slug = 'dinh-manh-ninh'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 550, 5 from public.artists a where a.slug = 'dinh-manh-ninh'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 520, 5 from public.artists a where a.slug = 'dinh-manh-ninh'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 290, 16 from public.artists a where a.slug = 'mew-amazing'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 330, 12 from public.artists a where a.slug = 'mew-amazing'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 560, 3 from public.artists a where a.slug = 'mew-amazing'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 250, 19 from public.artists a where a.slug = 'mew-amazing'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 590, 7 from public.artists a where a.slug = 'bb-tran'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 400, 6 from public.artists a where a.slug = 'bb-tran'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 460, 8 from public.artists a where a.slug = 'bb-tran'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 320, 12 from public.artists a where a.slug = 'bb-tran'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 270, 18 from public.artists a where a.slug = 'hoang-rob'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 200, 25 from public.artists a where a.slug = 'hoang-rob'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 300, 17 from public.artists a where a.slug = 'hoang-rob'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 280, 16 from public.artists a where a.slug = 'hoang-rob'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 150, 25 from public.artists a where a.slug = 'huynh-lap'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 180, 27 from public.artists a where a.slug = 'huynh-lap'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 170, 24 from public.artists a where a.slug = 'huynh-lap'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 250, 19 from public.artists a where a.slug = 'huynh-lap'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 200, 19 from public.artists a where a.slug = 'dong-hung'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 280, 18 from public.artists a where a.slug = 'dong-hung'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 270, 18 from public.artists a where a.slug = 'dong-hung'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 290, 15 from public.artists a where a.slug = 'dong-hung'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 160, 24 from public.artists a where a.slug = 'toki-thanh-tho'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 280, 18 from public.artists a where a.slug = 'toki-thanh-tho'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 200, 23 from public.artists a where a.slug = 'toki-thanh-tho'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 170, 22 from public.artists a where a.slug = 'its-charles'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 280, 18 from public.artists a where a.slug = 'its-charles'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 270, 18 from public.artists a where a.slug = 'its-charles'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 250, 19 from public.artists a where a.slug = 'its-charles'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 640, 3 from public.artists a where a.slug = 'duy-khanh'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 510, 2 from public.artists a where a.slug = 'duy-khanh'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 560, 3 from public.artists a where a.slug = 'duy-khanh'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 400, 8 from public.artists a where a.slug = 'duy-khanh'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 300, 15 from public.artists a where a.slug = 'cheng'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 300, 16 from public.artists a where a.slug = 'cheng'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 380, 13 from public.artists a where a.slug = 'cheng'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 300, 13 from public.artists a where a.slug = 'cheng'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 360, 11 from public.artists a where a.slug = 'ko'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 410, 4 from public.artists a where a.slug = 'ko'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 430, 9 from public.artists a where a.slug = 'ko'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 360, 10 from public.artists a where a.slug = 'ko'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 370, 10 from public.artists a where a.slug = 'hoang-dung'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 270, 21 from public.artists a where a.slug = 'hoang-dung'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 230, 22 from public.artists a where a.slug = 'hoang-dung'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 280, 16 from public.artists a where a.slug = 'hoang-dung'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 290, 16 from public.artists a where a.slug = 'osad'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 320, 13 from public.artists a where a.slug = 'osad'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 770, 2 from public.artists a where a.slug = 'osad'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 380, 9 from public.artists a where a.slug = 'osad'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 310, 14 from public.artists a where a.slug = 'ho-dong-quan'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 230, 24 from public.artists a where a.slug = 'ho-dong-quan'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 410, 11 from public.artists a where a.slug = 'ho-dong-quan'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 540, 4 from public.artists a where a.slug = 'ho-dong-quan'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 390, 9 from public.artists a where a.slug = 'thai-le-minh-hieu'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 400, 6 from public.artists a where a.slug = 'thai-le-minh-hieu'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 340, 15 from public.artists a where a.slug = 'thai-le-minh-hieu'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 320, 12 from public.artists a where a.slug = 'thai-le-minh-hieu'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 650, 2 from public.artists a where a.slug = 'ha-an-huy'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 360, 11 from public.artists a where a.slug = 'ha-an-huy'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 240, 21 from public.artists a where a.slug = 'ha-an-huy'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 340, 11 from public.artists a where a.slug = 'ha-an-huy'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 610, 5 from public.artists a where a.slug = 'will'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 400, 6 from public.artists a where a.slug = 'will'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 370, 14 from public.artists a where a.slug = 'will'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 230, 24 from public.artists a where a.slug = 'will'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 200, 19 from public.artists a where a.slug = 'thuan-nguyen'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 270, 21 from public.artists a where a.slug = 'thuan-nguyen'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 430, 9 from public.artists a where a.slug = 'thuan-nguyen'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 5), 270, 18 from public.artists a where a.slug = 'thuan-nguyen'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 40, 31 from public.artists a where a.slug = 'tung-mint'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 200, 25 from public.artists a where a.slug = 'tung-mint'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 4), 130, 27 from public.artists a where a.slug = 'tung-mint'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 120, 27 from public.artists a where a.slug = 'dai-nghia'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 150, 30 from public.artists a where a.slug = 'dai-nghia'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 170, 22 from public.artists a where a.slug = 'nguyen-van-chung'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 170, 28 from public.artists a where a.slug = 'nguyen-van-chung'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 620, 4 from public.artists a where a.slug = 'neko-le'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 380, 10 from public.artists a where a.slug = 'neko-le'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 90, 29 from public.artists a where a.slug = 'phung-minh-cuong'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 3), 160, 29 from public.artists a where a.slug = 'phung-minh-cuong'
on conflict (artist_id, performance_round_id) do nothing;
insert into public.artist_round_scores (artist_id, performance_round_id, fire_score, rank)
select a.id, (select id from public.performance_rounds where number = 2), 90, 29 from public.artists a where a.slug = 'le-xuan-tien'
on conflict (artist_id, performance_round_id) do nothing;

-- 8. Danh hiệu và giải thưởng ATVNCG 2026
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Chiến tướng công 1', 'Danh hiệu trong chương trình · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-vg'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Chiến tướng công 1'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Gia tộc anh tài toàn năng', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-vg'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Gia tộc anh tài toàn năng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'X-DEVOTATION', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thanh-duy'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('X-DEVOTATION'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Gia tộc anh tài toàn năng', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'tho-da-lab'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Gia tộc anh tài toàn năng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Gia tộc anh tài toàn năng', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'trinh-thang-binh'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Gia tộc anh tài toàn năng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Chiến tướng công 0', 'Danh hiệu trong chương trình · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-ton'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Chiến tướng công 0'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Gia tộc anh tài toàn năng', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-ton'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Gia tộc anh tài toàn năng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Gia tộc anh tài toàn năng', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thom-da-lab'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Gia tộc anh tài toàn năng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Khiên bạc', 'Tiếp sức Anh Tài · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thom-da-lab'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Khiên bạc'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Chiến tướng công 2, 4', 'Danh hiệu trong chương trình · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Chiến tướng công 2, 4'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'X-DEVOTATION', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('X-DEVOTATION'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Anh Tài Ấm Áp', 'Giải thưởng do khán giả bình chọn · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Anh Tài Ấm Áp'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Anh Tài Truyền Cảm Hứng', 'Giải thưởng do khán giả bình chọn · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Anh Tài Truyền Cảm Hứng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Khiên đồng', 'Tiếp sức Anh Tài · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'jun-pham'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Khiên đồng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Chiến tướng công 0', 'Danh hiệu trong chương trình · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dinh-manh-ninh'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Chiến tướng công 0'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'X-FIRE', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dinh-manh-ninh'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('X-FIRE'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Gia tộc anh tài toàn năng', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dinh-manh-ninh'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Gia tộc anh tài toàn năng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Gia tộc anh tài toàn năng', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'mew-amazing'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Gia tộc anh tài toàn năng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Chiến tướng công 0', 'Danh hiệu trong chương trình · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'bb-tran'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Chiến tướng công 0'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'X-DEVOTATION', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'bb-tran'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('X-DEVOTATION'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Gia tộc anh tài toàn năng', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-rob'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Gia tộc anh tài toàn năng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Chiến tướng công 0', 'Danh hiệu trong chương trình · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'huynh-lap'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Chiến tướng công 0'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'X-LEADER', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'huynh-lap'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('X-LEADER'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Chiến tướng công 0', 'Danh hiệu trong chương trình · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dong-hung'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Chiến tướng công 0'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Gia tộc anh tài toàn năng', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dong-hung'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Gia tộc anh tài toàn năng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Anh Tài Bản Lĩnh', 'Giải thưởng do NSX trao tặng · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'toki-thanh-tho'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Anh Tài Bản Lĩnh'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Hồi Sinh', 'Giải thưởng do khán giả bình chọn · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'toki-thanh-tho'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Hồi Sinh'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Chiến tướng công 3, 5', 'Danh hiệu trong chương trình · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'its-charles'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Chiến tướng công 3, 5'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Gia tộc anh tài toàn năng', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'its-charles'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Gia tộc anh tài toàn năng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Anh Tài Kiến Tạo Giai Điệu', 'Giải thưởng do NSX trao tặng · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'its-charles'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Anh Tài Kiến Tạo Giai Điệu'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'X-DEVOTATION', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'duy-khanh'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('X-DEVOTATION'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Gia tộc anh tài toàn năng', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'cheng'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Gia tộc anh tài toàn năng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Gia tộc anh tài toàn năng', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ko'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Gia tộc anh tài toàn năng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Gia tộc anh tài toàn năng', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'hoang-dung'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Gia tộc anh tài toàn năng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Dũng sĩ', 'Danh hiệu trong chương trình · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'osad'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Dũng sĩ'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Gia tộc anh tài toàn năng', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'osad'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Gia tộc anh tài toàn năng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Anh Tài Đột Phá', 'Giải thưởng do NSX trao tặng · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = '14-casper'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Anh Tài Đột Phá'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Hồi Sinh', 'Giải thưởng do khán giả bình chọn · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = '14-casper'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Hồi Sinh'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Gia tộc anh tài toàn năng', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ho-dong-quan'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Gia tộc anh tài toàn năng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Gia tộc anh tài toàn năng', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-le-minh-hieu'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Gia tộc anh tài toàn năng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Anh Tài Làm Mạnh', 'Giải thưởng do khán giả bình chọn · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-le-minh-hieu'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Anh Tài Làm Mạnh'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Anh Tài Được Yêu Thích Nhất', 'Giải thưởng do khán giả bình chọn · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thai-le-minh-hieu'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Anh Tài Được Yêu Thích Nhất'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Chiến tướng công 1, 2', 'Danh hiệu trong chương trình · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ha-an-huy'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Chiến tướng công 1, 2'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'X-FIRE', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ha-an-huy'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('X-FIRE'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Gia tộc anh tài toàn năng', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ha-an-huy'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Gia tộc anh tài toàn năng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Khiên vàng', 'Tiếp sức Anh Tài · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'ha-an-huy'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Khiên vàng'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Anh Tài Kiên Cường', 'Giải thưởng do NSX trao tặng · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'will'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Anh Tài Kiên Cường'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Anh Tài Bứt Phá Giới Hạn', 'Giải thưởng do NSX trao tặng · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'thuan-nguyen'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Anh Tài Bứt Phá Giới Hạn'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Anh Tài Dũng Cảm', 'Giải thưởng do NSX trao tặng · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'tung-mint'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Anh Tài Dũng Cảm'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Anh Tài Truyền Lửa', 'Giải thưởng do NSX trao tặng · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'dai-nghia'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Anh Tài Truyền Lửa'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Anh Tài Biến Hóa', 'Giải thưởng do NSX trao tặng · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'nguyen-van-chung'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Anh Tài Biến Hóa'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'X-DEVOTATION', 'Giải thưởng chính · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'neko-le'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('X-DEVOTATION'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Anh Tài Giải Trí', 'Giải thưởng do khán giả bình chọn · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'neko-le'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Anh Tài Giải Trí'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Anh Tài Thắp Lửa', 'Giải thưởng do NSX trao tặng · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'phung-minh-cuong'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Anh Tài Thắp Lửa'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Anh Tài Nhiệt Huyết', 'Giải thưởng do NSX trao tặng · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'le-xuan-tien'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Anh Tài Nhiệt Huyết'));
insert into public.artist_achievements (artist_id, title, description, year, sort_order)
select a.id, 'Anh Tài Ấn Tượng', 'Giải thưởng do NSX trao tặng · Anh Trai Vượt Ngàn Chông Gai 2026', '2026', coalesce((select max(sort_order) from public.artist_achievements where artist_id = a.id), 0) + 1
from public.artists a where a.slug = 'vuong-anh-tu'
and not exists (select 1 from public.artist_achievements x where x.artist_id = a.id and lower(x.title) = lower('Anh Tài Ấn Tượng'));

-- 9. Ảnh nhà / tiết mục / thành viên các công mới (đường dẫn chuẩn, kể cả ảnh tạm): chỉ khi ô ảnh đang trống
update public.houses set image = 'images/congdien/congdien3/nha/nha-nguyen-to.webp' where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-nguyen-to' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-nguyen-to.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-nguyen-to') and artist_id = (select id from public.artists where slug = 'cheng') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-nguyen-to.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-nguyen-to') and artist_id = (select id from public.artists where slug = 'ko') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-nguyen-to.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-nguyen-to') and artist_id = (select id from public.artists where slug = 'toki-thanh-tho') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-nguyen-to.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-nguyen-to') and artist_id = (select id from public.artists where slug = 'duy-khanh') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-nguyen-to.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-nguyen-to') and artist_id = (select id from public.artists where slug = 'phung-minh-cuong') and (image is null or image = '');
update public.houses set image = 'images/congdien/congdien3/nha/nha-quy-tu.webp' where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-quy-tu' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-quy-tu.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-quy-tu') and artist_id = (select id from public.artists where slug = 'mew-amazing') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-quy-tu.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-quy-tu') and artist_id = (select id from public.artists where slug = 'hoang-ton') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-quy-tu.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-quy-tu') and artist_id = (select id from public.artists where slug = 'bb-tran') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-quy-tu.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-quy-tu') and artist_id = (select id from public.artists where slug = 'thai-le-minh-hieu') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-quy-tu.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-quy-tu') and artist_id = (select id from public.artists where slug = 'neko-le') and (image is null or image = '');
update public.houses set image = 'images/congdien/congdien3/nha/nha-benh-bong.webp' where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-benh-bong' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-benh-bong.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-benh-bong') and artist_id = (select id from public.artists where slug = 'huynh-lap') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-benh-bong.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-benh-bong') and artist_id = (select id from public.artists where slug = 'its-charles') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-benh-bong.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-benh-bong') and artist_id = (select id from public.artists where slug = 'jun-pham') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-benh-bong.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-benh-bong') and artist_id = (select id from public.artists where slug = 'ho-dong-quan') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-benh-bong.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-benh-bong') and artist_id = (select id from public.artists where slug = 'thom-da-lab') and (image is null or image = '');
update public.houses set image = 'images/congdien/congdien3/nha/nha-hop-luc.webp' where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-hop-luc' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-hop-luc.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-hop-luc') and artist_id = (select id from public.artists where slug = 'thai-vg') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-hop-luc.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-hop-luc') and artist_id = (select id from public.artists where slug = 'dinh-manh-ninh') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-hop-luc.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-hop-luc') and artist_id = (select id from public.artists where slug = 'trinh-thang-binh') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-hop-luc.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-hop-luc') and artist_id = (select id from public.artists where slug = 'nguyen-van-chung') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-hop-luc.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-hop-luc') and artist_id = (select id from public.artists where slug = 'tung-mint') and (image is null or image = '');
update public.houses set image = 'images/congdien/congdien3/nha/nha-ruc-ro.webp' where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-ruc-ro' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-ruc-ro.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-ruc-ro') and artist_id = (select id from public.artists where slug = 'hoang-dung') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-ruc-ro.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-ruc-ro') and artist_id = (select id from public.artists where slug = 'hoang-rob') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-ruc-ro.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-ruc-ro') and artist_id = (select id from public.artists where slug = 'thanh-duy') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-ruc-ro.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-ruc-ro') and artist_id = (select id from public.artists where slug = 'will') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-ruc-ro.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-ruc-ro') and artist_id = (select id from public.artists where slug = 'tho-da-lab') and (image is null or image = '');
update public.houses set image = 'images/congdien/congdien3/nha/nha-my-man.webp' where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-my-man' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-my-man.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-my-man') and artist_id = (select id from public.artists where slug = 'ha-an-huy') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-my-man.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-my-man') and artist_id = (select id from public.artists where slug = 'osad') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-my-man.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-my-man') and artist_id = (select id from public.artists where slug = 'thuan-nguyen') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-my-man.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-my-man') and artist_id = (select id from public.artists where slug = 'dai-nghia') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/nha-my-man.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nha-my-man') and artist_id = (select id from public.artists where slug = 'dong-hung') and (image is null or image = '');
update public.houses set image = 'images/congdien/congdien3/nha/lien-minh-1-nha-nguyen-to-nha-benh-bong-nha-ruc-ro.webp' where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-1-nha-nguyen-to-nha-benh-bong-nha-ruc-ro' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/lien-minh-1-nha-nguyen-to-nha-benh-bong-nha-ruc-ro.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-1-nha-nguyen-to-nha-benh-bong-nha-ruc-ro') and artist_id = (select id from public.artists where slug = 'its-charles') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/lien-minh-1-nha-nguyen-to-nha-benh-bong-nha-ruc-ro.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-1-nha-nguyen-to-nha-benh-bong-nha-ruc-ro') and artist_id = (select id from public.artists where slug = 'will') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/lien-minh-1-nha-nguyen-to-nha-benh-bong-nha-ruc-ro.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-1-nha-nguyen-to-nha-benh-bong-nha-ruc-ro') and artist_id = (select id from public.artists where slug = 'ko') and (image is null or image = '');
update public.houses set image = 'images/congdien/congdien3/nha/lien-minh-2-nha-quy-tu-nha-my-man-nha-hop-luc.webp' where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-2-nha-quy-tu-nha-my-man-nha-hop-luc' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/lien-minh-2-nha-quy-tu-nha-my-man-nha-hop-luc.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-2-nha-quy-tu-nha-my-man-nha-hop-luc') and artist_id = (select id from public.artists where slug = 'dong-hung') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/lien-minh-2-nha-quy-tu-nha-my-man-nha-hop-luc.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-2-nha-quy-tu-nha-my-man-nha-hop-luc') and artist_id = (select id from public.artists where slug = 'hoang-ton') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien3/nha/lien-minh-2-nha-quy-tu-nha-my-man-nha-hop-luc.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'lien-minh-2-nha-quy-tu-nha-my-man-nha-hop-luc') and artist_id = (select id from public.artists where slug = 'tung-mint') and (image is null or image = '');
update public.houses set image = 'images/congdien/congdien4/nha/lien-minh-hop-luc-ruc-ro.webp' where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-hop-luc-ruc-ro.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro') and artist_id = (select id from public.artists where slug = 'hoang-rob') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-hop-luc-ruc-ro.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro') and artist_id = (select id from public.artists where slug = 'thanh-duy') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-hop-luc-ruc-ro.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro') and artist_id = (select id from public.artists where slug = 'thai-vg') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-hop-luc-ruc-ro.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro') and artist_id = (select id from public.artists where slug = 'dinh-manh-ninh') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-hop-luc-ruc-ro.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro') and artist_id = (select id from public.artists where slug = 'trinh-thang-binh') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-hop-luc-ruc-ro.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro') and artist_id = (select id from public.artists where slug = 'tho-da-lab') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-hop-luc-ruc-ro.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro') and artist_id = (select id from public.artists where slug = 'tung-mint') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-hop-luc-ruc-ro.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro') and artist_id = (select id from public.artists where slug = 'will') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-hop-luc-ruc-ro.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-hop-luc-ruc-ro') and artist_id = (select id from public.artists where slug = 'hoang-dung') and (image is null or image = '');
update public.houses set image = 'images/congdien/congdien4/nha/lien-minh-quy-tu-benh-bong.webp' where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-quy-tu-benh-bong.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong') and artist_id = (select id from public.artists where slug = 'thai-le-minh-hieu') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-quy-tu-benh-bong.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong') and artist_id = (select id from public.artists where slug = 'its-charles') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-quy-tu-benh-bong.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong') and artist_id = (select id from public.artists where slug = 'ho-dong-quan') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-quy-tu-benh-bong.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong') and artist_id = (select id from public.artists where slug = 'thom-da-lab') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-quy-tu-benh-bong.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong') and artist_id = (select id from public.artists where slug = 'hoang-ton') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-quy-tu-benh-bong.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong') and artist_id = (select id from public.artists where slug = 'mew-amazing') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-quy-tu-benh-bong.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong') and artist_id = (select id from public.artists where slug = 'huynh-lap') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-quy-tu-benh-bong.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong') and artist_id = (select id from public.artists where slug = 'bb-tran') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-quy-tu-benh-bong.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-quy-tu-benh-bong') and artist_id = (select id from public.artists where slug = 'jun-pham') and (image is null or image = '');
update public.houses set image = 'images/congdien/congdien4/nha/lien-minh-nguyen-to-my-man.webp' where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-nguyen-to-my-man.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man') and artist_id = (select id from public.artists where slug = 'dong-hung') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-nguyen-to-my-man.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man') and artist_id = (select id from public.artists where slug = 'toki-thanh-tho') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-nguyen-to-my-man.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man') and artist_id = (select id from public.artists where slug = 'cheng') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-nguyen-to-my-man.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man') and artist_id = (select id from public.artists where slug = 'ha-an-huy') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-nguyen-to-my-man.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man') and artist_id = (select id from public.artists where slug = 'thuan-nguyen') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-nguyen-to-my-man.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man') and artist_id = (select id from public.artists where slug = 'ko') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-nguyen-to-my-man.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man') and artist_id = (select id from public.artists where slug = 'osad') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien4/nha/lien-minh-nguyen-to-my-man.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man') and artist_id = (select id from public.artists where slug = 'duy-khanh') and (image is null or image = '');
update public.houses set image = 'images/congdien/congdien5/nha/nha-luc-lac.webp' where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-luc-lac' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-luc-lac.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-luc-lac') and artist_id = (select id from public.artists where slug = 'will') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-luc-lac.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-luc-lac') and artist_id = (select id from public.artists where slug = 'tho-da-lab') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-luc-lac.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-luc-lac') and artist_id = (select id from public.artists where slug = 'thanh-duy') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-luc-lac.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-luc-lac') and artist_id = (select id from public.artists where slug = 'cheng') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-luc-lac.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-luc-lac') and artist_id = (select id from public.artists where slug = 'ko') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-luc-lac.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-luc-lac') and artist_id = (select id from public.artists where slug = 'duy-khanh') and (image is null or image = '');
update public.houses set image = 'images/congdien/congdien5/nha/nha-hao-mon.webp' where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-hao-mon' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-hao-mon.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-hao-mon') and artist_id = (select id from public.artists where slug = 'mew-amazing') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-hao-mon.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-hao-mon') and artist_id = (select id from public.artists where slug = 'bb-tran') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-hao-mon.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-hao-mon') and artist_id = (select id from public.artists where slug = 'thai-le-minh-hieu') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-hao-mon.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-hao-mon') and artist_id = (select id from public.artists where slug = 'hoang-ton') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-hao-mon.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-hao-mon') and artist_id = (select id from public.artists where slug = 'dinh-manh-ninh') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-hao-mon.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-hao-mon') and artist_id = (select id from public.artists where slug = 'trinh-thang-binh') and (image is null or image = '');
update public.houses set image = 'images/congdien/congdien5/nha/nha-thang-hoa.webp' where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-thang-hoa' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-thang-hoa.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-thang-hoa') and artist_id = (select id from public.artists where slug = 'osad') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-thang-hoa.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-thang-hoa') and artist_id = (select id from public.artists where slug = 'ha-an-huy') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-thang-hoa.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-thang-hoa') and artist_id = (select id from public.artists where slug = 'dong-hung') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-thang-hoa.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-thang-hoa') and artist_id = (select id from public.artists where slug = 'thuan-nguyen') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-thang-hoa.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-thang-hoa') and artist_id = (select id from public.artists where slug = 'hoang-dung') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-thang-hoa.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-thang-hoa') and artist_id = (select id from public.artists where slug = 'hoang-rob') and (image is null or image = '');
update public.houses set image = 'images/congdien/congdien5/nha/nha-lay-lung.webp' where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-lay-lung' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-lay-lung.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-lay-lung') and artist_id = (select id from public.artists where slug = 'huynh-lap') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-lay-lung.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-lay-lung') and artist_id = (select id from public.artists where slug = 'thom-da-lab') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-lay-lung.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-lay-lung') and artist_id = (select id from public.artists where slug = 'its-charles') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-lay-lung.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-lay-lung') and artist_id = (select id from public.artists where slug = 'ho-dong-quan') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-lay-lung.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-lay-lung') and artist_id = (select id from public.artists where slug = 'jun-pham') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/congdien5/nha/nha-lay-lung.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nha-lay-lung') and artist_id = (select id from public.artists where slug = 'thai-vg') and (image is null or image = '');
update public.houses set image = 'images/congdien/chungket/nha/lien-minh-khai-hoan.webp' where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-khai-hoan.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan') and artist_id = (select id from public.artists where slug = 'huynh-lap') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-khai-hoan.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan') and artist_id = (select id from public.artists where slug = 'osad') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-khai-hoan.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan') and artist_id = (select id from public.artists where slug = 'thai-vg') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-khai-hoan.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan') and artist_id = (select id from public.artists where slug = 'thom-da-lab') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-khai-hoan.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan') and artist_id = (select id from public.artists where slug = 'dong-hung') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-khai-hoan.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan') and artist_id = (select id from public.artists where slug = 'toki-thanh-tho') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-khai-hoan.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan') and artist_id = (select id from public.artists where slug = 'its-charles') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-khai-hoan.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan') and artist_id = (select id from public.artists where slug = 'jun-pham') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-khai-hoan.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan') and artist_id = (select id from public.artists where slug = 'hoang-rob') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-khai-hoan.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan') and artist_id = (select id from public.artists where slug = 'hoang-dung') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-khai-hoan.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan') and artist_id = (select id from public.artists where slug = 'ho-dong-quan') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-khai-hoan.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-khai-hoan') and artist_id = (select id from public.artists where slug = 'ha-an-huy') and (image is null or image = '');
update public.houses set image = 'images/congdien/chungket/nha/lien-minh-ky-tich.webp' where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-ky-tich.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich') and artist_id = (select id from public.artists where slug = 'thanh-duy') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-ky-tich.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich') and artist_id = (select id from public.artists where slug = 'mew-amazing') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-ky-tich.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich') and artist_id = (select id from public.artists where slug = 'tho-da-lab') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-ky-tich.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich') and artist_id = (select id from public.artists where slug = 'hoang-ton') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-ky-tich.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich') and artist_id = (select id from public.artists where slug = 'dinh-manh-ninh') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-ky-tich.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich') and artist_id = (select id from public.artists where slug = 'cheng') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-ky-tich.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich') and artist_id = (select id from public.artists where slug = '14-casper') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-ky-tich.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich') and artist_id = (select id from public.artists where slug = 'trinh-thang-binh') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-ky-tich.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich') and artist_id = (select id from public.artists where slug = 'bb-tran') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-ky-tich.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich') and artist_id = (select id from public.artists where slug = 'duy-khanh') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-ky-tich.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich') and artist_id = (select id from public.artists where slug = 'ko') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-ky-tich.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-ky-tich') and artist_id = (select id from public.artists where slug = 'thai-le-minh-hieu') and (image is null or image = '');
update public.houses set image = 'images/congdien/chungket/nha/lien-minh-tro-lai.webp' where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-tro-lai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai') and artist_id = (select id from public.artists where slug = 'nguyen-van-chung') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-tro-lai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai') and artist_id = (select id from public.artists where slug = 'dai-nghia') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-tro-lai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai') and artist_id = (select id from public.artists where slug = 'phung-minh-cuong') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-tro-lai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai') and artist_id = (select id from public.artists where slug = 'neko-le') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-tro-lai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai') and artist_id = (select id from public.artists where slug = 'le-xuan-tien') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-tro-lai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai') and artist_id = (select id from public.artists where slug = 'thuan-nguyen') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-tro-lai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai') and artist_id = (select id from public.artists where slug = 'tung-mint') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-tro-lai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai') and artist_id = (select id from public.artists where slug = 'will') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/lien-minh-tro-lai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'lien-minh-tro-lai') and artist_id = (select id from public.artists where slug = 'vuong-anh-tu') and (image is null or image = '');
update public.houses set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai' and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'dai-nghia') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'dung-dt') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'nguyen-van-chung') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'thai-vg') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'tung-mint') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'thanh-duy') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'tho-da-lab') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'trinh-thang-binh') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'hoang-ton') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'thom-da-lab') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'jun-pham') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'dinh-manh-ninh') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'vuong-anh-tu') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'will') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'mew-amazing') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'neko-le') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'bb-tran') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'hoang-rob') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'thuan-nguyen') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'huynh-lap') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'dong-hung') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'toki-thanh-tho') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'its-charles') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'duy-khanh') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'cheng') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'ko') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'le-xuan-tien') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'osad') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = '14-casper') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'ho-dong-quan') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'phung-minh-cuong') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'thai-le-minh-hieu') and (image is null or image = '');
update public.artist_house set image = 'images/congdien/chungket/nha/gia-toc-anh-tai.webp' where house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'gia-toc-anh-tai') and artist_id = (select id from public.artists where slug = 'ha-an-huy') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien3/tietmuc/we-win-this-game.webp' where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'we-win-this-game' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/we-win-this-game-cheng.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'we-win-this-game') and artist_id = (select id from public.artists where slug = 'cheng') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/we-win-this-game-ko.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'we-win-this-game') and artist_id = (select id from public.artists where slug = 'ko') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/we-win-this-game-toki-thanh-tho.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'we-win-this-game') and artist_id = (select id from public.artists where slug = 'toki-thanh-tho') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/we-win-this-game-duy-khanh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'we-win-this-game') and artist_id = (select id from public.artists where slug = 'duy-khanh') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/we-win-this-game-phung-minh-cuong.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'we-win-this-game') and artist_id = (select id from public.artists where slug = 'phung-minh-cuong') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien3/tietmuc/mot-dem-duy-nhat.webp' where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'mot-dem-duy-nhat' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/mot-dem-duy-nhat-mew-amazing.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'mot-dem-duy-nhat') and artist_id = (select id from public.artists where slug = 'mew-amazing') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/mot-dem-duy-nhat-hoang-ton.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'mot-dem-duy-nhat') and artist_id = (select id from public.artists where slug = 'hoang-ton') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/mot-dem-duy-nhat-bb-tran.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'mot-dem-duy-nhat') and artist_id = (select id from public.artists where slug = 'bb-tran') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/mot-dem-duy-nhat-thai-le-minh-hieu.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'mot-dem-duy-nhat') and artist_id = (select id from public.artists where slug = 'thai-le-minh-hieu') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/mot-dem-duy-nhat-neko-le.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'mot-dem-duy-nhat') and artist_id = (select id from public.artists where slug = 'neko-le') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien3/tietmuc/nho-xiu-nho-xiu.webp' where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nho-xiu-nho-xiu' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/nho-xiu-nho-xiu-huynh-lap.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nho-xiu-nho-xiu') and artist_id = (select id from public.artists where slug = 'huynh-lap') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/nho-xiu-nho-xiu-its-charles.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nho-xiu-nho-xiu') and artist_id = (select id from public.artists where slug = 'its-charles') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/nho-xiu-nho-xiu-jun-pham.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nho-xiu-nho-xiu') and artist_id = (select id from public.artists where slug = 'jun-pham') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/nho-xiu-nho-xiu-ho-dong-quan.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nho-xiu-nho-xiu') and artist_id = (select id from public.artists where slug = 'ho-dong-quan') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/nho-xiu-nho-xiu-thom-da-lab.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nho-xiu-nho-xiu') and artist_id = (select id from public.artists where slug = 'thom-da-lab') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien3/tietmuc/nhung-nam-thang-ay.webp' where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nhung-nam-thang-ay' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/nhung-nam-thang-ay-thai-vg.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nhung-nam-thang-ay') and artist_id = (select id from public.artists where slug = 'thai-vg') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/nhung-nam-thang-ay-dinh-manh-ninh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nhung-nam-thang-ay') and artist_id = (select id from public.artists where slug = 'dinh-manh-ninh') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/nhung-nam-thang-ay-trinh-thang-binh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nhung-nam-thang-ay') and artist_id = (select id from public.artists where slug = 'trinh-thang-binh') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/nhung-nam-thang-ay-nguyen-van-chung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nhung-nam-thang-ay') and artist_id = (select id from public.artists where slug = 'nguyen-van-chung') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/nhung-nam-thang-ay-tung-mint.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'nhung-nam-thang-ay') and artist_id = (select id from public.artists where slug = 'tung-mint') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien3/tietmuc/chien.webp' where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'chien' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/chien-hoang-dung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'chien') and artist_id = (select id from public.artists where slug = 'hoang-dung') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/chien-hoang-rob.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'chien') and artist_id = (select id from public.artists where slug = 'hoang-rob') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/chien-thanh-duy.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'chien') and artist_id = (select id from public.artists where slug = 'thanh-duy') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/chien-will.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'chien') and artist_id = (select id from public.artists where slug = 'will') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/chien-tho-da-lab.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'chien') and artist_id = (select id from public.artists where slug = 'tho-da-lab') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien3/tietmuc/khap-chon-thien-ha.webp' where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'khap-chon-thien-ha' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/khap-chon-thien-ha-ha-an-huy.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'khap-chon-thien-ha') and artist_id = (select id from public.artists where slug = 'ha-an-huy') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/khap-chon-thien-ha-osad.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'khap-chon-thien-ha') and artist_id = (select id from public.artists where slug = 'osad') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/khap-chon-thien-ha-thuan-nguyen.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'khap-chon-thien-ha') and artist_id = (select id from public.artists where slug = 'thuan-nguyen') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/khap-chon-thien-ha-dai-nghia.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'khap-chon-thien-ha') and artist_id = (select id from public.artists where slug = 'dai-nghia') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/khap-chon-thien-ha-dong-hung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'khap-chon-thien-ha') and artist_id = (select id from public.artists where slug = 'dong-hung') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien3/tietmuc/buon-thi-cu-khoc-di.webp' where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'buon-thi-cu-khoc-di' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/buon-thi-cu-khoc-di-its-charles.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'buon-thi-cu-khoc-di') and artist_id = (select id from public.artists where slug = 'its-charles') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/buon-thi-cu-khoc-di-will.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'buon-thi-cu-khoc-di') and artist_id = (select id from public.artists where slug = 'will') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/buon-thi-cu-khoc-di-ko.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'buon-thi-cu-khoc-di') and artist_id = (select id from public.artists where slug = 'ko') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien3/tietmuc/xuan-thi.webp' where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'xuan-thi' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/xuan-thi-dong-hung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'xuan-thi') and artist_id = (select id from public.artists where slug = 'dong-hung') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/xuan-thi-hoang-ton.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'xuan-thi') and artist_id = (select id from public.artists where slug = 'hoang-ton') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien3/thanhvien/xuan-thi-tung-mint.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 3) and slug = 'xuan-thi') and artist_id = (select id from public.artists where slug = 'tung-mint') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien4/tietmuc/di-tim-loi-ru-nu-than-mat-troi.webp' where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'di-tim-loi-ru-nu-than-mat-troi' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/di-tim-loi-ru-nu-than-mat-troi-hoang-rob.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'di-tim-loi-ru-nu-than-mat-troi') and artist_id = (select id from public.artists where slug = 'hoang-rob') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/di-tim-loi-ru-nu-than-mat-troi-thanh-duy.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'di-tim-loi-ru-nu-than-mat-troi') and artist_id = (select id from public.artists where slug = 'thanh-duy') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/di-tim-loi-ru-nu-than-mat-troi-thai-vg.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'di-tim-loi-ru-nu-than-mat-troi') and artist_id = (select id from public.artists where slug = 'thai-vg') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/di-tim-loi-ru-nu-than-mat-troi-dinh-manh-ninh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'di-tim-loi-ru-nu-than-mat-troi') and artist_id = (select id from public.artists where slug = 'dinh-manh-ninh') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/di-tim-loi-ru-nu-than-mat-troi-trinh-thang-binh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'di-tim-loi-ru-nu-than-mat-troi') and artist_id = (select id from public.artists where slug = 'trinh-thang-binh') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien4/tietmuc/vung-xam.webp' where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'vung-xam' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/vung-xam-thai-le-minh-hieu.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'vung-xam') and artist_id = (select id from public.artists where slug = 'thai-le-minh-hieu') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/vung-xam-its-charles.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'vung-xam') and artist_id = (select id from public.artists where slug = 'its-charles') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/vung-xam-ho-dong-quan.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'vung-xam') and artist_id = (select id from public.artists where slug = 'ho-dong-quan') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/vung-xam-thom-da-lab.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'vung-xam') and artist_id = (select id from public.artists where slug = 'thom-da-lab') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/vung-xam-hoang-ton.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'vung-xam') and artist_id = (select id from public.artists where slug = 'hoang-ton') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien4/tietmuc/giot-buon-de-lai.webp' where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'giot-buon-de-lai' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/giot-buon-de-lai-dong-hung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'giot-buon-de-lai') and artist_id = (select id from public.artists where slug = 'dong-hung') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/giot-buon-de-lai-toki-thanh-tho.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'giot-buon-de-lai') and artist_id = (select id from public.artists where slug = 'toki-thanh-tho') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/giot-buon-de-lai-cheng.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'giot-buon-de-lai') and artist_id = (select id from public.artists where slug = 'cheng') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/giot-buon-de-lai-ha-an-huy.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'giot-buon-de-lai') and artist_id = (select id from public.artists where slug = 'ha-an-huy') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/giot-buon-de-lai-thuan-nguyen.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'giot-buon-de-lai') and artist_id = (select id from public.artists where slug = 'thuan-nguyen') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien4/tietmuc/tich-tich-tinh-tang.webp' where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tich-tich-tinh-tang-tho-da-lab.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang') and artist_id = (select id from public.artists where slug = 'tho-da-lab') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tich-tich-tinh-tang-tung-mint.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang') and artist_id = (select id from public.artists where slug = 'tung-mint') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tich-tich-tinh-tang-will.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang') and artist_id = (select id from public.artists where slug = 'will') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tich-tich-tinh-tang-hoang-rob.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang') and artist_id = (select id from public.artists where slug = 'hoang-rob') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tich-tich-tinh-tang-hoang-dung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tich-tich-tinh-tang') and artist_id = (select id from public.artists where slug = 'hoang-dung') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien4/tietmuc/tieng-ru-coi-nguon.webp' where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tieng-ru-coi-nguon-dong-hung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') and artist_id = (select id from public.artists where slug = 'dong-hung') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tieng-ru-coi-nguon-toki-thanh-tho.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') and artist_id = (select id from public.artists where slug = 'toki-thanh-tho') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tieng-ru-coi-nguon-cheng.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') and artist_id = (select id from public.artists where slug = 'cheng') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tieng-ru-coi-nguon-thuan-nguyen.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') and artist_id = (select id from public.artists where slug = 'thuan-nguyen') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tieng-ru-coi-nguon-ko.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') and artist_id = (select id from public.artists where slug = 'ko') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tieng-ru-coi-nguon-osad.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') and artist_id = (select id from public.artists where slug = 'osad') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tieng-ru-coi-nguon-duy-khanh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') and artist_id = (select id from public.artists where slug = 'duy-khanh') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tieng-ru-coi-nguon-ha-an-huy.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tieng-ru-coi-nguon') and artist_id = (select id from public.artists where slug = 'ha-an-huy') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien4/tietmuc/tren-dat-minh.webp' where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-mew-amazing.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'mew-amazing') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-ho-dong-quan.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'ho-dong-quan') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-huynh-lap.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'huynh-lap') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-its-charles.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'its-charles') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-bb-tran.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'bb-tran') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-hoang-ton.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'hoang-ton') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-jun-pham.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'jun-pham') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-thom-da-lab.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'thom-da-lab') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/tren-dat-minh-thai-le-minh-hieu.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'tren-dat-minh') and artist_id = (select id from public.artists where slug = 'thai-le-minh-hieu') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien4/tietmuc/dai-khai-hoan.webp' where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'dai-khai-hoan' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien4/thanhvien/dai-khai-hoan-osad.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'dai-khai-hoan') and artist_id = (select id from public.artists where slug = 'osad') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien5/tietmuc/chuyen-chang-co-don.webp' where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'chuyen-chang-co-don' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/chuyen-chang-co-don-will.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'chuyen-chang-co-don') and artist_id = (select id from public.artists where slug = 'will') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/chuyen-chang-co-don-tho-da-lab.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'chuyen-chang-co-don') and artist_id = (select id from public.artists where slug = 'tho-da-lab') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/chuyen-chang-co-don-thanh-duy.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'chuyen-chang-co-don') and artist_id = (select id from public.artists where slug = 'thanh-duy') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/chuyen-chang-co-don-cheng.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'chuyen-chang-co-don') and artist_id = (select id from public.artists where slug = 'cheng') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/chuyen-chang-co-don-ko.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'chuyen-chang-co-don') and artist_id = (select id from public.artists where slug = 'ko') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/chuyen-chang-co-don-duy-khanh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'chuyen-chang-co-don') and artist_id = (select id from public.artists where slug = 'duy-khanh') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien5/tietmuc/loi-tai-mua.webp' where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'loi-tai-mua' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/loi-tai-mua-mew-amazing.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'loi-tai-mua') and artist_id = (select id from public.artists where slug = 'mew-amazing') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/loi-tai-mua-bb-tran.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'loi-tai-mua') and artist_id = (select id from public.artists where slug = 'bb-tran') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/loi-tai-mua-thai-le-minh-hieu.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'loi-tai-mua') and artist_id = (select id from public.artists where slug = 'thai-le-minh-hieu') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/loi-tai-mua-hoang-ton.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'loi-tai-mua') and artist_id = (select id from public.artists where slug = 'hoang-ton') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/loi-tai-mua-dinh-manh-ninh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'loi-tai-mua') and artist_id = (select id from public.artists where slug = 'dinh-manh-ninh') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/loi-tai-mua-trinh-thang-binh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'loi-tai-mua') and artist_id = (select id from public.artists where slug = 'trinh-thang-binh') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien5/tietmuc/cam-on-tinh-yeu-toi.webp' where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'cam-on-tinh-yeu-toi' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/cam-on-tinh-yeu-toi-osad.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'cam-on-tinh-yeu-toi') and artist_id = (select id from public.artists where slug = 'osad') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/cam-on-tinh-yeu-toi-ha-an-huy.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'cam-on-tinh-yeu-toi') and artist_id = (select id from public.artists where slug = 'ha-an-huy') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/cam-on-tinh-yeu-toi-dong-hung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'cam-on-tinh-yeu-toi') and artist_id = (select id from public.artists where slug = 'dong-hung') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/cam-on-tinh-yeu-toi-thuan-nguyen.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'cam-on-tinh-yeu-toi') and artist_id = (select id from public.artists where slug = 'thuan-nguyen') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/cam-on-tinh-yeu-toi-hoang-dung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'cam-on-tinh-yeu-toi') and artist_id = (select id from public.artists where slug = 'hoang-dung') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/cam-on-tinh-yeu-toi-hoang-rob.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'cam-on-tinh-yeu-toi') and artist_id = (select id from public.artists where slug = 'hoang-rob') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien5/tietmuc/xinh.webp' where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'xinh' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/xinh-huynh-lap.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'xinh') and artist_id = (select id from public.artists where slug = 'huynh-lap') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/xinh-thom-da-lab.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'xinh') and artist_id = (select id from public.artists where slug = 'thom-da-lab') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/xinh-its-charles.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'xinh') and artist_id = (select id from public.artists where slug = 'its-charles') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/xinh-ho-dong-quan.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'xinh') and artist_id = (select id from public.artists where slug = 'ho-dong-quan') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/xinh-jun-pham.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'xinh') and artist_id = (select id from public.artists where slug = 'jun-pham') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/xinh-thai-vg.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'xinh') and artist_id = (select id from public.artists where slug = 'thai-vg') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien5/tietmuc/tim-lai.webp' where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'tim-lai' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/tim-lai-mew-amazing.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'tim-lai') and artist_id = (select id from public.artists where slug = 'mew-amazing') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/tim-lai-bb-tran.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'tim-lai') and artist_id = (select id from public.artists where slug = 'bb-tran') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/tim-lai-thai-le-minh-hieu.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'tim-lai') and artist_id = (select id from public.artists where slug = 'thai-le-minh-hieu') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/tim-lai-hoang-ton.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'tim-lai') and artist_id = (select id from public.artists where slug = 'hoang-ton') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/tim-lai-dinh-manh-ninh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'tim-lai') and artist_id = (select id from public.artists where slug = 'dinh-manh-ninh') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/tim-lai-trinh-thang-binh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'tim-lai') and artist_id = (select id from public.artists where slug = 'trinh-thang-binh') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien5/tietmuc/co-khi.webp' where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'co-khi' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/co-khi-will.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'co-khi') and artist_id = (select id from public.artists where slug = 'will') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/co-khi-tho-da-lab.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'co-khi') and artist_id = (select id from public.artists where slug = 'tho-da-lab') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/co-khi-thanh-duy.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'co-khi') and artist_id = (select id from public.artists where slug = 'thanh-duy') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/co-khi-cheng.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'co-khi') and artist_id = (select id from public.artists where slug = 'cheng') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/co-khi-ko.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'co-khi') and artist_id = (select id from public.artists where slug = 'ko') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/co-khi-duy-khanh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'co-khi') and artist_id = (select id from public.artists where slug = 'duy-khanh') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien5/tietmuc/nhu-ngay-dau.webp' where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nhu-ngay-dau' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/nhu-ngay-dau-huynh-lap.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nhu-ngay-dau') and artist_id = (select id from public.artists where slug = 'huynh-lap') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/nhu-ngay-dau-thom-da-lab.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nhu-ngay-dau') and artist_id = (select id from public.artists where slug = 'thom-da-lab') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/nhu-ngay-dau-its-charles.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nhu-ngay-dau') and artist_id = (select id from public.artists where slug = 'its-charles') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/nhu-ngay-dau-ho-dong-quan.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nhu-ngay-dau') and artist_id = (select id from public.artists where slug = 'ho-dong-quan') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/nhu-ngay-dau-jun-pham.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nhu-ngay-dau') and artist_id = (select id from public.artists where slug = 'jun-pham') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/nhu-ngay-dau-thai-vg.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'nhu-ngay-dau') and artist_id = (select id from public.artists where slug = 'thai-vg') and (image is null or image = '');
update public.performances set image = 'images/congdien/congdien5/tietmuc/va-toi-cung-yeu-em.webp' where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'va-toi-cung-yeu-em' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/va-toi-cung-yeu-em-osad.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'va-toi-cung-yeu-em') and artist_id = (select id from public.artists where slug = 'osad') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/va-toi-cung-yeu-em-ha-an-huy.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'va-toi-cung-yeu-em') and artist_id = (select id from public.artists where slug = 'ha-an-huy') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/va-toi-cung-yeu-em-dong-hung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'va-toi-cung-yeu-em') and artist_id = (select id from public.artists where slug = 'dong-hung') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/va-toi-cung-yeu-em-thuan-nguyen.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'va-toi-cung-yeu-em') and artist_id = (select id from public.artists where slug = 'thuan-nguyen') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/va-toi-cung-yeu-em-hoang-dung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'va-toi-cung-yeu-em') and artist_id = (select id from public.artists where slug = 'hoang-dung') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/congdien5/thanhvien/va-toi-cung-yeu-em-hoang-rob.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 5) and slug = 'va-toi-cung-yeu-em') and artist_id = (select id from public.artists where slug = 'hoang-rob') and (image is null or image = '');
update public.performances set image = 'images/congdien/chungket/tietmuc/tron-tim.webp' where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'tron-tim' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/tron-tim-huynh-lap.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'tron-tim') and artist_id = (select id from public.artists where slug = 'huynh-lap') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/tron-tim-osad.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'tron-tim') and artist_id = (select id from public.artists where slug = 'osad') and (image is null or image = '');
update public.performances set image = 'images/congdien/chungket/tietmuc/bau-troi-moi.webp' where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'bau-troi-moi' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/bau-troi-moi-thanh-duy.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'bau-troi-moi') and artist_id = (select id from public.artists where slug = 'thanh-duy') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/bau-troi-moi-mew-amazing.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'bau-troi-moi') and artist_id = (select id from public.artists where slug = 'mew-amazing') and (image is null or image = '');
update public.performances set image = 'images/congdien/chungket/tietmuc/em-toi.webp' where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'em-toi' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/em-toi-thanh-duy.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'em-toi') and artist_id = (select id from public.artists where slug = 'thanh-duy') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/em-toi-tho-da-lab.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'em-toi') and artist_id = (select id from public.artists where slug = 'tho-da-lab') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/em-toi-hoang-ton.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'em-toi') and artist_id = (select id from public.artists where slug = 'hoang-ton') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/em-toi-dinh-manh-ninh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'em-toi') and artist_id = (select id from public.artists where slug = 'dinh-manh-ninh') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/em-toi-cheng.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'em-toi') and artist_id = (select id from public.artists where slug = 'cheng') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/em-toi-14-casper.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'em-toi') and artist_id = (select id from public.artists where slug = '14-casper') and (image is null or image = '');
update public.performances set image = 'images/congdien/chungket/tietmuc/com-nha.webp' where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'com-nha' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/com-nha-thai-vg.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'com-nha') and artist_id = (select id from public.artists where slug = 'thai-vg') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/com-nha-thom-da-lab.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'com-nha') and artist_id = (select id from public.artists where slug = 'thom-da-lab') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/com-nha-dong-hung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'com-nha') and artist_id = (select id from public.artists where slug = 'dong-hung') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/com-nha-toki-thanh-tho.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'com-nha') and artist_id = (select id from public.artists where slug = 'toki-thanh-tho') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/com-nha-its-charles.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'com-nha') and artist_id = (select id from public.artists where slug = 'its-charles') and (image is null or image = '');
update public.performances set image = 'images/congdien/chungket/tietmuc/60-nam-cuoc-doi.webp' where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = '60-nam-cuoc-doi' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/60-nam-cuoc-doi-trinh-thang-binh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = '60-nam-cuoc-doi') and artist_id = (select id from public.artists where slug = 'trinh-thang-binh') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/60-nam-cuoc-doi-mew-amazing.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = '60-nam-cuoc-doi') and artist_id = (select id from public.artists where slug = 'mew-amazing') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/60-nam-cuoc-doi-bb-tran.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = '60-nam-cuoc-doi') and artist_id = (select id from public.artists where slug = 'bb-tran') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/60-nam-cuoc-doi-duy-khanh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = '60-nam-cuoc-doi') and artist_id = (select id from public.artists where slug = 'duy-khanh') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/60-nam-cuoc-doi-ko.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = '60-nam-cuoc-doi') and artist_id = (select id from public.artists where slug = 'ko') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/60-nam-cuoc-doi-thai-le-minh-hieu.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = '60-nam-cuoc-doi') and artist_id = (select id from public.artists where slug = 'thai-le-minh-hieu') and (image is null or image = '');
update public.performances set image = 'images/congdien/chungket/tietmuc/toc-ngan.webp' where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'toc-ngan' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/toc-ngan-jun-pham.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'toc-ngan') and artist_id = (select id from public.artists where slug = 'jun-pham') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/toc-ngan-hoang-rob.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'toc-ngan') and artist_id = (select id from public.artists where slug = 'hoang-rob') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/toc-ngan-huynh-lap.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'toc-ngan') and artist_id = (select id from public.artists where slug = 'huynh-lap') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/toc-ngan-hoang-dung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'toc-ngan') and artist_id = (select id from public.artists where slug = 'hoang-dung') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/toc-ngan-osad.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'toc-ngan') and artist_id = (select id from public.artists where slug = 'osad') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/toc-ngan-ho-dong-quan.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'toc-ngan') and artist_id = (select id from public.artists where slug = 'ho-dong-quan') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/toc-ngan-ha-an-huy.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'toc-ngan') and artist_id = (select id from public.artists where slug = 'ha-an-huy') and (image is null or image = '');
update public.performances set image = 'images/congdien/chungket/tietmuc/ngau-det.webp' where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/ngau-det-tho-da-lab.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det') and artist_id = (select id from public.artists where slug = 'tho-da-lab') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/ngau-det-thanh-duy.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det') and artist_id = (select id from public.artists where slug = 'thanh-duy') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/ngau-det-trinh-thang-binh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det') and artist_id = (select id from public.artists where slug = 'trinh-thang-binh') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/ngau-det-hoang-ton.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det') and artist_id = (select id from public.artists where slug = 'hoang-ton') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/ngau-det-dinh-manh-ninh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det') and artist_id = (select id from public.artists where slug = 'dinh-manh-ninh') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/ngau-det-mew-amazing.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det') and artist_id = (select id from public.artists where slug = 'mew-amazing') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/ngau-det-bb-tran.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det') and artist_id = (select id from public.artists where slug = 'bb-tran') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/ngau-det-cheng.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det') and artist_id = (select id from public.artists where slug = 'cheng') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/ngau-det-duy-khanh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det') and artist_id = (select id from public.artists where slug = 'duy-khanh') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/ngau-det-ko.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det') and artist_id = (select id from public.artists where slug = 'ko') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/ngau-det-14-casper.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det') and artist_id = (select id from public.artists where slug = '14-casper') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/ngau-det-thai-le-minh-hieu.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'ngau-det') and artist_id = (select id from public.artists where slug = 'thai-le-minh-hieu') and (image is null or image = '');
update public.performances set image = 'images/congdien/chungket/tietmuc/thang-hoa.webp' where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/thang-hoa-thai-vg.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa') and artist_id = (select id from public.artists where slug = 'thai-vg') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/thang-hoa-thom-da-lab.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa') and artist_id = (select id from public.artists where slug = 'thom-da-lab') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/thang-hoa-jun-pham.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa') and artist_id = (select id from public.artists where slug = 'jun-pham') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/thang-hoa-hoang-rob.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa') and artist_id = (select id from public.artists where slug = 'hoang-rob') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/thang-hoa-huynh-lap.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa') and artist_id = (select id from public.artists where slug = 'huynh-lap') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/thang-hoa-dong-hung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa') and artist_id = (select id from public.artists where slug = 'dong-hung') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/thang-hoa-toki-thanh-tho.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa') and artist_id = (select id from public.artists where slug = 'toki-thanh-tho') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/thang-hoa-its-charles.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa') and artist_id = (select id from public.artists where slug = 'its-charles') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/thang-hoa-hoang-dung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa') and artist_id = (select id from public.artists where slug = 'hoang-dung') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/thang-hoa-osad.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa') and artist_id = (select id from public.artists where slug = 'osad') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/thang-hoa-ho-dong-quan.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa') and artist_id = (select id from public.artists where slug = 'ho-dong-quan') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/thang-hoa-ha-an-huy.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'thang-hoa') and artist_id = (select id from public.artists where slug = 'ha-an-huy') and (image is null or image = '');
update public.performances set image = 'images/congdien/chungket/tietmuc/mua-he-ruc-ro-nam-ay.webp' where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/mua-he-ruc-ro-nam-ay-nguyen-van-chung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay') and artist_id = (select id from public.artists where slug = 'nguyen-van-chung') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/mua-he-ruc-ro-nam-ay-dai-nghia.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay') and artist_id = (select id from public.artists where slug = 'dai-nghia') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/mua-he-ruc-ro-nam-ay-phung-minh-cuong.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay') and artist_id = (select id from public.artists where slug = 'phung-minh-cuong') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/mua-he-ruc-ro-nam-ay-neko-le.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay') and artist_id = (select id from public.artists where slug = 'neko-le') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/mua-he-ruc-ro-nam-ay-le-xuan-tien.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay') and artist_id = (select id from public.artists where slug = 'le-xuan-tien') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/mua-he-ruc-ro-nam-ay-thuan-nguyen.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay') and artist_id = (select id from public.artists where slug = 'thuan-nguyen') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/mua-he-ruc-ro-nam-ay-tung-mint.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay') and artist_id = (select id from public.artists where slug = 'tung-mint') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/mua-he-ruc-ro-nam-ay-will.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay') and artist_id = (select id from public.artists where slug = 'will') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/mua-he-ruc-ro-nam-ay-vuong-anh-tu.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'mua-he-ruc-ro-nam-ay') and artist_id = (select id from public.artists where slug = 'vuong-anh-tu') and (image is null or image = '');
update public.performances set image = 'images/congdien/chungket/tietmuc/hoa-tam.webp' where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam' and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-dai-nghia.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'dai-nghia') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-dung-dt.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'dung-dt') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-nguyen-van-chung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'nguyen-van-chung') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-thai-vg.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'thai-vg') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-tung-mint.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'tung-mint') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-thanh-duy.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'thanh-duy') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-tho-da-lab.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'tho-da-lab') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-trinh-thang-binh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'trinh-thang-binh') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-hoang-ton.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'hoang-ton') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-thom-da-lab.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'thom-da-lab') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-jun-pham.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'jun-pham') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-dinh-manh-ninh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'dinh-manh-ninh') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-vuong-anh-tu.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'vuong-anh-tu') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-will.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'will') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-mew-amazing.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'mew-amazing') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-neko-le.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'neko-le') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-bb-tran.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'bb-tran') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-hoang-rob.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'hoang-rob') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-thuan-nguyen.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'thuan-nguyen') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-huynh-lap.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'huynh-lap') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-dong-hung.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'dong-hung') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-toki-thanh-tho.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'toki-thanh-tho') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-its-charles.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'its-charles') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-duy-khanh.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'duy-khanh') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-cheng.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'cheng') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-ko.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'ko') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-le-xuan-tien.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'le-xuan-tien') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-osad.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'osad') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-14-casper.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = '14-casper') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-ho-dong-quan.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'ho-dong-quan') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-phung-minh-cuong.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'phung-minh-cuong') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-thai-le-minh-hieu.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'thai-le-minh-hieu') and (image is null or image = '');
update public.artist_performance set image = 'images/congdien/chungket/thanhvien/hoa-tam-ha-an-huy.webp' where performance_id = (select id from public.performances where performance_round_id = (select id from public.performance_rounds where number = 6) and slug = 'hoa-tam') and artist_id = (select id from public.artists where slug = 'ha-an-huy') and (image is null or image = '');

commit;
