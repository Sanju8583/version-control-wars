import { extractMessage } from "./utils/parser";
import React, { useEffect, useState } from "react";
import axios from "axios";
import "./App.css";

function App() {
  const [msg, setMsg] = useState("");
  const [clicks, setClicks] = useState(0);

  useEffect(() => {
    axios.get("http://127.0.0.1:8000/api/hello/")
      .then(res => setMsg(extractMessage(res.data)))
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
