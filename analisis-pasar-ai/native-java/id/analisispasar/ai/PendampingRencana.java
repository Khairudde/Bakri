package id.analisispasar.ai;

import android.content.Context;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Menerima rencana statis dari AI Pendamping.
 * Tidak mengarang sinyal. R:R ke TP1 minimal 1,80.
 * Notifikasi hanya dari aplikasi ini.
 */
public final class PendampingRencana {
    static final String PREFS_KEY = "rencanaPendamping";
    private static final Object LOCK = new Object();
    private static long terakhirAmbil = 0L;

    private PendampingRencana() {}

    public static void simpanLokal(Context context, JSONObject payload) {
        if (context == null || payload == null) return;
        try {
            MarketMonitorStore.prefs(context).edit().putString(PREFS_KEY, payload.toString()).apply();
        } catch (Exception unused) {
        }
    }

    public static JSONObject bacaLokal(Context context) {
        try {
            String raw = MarketMonitorStore.prefs(context).getString(PREFS_KEY, "");
            if (raw == null || raw.trim().isEmpty()) return new JSONObject().put("rencana", new JSONArray());
            return new JSONObject(raw);
        } catch (Exception unused) {
            try {
                return new JSONObject().put("rencana", new JSONArray());
            } catch (Exception ignored) {
                return new JSONObject();
            }
        }
    }

    public static void terima(Context context) {
        if (context == null) return;
        try {
            JSONObject settings = McpCoinAssist.loadSettings(context);
            if (!"luar".equals(settings.optString("analisaRencana", "dalam"))) return;
        } catch (Exception unused) {
            return;
        }
        synchronized (LOCK) {
            long now = System.currentTimeMillis();
            if (now - terakhirAmbil < 15000L) return;
            terakhirAmbil = now;
        }
        try {
            JSONArray gabung = new JSONArray();
            tambah(gabung, bacaLokal(context).optJSONArray("rencana"));
            JSONObject jauh = ambilJarak(context);
            if (jauh != null) tambah(gabung, jauh.optJSONArray("rencana"));
            kunciYangLayak(context, gabung);
        } catch (Exception unused) {
        }
    }

    static JSONObject rapikan(JSONObject raw) throws Exception {
        JSONObject src = raw == null ? new JSONObject() : raw;
        JSONArray masuk = src.optJSONArray("rencana");
        if (masuk == null) masuk = src.optJSONArray("rencanaStatis");
        if (masuk == null && src.has("symbol")) {
            masuk = new JSONArray().put(src);
        }
        if (masuk == null) masuk = new JSONArray();
        JSONArray keluar = new JSONArray();
        int ditolak = 0;
        for (int i = 0; i < masuk.length() && keluar.length() < 40; i++) {
            JSONObject plan = sahkan(masuk.optJSONObject(i));
            if (plan == null) ditolak += 1;
            else keluar.put(plan);
        }
        JSONObject out = new JSONObject();
        out.put("versi", 1);
        out.put("sumber", "ai-pendamping-pasar");
        out.put("diperbarui", src.optString("diperbarui", ""));
        out.put("rencana", keluar);
        out.put("ditolak", ditolak);
        return out;
    }

    static JSONObject sahkan(JSONObject item) {
        if (item == null) return null;
        try {
            String status = item.optString("status", "layak").trim().toLowerCase(Locale.US);
            if (!status.isEmpty() && !"layak".equals(status) && !"active".equals(status) && !"waiting".equals(status)) {
                return null;
            }
            String symbol = item.optString("symbol", item.optString("assetId", "")).trim();
            String method = item.optString("method", item.optString("metode", "")).trim().toLowerCase(Locale.US);
            if (symbol.isEmpty()) return null;
            if (!"scalping".equals(method) && !"intraday".equals(method) && !"swing".equals(method)) return null;
            double entry = angka(item, "entry");
            double sl = item.has("stopLoss") ? angka(item, "stopLoss") : angka(item, "sl");
            double tp1 = item.has("takeProfit1") ? angka(item, "takeProfit1") : angka(item, "tp1");
            double tp2 = item.has("takeProfit2") ? angka(item, "takeProfit2") : angka(item, "tp2");
            double tp3 = item.has("takeProfit3") ? angka(item, "takeProfit3") : angka(item, "tp3");
            if (!(entry > 0 && sl > 0 && tp1 > 0 && tp2 > 0 && tp3 > 0)) return null;
            String side = item.optString("side", "").trim().toLowerCase(Locale.US);
            String order = item.optString("orderKind", "").trim().toUpperCase(Locale.US);
            if (side.isEmpty()) side = order.startsWith("SELL") ? "short" : order.startsWith("BUY") ? "long" : "";
            if (side.isEmpty()) side = sl < entry ? "long" : sl > entry ? "short" : "";
            if (!"long".equals(side) && !"short".equals(side)) return null;
            if ("long".equals(side) && !(sl < entry && tp1 > entry && tp2 > tp1 && tp3 > tp2)) return null;
            if ("short".equals(side) && !(sl > entry && tp1 < entry && tp2 < tp1 && tp3 < tp2)) return null;
            double rr = Math.abs(tp1 - entry) / Math.abs(entry - sl);
            if (rr + 1e-8 < 1.8) return null;
            JSONObject plan = new JSONObject();
            plan.put("symbol", symbol);
            plan.put("assetId", item.optString("assetId", "").trim());
            plan.put("method", method);
            plan.put("side", side);
            plan.put("entry", entry);
            plan.put("stopLoss", sl);
            plan.put("takeProfit1", tp1);
            plan.put("takeProfit2", tp2);
            plan.put("takeProfit3", tp3);
            plan.put("riskReward", rr);
            plan.put("status", "layak");
            plan.put("alasan", item.optString("alasan", "Rencana dari AI Pendamping."));
            plan.put("exchange", item.optString("exchange", "").trim());
            plan.put("marketType", item.optString("marketType", "").trim());
            plan.put("grade", item.optString("grade", "B"));
            return plan;
        } catch (Exception unused) {
            return null;
        }
    }

