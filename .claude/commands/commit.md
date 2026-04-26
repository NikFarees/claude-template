---
name: commit
---

Create a properly named branch and commit all current changes:

1. `git status` — list all changed and untracked files
2. `git diff` — read the full diff to understand what changed
3. Determine the commit type from the changes:
   - New feature or Filament Resource → `feat`
   - Bug fix → `fix`
   - Refactor without behavior change → `refactor`
   - Tests only → `test`
   - Config, tooling, migrations only → `chore`
4. Draft a short kebab-case branch name: `{type}/{2-4-word-summary}`
   - Examples: `feat/post-resource-file-upload`, `fix/user-policy-missing-canCreate`, `refactor/extract-publish-action`
   - Never use: `main`, `master`, `staging`, `develop` as the branch name
5. Check the current branch: `git branch --show-current`
   - If already on a feature branch (not `main`/`master`/`staging`/`develop`), commit directly to it
   - If on a protected branch, create a new one: `git checkout -b {branch-name}`
6. Stage all relevant changed files: `git add {files}` — do NOT use `git add -A` blindly; skip `.env`, `*.log`, `storage/`, unrelated files
7. Commit with a conventional commit message:
   ```
   git commit -m "{type}: {concise description of what changed and why}"
   ```
8. Show the branch name and commit hash — do NOT push. The user decides when to push.
