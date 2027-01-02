package id.analisispasar.ai;

import android.content.Context;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Setelah sinyal live BUY/SELL, antrekan penilaian AI untuk rencana statis dan cek jebakan.
 * Tidak ada batas 3 per siklus. Panggilan AI tetap satu per satu. Sisa antrean dinilai kemudian.
 * Tanpa kunci AI atau jika AI menolak, rencana statis tidak dirilis.
 */
public final class LiveStaticPlan {
    private static final String QUEUE_KEY = "aiPlanQueue";
    private static final long DRAIN_BUDGET_MS = 2700000L;
    private static final Object LOCK = new Object();
    private static long cycleStartedAt = 0L;
    private static boolean draining = false;
    private static boolean drainLagi = false;
    private static Context drainContext = null;

    private LiveStaticPlan() {}

    public static void beginCycle() {
        cycleStartedAt = System.currentTimeMillis();
    }

    public static void consider(
            Context context,
            JSONObject asset,
            String method,
            String exchange,
            String marketType,
            SignalEngine.Result live,
            List<SignalEngine.Candle> liveCandles) {
        if (context == null || asset == null || live == null || !live.actionable()) return;
        try {
            TitipMcpJarak.segera(context, asset, method, exchange, marketType, live, liveCandles);
            JSONObject settings = McpCoinAssist.loadSettings(context);
            if ("luar".equals(settings.optString("analisaRencana", "dalam"))) {
                PendampingRencana.terima(context);
                return;
            }
            enqueue(context, asset, method, exchange, marketType, live);
            drainQueue(context);
        } catch (Exception unused) {
        }
    }

    public static void drainQueue(Context context) {
        if (context == null) return;
        try {
            PendampingRencana.terima(context);
        } catch (Exception unused) {
        }
        synchronized (LOCK) {
            drainContext = context;
            if (draining) {
                drainLagi = true;
                return;
            }
            draining = true;
        }
        try {
            if (cycleStartedAt <= 0L) cycleStartedAt = System.currentTimeMillis();
            do {
                drainLagi = false;
                while (true) {
                    if (System.currentTimeMillis() - cycleStartedAt > DRAIN_BUDGET_MS) return;
                    JSONObject item = peek(context);
                    if (item == null) break;
                    boolean finished = process(context, item);
                    if (!finished) return;
                    removeHead(context, item);
                }
            } while (drainLagi);
        } catch (Exception unused) {
        } finally {
            boolean ulang;
            Context ulangContext;
            synchronized (LOCK) {
                draining = false;
                ulang = drainLagi;
                drainLagi = false;
                ulangContext = drainContext;
            }
            if (ulang && ulangContext != null) drainQueue(ulangContext);
        }
    }

    private static void enqueue(
            Context context,
            JSONObject asset,
            String method,
            String exchange,
            String marketType,
            SignalEngine.Result live) throws Exception {
        String assetId = asset.optString("id");
        String key = LockedPlanMethods.planKey(assetId, exchange, marketType, method);
        JSONObject item = new JSONObject();
        item.put("key", key);
        item.put("asset", asset);
        item.put("method", method);
        item.put("exchange", exchange);
        item.put("marketType", marketType);
        item.put("livePrice", live.price);
        item.put("liveBias", live.bias);
        item.put("liveStop", live.stopLoss);
        item.put("liveTakeProfit1", live.takeProfit1);
        item.put("liveEntry", live.entry);
        item.put("queuedAt", System.currentTimeMillis());
        synchronized (LOCK) {
            JSONArray queue = loadQueue(context);
            JSONArray next = new JSONArray();
            for (int i = 0; i < queue.length(); i++) {
                JSONObject existing = queue.optJSONObject(i);
                if (existing == null) continue;
                if (key.equals(existing.optString("key"))) continue;
                next.put(existing);
            }
            next.put(item);
            saveQueue(context, next);
        }
    }

    private static JSONObject peek(Context context) {
        synchronized (LOCK) {
            JSONArray queue = loadQueue(context);
            return queue.length() == 0 ? null : queue.optJSONObject(0);
        }
    }

