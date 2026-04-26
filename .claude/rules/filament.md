---
paths:
  - "app/Filament/**/*.php"
  - "app/Providers/Filament/*.php"
---

# Filament v4 Rules

- Always use the Filament v4 **Schemas API** — `Form::make()`, `Table::make()`, `Infolist::make()` with fluent component builders
- Form fields: `Forms\Components\*` — `TextInput`, `Select`, `Textarea`, `FileUpload`, `Repeater`, etc.
- Table columns: `Tables\Columns\*` — `TextColumn`, `ImageColumn`, `BadgeColumn`, `IconColumn`, etc.
- Resources extend `Filament\Resources\Resource`; Pages live in `app/Filament/Resources/{Resource}/Pages/`
- Prefer Filament `Actions` over custom buttons: `Tables\Actions\EditAction`, `Tables\Actions\DeleteAction`, `Actions\Action`
- Authorization: every Resource must implement `canViewAny()`, `canCreate()`, `canEdit()`, `canDelete()` via a Policy
- Relation managers live in `app/Filament/Resources/{Resource}/RelationManagers/`
- Theme customization via `Panel::colors()`, `Panel::brandLogo()`, `Panel::darkMode(true)` in the panel provider
- Never call `env()` in Resource or Page files — use `config()` only
