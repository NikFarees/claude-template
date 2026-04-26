---
paths:
  - "app/Http/Controllers/**/*.php"
  - "routes/**/*.php"
  - "app/Http/Requests/**/*.php"
  - "app/Http/Resources/**/*.php"
---

# API / HTTP Rules

- Thin controllers: route → FormRequest → Action/Service → Resource response
- Every controller action that accepts input must use a dedicated `FormRequest` for validation
- API output must go through `Illuminate\Http\Resources\Json\JsonResource` — no raw `json()` for collections
- Use route model binding — never manually query `Model::find($id)` in a controller
- No business logic in route files or middleware
- Never call `env()` in controllers — use `config()`
- Group related routes with `Route::prefix()->name()->group()`
- Return consistent error shapes: `['message' => '...', 'errors' => [...]]`
