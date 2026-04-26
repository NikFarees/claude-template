# Project Brain

## Stack

Laravel 11/12, Filament v4, Livewire 3, Alpine.js, Tailwind CSS, MySQL/PostgreSQL

## Commands

php artisan serve | php artisan test | composer install | npm run dev | npm run build
php artisan migrate | php artisan make:filament-resource | php artisan filament:upgrade

## Conventions

- PHP 8.2+, strict types where applicable
- Filament v4 Resources / Pages / Widgets — always use `php artisan make:filament-*` generators
- Eloquent over raw queries; use Form Requests for all input validation
- Pest OR PHPUnit (whichever is installed in the project)
- Larastan level max compliance
- Rector before manual refactors — run `--dry-run` first
- No `$guarded = []`; always define `$fillable` explicitly
- Never edit shipped migrations — create new ones
