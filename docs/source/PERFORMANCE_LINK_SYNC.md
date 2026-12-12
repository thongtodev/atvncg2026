# Đồng bộ link tiết mục

Bản này đồng bộ lại link **YouTube chính thức** và bổ sung thêm **Karaoke** cho các tiết mục hiện đã có trong sheet `HÀNH TRÌNH CÔNG DIỄN` của file `GAI CON'S AREA 2026.xlsx`.

## Đã làm
- Thêm cột `karaoke_url` vào bảng `performances`
- Cập nhật `PerformanceSeeder` để tự đổ link YouTube/Karaoke chính thức vào dữ liệu
- Trang chi tiết tiết mục có thêm nút `KARAOKE`
- Trang Nhà/Nhóm cũng có nút `KARAOKE`

## Cần chạy
```powershell
php artisan optimize:clear
php artisan migrate
php artisan db:seed --class=PerformanceSeeder
php artisan serve
```

Nếu muốn nạp lại toàn bộ dữ liệu tiết mục sạch hơn:
```powershell
php artisan migrate:fresh --seed
```
