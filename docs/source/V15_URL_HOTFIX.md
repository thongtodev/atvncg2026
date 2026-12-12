# V15 URL hotfix

- `performances.youtube_url` and `performances.facebook_url` use MySQL `TEXT`.
- Existing databases are upgraded by migration `2026_08_11_000004_expand_performance_url_columns.php`.
- YouTube search-result URLs are no longer persisted to the database.
- If a performance has no direct official YouTube URL, Blade generates a YouTube search link at render time.

## Upgrade existing project

```bash
php artisan optimize:clear
php artisan migrate
php artisan db:seed --class=PerformanceSeeder
```
