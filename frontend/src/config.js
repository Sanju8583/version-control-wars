const config = {
  API_URL: "http://localhost:8000/api/"
};

export default config;

export function getApiUrl() {
  return process.env.REACT_APP_API_URL || config.API_URL;
}
