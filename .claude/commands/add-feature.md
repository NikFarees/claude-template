---
name: add-feature
argument-hint: [feature description]
---

Add a feature to an existing Laravel Filament module: "$ARGUMENTS"

1. **Locate** — find the relevant Resource, Service, or Controller using Glob + Grep on the description keywords
2. **Read** — read the full existing file(s) to understand current structure before touching anything
3. **Write a failing test** — create a Pest/PHPUnit test describing the new behaviour before implementing it
4. **Implement** the minimal change:
   - New Filament form field or table column → add to the Resource's `form()` or `table()` method
   - New business logic → add to an Action class in `app/Actions/` and call it from the Resource
   - New API endpoint → add to routes, FormRequest, controller action, Resource response
5. Run `./vendor/bin/phpstan analyse --no-progress` — no new type errors
6. Run `./vendor/bin/pest` or `./vendor/bin/phpunit` — all tests must pass
7. Stop here — do not commit. Run `/commit` when you are ready to create a branch and commit.
