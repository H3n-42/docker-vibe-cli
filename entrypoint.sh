#!/bin/sh
set -e

if [ ! -f "$HOME/.vibe/.env" ] && [ -z "$MISTRAL_API_KEY" ]; then
    vibe --setup
fi

exec vibe "$@"
