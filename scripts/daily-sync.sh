#!/usr/bin/bash

cd "$HOME/Developer/Web-Development" || exit 1

git add -A

if ! git diff --cached --quiet; then
    git commit -m "Daily update: $(date +%Y-%m-%d)"
    git push origin main
fi
