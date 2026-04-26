---
name: refine
argument-hint: [ResourceName or file path]
---

Analyze and improve `$ARGUMENTS` (a Filament Resource, Page, Widget, or Livewire component):

1. Read the target file in full
2. Check for and report a punch-list under these categories:

   **Performance**
   - [ ] Missing `->with()` eager loading on table query
   - [ ] N+1 inside repeater or relation manager
   - [ ] Missing database indexes for searched/sorted columns

   **Validation**
   - [ ] Form fields missing `->required()` where the DB column is NOT NULL
   - [ ] No min/max length on text inputs
   - [ ] Select fields with hardcoded options that should come from an enum or config

   **Authorization**
   - [ ] Resource missing Policy or `canViewAny` / `canCreate` / `canEdit` / `canDelete`
   - [ ] No `visible()` / `hidden()` conditions on sensitive actions

   **UX / Filament conventions**
   - [ ] Missing `->searchable()` or `->sortable()` on key table columns
   - [ ] No bulk actions defined on table
   - [ ] Missing `->placeholder()` on select/text inputs
   - [ ] No empty-state message for tables

3. Implement the fixes that are clearly safe (performance, missing `->required()`, missing eager-loading)
4. List items that need product decision (schema changes, new enum values) as TODOs only
5. Run tests after changes