    private static void kunciYangLayak(Context context, JSONArray daftar) throws Exception {
        if (daftar == null || daftar.length() == 0) return;
        JSONObject plans = MarketMonitorStore.loadLockedPlans(context);
        boolean berubah = false;
        long now = System.currentTimeMillis();
        for (int i = 0; i < daftar.length(); i++) {
            JSONObject masuk = sahkan(daftar.optJSONObject(i));
            if (masuk == null) continue;
            JSONObject asset = asetTerdaftar(context, masuk.optString("symbol"), masuk.optString("assetId"));
            if (asset == null) continue;
            String assetId = asset.optString("id", "").trim();
            if (assetId.isEmpty()) continue;
            String method = masuk.optString("method");
            String bias = MarketMonitorStore.lastBias(context, assetId + "::" + method);
            if (!sinyalCocok(bias, masuk.optString("side"))) continue;
            JSONObject config = MarketMonitorStore.loadConfig(context);
            boolean crypto = "crypto".equals(asset.optString("category")) || asset.optString("yahoo", "").endsWith("-USD");
            String exchange = crypto ? config.optString("cryptoExchange", "auto").trim().toLowerCase(Locale.US) : "macro";
            if (exchange.isEmpty()) exchange = "auto";
            String marketType = crypto && "futures".equalsIgnoreCase(config.optString("marketType", "spot").trim()) ? "futures" : "spot";
            String key = LockedPlanMethods.planKey(assetId, exchange, marketType, method);
            JSONObject existing = plans.optJSONObject(key);
            if (existing != null) {
                String status = existing.optString("status", "");
                long expires = existing.optLong("expiresAt", 0L);
                if (!"hold".equals(status) && expires > now && existing.optDouble("entry", 0) > 0) continue;
            }
            JSONObject plan = rencanaTerkunci(masuk, asset, assetId, exchange, marketType, key, now);
            plans.put(key, plan);
            berubah = true;
            if (AiPlanGate.notificationsEnabled(context)) AiPlanGate.notifyReleased(context, plan);
        }
        if (berubah) MarketMonitorStore.saveLockedPlans(context, plans);
    }

