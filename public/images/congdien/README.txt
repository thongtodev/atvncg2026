Cấu trúc ảnh Công diễn

congdien0/
  nhom/      ảnh đại diện 10 nhóm
  tietmuc/   ảnh tiết mục; thành viên Công 0 dùng ảnh công bố

congdien1/ congdien2/ congdien3/ congdien4/ congdien5/ chungket/
  nha/        <slug-nhà>.webp              (thành viên nhà dùng chung ảnh nhà)
  tietmuc/    <slug-tiết-mục>.webp
  thanhvien/  <slug-tiết-mục>-<slug-anh-tài>.webp

Mỗi thư mục công có DANH-SACH.txt liệt kê đúng tên file cần có ([x] ảnh thật, [~] ảnh tạm, [ ] còn thiếu).
Công 3, 4, 5, Chung kết đã có sẵn ảnh tạm đúng tên và đường dẫn đã gán vào dữ liệu: ghi đè bằng ảnh thật cùng tên rồi deploy là ảnh tự lên.
Cập nhật danh sách: node scripts/round-image-folders.mjs
Gán ảnh cho nhà/tiết mục mới (chỉ ô trống): node scripts/import-gai-area.mjs, rồi chạy lại supabase/04_import.sql. Xem docs/GAI_AREA.md.

Không tạo thư mục con theo từng Nhà hoặc từng tiết mục.
Giữ nguyên tên file khi thay ảnh.
