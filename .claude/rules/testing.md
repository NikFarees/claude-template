---
paths:
  - "tests/**/*.php"
---

# Testing Rules

- Always use `RefreshDatabase` or `LazilyRefreshDatabase` — never assume database state
- Use factories for all test setup — never manually insert raw DB records
- For Filament: use `Filament\Testing\livewire()` helpers to test Resources and Pages
  - `livewire(ListPosts::class)->assertCanSeeTableRecords($posts)`
  - `livewire(CreatePost::class)->fillForm([...])->call('create')->assertHasNoFormErrors()`
- Pest: descriptive `it('can create a post as admin')` names — no `test_can_...` style
- PHPUnit: `/** @test */` annotation or `test` prefix — keep class names ending in `Test`
- One assertion concept per test — split if you find yourself asserting unrelated things
- Feature tests in `tests/Feature/`, unit tests in `tests/Unit/`
- Always test the unhappy path (validation failure, unauthorized, 404) alongside the happy path
