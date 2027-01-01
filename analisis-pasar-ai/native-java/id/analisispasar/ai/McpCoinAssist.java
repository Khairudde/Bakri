package id.analisispasar.ai;

import android.content.Context;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Ambil catatan MCP untuk membantu analisis koin pada rencana statis.
 * Gagal MCP tidak menahan rencana. URL kosong dilewati.
 */
public final class McpCoinAssist {
    private static final int TIMEOUT_MS = 8000;
    private static final int MAX_NOTE = 1800;

    private McpCoinAssist() {}

    public static void attach(Context context, JSONObject plan) {
        if (plan == null) return;
        try {
            String existing = plan.optString("mcpNote", "").trim();
            if (!existing.isEmpty()) return;
            JSONObject settings = loadSettings(context);
            String note = analyze(settings, plan.optString("symbol", ""));
            if (note != null && !note.trim().isEmpty()) plan.put("mcpNote", note.trim());
        } catch (Exception unused) {
        }
    }

    static JSONObject loadSettings(Context context) {
        try {
            String raw = MarketMonitorStore.prefs(context).getString("aiSettings", "{}");
            if (raw == null || raw.trim().isEmpty()) return new JSONObject();
            return new JSONObject(raw);
        } catch (Exception unused) {
            return new JSONObject();
        }
    }

    public static String noteOf(JSONObject plan) {
        if (plan == null) return "";
        return plan.optString("mcpNote", "").trim();
    }

    public static String analyze(JSONObject settings, String symbol) {
        if (settings == null) return "";
        String url = settings.optString("mcpServerUrl", "").trim();
        if (url.isEmpty() || symbol == null || symbol.trim().isEmpty()) return "";
        if (!url.startsWith("https://")) return "MCP harus memakai URL https.";
        String token = settings.optString("mcpToken", "").trim();
        try {
            Session session = new Session();
            JSONObject init = rpc(url, token, session, 1, "initialize", initParams());
            if (init == null) return "MCP tidak merespons.";
            notifyInitialized(url, token, session);
            JSONObject listed = rpc(url, token, session, 2, "tools/list", new JSONObject());
            JSONArray tools = listed == null ? null : listed.optJSONObject("result") == null
                    ? null
                    : listed.optJSONObject("result").optJSONArray("tools");
            if (tools == null || tools.length() == 0) return "MCP terhubung, tetapi tidak ada alat analisis.";
            List<JSONObject> chosen = pickTools(tools);
            if (chosen.isEmpty()) return "MCP terhubung, tetapi tidak ada alat yang cocok untuk koin.";
            StringBuilder out = new StringBuilder();
            int id = 3;
            for (int i = 0; i < chosen.size(); i++) {
                JSONObject tool = chosen.get(i);
                String name = tool.optString("name", "").trim();
                if (name.isEmpty()) continue;
                JSONObject params = new JSONObject();
                params.put("name", name);
                params.put("arguments", toolArgs(tool.optJSONObject("inputSchema"), symbol.trim()));
                JSONObject called = rpc(url, token, session, id++, "tools/call", params);
                String text = toolText(called);
                if (text.isEmpty()) continue;
                if (out.length() > 0) out.append("\n");
                out.append(name).append(": ").append(text);
                if (out.length() >= MAX_NOTE) break;
            }
            String note = out.toString().trim();
            if (note.isEmpty()) return "MCP tidak mengembalikan analisis koin.";
            if (note.length() > MAX_NOTE) note = note.substring(0, MAX_NOTE);
            return note;
        } catch (Exception unused) {
            return "MCP gagal dihubungi.";
        }
    }

    private static JSONObject initParams() throws Exception {
        JSONObject params = new JSONObject();
        params.put("protocolVersion", "2024-11-05");
        params.put("capabilities", new JSONObject());
        JSONObject client = new JSONObject();
        client.put("name", "Analisis Pasar AI");
        client.put("version", "2.12.22");
        params.put("clientInfo", client);
        return params;
    }

    private static List<JSONObject> pickTools(JSONArray tools) {
        List<JSONObject> matched = new ArrayList<JSONObject>();
        List<JSONObject> withSymbol = new ArrayList<JSONObject>();
        for (int i = 0; i < tools.length(); i++) {
            JSONObject tool = tools.optJSONObject(i);
            if (tool == null) continue;
            String blob = (tool.optString("name", "") + " " + tool.optString("description", "")).toLowerCase(Locale.US);
            boolean relevant = blob.contains("analy") || blob.contains("coin") || blob.contains("crypto")
                    || blob.contains("market") || blob.contains("quote") || blob.contains("price")
                    || blob.contains("news") || blob.contains("ticker") || blob.contains("symbol")
                    || blob.contains("chart") || blob.contains("koin") || blob.contains("pasar");
            if (relevant) matched.add(tool);
            else if (hasSymbolArg(tool.optJSONObject("inputSchema"))) withSymbol.add(tool);
        }
        List<JSONObject> chosen = matched.isEmpty() ? withSymbol : matched;
        if (chosen.isEmpty() && tools.length() <= 3) {
            for (int i = 0; i < tools.length(); i++) {
                JSONObject tool = tools.optJSONObject(i);
                if (tool != null) chosen.add(tool);
            }
        }
        if (chosen.size() > 3) return chosen.subList(0, 3);
        return chosen;
    }

