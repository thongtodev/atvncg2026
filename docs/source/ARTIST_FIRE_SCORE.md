# Hồ sơ Anh Tài + Điểm Hỏa Lực

Bản này bổ sung:
- bảng `artist_round_scores`
- seeder `ArtistRoundScoreSeeder`
- hiển thị **Điểm Hỏa Lực** ở hồ sơ Anh Tài
- có hiệu ứng **đốm lửa** ở block điểm
- hiển thị **điểm / hạng theo từng công diễn** trong phần Hành trình

## Chạy cập nhật
```powershell
php artisan optimize:clear
php artisan migrate
php artisan db:seed --class=ArtistRoundScoreSeeder
php artisan serve
```

Hoặc nạp lại toàn bộ:
```powershell
php artisan migrate:fresh --seed
```
