#!/bin/bash

set -e

echo "🌿 Creating divergence branches..."

# -------------------------
# Branch 1: API CHANGE
# -------------------------
git checkout -b feature/api-change

cat <<EOL > backend/api/views.py
from rest_framework.decorators import api_view
from rest_framework.response import Response

@api_view(['GET'])
def hello(request):
    return Response({"status": "ok", "data": {"message": "Hello from Django"}})
EOL

git add .
git commit -m "API response structure updated (status + data wrapper)"

# -------------------------
# Branch 2: FRONTEND FORMAT
# -------------------------
git checkout master
git checkout -b feature/frontend-format

cat <<EOL > frontend/src/App.js
import React, { useEffect, useState } from "react";
import axios from "axios";

function App() {
  const [msg, setMsg] = useState("");

  useEffect(() => {
    axios.get("http://127.0.0.1:8000/api/hello/")
      .then(res => setMsg(res.data.data.message))
      .catch(err => console.error(err));
  }, []);

  return (
    <div>
      <h1>Version Control Wars</h1>
      <p>{msg}</p>
    </div>
  );
}

export default App;
EOL

git add .
git commit -m "Frontend expects nested API response"

# -------------------------
# Branch 3: AUTH LAYER
# -------------------------
git checkout master
git checkout -b feature/auth-layer

cat <<EOL > backend/api/views.py
from rest_framework.decorators import api_view
from rest_framework.response import Response

@api_view(['GET'])
def hello(request):
    token = request.headers.get("Authorization")

    if token != "secret":
        return Response({"error": "Unauthorized"}, status=403)

    return Response({"message": "Hello Secure World"})
EOL

git add .
git commit -m "Added basic auth check (header-based)"

# -------------------------
# Branch 4: ENV CHANGE
# -------------------------
git checkout master
git checkout -b feature/env-change

cat <<EOL > frontend/src/config.js
const config = {
  API_URL: "http://localhost:8000/api/"
};

export default config;
EOL

# Modify App.js to use config
sed -i '1i import config from "./config";' frontend/src/App.js
sed -i 's|http://127.0.0.1:8000/api/hello/|${config.API_URL}hello/|' frontend/src/App.js

git add .
git commit -m "Moved API URL to config file"

# -------------------------
# Branch 5: DATA SHAPE
# -------------------------
git checkout master
git checkout -b feature/data-shape

cat <<EOL > backend/api/views.py
from rest_framework.decorators import api_view
from rest_framework.response import Response

@api_view(['GET'])
def hello(request):
    return Response({
        "meta": {"version": 1},
        "payload": {
            "user": {
                "message": "Hello from deep structure"
            }
        }
    })
EOL

git add .
git commit -m "Deeply nested response structure added"

# -------------------------
# Branch 6: ERROR HANDLING
# -------------------------
git checkout master
git checkout -b feature/error-handling

cat <<EOL > frontend/src/App.js
import React, { useEffect, useState } from "react";
import axios from "axios";

function App() {
  const [msg, setMsg] = useState("");

  useEffect(() => {
    axios.get("http://127.0.0.1:8000/api/hello/")
      .then(res => setMsg(res.data.message))
      .catch(err => {}); // silently ignore
  }, []);

  return (
    <div>
      <h1>Version Control Wars</h1>
      <p>{msg || "Loading..."}</p>
    </div>
  );
}

export default App;
EOL

git add .
git commit -m "Silent error handling added"

# -------------------------
# BACK TO MASTER
# -------------------------
git checkout master

echo "✅ All branches created successfully!"
