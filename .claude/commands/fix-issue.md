---
name: fix-issue
argument-hint: [issue-number]
---

Fix GitHub issue #$ARGUMENTS:

1. `gh issue view $ARGUMENTS` — read the full issue description and any linked code references
2. Find relevant files using Filament Resource naming conventions (e.g. `app/Filament/Resources/{Name}Resource.php`)
3. Write a **failing** Pest or PHPUnit regression test that reproduces the bug
4. Implement the minimal fix — no refactoring, no cleanup beyond what's needed
5. Run `./vendor/bin/pest` or `./vendor/bin/phpunit` — all tests must be green
6. Run `./vendor/bin/phpstan analyse --no-progress` — no new errors
7. Stop here — do not commit. Run `/commit` when you are ready to create a branch and commit.