    private static boolean hasSymbolArg(JSONObject schema) {
        if (schema == null) return false;
        JSONObject props = schema.optJSONObject("properties");
        if (props == null) return false;
        Iterator<String> keys = props.keys();
        while (keys.hasNext()) {
            if (symbolKey(keys.next())) return true;
        }
        return false;
    }

    private static JSONObject toolArgs(JSONObject schema, String symbol) throws Exception {
        JSONObject args = new JSONObject();
        JSONObject props = schema == null ? null : schema.optJSONObject("properties");
        if (props != null) {
            Iterator<String> keys = props.keys();
            while (keys.hasNext()) {
                String key = keys.next();
                if (symbolKey(key)) args.put(key, symbol);
            }
        }
        if (args.length() == 0 && schema != null) {
            JSONArray required = schema.optJSONArray("required");
            if (required != null && required.length() == 1) args.put(required.optString(0), symbol);
        }
        if (args.length() == 0) args.put("symbol", symbol);
        return args;
    }

    private static boolean symbolKey(String key) {
        String n = key == null ? "" : key.trim().toLowerCase(Locale.US);
        return "symbol".equals(n) || "coin".equals(n) || "asset".equals(n) || "pair".equals(n)
                || "ticker".equals(n) || "query".equals(n) || "q".equals(n) || "instrument".equals(n)
                || "market".equals(n) || "koin".equals(n);
    }

    private static String toolText(JSONObject response) {
        if (response == null) return "";
        JSONObject result = response.optJSONObject("result");
        if (result == null) return "";
        JSONArray content = result.optJSONArray("content");
        if (content == null) return result.toString();
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < content.length(); i++) {
            JSONObject item = content.optJSONObject(i);
            if (item == null) continue;
            String text = item.optString("text", "").trim();
            if (text.isEmpty()) continue;
            if (out.length() > 0) out.append(" ");
            out.append(text);
        }
        return out.toString().trim();
    }

    private static void notifyInitialized(String url, String token, Session session) {
        try {
            JSONObject body = new JSONObject();
            body.put("jsonrpc", "2.0");
            body.put("method", "notifications/initialized");
            post(url, token, session, body.toString());
        } catch (Exception unused) {
        }
    }

    private static JSONObject rpc(String url, String token, Session session, int id, String method, JSONObject params)
            throws Exception {
        JSONObject body = new JSONObject();
        body.put("jsonrpc", "2.0");
        body.put("id", id);
        body.put("method", method);
        body.put("params", params == null ? new JSONObject() : params);
        String raw = post(url, token, session, body.toString());
        return parseRpc(raw);
    }

    private static JSONObject parseRpc(String raw) {
        if (raw == null) return null;
        String text = raw.trim();
        if (text.startsWith("{")) {
            try {
                return new JSONObject(text);
            } catch (Exception unused) {
                return null;
            }
        }
        JSONObject last = null;
        String[] lines = text.split("\n");
        for (int i = 0; i < lines.length; i++) {
            String line = lines[i].trim();
            if (!line.startsWith("data:")) continue;
            String payload = line.substring(5).trim();
            if (!payload.startsWith("{")) continue;
            try {
                last = new JSONObject(payload);
            } catch (Exception unused) {
            }
        }
        return last;
    }

    private static String post(String url, String token, Session session, String body) throws Exception {
        HttpURLConnection conn = (HttpURLConnection) new URL(url).openConnection();
        conn.setConnectTimeout(TIMEOUT_MS);
        conn.setReadTimeout(TIMEOUT_MS);
        conn.setRequestMethod("POST");
        conn.setDoOutput(true);
        conn.setRequestProperty("Content-Type", "application/json");
        conn.setRequestProperty("Accept", "application/json, text/event-stream");
        if (token != null && !token.isEmpty()) conn.setRequestProperty("Authorization", "Bearer " + token);
        if (session.id != null && !session.id.isEmpty()) conn.setRequestProperty("Mcp-Session-Id", session.id);
        byte[] bytes = body.getBytes(StandardCharsets.UTF_8);
        conn.setFixedLengthStreamingMode(bytes.length);
        OutputStream out = conn.getOutputStream();
        out.write(bytes);
        out.close();
        int code = conn.getResponseCode();
        String nextSession = conn.getHeaderField("Mcp-Session-Id");
        if (nextSession != null && !nextSession.trim().isEmpty()) session.id = nextSession.trim();
        InputStream stream = code >= 400 ? conn.getErrorStream() : conn.getInputStream();
        String raw = readAll(stream);
        conn.disconnect();
        if (code < 200 || code >= 300) throw new IllegalStateException("HTTP " + code);
        return raw;
    }

    private static String readAll(InputStream stream) throws Exception {
        if (stream == null) return "";
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buf = new byte[4096];
        int n;
        while ((n = stream.read(buf)) >= 0) out.write(buf, 0, n);
        stream.close();
        return new String(out.toByteArray(), StandardCharsets.UTF_8);
    }

    private static final class Session {
        String id = "";
    }
}
