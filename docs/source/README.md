# ATVNCG 2026 - Laravel Fan Project

Fan project **Anh Trai Vượt Ngàn Chông Gai 2026**. Trang chủ hiển thị các card Anh Tài và flip 3D để xem dữ liệu hồ sơ lấy trực tiếp từ MySQL.

## Yêu cầu
- PHP >= 8.3
- Composer
- Node.js + npm
- MySQL

## Cài đặt lần đầu
```bash
composer install
copy .env.example .env        # Windows CMD
# hoặc: cp .env.example .env  # Git Bash/macOS/Linux
php artisan key:generate
```

Tạo database MySQL:
```sql
CREATE DATABASE atvncg2026 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

Kiểm tra thông tin DB trong `.env`, sau đó chạy:
```bash
php artisan config:clear
php artisan migrate --seed
npm install
npm run build
composer run dev
```

Mở: http://localhost:8000

## Nếu bạn đã chạy bản project cũ
Không cần xóa project. Sau khi chép source mới đè lên source cũ, chạy:
```bash
php artisan migrate
php artisan db:seed --class=ArtistSeeder
npm run build
```

Nếu đây chỉ là dữ liệu local và muốn làm sạch DB hoàn toàn:
```bash
php artisan migrate:fresh --seed
```

> `migrate:fresh` sẽ xóa toàn bộ bảng hiện có. Chỉ dùng khi bạn không cần giữ dữ liệu local cũ.

## Dữ liệu Anh Tài
Dữ liệu không còn hard-code ở `config/artists.php`.

Các file chính:
- `app/Models/Artist.php`: model Anh Tài
- `database/migrations/2026_08_10_000001_create_artists_table.php`: cấu trúc bảng `artists`
- `database/seeders/ArtistSeeder.php`: dữ liệu 34 Anh Tài
- `database/seeders/DatabaseSeeder.php`: gọi `ArtistSeeder`
- `app/Http/Controllers/HomeController.php`: đọc danh sách từ DB theo `sort_order`
- `resources/views/home.blade.php`: card trước/sau
- `resources/css/app.css`: giao diện responsive + flip 3D
- `resources/js/app.js`: xử lý flip bằng click/keyboard

### Cấu trúc bảng `artists`
- `stage_name`: nghệ danh/tên hiển thị
- `real_name`: tên thật
- `birth_date`: ngày sinh đầy đủ, nullable
- `birth_year`: năm sinh
- `role`: vai trò/nghề nghiệp
- `image`: đường dẫn ảnh
- `sort_order`: thứ tự card

`birth_date` được để nullable để không tự suy đoán ngày/tháng khi nguồn công khai hiện chỉ xác nhận năm sinh.

## Ảnh Anh Tài
Project đã kèm **34 ảnh quảng bá chính thức** của dàn Anh Tài 2026 tại:
`public/images/anh-tai/01.webp` ... `34.webp`

Ảnh được chuẩn hóa về 800×1000 px, WebP để đồng nhất card và giảm dung lượng tải trang. Trường `image` trong `ArtistSeeder` đã trỏ trực tiếp tới các file này.

Nguồn ảnh: các bài công bố dàn Anh Tài chính thức của YeaH1 Group. Xem `IMAGE_SOURCES.md` để biết nguồn theo từng nhóm nghệ sĩ.

> Đây là fan/demo project. File ảnh quảng bá vẫn thuộc quyền của chủ sở hữu tương ứng; cần kiểm tra quyền sử dụng nếu triển khai thương mại hoặc phát hành công khai.

> `vendor/` và `node_modules/` không được đóng gói vì được sinh tự động bằng `composer install` và `npm install`.

## Thứ tự hiển thị Anh Tài

Trang chủ sắp xếp theo `artists.sort_order`, được cập nhật theo thứ tự các đợt YeaH1 chính thức công bố lineup từ 05/05 đến 25/05/2026. Xem `ANNOUNCEMENT_ORDER.md` để biết chi tiết. Số thứ tự chỉ dùng nội bộ và không hiển thị trên card.

## Artist detail pages

Each artist now has a slug-based detail page at `/anh-tai/{slug}` with:

- verified social/fanpage links when available;
- notable achievements;
- hits or representative works depending on the artist's field.

For an existing database from v6 or earlier, run:

```bash
php artisan optimize:clear
php artisan migrate
php artisan db:seed
npm run build
```

`php artisan db:seed` refreshes the artist profiles and detail data without requiring `migrate:fresh`.

## Công diễn

Bản v11 bổ sung archive Công diễn tại:

```text
/cong-dien
/cong-dien/cong-dien-1
/cong-dien/cong-dien-2
```

Cấu trúc dữ liệu:

```text
performance_rounds
  -> houses
      -> performances
          -> artist_performance (ảnh thành viên theo từng tiết mục)
```

Sau khi nâng cấp từ bản v10:

```bash
php artisan optimize:clear
php artisan migrate
php artisan db:seed --class=PerformanceSeeder
php artisan serve
```

Không cần `npm run build` vì giao diện đang dùng `public/css/app.css` và `public/js/app.js` trực tiếp.
