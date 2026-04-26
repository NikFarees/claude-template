---
name: repro-bug
argument-hint: [bug description]
---

Reproduce and fix bug: "$ARGUMENTS"

1. **Understand** — find the relevant code using Grep/Glob on the keywords in the description
2. **Write a FAILING test first** — before touching any implementation code:
   - Pest: `it('fails when $ARGUMENTS', function() { ... })`
   - The test must fail when run: `./vendor/bin/pest --filter "fails when"`
   - Do not proceed to step 3 until the test is confirmed failing
3. **Implement the minimal fix** — change only what is needed to make the test pass
4. Re-run the test — it must now pass
5. Run the full suite — `./vendor/bin/pest` or `./vendor/bin/phpunit` — no regressions
6. Stop here — do not commit. Run `/commit` when you are ready to create a branch and commit.
