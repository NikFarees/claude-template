---
name: pr-review
argument-hint: [pr-number]
---

Review pull request #$ARGUMENTS for a Laravel Filament v4 project:

1. `gh pr view $ARGUMENTS --json title,body,additions,deletions,changedFiles` — read the PR description
2. `gh pr diff $ARGUMENTS` — read every changed file
3. Run `php artisan test` — all tests must pass on the current branch
4. Run `./vendor/bin/phpstan analyse --no-progress` — no new type errors
5. Check for:
   - New `env()` calls outside `config/` files → CRITICAL
   - Missing FormRequest for new controller actions that accept user input → WARNING
   - New columns in migrations without `nullable()` or `default()` on existing tables → CRITICAL
   - Filament Resources without Policy authorization methods → WARNING
   - `$guarded = []` on any new or modified model → CRITICAL
6. Check that `down()` in any new migration is reversible
7. Report findings as CRITICAL / WARNING / SUGGESTION
