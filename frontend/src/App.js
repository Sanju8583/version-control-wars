import { getApiUrl } from "./config";
import config from "./config";
import React, { useEffect, useState } from "react";
import axios from "axios";

function App() {
  const [msg, setMsg] = useState("");

  useEffect(() => {
    axios.get("${getApiUrl()}hello/")
      .then(res => setMsg(res.data.message))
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
