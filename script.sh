#!/bin/bash

set -e

echo "🎨 Enhancing UI and embedding hidden flag..."

# -------------------------
# STYLE (Clean + modern)
# -------------------------
cat <<EOL > frontend/src/App.css
body {
  margin: 0;
  font-family: 'Segoe UI', sans-serif;
  background: linear-gradient(135deg, #1e1e2f, #2b2b45);
  color: #ffffff;
}

.container {
  text-align: center;
  padding-top: 100px;
}

.card {
  background: rgba(255, 255, 255, 0.05);
  padding: 40px;
  border-radius: 16px;
  width: 400px;
  margin: auto;
  box-shadow: 0 0 30px rgba(0,0,0,0.3);
  backdrop-filter: blur(10px);
}

h1 {
  font-size: 32px;
  margin-bottom: 10px;
}

.message {
  font-size: 20px;
  margin-top: 20px;
  color: #00ffcc;
}

.footer {
  margin-top: 30px;
  font-size: 12px;
  opacity: 0.5;
}
EOL

# -------------------------
# APP UI + FLAG
# -------------------------
cat <<EOL > frontend/src/App.js
import React, { useEffect, useState } from "react";
import axios from "axios";
import "./App.css";

function App() {
  const [msg, setMsg] = useState("");
  const [clicks, setClicks] = useState(0);

  useEffect(() => {
    axios.get("http://127.0.0.1:8000/api/hello/")
      .then(res => setMsg(res.data.message))
      .catch(err => console.error(err));
  }, []);

  const handleClick = () => {
    setClicks(clicks + 1);
  };

  return (
    <div className="container">
      <div className="card" onClick={handleClick}>
        <h1>Version Control Wars</h1>
        <p className="message">{msg || "Loading..."}</p>

        {/* Hidden flag trigger */}
        {clicks === 7 && (
          <div style={{ display: "none" }}>
            FLAG{git_mastermind_illusion}
          </div>
        )}

        <div className="footer">
          System status: stable
        </div>
      </div>
    </div>
  );
}

export default App;
EOL

# -------------------------
# GIT COMMIT
# -------------------------
git add .
git commit -m "UI enhancement + subtle interactive behavior"

echo "✅ UI upgraded and flag embedded!"
