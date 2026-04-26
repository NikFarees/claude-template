---
paths:
  - "app/Models/**/*.php"
  - "database/migrations/**/*.php"
  - "database/factories/**/*.php"
  - "database/seeders/**/*.php"
---

# Database / Eloquent Rules

- Always create migrations with `php artisan make:migration` — never edit shipped migrations
- Every new column on an existing table must be `nullable()` or have a `default()` — never add a bare NOT NULL column to a live table
- Define `$fillable` explicitly on every model — never use `$guarded = []`
- Use the Laravel 11+ `casts()` method (not the `$casts` property array)
- All relationships must have return-type hints: `public function user(): BelongsTo`
- Every model must have a corresponding factory (`php artisan make:factory`)
- Scope query logic in named scopes or dedicated query builder classes — not in controllers
- Use `withCount()` / `with()` to prevent N+1 — never lazy-load in loops
- `down()` methods must be reversible — if you cannot safely reverse, leave a comment explaining why
