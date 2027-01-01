package id.analisispasar.ai;

import android.content.Context;
import java.util.List;
import org.json.JSONObject;

/**
 * Setelah sinyal live dinotifikasi, minta AI menyusun rencana statis metode itu.
 * Tanpa kunci AI atau jika AI menolak, rencana statis tidak dirilis.
 */
public final class LiveStaticPlan {
    private static int budget = 3;

    private LiveStaticPlan() {}

    public static void resetBudget() {
        budget = 3;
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
        if (budget <= 0) return;
        try {
            String assetId = asset.optString("id");
            String key = LockedPlanMethods.planKey(assetId, exchange, marketType, method);
            JSONObject plans = MarketMonitorStore.loadLockedPlans(context);
            JSONObject existing = plans.optJSONObject(key);
            long now = System.currentTimeMillis();
            if (existing != null) {
                String status = existing.optString("status", "");
                long expires = existing.optLong("expiresAt", 0L);
                if (!"hold".equals(status) && expires > now) return;
                if ("hold".equals(status) && expires > now) return;
            }
            budget -= 1;
            JSONObject spec = new JSONObject();
            spec.put("assetId", assetId);
            spec.put("symbol", asset.optString("symbol"));
            spec.put("exchange", exchange);
            spec.put("marketType", marketType);
            spec.put("decimals", asset.optInt("decimals", 2));
            spec.put("priceOffset", 0);

            String entryTf = LockedPlanMethods.entryTimeframe(method);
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
            plan.put("livePrice", live.price);
            plan.put("liveBias", live.bias);
            plan.put("liveStop", live.stopLoss);
            plan.put("liveTakeProfit1", live.takeProfit1);
            plan.put("liveEntry", live.entry);

            AiPlanGate.bind(context);
            JSONObject reviewed;
            try {
                reviewed = AiPlanGate.reviewSignal(plan, entry);
            } finally {
                AiPlanGate.unbind();
            }
            if (reviewed == null) return;
            plans.put(key, reviewed);
            MarketMonitorStore.saveLockedPlans(context, plans);
        } catch (Exception unused) {
        }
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
