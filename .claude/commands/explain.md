---
name: explain
argument-hint: [file path or Resource/Model name]
---

Explain `$ARGUMENTS` in the context of this Laravel Filament project:

1. **Locate** — find the file using Glob (`app/Filament/**/$ARGUMENTS*.php`, `app/Models/$ARGUMENTS.php`, etc.)
2. **Read** the file in full
3. **Summarize** in plain language:
   - What does it do? (one paragraph)
   - Who calls or instantiates it? (grep for its class name / route name)
   - What database tables / models does it interact with?
   - What related migrations exist? (grep for table name in `database/migrations/`)
   - What policies control access to it?
   - What tests cover it? (grep in `tests/`)
4. **List related files** with their paths for easy navigation
5. **Highlight non-obvious behaviours** — e.g. soft deletes, scoped queries, event listeners, observers
