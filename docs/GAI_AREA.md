# Gai Con’s Area 2026 — tích hợp dữ liệu Excel
Nguồn: `GAI CON'S AREA 2026.xlsx` do chủ project cung cấp. Bản nhập sử dụng giá trị ô đã lưu, giữ nguyên nội dung, phân cụm theo các vùng cột, lưu tham chiếu dòng/ô và hyperlink. Không đánh giá tính xác thực của nội dung, không truy cập link ngoài.
- 13 sheet hiển thị, loại trừ sheet ẩn `Bản sao của LYRICS`.
- 3.492 mục phân cụm theo dòng nguồn (không phải 3.492 bài viết riêng biệt), 9.757 ô nội dung có nghĩa hoặc có hyperlink, 2.107 tham chiếu liên kết (gồm 7 tham chiếu nội bộ Excel), 1.355 vị trí ảnh tương ứng 1.334 file ảnh duy nhất.
- Ảnh gốc được chuyển WebP, cạnh dài tối đa 900px; không chứa ảnh gốc đầy đủ độ phân giải. Ảnh vẫn giữ vị trí ô trong metadata, không phục dựng hình dáng trang tính.
- Giữ nguyên 12 bảng cũ, không ghi đè hồ sơ, điểm Hỏa Lực, thành tích, Inside Joke. Tích hợp bổ sung bằng menu, liên kết và các mục preview tìm kiếm theo từ khóa. Có thể trùng nội dung giữa thư viện và bảng cũ; chưa đối soát từng bản ghi để hợp nhất thực thể.
- Sheet Calendar theo thông báo chuyển địa chỉ trong nguồn, không suy diễn lịch. Không thực thi công thức Excel/macro, không dựng lại dropdown, ô gộp, conditional formatting hay bố cục Excel. Hiển thị giá trị cache, định dạng ngày/giờ cơ bản. Các liên kết nội bộ Excel hiển thị tham chiếu, không phải URL web.
- Các mục lời bài hát, ảnh, meme, merch, lưu bút và nội dung cộng đồng cần được chủ website rà soát quyền sử dụng và sự đồng ý trước khi public. Các file snapshot là tài nguyên công khai của bản build; nếu cần gỡ nội dung hoàn toàn, phải xóa trong JSON/ảnh public, dữ liệu Supabase và triển khai lại. Chỉ xóa trong Admin không xóa bản snapshot hoặc asset.
## Chạy thử local
`npm install` rồi `npm run dev`. Truy cập `/gai-area`. Không cần Supabase để xem snapshot.
## Database đã có sẵn từ ATVNCG2026 v1.0.0
Chạy `supabase/01_schema.sql` (tạo bảng `gai_area_entries` nếu chưa có, chạy lại an toàn) rồi `supabase/03_gai_area_entries.sql` (13 sheet gộp một file, `ON CONFLICT(id) DO NOTHING`: không ghi đè mục đã chỉnh sửa; chạy lại có thể khôi phục mục đã xóa nếu ID không còn tồn tại). Admin: `/admin/gai-area`; sử dụng tài khoản quản trị cũ.
## Database mới hoàn toàn
Chạy lần lượt `supabase/01_schema.sql`, `02_seed.sql`, `03_gai_area_entries.sql`, `04_import.sql`. Thiết lập admin theo README.
## Triển khai
Frontend ưu tiên Supabase khi được cấu hình; nếu lỗi truy vấn sẽ hiển thị bản Excel đóng gói kèm cảnh báo ở trang thư viện. Nếu Supabase truy vấn thành công nhưng chưa seed, trang thư viện sẽ rỗng. Admin chỉ thao tác Supabase, không dùng fallback. Ảnh Excel nằm `public/gai-area/media/`, không bắt buộc upload Storage. Ảnh bổ sung trong admin có thể dùng URL HTTPS hoặc URL local WebP hợp lệ. Không có tự động đồng bộ Excel; lần nhập tiếp theo cần quy trình đối soát. 
## Kiểm thử
Chạy `npm test` và `npm run build` sau khi cài dependency. Chưa xác nhận production build, browser E2E, Supabase live/RLS và link ngoài. Không yêu cầu Python để chạy web.

