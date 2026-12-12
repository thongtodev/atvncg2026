# ATVNCG 2026 — JavaScript migration

Bản chuyển đổi source Laravel/PHP sang JavaScript (ES module), React 18.3.1, JSX, Vite 5.4.14, Node.js 22, Supabase Auth/PostgreSQL/Storage. Project độc lập, lấy stack ThomPlayground làm chuẩn; không phụ thuộc PHP, Composer, Laravel hay Python khi chạy. Không kết nối database của ThomPlayground.

## Chạy local (Windows PowerShell / terminal)

Cài Node.js 22. Mở terminal trong thư mục có `package.json`:

```powershell
npm install
npm run dev
```

Mở URL Vite hiển thị (thường http://localhost:5173). Không có file `.env`, ứng dụng chạy bằng dữ liệu seeder đóng gói, chỉ đọc. `/admin` thông báo chưa cấu hình; không có mật khẩu mặc định, không có quyền giả lập local.

```powershell
npm test
npm run build
npm run preview
```

`npm run dev` và `npm run build` tự chạy `scripts/make-thumbs.mjs` trước: tạo ảnh nhỏ (tối đa 640px, WebP) của mọi ảnh trong `public/images` vào `public/images/_sm/`, chỉ làm lại ảnh vừa thay. Lưới/thẻ dùng ảnh nhỏ, trang chi tiết dùng ảnh gốc; thiếu ảnh nhỏ thì tự dùng ảnh gốc. Không sửa tay thư mục `_sm`.

`npm install` lần đầu sẽ sinh `package-lock.json`. Sau khi kiểm tra và commit lockfile có thể dùng `npm ci`. Bản giao không có lockfile vì môi trường chuyển đổi không tải được npm registry.

## Kết nối Supabase để quản trị

1. Tạo **project Supabase mới**, không chạy SQL vào database ThomPlayground hoặc database đang có bảng cùng tên.
2. Trong SQL Editor chạy lần lượt 4 file trong `supabase/` (mỗi file một transaction, chạy lại an toàn, không xóa/ghi đè dữ liệu):
   - `01_schema.sql`: toàn bộ bảng, RLS, trigger, Storage, bảng `gai_area_entries` (`if not exists` / `create or replace` / `drop policy|trigger if exists`).
   - `02_seed.sql`: catalogue ban đầu; tự bỏ qua khi `public.artists` đã có dữ liệu.
   - `03_gai_area_entries.sql`: snapshot 13 sheet Gai Con's Area (`on conflict (id) do nothing`). File ~2 MB; nếu SQL Editor từ chối, dùng `psql -f`.
   - `04_import.sql`: sinh bởi `scripts/import-gai-area.mjs`, nhập bổ sung vào catalogue, chỉ điền ô trống.
   Database đã chạy các file cũ (`migrations/…`, `gai-area-seed/…`) chỉ cần chạy lại 4 file này: không lỗi, không đổi dữ liệu.
3. Trong Authentication > Users, tạo tài khoản quản trị bằng email/password. Tắt public sign-up nếu không cần. Copy UUID của user đó. Trong SQL Editor, thay UUID thực rồi chạy:

```sql
insert into public.atv_admins(user_id) values ('THAY-BANG-UUID-USER-THAT');
```

4. Sao chép `.env.example` thành `.env`:

```dotenv
VITE_SUPABASE_URL=https://YOUR_PROJECT.supabase.co
VITE_SUPABASE_ANON_KEY=YOUR_PUBLIC_ANON_KEY
```

Dùng anon key hoặc publishable key dành cho browser; tuyệt đối không dùng service role key. Khởi động lại Vite sau khi sửa env.
5. Mở `/admin/login` và đăng nhập. Phân quyền admin thực thi bằng RLS ở DB và Storage, không chỉ ẩn menu. Người dùng thường chỉ được đọc dữ liệu công khai. Bucket `atv-media` chứa ảnh công khai; admin có thể tải ảnh JPG/PNG/WEBP/GIF tối đa 10 MB. Xóa row không tự động xóa file Storage; quản lý file không còn dùng trong dashboard Supabase.

Admin có CRUD theo 12 bảng (bao gồm các bảng liên kết thành viên, tác phẩm, mạng xã hội, thành tựu). Thao tác quan hệ thực hiện theo bản ghi riêng; không phải form tổng hợp/ghi đồng thời như Laravel cũ. Mục **Theo công · theo nhà** (`/admin/theo-cong/:roundId`) gom nhà, thành viên nhà, tiết mục, thành viên tiết mục và điểm Hỏa Lực của một công diễn vào một màn hình; các bảng gốc liên quan có bộ lọc công/nhà và nhóm dòng theo công. Mọi thao tác vẫn đi qua `saveRow`/`deleteRow` và RLS. Cần cấp quyền trước khi đăng nhập. Đường dẫn `/admin/setup` không còn tạo tài khoản đầu tiên tự động.

## Cấu trúc MVC mở rộng

```
src/
  models/         # hàm nghiệp vụ, URL, xếp hạng, lọc, hồ sơ
  controllers/    # hook quản lý tải / refresh dữ liệu
  repositories/   # truy cập dữ liệu mẫu hoặc Supabase
  services/       # Supabase client, quyền và media
  components/     # layout, ảnh, liên kết, thành viên
  views/          # các trang React, admin lazy-loaded
  data/           # snapshot dữ liệu seeder và metadata form admin
public/           # toàn bộ ảnh, CSS fallback gốc, SPA redirect
supabase/         # 01_schema · 02_seed · 03_gai_area_entries · 04_import (chạy theo thứ tự)
  tests/          # Node test runner, test dữ liệu/nghiệp vụ
```

Trang công khai: `/`, `/anh-tai/:slug`, `/cong-dien`, `/cong-dien/:roundSlug`, `/cong-dien/:roundSlug/:houseSlug`, `/cong-dien/:roundSlug/tiet-muc/:performanceSlug`, `/hoa-luc?cong=1`, `/inside-joke?loai=program&anh-tai=thom-da-lab`. (`/gai-area` chỉ còn chuyển hướng.) Ảnh/CSS gốc được sao chép. Một số markup, hiệu ứng và thao tác admin đã được tái triển khai, chưa xác nhận tương đương pixel-by-pixel. URL slug được mô phỏng theo quy tắc Laravel, toàn bộ đường dẫn ảnh seeder đã kiểm tra tồn tại.

## Deploy

Vercel / Netlify: framework Vite; install `npm install` (sau khi có lockfile dùng `npm ci`), build `npm run build`, output `dist`. Cấu hình env public phía trên nếu dùng Supabase. Có sẵn `vercel.json` và `public/_redirects` cho SPA deep links. Kiểm tra route chi tiết khi refresh sau deploy.

## Tình trạng kiểm thử

- `npm test` chạy cả `tests/sql-postgres.test.js`: 4 file SQL trong `supabase/` chạy trên PostgreSQL thật (PGlite/WASM, có stub `auth`, `storage`, role `anon`/`authenticated`) hai lần liên tiếp; kiểm tra số dòng và nội dung không đổi khi chạy lại, kiểu cột (không so sánh `''` với cột không phải text), khóa ngoại/unique/trùng lặp, không ghi đè chỉnh sửa admin, RLS chặn ghi với anon/user thường. Đây là PostgreSQL nhúng, chưa thay thế kiểm thử trên project Supabase thật.
- Test Node cũ: 12 bảng, khóa tham chiếu, ảnh local, đường dẫn, điểm Hỏa Lực, thành viên, hồ sơ và lọc Inside Joke.
- Cú pháp JS/JSX kiểm tra bằng TypeScript transpileModule, không có lỗi cú pháp. Không phải kiểm tra type hay bundler.
- Chưa chạy Vite build, browser E2E/visual comparison hoặc migration/RLS trên Supabase thật vì môi trường không có dependency và không tải được registry, không có Supabase credentials.
- Nguồn ZIP không chứa database dump/live database; toàn bộ dữ liệu trích từ các PHP seeder (34 nghệ sĩ, 3 vòng, 22 nhóm, 63 tiết mục, 80 inside joke, 68 điểm, 269 social links, 44 thành tựu, 99 tác phẩm). Các bản cập nhật admin nằm ngoài ZIP cần export/import riêng. Ngày timestamp của seeder là thời điểm mẫu, không đại diện ngày chỉnh sửa thực tế.
- Tài liệu `docs/source/` là tài liệu Laravel gốc phục vụ đối chiếu nội dung, không phải hướng dẫn chạy stack mới.

## Gai Con’s Area (v1.1.0)
Đã tích hợp 13 sheet của GAI CON\'S AREA 2026 và được nhập bổ sung vào các trang Anh Tài, Công diễn/Tiết mục và Inside Joke; trang `/gai-area` công khai đã bỏ (link cũ tự chuyển hướng), quản trị `/admin/gai-area` vẫn giữ. Database đang chạy chỉ cần chạy lại `supabase/01_schema.sql` và `supabase/04_import.sql`. Xem [GAI_AREA.md](docs/GAI_AREA.md) để cập nhật Supabase hiện tại và seed dữ liệu mới mà không ảnh hưởng dữ liệu cũ.
