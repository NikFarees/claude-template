#!/bin/bash
# Only run quality checks when Claude is about to execute a git commit.
INPUT=$(cat)
echo "$INPUT" | grep -q '"git commit' || exit 0

echo "Running pre-commit checks..."

if [ -f vendor/bin/rector ]; then
    ./vendor/bin/rector process --dry-run --no-progress || exit 2
fi

if [ -f vendor/bin/phpstan ]; then
    ./vendor/bin/phpstan analyse --no-progress || exit 2
fi

if [ -f vendor/bin/pest ]; then
    ./vendor/bin/pest --parallel || exit 2
elif [ -f vendor/bin/phpunit ]; then
    ./vendor/bin/phpunit || exit 2
fi

echo "All checks passed!"
exit 0
