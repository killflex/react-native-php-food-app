import { API_BASE } from "../config/api";

export async function postJSON(path, body, token = null) {
  try {
    const headers = { "Content-Type": "application/json" };
    if (token) headers["Authorization"] = `Bearer ${token}`;

    const res = await fetch(`${API_BASE}/${path}`, {
      method: "POST",
      headers,
      body: JSON.stringify(body),
    });
    const text = await res.text();
    try {
      return JSON.parse(text);
    } catch (e) {
      console.error("Invalid JSON response:", text.substring(0, 500));
      return {
        success: false,
        message: "Server returned invalid response. Check console for details.",
      };
    }
  } catch (error) {
    console.error("API Error:", error);
    return { success: false, message: error.message };
  }
}

export async function getJSON(path, token = null) {
  try {
    const headers = { "Content-Type": "application/json" };
    if (token) headers["Authorization"] = `Bearer ${token}`;

    const res = await fetch(`${API_BASE}/${path}`, { method: "GET", headers });
    const text = await res.text();
    try {
      return JSON.parse(text);
    } catch (e) {
      console.error("Invalid JSON response:", text.substring(0, 500));
      return {
        success: false,
        message: "Server returned invalid response. Check console for details.",
      };
    }
  } catch (error) {
    console.error("API Error:", error);
    return { success: false, message: error.message };
  }
}
