package id.analisispasar.ai;

import android.content.Context;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Begitu satu koin punya sinyal live, titipkan sinyal itu beserta candle koin itu sendiri.
 * Candle BTC tidak dipakai untuk DOGE, dan sebaliknya. Tidak mengarang candle.
 */
public final class TitipMcpJarak {
    private static final Object LOCK = new Object();

    private TitipMcpJarak() {}

    public static void segera(
            Context context,
            JSONObject asset,
            String method,
            String exchange,
            String marketType,
            SignalEngine.Result live,
            List<SignalEngine.Candle> candles) {
        if (context == null || asset == null || live == null || !live.actionable()) return;
        final Context app = context.getApplicationContext();
        final JSONObject aset = asset;
        final String metode = method == null ? "" : method;
        final String bursa = exchange == null ? "" : exchange;
        final String pasar = marketType == null ? "" : marketType;
        final SignalEngine.Result hasil = live;
        final JSONArray candleKoin = candleDariKoin(candles);
        Thread kirim = new Thread(new Runnable() {
            @Override
            public void run() {
                kirimSatuKoin(app, aset, metode, bursa, pasar, hasil, candleKoin);
            }
        }, "titip-mcp-koin");
        kirim.start();
    }

    static JSONArray candleDariKoin(List<SignalEngine.Candle> candles) {
        JSONArray out = new JSONArray();
        if (candles == null) return out;
        int mulai = Math.max(0, candles.size() - 80);
        for (int i = mulai; i < candles.size(); i++) {
            SignalEngine.Candle candle = candles.get(i);
            if (candle == null) continue;
            if (!(candle.open > 0 && candle.high > 0 && candle.low > 0 && candle.close > 0)) continue;
            try {
                JSONObject row = new JSONObject();
                row.put("time", candle.time);
                row.put("open", candle.open);
                row.put("high", candle.high);
                row.put("low", candle.low);
                row.put("close", candle.close);
                out.put(row);
            } catch (Exception unused) {
            }
        }
        return out;
    }

    private static void kirimSatuKoin(
            Context context,
            JSONObject asset,
            String method,
            String exchange,
            String marketType,
            SignalEngine.Result live,
            JSONArray candles) {
        synchronized (LOCK) {
            try {
                JSONObject settings = McpCoinAssist.loadSettings(context);
                if (!settings.optBoolean("mcpJarakJauhAktif", false)) return;
                String id = settings.optString("mcpJarakJauhId", "").trim();
                String basis = settings.optString("mcpJarakJauhBasis", "").trim().replaceAll("/+$", "");
                if (!id.matches("[A-Za-z0-9_-]{16,80}") || !basis.startsWith("https://")) return;
                String assetId = asset.optString("id", "").trim();
                String symbol = asset.optString("symbol", assetId).trim();
                if (assetId.isEmpty() && symbol.isEmpty()) return;
                JSONObject titipan = bacaTitipan(basis, id);
                if (titipan == null) return;
                JSONArray sinyalLama = titipan.optJSONArray("sinyal");
                if (sinyalLama == null) sinyalLama = new JSONArray();
                JSONArray sinyalBaru = new JSONArray();
                for (int i = 0; i < sinyalLama.length(); i++) {
                    JSONObject row = sinyalLama.optJSONObject(i);
                    if (row == null) continue;
                    if (koinSama(row, assetId, symbol) && metodeSama(row, method)) continue;
                    sinyalBaru.put(row);
                }
                JSONObject sinyal = new JSONObject();
                sinyal.put("assetId", assetId);
                sinyal.put("symbol", symbol);
                sinyal.put("bias", live.bias);
                sinyal.put("entry", live.entry);
                sinyal.put("takeProfit1", live.takeProfit1);
                sinyal.put("method", method);
                sinyal.put("timeframe", timeframeMetode(method));
                sinyal.put("updatedAt", System.currentTimeMillis());
                sinyal.put("exchange", exchange);
                sinyal.put("marketType", marketType);
                sinyal.put("candleAssetId", assetId);
                sinyal.put("candleSymbol", symbol);
                if (candles.length() >= 35) sinyal.put("candles", candles);
                sinyalBaru.put(sinyal);
                titipan.put("versi", "2.12.37");
                titipan.put("diperbarui", new java.text.SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.US).format(new java.util.Date()));
                if (!titipan.has("broker") || titipan.optString("broker").isEmpty()) titipan.put("broker", exchange);
                if (!titipan.has("marketType") || titipan.optString("marketType").isEmpty()) titipan.put("marketType", marketType);
                titipan.put("sinyal", sinyalBaru);
                if (!titipan.has("rencana")) titipan.put("rencana", new JSONArray());
                if (!titipan.has("koin")) titipan.put("koin", new JSONArray());
                post(basis + "/titip/" + id, titipan.toString());
            } catch (Exception unused) {
            }
        }
    }

    private static boolean koinSama(JSONObject row, String assetId, String symbol) {
        String id = row.optString("assetId", "").trim();
        String nama = row.optString("symbol", "").trim();
        if (!assetId.isEmpty() && assetId.equalsIgnoreCase(id)) return true;
        return !symbol.isEmpty() && symbol.equalsIgnoreCase(nama);
    }

    private static boolean metodeSama(JSONObject row, String method) {
        String ada = row.optString("method", "").trim();
        if (ada.isEmpty() || method == null || method.isEmpty()) return true;
        return ada.equalsIgnoreCase(method);
    }

    private static String timeframeMetode(String method) {
        if ("scalping".equals(method)) return "15m";
        if ("swing".equals(method)) return "1D";
        return "1H";
    }

    private static JSONObject bacaTitipan(String basis, String id) {
        try {
            String raw = request("GET", basis + "/titip/" + id, null);
            if (raw == null || raw.trim().isEmpty() || raw.trim().charAt(0) != '{') return null;
            return new JSONObject(raw);
        } catch (Exception unused) {
            return null;
        }
    }

    private static void post(String url, String body) throws Exception {
        request("POST", url, body);
    }

    private static String request(String method, String url, String body) throws Exception {
        HttpURLConnection conn = (HttpURLConnection) new URL(url).openConnection();
        conn.setConnectTimeout(12000);
        conn.setReadTimeout(12000);
        conn.setRequestMethod(method);
        conn.setRequestProperty("Accept", "application/json");
        if (body != null) {
            conn.setDoOutput(true);
            conn.setRequestProperty("Content-Type", "application/json");
            byte[] bytes = body.getBytes(StandardCharsets.UTF_8);
            conn.setFixedLengthStreamingMode(bytes.length);
            OutputStream out = conn.getOutputStream();
            out.write(bytes);
            out.close();
        }
        int code = conn.getResponseCode();
        InputStream stream = code >= 400 ? conn.getErrorStream() : conn.getInputStream();
        String raw = baca(stream);
        conn.disconnect();
        if (code < 200 || code >= 300) throw new Exception("HTTP " + code);
        return raw;
    }

    private static String baca(InputStream stream) throws Exception {
        if (stream == null) return "";
        BufferedReader reader = new BufferedReader(new InputStreamReader(stream, StandardCharsets.UTF_8));
        StringBuilder out = new StringBuilder();
        String line;
        while ((line = reader.readLine()) != null) out.append(line);
        reader.close();
        return out.toString();
    }
}
