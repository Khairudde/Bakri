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
 * MCP di dalam aplikasi untuk analisis koin pada rencana statis.
 * URL MCP luar opsional. Tanpa URL, MCP bawaan memakai data pasar aplikasi dan AI di Pengaturan.
 * Gagal MCP tidak menahan rencana.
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
            if (!McpLocalServer.diminta(context)) return;
            McpLocalServer.start(context);
            String note = analyze(context, settings, plan.optString("symbol", ""));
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
        return analyze(null, settings, symbol);
    }

    public static String analyze(Context context, JSONObject settings, String symbol) {
        if (settings == null) settings = new JSONObject();
        if (symbol == null || symbol.trim().isEmpty()) return "";
        return analyzeLocal(context, settings, symbol.trim());
    }

    static String analyzeLocal(Context context, JSONObject settings, String symbol) {
        try {
            Session session = new Session();
            JSONObject init = localRpc(context, settings, session, 1, "initialize", initParams());
            if (init == null) return marketFallback(context, symbol);
            localNotify(context, settings, session);
            JSONObject listed = localRpc(context, settings, session, 2, "tools/list", new JSONObject());
            JSONArray tools = listed == null ? null : listed.optJSONObject("result") == null
                    ? null
                    : listed.optJSONObject("result").optJSONArray("tools");
            if (tools == null || tools.length() == 0) return marketFallback(context, symbol);
            List<JSONObject> chosen = pickTools(tools);
            if (chosen.isEmpty()) return marketFallback(context, symbol);
            StringBuilder out = new StringBuilder();
            int id = 3;
            for (int i = 0; i < chosen.size(); i++) {
                JSONObject tool = chosen.get(i);
                String name = tool.optString("name", "").trim();
                if (name.isEmpty()) continue;
                JSONObject params = new JSONObject();
                params.put("name", name);
                params.put("arguments", toolArgs(tool.optJSONObject("inputSchema"), symbol));
                JSONObject called = localRpc(context, settings, session, id++, "tools/call", params);
                String text = toolText(called);
                if (text.isEmpty()) continue;
                if (out.length() > 0) out.append("\n");
                out.append(name).append(": ").append(text);
                if (out.length() >= MAX_NOTE) break;
            }
            String note = out.toString().trim();
            if (note.isEmpty()) return marketFallback(context, symbol);
            if (note.length() > MAX_NOTE) note = note.substring(0, MAX_NOTE);
            return note;
        } catch (Exception unused) {
            return marketFallback(context, symbol);
        }
    }

    static String analyzeRemote(JSONObject settings, String symbol) {
        String url = settings.optString("mcpServerUrl", "").trim();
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
                params.put("arguments", toolArgs(tool.optJSONObject("inputSchema"), symbol));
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

    static String joinNotes(String local, String remote) {
        String a = local == null ? "" : local.trim();
        String b = remote == null ? "" : remote.trim();
        if (a.isEmpty()) return b;
        if (b.isEmpty()) return a;
        String joined = a + "\nMCP luar: " + b;
        if (joined.length() > MAX_NOTE) joined = joined.substring(0, MAX_NOTE);
        return joined;
    }

    private static JSONObject localRpc(
            Context context, JSONObject settings, Session session, int id, String method, JSONObject params)
            throws Exception {
        JSONObject body = new JSONObject();
        body.put("jsonrpc", "2.0");
        body.put("id", id);
        body.put("method", method);
        body.put("params", params == null ? new JSONObject() : params);
        return handleLocal(context, settings, body);
    }

    private static void localNotify(Context context, JSONObject settings, Session session) {
        try {
            JSONObject body = new JSONObject();
            body.put("jsonrpc", "2.0");
            body.put("method", "notifications/initialized");
            handleLocal(context, settings, body);
        } catch (Exception unused) {
        }
        if (session != null && (session.id == null || session.id.isEmpty())) session.id = "bawaan";
    }

    public static JSONObject handleLocal(Context context, JSONObject settings, JSONObject rpc) throws Exception {
        if (rpc == null) return null;
        String method = rpc.optString("method", "");
        Object id = rpc.has("id") ? rpc.opt("id") : JSONObject.NULL;
        if ("initialize".equals(method)) {
            JSONObject result = new JSONObject();
            result.put("protocolVersion", "2024-11-05");
            result.put("capabilities", new JSONObject().put("tools", new JSONObject()));
            JSONObject server = new JSONObject();
            server.put("name", "Analisis Pasar AI MCP");
            server.put("version", "2.12.37");
            result.put("serverInfo", server);
            result.put("instructions", instruksiMcpRencanaStatis());
            return rpcResult(id, result);
        }
        if ("notifications/initialized".equals(method)) return new JSONObject();
        if ("tools/list".equals(method)) {
            JSONObject result = new JSONObject();
            result.put("tools", localTools());
            return rpcResult(id, result);
        }
        if ("tools/call".equals(method)) {
            JSONObject params = rpc.optJSONObject("params");
            String name = params == null ? "" : params.optString("name", "").trim();
            JSONObject args = params == null ? null : params.optJSONObject("arguments");
            String symbol = symbolFromArgs(args);
            String text;
            if ("data_pasar_koin".equals(name)) text = dataPasarKoin(context, symbol);
            else if ("analisis_koin".equals(name)) text = analisisKoin(context, settings, symbol);
            else if ("daftar_koin_broker".equals(name)) text = daftarKoinBroker(context);
            else if ("harga_live".equals(name)) text = hargaLive(context, symbol);
            else if ("nilai_sinyal".equals(name)) text = nilaiSinyalTeks(context, settings, args);
            else if ("titip_rencana_pendamping".equals(name)) text = titipRencanaPendamping(context, args);
            else if ("daftar_rencana_pendamping".equals(name)) text = PendampingRencana.bacaLokal(context).toString();
            else text = "Alat MCP tidak dikenal.";
            JSONObject contentItem = new JSONObject();
            contentItem.put("type", "text");
            contentItem.put("text", text);
            JSONArray content = new JSONArray();
            content.put(contentItem);
            JSONObject result = new JSONObject();
            result.put("content", content);
            return rpcResult(id, result);
        }
        JSONObject error = new JSONObject();
        error.put("code", -32601);
        error.put("message", "Metode tidak dikenal");
        JSONObject out = new JSONObject();
        out.put("jsonrpc", "2.0");
        out.put("id", id);
        out.put("error", error);
        return out;
    }

    private static JSONObject rpcResult(Object id, JSONObject result) throws Exception {
        JSONObject out = new JSONObject();
        out.put("jsonrpc", "2.0");
        out.put("id", id);
        out.put("result", result);
        return out;
    }

    static JSONArray localTools() throws Exception {
        JSONArray tools = new JSONArray();
        tools.put(toolDef(
                "data_pasar_koin",
                "Ambil data pasar koin dari aplikasi: harga dan candle.",
                true));
        tools.put(toolDef(
                "analisis_koin",
                "Analisis pasar koin memakai data pasar aplikasi dan AI di Pengaturan.",
                true));
        tools.put(toolDef(
                "daftar_koin_broker",
                "Daftar koin broker yang sedang dipilih. Tiap broker punya daftar sendiri.",
                false));
        tools.put(toolDef(
                "harga_live",
                "Cek harga live satu koin dari broker yang sedang dipilih.",
                true));
        tools.put(toolDefSinyal());
        tools.put(toolDefPendamping());
        tools.put(toolDef(
                "daftar_rencana_pendamping",
                "Baca rencana statis yang dititipkan AI Pendamping. Server ini tidak mengirim notifikasi.",
                false));
        return tools;
    }

    private static JSONObject toolDefPendamping() throws Exception {
        JSONObject tool = new JSONObject();
        tool.put("name", "titip_rencana_pendamping");
        tool.put("description", "Titipkan rencana statis dari AI Pendamping. Jangan mengarang sinyal. R:R ke TP1 minimal 1,80. Notifikasi tetap dari aplikasi Android.");
        JSONObject schema = new JSONObject();
        schema.put("type", "object");
        JSONObject props = new JSONObject();
        props.put("rencana", new JSONObject().put("type", "array"));
        schema.put("properties", props);
        tool.put("inputSchema", schema);
        return tool;
    }

    static String titipRencanaPendamping(Context context, JSONObject args) {
        try {
            JSONObject payload = PendampingRencana.rapikan(args == null ? new JSONObject() : args);
            PendampingRencana.simpanLokal(context, payload);
            return payload.toString();
        } catch (Exception unused) {
            return "Rencana pendamping tidak tersimpan. Data kurang tidak dikarang.";
        }
    }

    private static JSONObject toolDefSinyal() throws Exception {
        JSONObject tool = new JSONObject();
        tool.put("name", "nilai_sinyal");
        tool.put("description", "Wajib ikut membuat sinyal statis. Jangan mengarang sinyal. Pakai hanya candle, harga, dan data yang benar-benar ada. Jika data kurang atau tidak cocok, jangan buat rencana. Scan koin broker, cek harga live dan candle berjalan, tolak jebakan, dan jika peluang asli susun entry, SL, dan TP dari struktur candle metode. R:R ke TP1 minimal 1,80. Jangan menyalin level live.");
        JSONObject schema = new JSONObject();
        schema.put("type", "object");
        JSONObject props = new JSONObject();
        props.put("symbol", new JSONObject().put("type", "string"));
        props.put("bias", new JSONObject().put("type", "string"));
        props.put("method", new JSONObject().put("type", "string"));
        props.put("livePrice", new JSONObject().put("type", "number"));
        schema.put("properties", props);
        schema.put("required", new JSONArray().put("symbol"));
        tool.put("inputSchema", schema);
        return tool;
    }

    private static JSONObject toolDef(String name, String description, boolean symbolRequired) throws Exception {
        JSONObject tool = new JSONObject();
        tool.put("name", name);
        tool.put("description", description);
        JSONObject schema = new JSONObject();
        schema.put("type", "object");
        JSONObject props = new JSONObject();
        props.put("symbol", new JSONObject().put("type", "string"));
        schema.put("properties", props);
        if (symbolRequired) schema.put("required", new JSONArray().put("symbol"));
        tool.put("inputSchema", schema);
        return tool;
    }

    static String symbolFromArgs(JSONObject args) {
        if (args == null) return "";
        String[] keys = {"symbol", "coin", "asset", "pair", "ticker", "query", "q", "instrument", "market", "koin"};
        for (int i = 0; i < keys.length; i++) {
            String value = args.optString(keys[i], "").trim();
            if (!value.isEmpty()) return value;
        }
        return "";
    }

    static String dataPasarKoin(Context context, String symbol) {
        if (symbol == null || symbol.trim().isEmpty()) return "Simbol koin kosong.";
        try {
            JSONObject asset = findAsset(context, symbol.trim());
            List<SignalEngine.Candle> candles = loadMarketCandles(context, asset);
            return summarizeMarket(symbol.trim(), candles);
        } catch (Exception unused) {
            return "Data pasar " + symbol.trim() + " belum tersedia.";
        }
    }

    static String analisisKoin(Context context, JSONObject settings, String symbol) {
        String market = dataPasarKoin(context, symbol);
        if (settings == null || !AiPlanGate.hasKey(settings)) {
            return market + " Isi kunci AI di Pengaturan agar MCP bawaan menulis analisis koin.";
        }
        try {
            String prompt = "Anda analis pasar. Tulis analisis singkat koin dalam Bahasa Indonesia. "
                    + "Pakai hanya data pasar di bawah. Jangan menjanjikan akurasi atau keuntungan. Jangan memakai HTML. "
                    + "Sebut bias, struktur, dan risiko untuk rencana statis. Ini bukan nasihat keuangan.\n"
                    + "Koin: " + symbol + "\n"
                    + market;
            String provider = settings.optString("provider", "openai");
            String text;
            if ("gemini".equals(provider)) {
                text = AiPlanGate.callGemini(settings.optString("geminiKey", "").trim(), prompt);
            } else {
                text = AiPlanGate.callOpenAiCompatible(settings, prompt);
            }
            if (text == null || text.trim().isEmpty()) return market;
            String note = text.trim();
            if (note.length() > MAX_NOTE) note = note.substring(0, MAX_NOTE);
            return note;
        } catch (Exception unused) {
            return market;
        }
    }

    static String marketFallback(Context context, String symbol) {
        String market = dataPasarKoin(context, symbol);
        if (market == null || market.trim().isEmpty()) return "";
        return market.trim();
    }

    static JSONObject findAsset(Context context, String symbol) throws Exception {
        String want = symbol == null ? "" : symbol.trim();
        if (context != null) {
            try {
                JSONObject config = MarketMonitorStore.loadConfig(context);
                JSONArray assets = config == null ? null : config.optJSONArray("assets");
                if (assets != null) {
                    for (int i = 0; i < assets.length(); i++) {
                        JSONObject asset = assets.optJSONObject(i);
                        if (asset == null) continue;
                        if (assetMatches(asset, want)) return asset;
                    }
                }
            } catch (Exception unused) {
            }
        }
        JSONObject fallback = new JSONObject();
        String base = want.toUpperCase(Locale.US)
                .replace("/USD", "")
                .replace("USDT", "")
                .replace("/", "")
                .replace("-USD", "");
        fallback.put("id", base.toLowerCase(Locale.US) + "-usd");
        fallback.put("symbol", want);
        fallback.put("category", "crypto");
        fallback.put("yahoo", base + "-USD");
        fallback.put("binanceSymbol", base + "USDT");
        fallback.put("decimals", 2);
        return fallback;
    }

    static boolean assetMatches(JSONObject asset, String symbol) {
        if (asset == null || symbol == null) return false;
        String want = symbol.trim().toUpperCase(Locale.US);
        String compact = want.replace("/", "").replace("-", "");
        String[] keys = {"symbol", "id", "yahoo", "binanceSymbol"};
        for (int i = 0; i < keys.length; i++) {
            String value = asset.optString(keys[i], "").trim().toUpperCase(Locale.US);
            if (value.isEmpty()) continue;
            if (value.equals(want) || value.replace("/", "").replace("-", "").equals(compact)) return true;
        }
        return false;
    }

    static String timeframeMetode(String method) {
        if ("scalping".equals(method)) return "5m";
        if ("swing".equals(method)) return "4h";
        return "1h";
    }

    static List<SignalEngine.Candle> candleBerjalan(List<SignalEngine.Candle> candles, double live) {
        if (candles == null || candles.isEmpty() || !(live > 0)) return candles;
        SignalEngine.Candle last = candles.get(candles.size() - 1);
        List<SignalEngine.Candle> next = new ArrayList<SignalEngine.Candle>(candles);
        next.set(next.size() - 1, new SignalEngine.Candle(
                last.open,
                Math.max(last.high, live),
                Math.min(last.low, live),
                live));
        return next;
    }

    static List<SignalEngine.Candle> loadMarketCandles(Context context, JSONObject asset) throws Exception {
        return loadMarketCandles(context, asset, "1h");
    }

    static List<SignalEngine.Candle> loadMarketCandles(Context context, JSONObject asset, String interval) throws Exception {
        if (context != null && asset != null) {
            try {
                List<SignalEngine.Candle> candles = MarketScanner.loadCandles(context, asset, interval == null ? "1h" : interval);
                if (candles != null && !candles.isEmpty()) return candles;
            } catch (Exception unused) {
            }
        }
        String binance = asset == null ? "" : asset.optString("binanceSymbol", "").trim();
        if (binance.isEmpty() && asset != null) {
            String yahoo = asset.optString("yahoo", "");
            if (yahoo.endsWith("-USD")) binance = yahoo.replace("-USD", "") + "USDT";
        }
        if (binance.isEmpty()) throw new IllegalStateException("simbol pasar kosong");
        return fetchBinanceHour(binance);
    }

    static List<SignalEngine.Candle> fetchBinanceHour(String symbol) throws Exception {
        HttpURLConnection conn = (HttpURLConnection) new URL(
                "https://data-api.binance.vision/api/v3/klines?symbol=" + symbol + "&interval=1h&limit=48")
                .openConnection();
        conn.setConnectTimeout(TIMEOUT_MS);
        conn.setReadTimeout(TIMEOUT_MS);
        conn.setRequestMethod("GET");
        InputStream stream = conn.getInputStream();
        String raw = readAll(stream);
        conn.disconnect();
        JSONArray rows = new JSONArray(raw);
        List<SignalEngine.Candle> candles = new ArrayList<SignalEngine.Candle>();
        for (int i = 0; i < rows.length(); i++) {
            JSONArray row = rows.getJSONArray(i);
            candles.add(new SignalEngine.Candle(row.getDouble(1), row.getDouble(2), row.getDouble(3), row.getDouble(4)));
        }
        if (candles.isEmpty()) throw new IllegalStateException("candle kosong");
        return candles;
    }

    static String summarizeMarket(String symbol, List<SignalEngine.Candle> candles) {
        if (candles == null || candles.isEmpty()) return "Data pasar " + symbol + " belum tersedia.";
        SignalEngine.Candle last = candles.get(candles.size() - 1);
        SignalEngine.Candle first = candles.get(0);
        double change = first.close == 0 ? 0 : ((last.close - first.close) / first.close) * 100.0;
        StringBuilder recent = new StringBuilder();
        int start = Math.max(0, candles.size() - 8);
        for (int i = start; i < candles.size(); i++) {
            SignalEngine.Candle c = candles.get(i);
            if (c == null) continue;
            if (recent.length() > 0) recent.append(" | ");
            recent.append(c.open).append('/').append(c.high).append('/').append(c.low).append('/').append(c.close);
        }
        return "Data pasar " + symbol + ": harga " + last.close
                + ", perubahan " + String.format(Locale.US, "%.2f", change) + "% dari " + candles.size()
                + " candle 1H. Candle terakhir (open/high/low/close): " + recent + ".";
    }

    private static JSONObject initParams() throws Exception {
        JSONObject params = new JSONObject();
        params.put("protocolVersion", "2024-11-05");
        params.put("capabilities", new JSONObject());
        JSONObject client = new JSONObject();
        client.put("name", "Analisis Pasar AI");
        client.put("version", "2.12.37");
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

    public static boolean mcpTerhubung(Context context, JSONObject settings) {
        try {
            if (context != null && MarketMonitorStore.prefs(context).getBoolean("mcpBawaanAktif", false)) return true;
        } catch (Exception unused) {
        }
        return settings != null && settings.optBoolean("mcpJarakJauhAktif", false);
    }

    public static JSONObject nilaiSinyal(Context context, JSONObject settings, JSONObject plan) {
        JSONObject args = new JSONObject();
        try {
            if (plan != null) {
                args.put("symbol", namaKoin(plan.optString("symbol"), plan.optString("assetId")));
                args.put("bias", plan.optString("liveBias", plan.optString("side")));
                args.put("method", plan.optString("method", "intraday"));
                args.put("livePrice", plan.optDouble("livePrice", 0));
                args.put("exchange", plan.optString("exchange"));
                args.put("marketType", plan.optString("marketType"));
            }
        } catch (Exception unused) {
        }
        JSONObject lokal = nilaiSinyalObj(context, args);
        if (settings != null && settings.optBoolean("mcpJarakJauhAktif", false)) {
            JSONObject jauh = nilaiSinyalJarak(settings, args);
            if (jauh != null && jauh.has("jebakan")) return jauh;
            return vonisTahan(new JSONObject(), "AI MCP jarak jauh belum ikut menilai sinyal. Rencana statis tidak dibuat.");
        }
        return lokal;
    }

    static String nilaiSinyalTeks(Context context, JSONObject settings, JSONObject args) {
        JSONObject vonis = nilaiSinyal(context, settings, args == null ? new JSONObject() : args);
        return vonis == null ? "{\"jebakan\":true,\"keputusan\":\"tunggu\",\"alasan\":\"MCP gagal menilai sinyal.\"}" : vonis.toString();
    }

    static JSONObject nilaiSinyalJarak(JSONObject settings, JSONObject args) {
        String url = settings == null ? "" : settings.optString("mcpJarakJauhUrl", "").trim();
        if (url.isEmpty()) return null;
        try {
            Session session = new Session();
            JSONObject init = rpc(url, "", session, 1, "initialize", initParams());
            if (init == null) return null;
            notifyInitialized(url, "", session);
            JSONObject params = new JSONObject();
            params.put("name", "nilai_sinyal");
            params.put("arguments", args == null ? new JSONObject() : args);
            JSONObject called = rpc(url, "", session, 3, "tools/call", params);
            String text = toolText(called);
            if (text.isEmpty() || text.indexOf('{') < 0) return null;
            int start = text.indexOf('{');
            int end = text.lastIndexOf('}');
            if (end <= start) return null;
            return new JSONObject(text.substring(start, end + 1));
        } catch (Exception unused) {
            return null;
        }
    }

    static JSONObject nilaiSinyalObj(Context context, JSONObject args) {
        JSONObject out = new JSONObject();
        try {
            String symbol = namaKoin(args == null ? "" : args.optString("symbol"), args == null ? "" : args.optString("assetId"));
            String bias = args == null ? "" : args.optString("bias", args.optString("liveBias", ""));
            String method = args == null ? "intraday" : args.optString("method", "intraday");
            double hinted = args == null ? 0 : args.optDouble("livePrice", 0);
            JSONObject scan = scanBroker(context, symbol);
            out.put("symbol", symbol);
            out.put("broker", scan.optString("broker"));
            out.put("marketType", scan.optString("marketType"));
            out.put("jumlahKoin", scan.optInt("jumlah"));
            if (symbol.isEmpty()) {
                return vonisTahan(out, "Nama koin kosong. Sinyal dilewati.");
            }
            if (scan.optBoolean("kripto") && !scan.optBoolean("adaDiBroker")) {
                return vonisTahan(out, "Koin tidak ada di daftar broker yang dipilih.");
            }
            JSONObject asset = findAsset(context, symbol);
            String timeframe = timeframeMetode(method);
            List<SignalEngine.Candle> candles = loadMarketCandles(context, asset, timeframe);
            double live = hinted > 0 ? hinted : hargaDariCandle(candles);
            candles = candleBerjalan(candles, live);
            out.put("hargaLive", live);
            out.put("timeframe", timeframe);
            if (!(live > 0) || candles == null || candles.isEmpty()) {
                return vonisTahan(out, "Harga live tidak tersedia. Sinyal dilewati.");
            }
            if (candles.size() < 20) {
                return vonisTahan(out, "Candle metode belum cukup. Rencana statis tidak dibuat.");
            }
            SignalEngine.Candle jalan = candles.get(candles.size() - 1);
            out.put("candleOpen", jalan.open);
            out.put("candleHigh", jalan.high);
            out.put("candleLow", jalan.low);
            out.put("candleClose", jalan.close);
            String alasan = alasanJebakan(bias, candles, live);
            if (alasan != null) return vonisTahan(out, alasan);
            JSONObject level = susunStrategi(bias, candles, live, method);
            if (level == null) return vonisTahan(out, "Strategi statis gagal disusun dari harga live.");
            out.put("jebakan", false);
            out.put("keputusan", "rilis");
            out.put("alasan", "Candle " + timeframe + " yang sedang berjalan dicek. Rencana statis disusun dari struktur candle, bukan salinan level live.");
            out.put("side", level.optString("side"));
            out.put("orderKind", level.optString("orderKind"));
            out.put("entry", level.optDouble("entry"));
            out.put("stopLoss", level.optDouble("stopLoss"));
            out.put("takeProfit1", level.optDouble("takeProfit1"));
            out.put("takeProfit2", level.optDouble("takeProfit2"));
            out.put("takeProfit3", level.optDouble("takeProfit3"));
            out.put("riskReward", level.optDouble("riskReward"));
            return out;
        } catch (Exception unused) {
            return vonisTahan(out, "MCP gagal mengecek harga live.");
        }
    }

    static JSONObject vonisTahan(JSONObject out, String alasan) {
        try {
            out.put("jebakan", true);
            out.put("keputusan", "tunggu");
            out.put("alasan", alasan);
        } catch (Exception unused) {
        }
        return out;
    }

    static String daftarKoinBroker(Context context) {
        try {
            JSONObject scan = scanBroker(context, "");
            return scan.toString();
        } catch (Exception unused) {
            return "{\"broker\":\"\",\"koin\":[]}";
        }
    }

    static String hargaLive(Context context, String symbol) {
        try {
            String nama = namaKoin(symbol, "");
            if (nama.isEmpty()) return "Nama koin kosong.";
            JSONObject scan = scanBroker(context, nama);
            if (scan.optBoolean("kripto") && !scan.optBoolean("adaDiBroker")) {
                return nama + " tidak ada di daftar broker " + scan.optString("broker") + ".";
            }
            List<SignalEngine.Candle> candles = loadMarketCandles(context, findAsset(context, nama));
            double live = hargaDariCandle(candles);
            if (!(live > 0)) return "Harga live " + nama + " belum tersedia.";
            return "Harga live " + nama + " di broker " + scan.optString("broker") + ": " + live;
        } catch (Exception unused) {
            return "Harga live " + symbol + " belum tersedia.";
        }
    }

    static JSONObject scanBroker(Context context, String symbol) throws Exception {
        JSONObject out = new JSONObject();
        JSONObject config = context == null ? new JSONObject() : MarketMonitorStore.loadConfig(context);
        if (config == null) config = new JSONObject();
        String broker = CryptoExchangeRouter.readPreferred(config);
        String market = CryptoMarketTypeRouter.readMarketType(config);
        out.put("broker", broker);
        out.put("marketType", market);
        JSONArray coins = new JSONArray();
        JSONArray assets = config.optJSONArray("assets");
        boolean ada = false;
        String want = symbol == null ? "" : symbol.trim();
        if (assets != null) {
            for (int i = 0; i < assets.length(); i++) {
                JSONObject asset = assets.optJSONObject(i);
                if (asset == null) continue;
                String category = asset.optString("category", "");
                String yahoo = asset.optString("yahoo", "");
                boolean crypto = "crypto".equals(category) || yahoo.endsWith("-USD");
                if (!crypto) continue;
                String name = namaKoin(asset.optString("symbol"), asset.optString("id"));
                if (name.isEmpty()) continue;
                coins.put(name);
                if (!want.isEmpty() && assetMatches(asset, want)) ada = true;
            }
        }
        boolean kripto = true;
        if (!want.isEmpty()) {
            JSONObject asset = findAsset(context, want);
            String category = asset.optString("category", "");
            String yahoo = asset.optString("yahoo", "");
            kripto = "crypto".equals(category) || yahoo.endsWith("-USD") || want.toUpperCase(Locale.US).contains("USD");
            if (!kripto) ada = true;
        }
        out.put("koin", coins);
        out.put("jumlah", coins.length());
        out.put("adaDiBroker", want.isEmpty() || ada || coins.length() == 0);
        out.put("kripto", kripto);
        return out;
    }

    static String alasanJebakan(String bias, List<SignalEngine.Candle> candles, double live) {
        if (!(live > 0)) return "Harga live tidak tersedia. Sinyal dilewati.";
        if (candles == null || candles.isEmpty()) return null;
        boolean jual = bias != null && bias.toUpperCase(Locale.US).contains("SELL");
        boolean beli = bias != null && bias.toUpperCase(Locale.US).contains("BUY");
        if (!jual && !beli) return "Sisi sinyal tidak jelas. Sinyal dilewati.";
        SignalEngine.Candle last = candles.get(candles.size() - 1);
        double range = last.high - last.low;
        if (range > 0) {
            double upper = last.high - Math.max(last.open, last.close);
            double lower = Math.min(last.open, last.close) - last.low;
            if (beli && upper / range >= 0.55 && last.close < last.open) {
                return "Harga live menolak naik. Sinyal BUY dinilai jebakan.";
            }
            if (jual && lower / range >= 0.55 && last.close > last.open) {
                return "Harga live menolak turun. Sinyal SELL dinilai jebakan.";
            }
        }
        if (candles.size() >= 2) {
            SignalEngine.Candle prev = candles.get(candles.size() - 2);
            if (prev.close > 0) {
                double gerak = (live - prev.close) / prev.close;
                if (beli && gerak <= -0.012) return "Harga live sudah berbalik turun. Sinyal BUY dinilai jebakan.";
                if (jual && gerak >= 0.012) return "Harga live sudah berbalik naik. Sinyal SELL dinilai jebakan.";
            }
        }
        return null;
    }

    static JSONObject susunStrategi(String bias, List<SignalEngine.Candle> candles, double live, String method) throws Exception {
        boolean jual = bias != null && bias.toUpperCase(Locale.US).contains("SELL");
        double atr = atr(candles, live);
        if (!(atr > 0) || !(live > 0)) return null;
        double entry = jual ? live + atr * 0.15 : live - atr * 0.15;
        double batasSl = "scalping".equals(method) ? 0.018 : "swing".equals(method) ? 0.10 : 0.045;
        double batasTp = "scalping".equals(method) ? 0.06 : "swing".equals(method) ? 0.32 : 0.14;
        double struktur = "scalping".equals(method) ? 1.2 : "swing".equals(method) ? 2.0 : 1.5;
        double swing = swingStruktur(candles, live, jual);
        double jarakSwing = swing > 0 ? Math.abs(entry - swing) : 0;
        double jarak = Math.max(atr * struktur, jarakSwing);
        if (jarak > entry * batasSl) return null;
        double stop = jual ? entry + jarak : entry - jarak;
        double risk = Math.abs(entry - stop);
        if (!(entry > 0 && stop > 0 && risk > 0)) return null;
        double tp1 = targetStruktur(candles, entry, risk, jual, 1.8);
        double tp2 = targetStruktur(candles, entry, risk, jual, 2.5);
        double tp3 = targetStruktur(candles, entry, risk, jual, 3.5);
        if (jual) {
            if (!(tp2 < tp1)) tp2 = entry - risk * 2.5;
            if (!(tp3 < tp2)) tp3 = entry - risk * 3.5;
        } else {
            if (!(tp2 > tp1)) tp2 = entry + risk * 2.5;
            if (!(tp3 > tp2)) tp3 = entry + risk * 3.5;
        }
        double batas = jual ? entry * (1 - batasTp) : entry * (1 + batasTp);
        if (jual ? tp3 < batas : tp3 > batas) tp3 = batas;
        if (jual ? !(tp3 < tp2 && tp2 < tp1) : !(tp3 > tp2 && tp2 > tp1)) return null;
        if (!(tp1 > 0 && tp2 > 0 && tp3 > 0)) return null;
        double riskReward = Math.abs(tp1 - entry) / risk;
        if (riskReward + 1e-8 < 1.8) return null;
        JSONObject out = new JSONObject();
        out.put("side", jual ? "short" : "long");
        out.put("orderKind", jual ? "SELL LIMIT" : "BUY LIMIT");
        out.put("entry", entry);
        out.put("stopLoss", stop);
        out.put("takeProfit1", tp1);
        out.put("takeProfit2", tp2);
        out.put("takeProfit3", tp3);
        out.put("riskReward", riskReward);
        out.put("method", method == null ? "intraday" : method);
        return out;
    }

    static String instruksiMcpRencanaStatis() {
        return "AI yang terhubung lewat MCP wajib ikut membuat sinyal statis. AI tidak boleh mengarang sinyal statis. Sinyal hanya dari candle, harga, dan data yang benar-benar ada. Jika data kurang atau tidak cocok, jangan buat rencana. Nilai candle berjalan metode scalping, intraday, atau swing. Tolak jebakan. Jika peluang asli, susun entry, SL, TP1, TP2, TP3, dan R:R dari struktur candle metode itu. Jangan menyalin level live. SL dan TP mengikuti struktur candle metode dan tidak menempel ke entry. R:R ke TP1 minimal 1,80. Alasan ditulis untuk Detail rencana.";
    }

    static double swingStruktur(List<SignalEngine.Candle> candles, double live, boolean jual) {
        if (candles == null || candles.size() < 8 || !(live > 0)) return 0;
        for (int i = candles.size() - 4; i >= 3; i--) {
            SignalEngine.Candle pivot = candles.get(i);
            if (pivot == null) continue;
            boolean ok = true;
            for (int j = i - 3; j <= i + 3; j++) {
                if (j == i || j < 0 || j >= candles.size() || candles.get(j) == null) continue;
                if (jual ? candles.get(j).high >= pivot.high : candles.get(j).low <= pivot.low) {
                    ok = false;
                    break;
                }
            }
            if (!ok) continue;
            double range = pivot.high - pivot.low;
            if (jual && pivot.high > live) return pivot.high + range * 0.15;
            if (!jual && pivot.low < live) return pivot.low - range * 0.15;
        }
        return 0;
    }

    static double targetStruktur(List<SignalEngine.Candle> candles, double entry, double risk, boolean jual, double kelipatan) {
        double fallback = jual ? entry - risk * kelipatan : entry + risk * kelipatan;
        if (candles == null || candles.isEmpty() || !(risk > 0)) return fallback;
        double best = 0;
        for (int i = Math.max(0, candles.size() - 24); i < candles.size(); i++) {
            SignalEngine.Candle c = candles.get(i);
            if (c == null) continue;
            double level = jual ? c.low : c.high;
            double reward = jual ? entry - level : level - entry;
            if (reward + 1e-12 < risk * kelipatan) continue;
            if (best == 0 || (jual ? level > best : level < best)) best = level;
        }
        return best > 0 ? best : fallback;
    }

    static double atr(List<SignalEngine.Candle> candles, double live) {
        if (candles == null || candles.isEmpty()) return live > 0 ? live * 0.01 : 0;
        int start = Math.max(1, candles.size() - 14);
        double sum = 0;
        int n = 0;
        for (int i = start; i < candles.size(); i++) {
            SignalEngine.Candle cur = candles.get(i);
            SignalEngine.Candle prev = candles.get(i - 1);
            double tr = Math.max(cur.high - cur.low, Math.max(Math.abs(cur.high - prev.close), Math.abs(cur.low - prev.close)));
            if (tr > 0) {
                sum += tr;
                n++;
            }
        }
        if (n == 0) return live * 0.01;
        return sum / n;
    }

    static double hargaDariCandle(List<SignalEngine.Candle> candles) {
        if (candles == null || candles.isEmpty()) return 0;
        SignalEngine.Candle last = candles.get(candles.size() - 1);
        return last == null ? 0 : last.close;
    }

    public static String namaKoin(String symbol, String assetId) {
        String a = symbol == null ? "" : symbol.trim();
        if (!a.isEmpty()) return a;
        String b = assetId == null ? "" : assetId.trim();
        if (b.isEmpty()) return "";
        String base = b.toUpperCase(Locale.US).replace("-USD", "").replace("USD", "").replace("-", "");
        if (base.isEmpty()) return b;
        return base + "/USD";
    }

    private static final class Session {
        String id = "";
    }
}
