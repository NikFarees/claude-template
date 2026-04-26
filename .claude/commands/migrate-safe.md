---
name: migrate-safe
---

Review all pending migrations for production safety before running `php artisan migrate`:

1. `php artisan migrate:status` — list all pending migrations
2. Read each pending migration file in full
3. Check each migration against this safety checklist:

   **CRITICAL — fix before running:**
   - New NOT NULL column on an existing table with no `default()` → will fail on non-empty tables
   - `truncate()` or raw `delete from` statements → data loss
   - `dropTable()` with active foreign-key references
   - `rename` operations without simultaneous code changes to match

   **WARNING — review carefully:**
   - `dropColumn()` — confirm no code references it
   - `dropIndex()` — confirm it won't cause query timeouts after removal
   - Large `->string()` column widths changing on an indexed column
   - `down()` that is empty or throws an exception — rollback is impossible

   **SUGGESTION:**
   - Missing index on a foreign key column
   - Long-running operations on large tables without a note about zero-downtime strategy

4. Output a safety report. Do NOT run `php artisan migrate` — let the user decide.
