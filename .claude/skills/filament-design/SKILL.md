---
name: filament-design
description: Apply consistent Filament v4 panel theming and UX standards
user-invocable: true
---

## Colors
Register brand colors in the panel provider:
```php
->colors([
    'primary'  => Color::Blue,     // replace with brand color
    'info'     => Color::Cyan,
    'success'  => Color::Green,
    'warning'  => Color::Amber,
    'danger'   => Color::Red,
])
```
Or use a custom hex: `Color::hex('#FF6B35')`

## Dark mode
Always enforce dark mode first:
```php
->darkMode(true)  // forces dark, or use ->darkMode(DarkModeObserver::class) for toggle
```

## Branding
```php
->brandName('App Name')
->brandLogo(asset('images/logo.svg'))
->brandLogoHeight('2rem')
->favicon(asset('images/favicon.ico'))
```

## Custom theme CSS
1. `php artisan filament:install --panels` (if not done)
2. Create `resources/css/filament/admin/theme.css`
3. Register in panel provider: `->viteTheme('resources/css/filament/admin/theme.css')`
4. Extend with Tailwind classes — no flat black backgrounds; use depth gradients

## Navigation
```php
->navigationGroups([
    'Content Management',
    'User Management',
    'Settings',
])
->sidebarCollapsibleOnDesktop()
```

## Dashboard widgets
Grid layout: use `getColumns()` override in widget classes:
- `2` columns for stat overview widgets
- `3` columns for charts
- Full-width (`'full'`) for table widgets

## Typography
- Body: system font stack (Filament default) or Inter via `->font('Inter')`
- Heading weight: semibold (Filament default)
- Keep labels sentence-case, not ALL CAPS
