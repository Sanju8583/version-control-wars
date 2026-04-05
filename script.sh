#!/bin/bash

set -e

echo "🧠 Building deception layer (clean but misleading)..."

# -------------------------
# 1. FRONTEND: tolerant parsing
# -------------------------
git checkout feature/frontend-format

cat <<EOL > frontend/src/utils/parser.js
export function extractMessage(data) {
  try {
    if (data.message) return data.message;
    if (data.data?.message) return data.data.message;
    if (data.payload?.user?.message) return data.payload.user.message;
    return "Unknown format";
  } catch {
    return "Parsing error";
  }
}
EOL

sed -i '1i import { extractMessage } from "./utils/parser";' frontend/src/App.js
sed -i 's/setMsg(res.data.data.message)/setMsg(extractMessage(res.data))/' frontend/src/App.js

git add .
git commit -m "Added flexible response parser for multiple API formats"

# -------------------------
# 2. BACKEND: versioned responses
# -------------------------
git checkout feature/api-change

cat <<EOL > backend/api/views.py
from rest_framework.decorators import api_view
from rest_framework.response import Response

@api_view(['GET'])
def hello(request):
    version = request.headers.get("X-API-VERSION", "1")

    if version == "2":
        return Response({"data": {"message": "Hello v2"}})

    return Response({"message": "Hello v1"})
EOL

git add .
git commit -m "Added API versioning support"

# Looks clean — introduces branching complexity

# -------------------------
# 3. AUTH: soft failure
# -------------------------
git checkout feature/auth-layer

sed -i 's/return Response({"error": "Unauthorized"}, status=403)/return Response({"message": "Guest access"})/' backend/api/views.py

git add .
git commit -m "Graceful fallback for unauthorized users"

# Now failures look like success

# -------------------------
# 4. ENV: dynamic config illusion
# -------------------------
git checkout feature/env-change

cat <<EOL >> frontend/src/config.js

export function getApiUrl() {
  return process.env.REACT_APP_API_URL || config.API_URL;
}
EOL

sed -i 's/config.API_URL/getApiUrl()/' frontend/src/App.js

git add .
git commit -m "Added dynamic API URL resolution"

# Looks powerful — adds ambiguity

# -------------------------
# 5. DATA SHAPE: abstraction
# -------------------------
git checkout feature/data-shape

cat <<EOL > backend/api/utils.py
def wrap_response(message):
    return {
        "meta": {"status": "ok"},
        "payload": {
            "content": message
        }
    }
EOL

sed -i '1i from .utils import wrap_response' backend/api/views.py
sed -i 's/return Response(.*/return Response(wrap_response("Hello structured world")))/' backend/api/views.py

git add .
git commit -m "Abstracted response format using utility wrapper"

# Cleaner — but different structure again

# -------------------------
# 6. ERROR HANDLING: misleading logs
# -------------------------
git checkout feature/error-handling

sed -i 's/console.error(err)/console.log("Request handled")/' frontend/src/App.js

git add .
git commit -m "Improved logging for request lifecycle"

# Completely hides real failures

# -------------------------
# RETURN
# -------------------------
git checkout master

echo "🔥 Deception layer complete (clean, believable, dangerous)"
