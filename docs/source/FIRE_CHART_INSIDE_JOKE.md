# v18.5 — Biểu đồ Hỏa Lực + Inside Joke

## Biểu đồ Hỏa Lực trong hồ sơ
- Dùng SVG thuần, không thêm thư viện chart nên rất nhẹ.
- Điểm lấy từ `artist_round_scores`.
- Hiện điểm, hạng và xu hướng qua từng Công diễn.
- Flame marker dùng `public/images/ui/flame-ember.png`.

## Inside Joke
- Tạo trang `/inside-joke`.
- Dữ liệu lấy từ sheet `INSIDE JOKE` trong `GAI CON'S AREA 2026.xlsx`.
- Đã nạp 80 mục: 32 mục "trong chương trình" + 48 mục cộng đồng.
- Có lọc theo loại, Anh Tài, từ khóa.
- Các link timestamp / Threads / Facebook / TikTok trong sheet được giữ lại.
- Hồ sơ Anh Tài hiển thị tối đa 6 Inside Joke có liên quan.

## Cập nhật
```powershell
php artisan optimize:clear
php artisan migrate
php artisan db:seed --class=InsideJokeSeeder
npm.cmd run build
php artisan serve
```

Hoặc nạp sạch:
```powershell
php artisan migrate:fresh --seed
```
