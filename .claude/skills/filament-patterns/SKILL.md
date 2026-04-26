---
name: filament-patterns
description: Quick-reference Filament v4 recipes for common patterns — prevents v3 API drift
user-invocable: true
---

## File uploads
```php
Forms\Components\FileUpload::make('image')
    ->image()
    ->imageEditor()
    ->disk('public')
    ->directory('uploads/posts')
    ->visibility('public')
    ->maxSize(2048)  // KB
```

## Repeater
```php
Forms\Components\Repeater::make('items')
    ->schema([
        Forms\Components\TextInput::make('label')->required(),
        Forms\Components\TextInput::make('value')->numeric(),
    ])
    ->collapsible()
    ->defaultItems(1)
    ->minItems(1)
```

## Polymorphic RelationManager
```php
// In the Resource:
public static function getRelations(): array
{
    return [
        CommentsRelationManager::class,
    ];
}

// RelationManager:
class CommentsRelationManager extends RelationManager
{
    protected static string $relationship = 'comments';

    public function table(Table $table): Table
    {
        return $table->columns([...]);
    }
}
```

## Custom table row action
```php
Tables\Actions\Action::make('publish')
    ->label('Publish')
    ->icon('heroicon-o-check')
    ->color('success')
    ->requiresConfirmation()
    ->action(function (Post $record) {
        app(PublishPost::class)->handle($record);
    })
    ->visible(fn (Post $record) => $record->status === 'draft')
```

## Custom table filter
```php
Tables\Filters\SelectFilter::make('status')
    ->options(PostStatus::class)
    ->native(false),

Tables\Filters\Filter::make('published_this_month')
    ->query(fn ($query) => $query->whereMonth('published_at', now()->month))
    ->label('Published this month')
```

## Stats widget
```php
class PostStatsWidget extends BaseWidget
{
    protected function getStats(): array
    {
        return [
            Stat::make('Total Posts', Post::count()),
            Stat::make('Published', Post::where('status', 'published')->count())
                ->color('success'),
            Stat::make('Draft', Post::where('status', 'draft')->count())
                ->color('warning'),
        ];
    }
}
```

## Chart widget
```php
class PostsPerMonthChart extends ChartWidget
{
    protected static ?string $heading = 'Posts Per Month';
    protected static string $chartType = 'bar';

    protected function getData(): array
    {
        // return Chart.js dataset format
    }
}
```

## Notify inside a Page/Action
```php
Filament::notify('success', 'Record saved.');
// Or inside an action:
->successNotificationTitle('Saved!')
```

## Global search
Add to Resource:
```php
protected static ?string $recordTitleAttribute = 'title';

public static function getGlobalSearchResultDetails(Model $record): array
{
    return ['Status' => $record->status, 'Author' => $record->author?->name];
}
```
