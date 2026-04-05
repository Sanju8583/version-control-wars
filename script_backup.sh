#!/bin/bash

set -e

echo "🔥 Starting merge chaos..."

git checkout master

# -------------------------
# Merge 1: frontend expectations
# -------------------------
git merge feature/frontend-format || true

# -------------------------
# Merge 2: API change
# -------------------------
git merge feature/api-change || true

# -------------------------
# Merge 3: data shape
# -------------------------
git merge feature/data-shape || true

# -------------------------
# Merge 4: auth layer
# -------------------------
git merge feature/auth-layer || true

# -------------------------
# Merge 5: env config
# -------------------------
git merge feature/env-change || true

# -------------------------
# Merge 6: error handling
# -------------------------
git merge feature/error-handling || true

echo "⚠️ Merge phase complete (with possible conflicts)"
