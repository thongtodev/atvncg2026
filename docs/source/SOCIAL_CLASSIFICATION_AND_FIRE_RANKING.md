# Social classification + BXH Hỏa Lực

## Phân loại social
Dữ liệu chỉ lấy từ 34 dòng Anh Tài trong sheet `TRẠM THÔNG TIN ANH TÀI`.
Các bảng fanpage/fanbase nằm phía dưới không được trộn vào hồ sơ nữa.

- `official`: Fanpage, Instagram, Threads, YouTube, TikTok, Spotify của nghệ sĩ / nhóm
- `personal`: Facebook cá nhân
- `broadcast`: kênh broadcast trên Facebook / Instagram
- `fandom_name`: tên cộng đồng fan, hiển thị riêng và ghi rõ không phải tài khoản nghệ sĩ

> Đây là phân loại theo cấu trúc dữ liệu người dùng cung cấp, không phải xác nhận badge xác minh của từng nền tảng.

## BXH Hỏa Lực
URL: `/hoa-luc`

- chọn Công diễn
- Top 3 dạng podium
- BXH đầy đủ
- điểm Hỏa Lực
- tăng / giảm hạng so với Công trước
- flame icon cho Top 5 và thanh điểm

## Cập nhật project hiện tại
```powershell
php artisan optimize:clear
php artisan migrate
php artisan db:seed --class=ArtistDetailSeeder
php artisan db:seed --class=ArtistRoundScoreSeeder
npm.cmd run build
php artisan serve
```
