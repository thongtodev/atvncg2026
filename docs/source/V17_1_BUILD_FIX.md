# v17.1 build fix

Nếu Vite báo `failed to resolve import "alpinejs"`:

```powershell
npm.cmd install alpinejs@^3.15.12 --save
npm.cmd install
npm.cmd run build
```

Kiểm tra Alpine:

```powershell
npm.cmd ls alpinejs
```

Nếu muốn cài lại sạch dependencies:

```powershell
rmdir /s /q node_modules
del package-lock.json
npm.cmd install
npm.cmd run build
```

PowerShell có thể không chạy `rmdir /s /q`; khi đó dùng CMD cho hai lệnh xóa, hoặc xóa `node_modules` và `package-lock.json` bằng File Explorer.

Font Montserrat đã được chuyển khỏi chuỗi CSS `@import` và load bằng `<link>` trong Blade để tránh cảnh báo `@import rules must precede all rules`.
