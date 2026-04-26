---
paths:
  - "app/Actions/**/*.php"
---

# Actions Rules

- Each Action class has a **single public `handle()` method** — one responsibility only
- Dependencies injected via constructor — no `app()` or `resolve()` inside `handle()`
- No static state — actions are instantiated per-request
- `handle()` must have a typed return value — never return `void` if a result is expected
- Keep actions small: if `handle()` exceeds ~30 lines, extract a helper or split into sub-actions
- Name actions as verbs: `CreatePost`, `PublishArticle`, `SyncUserRoles`
- Actions should not call other actions directly — compose at the controller/service level
