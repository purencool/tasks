#!/usr/bin/env bash
set -euo pipefail

echo "=== Creating .env ==="

if [[ -f .env ]]; then
    echo ".env already exists, skipping."
    exit 0
fi

cp .env.example .env 2>/dev/null || touch .env

if ! grep -q '^APP_KEY=' .env; then
    APP_KEY="base64:$(head -c 32 /dev/urandom | base64)"
    echo "APP_KEY=$APP_KEY" >> .env
    echo "APP_KEY generated."
else
    echo "APP_KEY already set."
fi

echo "Done. Run ./run.sh start to launch."
