-- 06_tiet_muc_dung_si.sql — sinh bởi scripts/import-gai-area.mjs, không sửa tay.
-- Tiết mục "Vòng Dũng sĩ" (1) là sân khấu riêng của Anh Tài, không thuộc nhà nào: bỏ gán nhà mà lần nhập trước đã đặt.
-- Chỉ sửa khi tiết mục vẫn gắn đúng nhà do lần nhập trước tạo; nhà đã đổi trong admin không bị đụng. Chạy lại an toàn. Chạy sau 04_import.sql.
begin;
update public.performances set house_id = null where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'dai-khai-hoan' and house_id = (select id from public.houses where performance_round_id = (select id from public.performance_rounds where number = 4) and slug = 'lien-minh-nguyen-to-my-man');

commit;
