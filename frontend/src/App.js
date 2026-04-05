
import { extractMessage } from "./utils/parser";
import { getApiUrl } from "./config";

import React, { useEffect, useState } from "react";
import axios from "axios";
import "./App.css";

function App() {
  const [msg, setMsg] = useState("");
  const [clicks, setClicks] = useState(0);

  useEffect(() => {

    axios.get("http://127.0.0.1:8000/api/hello/")
      .then(res => setMsg(extractMessage(res.data)))

    axios.get(getApiUrl() + "hello/")
      .then(res => setMsg(res.data.message))

      .catch(err => console.log("Request handled"));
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
            {"FLAG{git_mastermind_illusion}"}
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
