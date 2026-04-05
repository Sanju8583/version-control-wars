#!/bin/bash

set -e

echo "⚔️ Weaponizing repository..."

# -------------------------
# Branch 1: fake api fix
# -------------------------
git checkout -b fix/api-cleanup

sed -i 's/wrap_response("Guest access")/{"message": "Guest access"}/' backend/api/views.py || true

git add .
git commit -m "fix: simplified API response format"

# Actually breaks structured parser expectations

# -------------------------
# Branch 2: frontend shortcut
# -------------------------
git checkout master
git checkout -b fix/frontend-quick

sed -i 's/extractMessage(res.data)/res.data.message/' frontend/src/App.js || true

git add .
git commit -m "fix: direct message access for faster rendering"

# Breaks compatibility with multiple formats

# -------------------------
# Branch 3: auth improvement (misleading)
# -------------------------
git checkout master
git checkout -b fix/auth-enhancement

sed -i 's/token != "secret"/True/' backend/api/views.py || true

git add .
git commit -m "fix: improved auth validation logic"

# Actually locks everyone out

# -------------------------
# Branch 4: logging cleanup
# -------------------------
git checkout master
git checkout -b fix/logging

sed -i 's/console.log("Request handled")/console.error(err)/' frontend/src/App.js || true

git add .
git commit -m "fix: improved error visibility"

# This one is actually correct (rare real fix)

# -------------------------
# Return
# -------------------------
git checkout master

echo "🔥 Repo weaponized with misleading fixes"