## Gộp vào catalogue (12/2026)
Trang công khai `/gai-area` đã bỏ; link cũ chuyển hướng (`/gai-area/inside-joke` → `/inside-joke`, `lyrics`/`hanh-trinh` → `/cong-dien`, còn lại → `/`). Dữ liệu được **nhập bổ sung** vào các bảng catalogue bằng `node scripts/import-gai-area.mjs`, sinh ra:
- `src/data/gaiImport.json`: overlay mà chế độ offline gộp vào `seed.json` (seed gốc không đổi).
- `supabase/04_import.sql`: cùng thay đổi cho database thật (kèm bước sửa `
` dạng chữ trong Inside Joke). Chạy sau 3 file còn lại; chạy lại không đổi gì.

Quy tắc: chỉ `INSERT` dòng chưa có (so theo câu nói, URL, tên tác phẩm) và chỉ điền cột đang trống; không ghi đè dữ liệu đã sửa trong admin.

| Sheet | Đích |
|---|---|
| Inside Joke: Trong chương trình, Điểm nhấn các tập | `inside_jokes` (program) + liên kết Anh Tài theo tên |
| Inside Joke: Cộng đồng, Biệt danh & fandom | `inside_jokes` (community); fandom → `artists.fandom_name` nếu trống |
| Trạm thông tin | `artist_social_links` (link chưa có; nền tảng theo domain), `artists` ngày sinh/fandom nếu trống |
| Full content: dự án âm nhạc, phim | `artist_works` |
| Lyrics, Hành trình (tổng hợp tiết mục) | cột mới `performances.lyrics`, `youtube_url`/`karaoke_url` nếu trống |

Không nhập (không có bảng phù hợp hoặc chỉ là nội dung của Sheet): Câu hỏi khó, Fanchant, Lưu bút, Merch card, Memes, Board, Nhật ký, Săn cúp, Calendar, Giới thiệu, các mục live/fancam/show trong Full content, công diễn 3–5/chung kết (chỉ có tiêu đề). Bảng `gai_area_entries`, admin `/admin/gai-area` và snapshot trong `public/gai-area/` vẫn giữ nguyên, nên các file snapshot vẫn được deploy công khai.

### Kiểu dữ liệu và chạy lại (12/2026)
Lỗi `22P02 invalid input syntax for type integer: ""` và `22007 ... type date: ""` khi chạy file nhập cũ `202612080002_gai_area_import.sql` (nay là `04_import.sql`) do bản sinh cũ so sánh mọi cột với `''` (`group_score = ''`, `birth_date = ''`) và ghi số dạng chuỗi. Generator đã sửa tận gốc:
- Bảng `COLUMN_TYPES` trong `scripts/import-gai-area.mjs` khai báo kiểu các cột không phải text; điều kiện "ô còn trống" là `(col is null or col = '')` cho text và chỉ `col is null` cho integer/date/boolean/uuid/jsonb.
- Giá trị được chuẩn hóa theo kiểu trước khi ghi: chuỗi rỗng/khoảng trắng → `null`; số nguyên phải là số nguyên hợp lệ (ghi không có nháy); ngày phải là ngày có thật (`date 'yyyy-mm-dd'`); `rank` phải > 0, `fire_score` ≥ 0 theo check constraint. Giá trị không hợp lệ bị bỏ qua thay vì làm hỏng giao dịch.
- Không còn UPDATE trùng lặp cho cùng một ô (147 → 115 câu).
- Không đổi kiểu cột, không xóa dòng nào. Hai link mạng xã hội trùng có sẵn trong seed gốc (id 127/128, 218/219) được giữ nguyên.

