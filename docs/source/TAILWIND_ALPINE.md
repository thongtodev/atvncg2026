# Frontend stack v17

Project này dùng:

- Laravel 13 + Blade
- Tailwind CSS 4 qua `@tailwindcss/vite`
- Alpine.js 3 được bundle bằng Vite
- Vite cho HMR và production build

## Windows / PowerShell

Máy đã từng chặn `npm.ps1`, vì vậy có thể dùng trực tiếp:

```powershell
npm.cmd install
npm.cmd run dev
```

Hoặc build production:

```powershell
npm.cmd install
npm.cmd run build
php artisan optimize:clear
php artisan serve
```

Nếu chưa build frontend, project vẫn fallback sang CSS/JS tĩnh trong `public/css` và `public/js` để không bị vỡ giao diện. Sau khi có `public/build/manifest.json`, Blade tự chuyển sang asset do Vite bundle.

## File chính

- `vite.config.js`: Laravel Vite + Tailwind Vite plugin
- `resources/css/app.css`: Tailwind + theme tokens + CSS giao diện hiện tại
- `resources/js/app.js`: Alpine + hiệu ứng sân khấu nhẹ
- `resources/views/components/frontend-assets.blade.php`: Vite/fallback loader
- `resources/views/components/main-nav.blade.php`: navigation component dùng chung

## Alpine đang quản lý

- Flip card Anh Tài trên trang chủ
- Thanh trượt 34 Anh Tài trong trang hồ sơ

Các hiệu ứng pointer/reveal/scroll progress vẫn là vanilla JS nhỏ vì đây là render effect liên tục, không cần state framework.
