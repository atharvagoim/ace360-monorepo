# Ace360degree – Product Management (Laravel)

Pixel-matched Laravel build of the "Ace Assignment" Figma frames: Product List, Add Product, Edit Product, Delete confirmation, and the success toast.

## Run
```
composer install
cp .env.example .env && php artisan key:generate   # skip if .env already present
touch database/database.sqlite
php artisan migrate --seed
php artisan serve
```
Open http://localhost:8000/products

- Real CRUD against SQLite (swap DB_* in `.env` for MySQL if you prefer).
- Views: `resources/views/products/**`, shared chrome in `resources/views/partials`.
- Styles/JS: `public/css/app.css`, `public/js/app.js` (no npm build needed).