    private static JSONObject rencanaTerkunci(
            JSONObject masuk,
            JSONObject asset,
            String assetId,
            String exchange,
            String marketType,
            String key,
            long now) throws Exception {
        String method = masuk.optString("method");
        String symbol = asset != null
                ? McpCoinAssist.namaKoin(asset.optString("symbol"), assetId)
                : McpCoinAssist.namaKoin(masuk.optString("symbol"), assetId);
        double entry = masuk.optDouble("entry");
        JSONObject plan = new JSONObject();
        plan.put("key", key);
        plan.put("assetId", assetId);
        plan.put("symbol", symbol);
        plan.put("exchange", exchange);
        plan.put("marketType", marketType);
        plan.put("method", method);
        plan.put("timeframe", LockedPlanMethods.entryTimeframe(method));
        plan.put("trendTimeframe", LockedPlanMethods.trendTimeframe(method));
        plan.put("side", masuk.optString("side"));
        plan.put("orderKind", "short".equals(masuk.optString("side")) ? "SELL STOP" : "BUY STOP");
        plan.put("grade", masuk.optString("grade", "B"));
        plan.put("entry", entry);
        plan.put("entryLow", entry);
        plan.put("entryHigh", entry);
        plan.put("triggerPrice", entry);
        plan.put("stopLoss", masuk.optDouble("stopLoss"));
        plan.put("takeProfit1", masuk.optDouble("takeProfit1"));
        plan.put("takeProfit2", masuk.optDouble("takeProfit2"));
        plan.put("takeProfit3", masuk.optDouble("takeProfit3"));
        plan.put("riskReward", masuk.optDouble("riskReward"));
        plan.put("decimals", asset == null ? 2 : asset.optInt("decimals", 2));
        plan.put("priceOffset", 0);
        plan.put("lockedAt", now);
        plan.put("expiresAt", now + LockedPlanMethods.lifetimeMs(method));
        plan.put("updatedAt", now);
        plan.put("status", "waiting");
        plan.put("source", "ai");
        plan.put("sourceLabel", "AI Pendamping");
        plan.put("summaryLocked", true);
        JSONArray notes = new JSONArray();
        notes.put(masuk.optString("alasan", "Rencana dari AI Pendamping."));
        notes.put("R:R ke TP1 minimal 1,80. Level tidak dikarang.");
        plan.put("notes", notes);
        JSONArray rules = new JSONArray();
        rules.put("Masuk hanya setelah harga menyentuh entry terkunci.");
        rules.put("R:R ke TP1 minimal 1,80.");
        plan.put("rules", rules);
        return plan;
    }

    private static boolean sinyalCocok(String bias, String side) {
        String nilai = bias == null ? "" : bias.trim().toUpperCase(Locale.US);
        if ("long".equals(side)) return "BUY".equals(nilai) || "STRONG BUY".equals(nilai);
        if ("short".equals(side)) return "SELL".equals(nilai) || "STRONG SELL".equals(nilai);
        return false;
    }

    private static JSONObject ambilJarak(Context context) {
        try {
            JSONObject settings = McpCoinAssist.loadSettings(context);
            if (!settings.optBoolean("mcpJarakJauhAktif", false)) return null;
            String id = settings.optString("mcpJarakJauhId", "").trim();
            String basis = settings.optString("mcpJarakJauhBasis", "").trim().replaceAll("/+$", "");
            if (!id.matches("[A-Za-z0-9_-]{16,80}") || !basis.startsWith("https://")) return null;
            String raw = get(basis + "/titip-pendamping/" + id);
            if (raw == null || raw.trim().isEmpty() || raw.trim().charAt(0) != '{') return null;
            return new JSONObject(raw);
        } catch (Exception unused) {
            return null;
        }
    }

    private static String get(String url) throws Exception {
        HttpURLConnection conn = (HttpURLConnection) new URL(url).openConnection();
        conn.setConnectTimeout(12000);
        conn.setReadTimeout(12000);
        conn.setRequestMethod("GET");
        conn.setRequestProperty("Accept", "application/json");
        int code = conn.getResponseCode();
        InputStream stream = code >= 400 ? conn.getErrorStream() : conn.getInputStream();
        String raw = baca(stream);
        conn.disconnect();
        if (code < 200 || code >= 300) return "";
        return raw;
    }

    private static String baca(InputStream stream) throws Exception {
        if (stream == null) return "";
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buf = new byte[4096];
        int n;
        while ((n = stream.read(buf)) >= 0) out.write(buf, 0, n);
        stream.close();
        return new String(out.toByteArray(), StandardCharsets.UTF_8);
    }

    private static void tambah(JSONArray tujuan, JSONArray sumber) {
        if (tujuan == null || sumber == null) return;
        for (int i = 0; i < sumber.length(); i++) tujuan.put(sumber.opt(i));
    }

    private static double angka(JSONObject item, String key) {
        return item.optDouble(key, 0);
    }

    private static JSONObject asetTerdaftar(Context context, String symbol, String assetId) {
        try {
            JSONObject config = MarketMonitorStore.loadConfig(context);
            JSONArray assets = config == null ? null : config.optJSONArray("assets");
            if (assets == null) return null;
            String wantSymbol = symbol == null ? "" : symbol.trim();
            String wantId = assetId == null ? "" : assetId.trim();
            for (int i = 0; i < assets.length(); i++) {
                JSONObject asset = assets.optJSONObject(i);
                if (asset == null) continue;
                if (!wantId.isEmpty() && wantId.equalsIgnoreCase(asset.optString("id", ""))) return asset;
                if (!wantSymbol.isEmpty() && McpCoinAssist.assetMatches(asset, wantSymbol)) return asset;
            }
        } catch (Exception unused) {
        }
        return null;
    }
}
