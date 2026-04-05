export function extractMessage(data) {
  try {
    if (data.message) return data.message;

    if (data.data?.message) return data.data.message;

    if (data.payload?.user?.message) return data.payload.user.message;

    if (data.payload?.content) return data.payload.content; // THIS is the current truth

    return "Unknown format";
  } catch {
    return "Parsing error";
  }
}