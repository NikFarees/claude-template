---
name: scaffold-resource
argument-hint: [ModelName]
---

Scaffold a full Filament v4 Resource for `$ARGUMENTS`:

1. `php artisan make:filament-resource $ARGUMENTS --generate --view --soft-deletes`
2. Read the generated Resource file — confirm form fields and table columns match the model's `$fillable`
3. Add a `navigationGroup` and `navigationIcon` to the Resource `$navigationGroup` / `$navigationIcon` properties
4. Create a Policy: `php artisan make:policy ${ARGUMENTS}Policy --model=$ARGUMENTS`
   - Implement `viewAny`, `view`, `create`, `update`, `delete`, `restore`, `forceDelete`
5. Write a Pest feature test in `tests/Feature/Filament/${ARGUMENTS}ResourceTest.php` that:
   - Asserts the index page loads (`assertCanSeeTableRecords`)
   - Asserts a valid create succeeds
   - Asserts a required-field validation failure
   - Asserts an unauthorized user is denied
6. `./vendor/bin/pest` or `./vendor/bin/phpunit` — all tests must pass
