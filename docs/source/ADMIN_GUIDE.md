# ATVNCG 2026 Admin

## Truy cập lần đầu

Sau khi chép source mới:

```powershell
php artisan optimize:clear
php artisan migrate
php artisan serve
```

Mở:

```text
http://127.0.0.1:8000/admin/setup
```

Nhập tên, email và mật khẩu để tạo tài khoản quản trị đầu tiên.

Sau lần đầu, đăng nhập tại:

```text
http://127.0.0.1:8000/admin/login
```

> `/admin/setup` tự khóa khi database đã có tài khoản.

## Các mục quản trị

- **Anh Tài**: thông tin cơ bản, ảnh, fandom, social, thành tích, Highlight.
- **Công diễn**: tên, chủ đề, trạng thái.
- **Nhà / Nhóm**: ảnh, thủ lĩnh, thành viên.
- **Tiết mục**: ảnh, Công diễn, Nhà/Nhóm, thành viên, ảnh riêng thành viên, YouTube, Karaoke, Facebook.
- **Hỏa Lực**: nhập điểm/hạng hàng loạt; nút tự xếp hạng theo điểm.
- **Inside Joke**: câu nói, ngữ cảnh, tập/timestamp, nguồn, Anh Tài liên quan.

## Upload ảnh

Admin upload trực tiếp vào `public/images/admin/`, DB tự lưu đường dẫn. Không cần tự đổi tên file.

- Ảnh Anh Tài: `public/images/admin/artists/`
- Ảnh Nhà/Nhóm: `public/images/admin/houses/`
- Ảnh tiết mục: `public/images/admin/performances/`
- Ảnh thành viên theo tiết mục: `public/images/admin/performance-members/`

Công 0 vẫn tự dùng ảnh công bố của Anh Tài, nên không cần upload ảnh member riêng.

## Lưu ý

Không cần chạy `npm run build` để dùng trang admin vì admin dùng CSS/JS tĩnh riêng. Frontend public vẫn giữ stack hiện tại.
