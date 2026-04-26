---
paths:
  - "app/Livewire/**/*.php"
  - "resources/views/livewire/**/*.blade.php"
---

# Livewire 3 Rules

- Public properties hold reactive state — keep them typed
- Use `#[Computed]` for derived values instead of computed properties or query-in-blade
- Use `#[On('event-name')]` for cross-component events — not direct method calls
- `wire:model.live` only when immediate reactivity is needed — default to `wire:model` (lazy) to reduce round-trips; add `.debounce.300ms` for text inputs
- Extract Blade components for repeated markup — do not duplicate inside livewire views
- Validation: use `#[Validate]` attribute on properties or `$this->validate($rules)` — not inline arrays
- Never put N+1 queries in blade `@foreach` loops — use `#[Computed]` with eager loading
- Dispatch browser events with `$this->dispatch('event')` — not `$this->emit()` (Livewire 2 API)
