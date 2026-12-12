# Artist profile premium update

Bản này bổ sung:
- tối ưu layout hồ sơ Anh Tài sang hơn
- thêm **thanh Hỏa Lực** riêng nổi bật
- bổ sung thêm **Fanpage / social links** còn thiếu dựa trên file Excel `GAI CON'S AREA 2026.xlsx`
- thêm **badge Top Hỏa Lực** cho các Anh Tài có thứ hạng nổi bật

## Cần chạy
```powershell
php artisan optimize:clear
php artisan db:seed --class=ArtistDetailSeeder
php artisan db:seed --class=ArtistRoundScoreSeeder
php artisan serve
```

Nếu chưa migrate bảng điểm hỏa lực trước đó:
```powershell
php artisan migrate
```
