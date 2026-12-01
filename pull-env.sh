#!/bin/bash
set -e

# Sign in to 1Password if there is no active session
if ! op whoami &> /dev/null; then
  echo "Signing in to 1Password..."
  eval "$(op signin)"
fi

op item get "node-demo-dev" --vault "Alpha Code" --fields notesPlain --reveal | sed 's/^"//;s/"$//' > .env.local
chmod 600 .env.local

echo ".env.local pulled from 1Password"