    private static void removeHead(Context context, JSONObject item) {
        if (item == null) return;
        String key = item.optString("key");
        long queuedAt = item.optLong("queuedAt", 0L);
        synchronized (LOCK) {
            JSONArray queue = loadQueue(context);
            JSONArray next = new JSONArray();
            boolean removed = false;
            for (int i = 0; i < queue.length(); i++) {
                JSONObject existing = queue.optJSONObject(i);
                if (existing == null) continue;
                if (!removed
                        && key.equals(existing.optString("key"))
                        && queuedAt == existing.optLong("queuedAt", 0L)) {
                    removed = true;
                    continue;
                }
                next.put(existing);
            }
            saveQueue(context, next);
        }
    }

    private static boolean process(Context context, JSONObject item) {
        try {
            JSONObject asset = item.optJSONObject("asset");
            if (asset == null) return true;
            String method = item.optString("method");
            String exchange = item.optString("exchange");
            String marketType = item.optString("marketType");
            String assetId = asset.optString("id");
            String key = item.optString("key", LockedPlanMethods.planKey(assetId, exchange, marketType, method));
            JSONObject plans = MarketMonitorStore.loadLockedPlans(context);
            JSONObject existing = plans.optJSONObject(key);
            long now = System.currentTimeMillis();
            if (existing != null) {
                String status = existing.optString("status", "");
                long expires = existing.optLong("expiresAt", 0L);
                if (!"hold".equals(status) && expires > now) return true;
                if ("hold".equals(status) && expires > now) return true;
            }

            JSONObject spec = new JSONObject();
            spec.put("assetId", assetId);
            spec.put("symbol", McpCoinAssist.namaKoin(asset.optString("symbol"), assetId));
            spec.put("exchange", exchange);
            spec.put("marketType", marketType);
            spec.put("decimals", asset.optInt("decimals", 2));
            spec.put("priceOffset", 0);

            String entryTf = LockedPlanMethods.entryTimeframe(method);
            List<SignalEngine.Candle> liveCandles = null;
            List<SignalEngine.Candle> entry = fetch(context, asset, entryTf, liveCandles);
            String fallback = null;
            if ("scalping".equals(method) && (entry == null || entry.size() < 35)) {
                entry = fetch(context, asset, "15m", liveCandles);
                entryTf = "15m";
                fallback = "Data M5 tidak tersedia; entry memakai M15.";
            }
            List<SignalEngine.Candle> confirm = fetch(context, asset, LockedPlanMethods.confirmTimeframe(method), entry);
            List<SignalEngine.Candle> trend = fetch(context, asset, LockedPlanMethods.trendTimeframe(method), entry);
            LockedPlanMethodEngine.Decision decision = LockedPlanMethodEngine.decide(method, entry, confirm, trend);
            SignalEngine.Candle lockBar = entry != null && !entry.isEmpty() ? entry.get(entry.size() - 1) : null;
            JSONObject plan = LockedPlanMethodEngine.toPlan(spec, decision, method, entryTf, fallback, now, null, null, lockBar);
            plan.put("livePrice", item.optDouble("livePrice"));
            plan.put("liveBias", item.optString("liveBias"));
            plan.put("liveStop", item.optDouble("liveStop"));
            plan.put("liveTakeProfit1", item.optDouble("liveTakeProfit1"));
            plan.put("liveEntry", item.optDouble("liveEntry"));

            AiPlanGate.bind(context);
            JSONObject reviewed;
            try {
                reviewed = AiPlanGate.reviewSignal(plan, entry);
            } finally {
                AiPlanGate.unbind();
            }
            if (reviewed == null) return false;
            plans.put(key, reviewed);
            MarketMonitorStore.saveLockedPlans(context, plans);
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    private static JSONArray loadQueue(Context context) {
        try {
            String raw = MarketMonitorStore.prefs(context).getString(QUEUE_KEY, "[]");
            if (raw == null || raw.trim().isEmpty()) return new JSONArray();
            return new JSONArray(raw);
        } catch (Exception unused) {
            return new JSONArray();
        }
    }

    private static void saveQueue(Context context, JSONArray queue) {
        MarketMonitorStore.prefs(context).edit().putString(QUEUE_KEY, queue == null ? "[]" : queue.toString()).commit();
    }

    private static List<SignalEngine.Candle> fetch(
            Context context,
            JSONObject asset,
            String interval,
            List<SignalEngine.Candle> fallback) {
        try {
            List<SignalEngine.Candle> candles = MarketScanner.loadCandles(context, asset, interval);
            if (candles != null && candles.size() >= 2) return candles;
        } catch (Exception unused) {
        }
        return fallback;
    }
}