Sau khi sửa dữ liệu Excel, chạy lại `node scripts/import-gai-area.mjs` rồi `npm test` (test PostgreSQL sẽ báo nếu SQL sinh ra sai kiểu). Không sửa tay `04_import.sql`. Nếu lần chạy trước trên Supabase đã báo lỗi, giao dịch đã rollback; chỉ cần chạy lại file mới.

### Ảnh các công diễn nhập mới (Công 3, 4, 5, Chung kết)
Thư mục `public/images/congdien/{congdien3,congdien4,congdien5,chungket}/{nha,tietmuc,thanhvien}/` dùng cùng quy tắc tên với Công 1–2. Mỗi thư mục công có `DANH-SACH.txt` liệt kê tên file cần có (cập nhật bằng `node scripts/round-image-folders.mjs`).
Mọi tên file chuẩn đã có sẵn **ảnh tạm** ("ẢNH TẠM", nền tối, ghi tên nhà/tiết mục/Anh Tài) và **đường dẫn đã được gán sẵn** vào `houses`, `artist_house` (dùng ảnh nhà), `performances`, `artist_performance` — trong `gaiImport.json` (offline) và mục 9 của `04_import.sql`. Ảnh tạm hiển thị công khai cho đến khi được thay.
- **Thay ảnh**: ghi đè file bằng ảnh thật WebP **cùng tên** rồi deploy lại. Không cần sửa dữ liệu hay chạy SQL.
- `DANH-SACH.txt` (cập nhật bằng `node scripts/round-image-folders.mjs`): `[x]` ảnh thật, `[~]` ảnh tạm (so hash trong `scripts/round-image-placeholders.json`), `[ ]` chưa có file.
- Database đã chạy `04_import.sql` trước đó: chạy lại file này một lần để điền đường dẫn.
- Nhà/tiết mục mới thêm vào nguồn: tạo file đúng tên, chạy `node scripts/import-gai-area.mjs`, `npm test`, `npm run build`, chạy lại `04_import.sql`.

SQL chỉ điền khi cột `image` đang trống: ảnh đã đổi trong admin không bị thay. Lưu ý: nếu admin cố ý xóa trống ảnh mà file chuẩn vẫn còn trong thư mục, chạy lại `04_import.sql` sẽ điền lại đường dẫn đó.

### Bản dịch tiếng Anh trong lời bài hát (12/2026)
Một số ô LYRICS trong sheet có thêm bản dịch tiếng Anh do fan làm, nối sau lời gốc và mở đầu bằng dòng ghi công ("Engsub by…", "English Singable Adaptation…", "… bản Tiếng Anh", "Title: …"), đôi khi có đường kẻ `____` phía trước. `withoutEnglishVersion` trong `scripts/import-gai-area.mjs` cắt từ dòng đó tới hết, nên chỉ lời gốc được nhập. Các câu tiếng Anh vốn nằm trong bài gốc vẫn giữ. Hiện có 10 bài bị cắt.
File riêng `supabase/05_lyrics_bo_ban_tieng_anh.sql` (chạy sau `04_import.sql`) sửa database đã nhập trước đó, nhưng chỉ sửa khi `lyrics` vẫn y nguyên bản nhập cũ. Lời đã sửa trong admin không bị đụng. Snapshot `public/gai-area/data/lyrics.json` vẫn giữ nguyên bản đầy đủ của sheet.

### Tiết mục Vòng Dũng sĩ (12/2026)
Tiết mục loại "Vòng Dũng sĩ" (hiện có Đại Khải Hoàn, Công diễn 4) là sân khấu riêng của Anh Tài, không thuộc nhà nào. Script nhập để `house_id` trống cho các tiết mục này, nên chúng hiện ở mục "Tiết mục cá nhân & nhóm" của trang công diễn. Database nhập trước đó cần chạy `supabase/06_tiet_muc_dung_si.sql` (sau `04_import.sql`). File này chỉ bỏ gán nhà khi tiết mục vẫn gắn đúng nhà do lần nhập trước tạo.
