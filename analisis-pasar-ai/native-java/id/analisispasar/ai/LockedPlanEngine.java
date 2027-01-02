package id.analisispasar.ai;

import androidx.core.app.NotificationCompat;
import id.analisispasar.ai.SignalEngine;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class LockedPlanEngine {
    private LockedPlanEngine() {
    }

    public static final class Tick {
        public final double high;
        public final double low;
        public final long now;
        public final double price;

        public Tick(double d, double d2, double d3, long j) {
            this.price = d;
            this.high = d2;
            this.low = d3;
            this.now = j;
        }
    }

    public static final class Evaluation {
        public final boolean activated;
        public final String finished;
        public final boolean notifyActivation;
        public final int notifyTp;
        public final JSONObject plan;

        public Evaluation(JSONObject jSONObject, boolean z, String str, boolean z2) {
            this(jSONObject, z, str, z2, 0);
        }

        public Evaluation(JSONObject jSONObject, boolean z, String str, boolean z2, int i) {
            this.plan = jSONObject;
            this.activated = z;
            this.finished = str;
            this.notifyActivation = z2;
            this.notifyTp = i;
        }
    }

    public static long validityMs(String str) {
        return LockedPlanMethods.lifetimeMs(LockedPlanMethods.fromLegacyTimeframe(str));
    }

    public static long validityForPlan(JSONObject jSONObject) {
        return LockedPlanMethods.lifetimeMs(LockedPlanMethods.methodOf(jSONObject, jSONObject.optString("key")));
    }

    public static Tick tickSinceLock(JSONObject jSONObject, List<SignalEngine.Candle> list, long j) {
        double d;
        double d2;
        SignalEngine.Candle candle = list.size() >= 2 ? list.get(list.size() - 2) : list.get(list.size() - 1);
        double optDouble = jSONObject.optDouble("priceOffset", 0.0d);
        double d3 = candle.close + optDouble;
        long optLong = jSONObject.optLong("lockBarTime", 0L);
        double optDouble2 = jSONObject.optDouble("lockBarHigh", Double.NaN);
        double optDouble3 = jSONObject.optDouble("lockBarLow", Double.NaN);
        if (optLong <= 0 || Double.isNaN(optDouble2) || Double.isNaN(optDouble3)) {
            d = d3;
            d2 = d;
        } else {
            double d4 = optDouble2 + optDouble;
            double d5 = optDouble3 + optDouble;
            Iterator<SignalEngine.Candle> it = list.iterator();
            d = d3;
            d2 = d;
            while (it.hasNext()) {
                SignalEngine.Candle next = it.next();
                double d6 = d5;
                double d7 = next.high + optDouble;
                Iterator<SignalEngine.Candle> it2 = it;
                double d8 = optDouble;
                double d9 = next.low + d8;
                long j2 = optLong;
                if (next.time > j2) {
                    d = Math.max(d, d7);
                    d2 = Math.min(d2, d9);
                } else if (next.time == j2) {
                    if (d7 > d4) {
                        d = Math.max(d, d7);
                    }
                    if (d9 < d6) {
                        d2 = Math.min(d2, d9);
                    }
                }
                it = it2;
                d5 = d6;
                optDouble = d8;
                optLong = j2;
            }
        }
        return new Tick(d3, Math.max(d, d3), Math.min(d2, d3), j);
    }

    public static Evaluation evaluate(JSONObject jSONObject, Tick tick) throws Exception {
        String optString = jSONObject.optString(NotificationCompat.CATEGORY_STATUS, "waiting");
        if ("hold".equals(optString)) {
            return new Evaluation(jSONObject, false, null, false);
        }
        long expiresAt = jSONObject.optLong("expiresAt", 0L);
        long lockedAt = jSONObject.optLong("lockedAt", 0L);
        long lifetimeMs = validityForPlan(jSONObject);
        if (tick.now >= expiresAt || (lockedAt > 0L && lifetimeMs > 0L && tick.now >= lockedAt + lifetimeMs)) {
            return new Evaluation(jSONObject, false, "expired", false);
        }
        if ("waiting".equals(optString)) {
            boolean triggered = triggered(jSONObject, tick);
            if (hitStop(jSONObject, tick)) {
                return new Evaluation(jSONObject, false, "invalidated", false);
            }
            if (hitTarget(jSONObject, tick)) {
                return new Evaluation(jSONObject, false, "tp", false);
            }
            if (triggered) {
                JSONObject jSONObject2 = new JSONObject(jSONObject.toString());
                jSONObject2.put(NotificationCompat.CATEGORY_STATUS, "active");
                jSONObject2.put("activatedAt", tick.now);
                jSONObject2.put("updatedAt", tick.now);
                Progress progress = progress(jSONObject2, tick);
                boolean z = !jSONObject.optBoolean("activationNotified", false);
                return hitStop(progress.plan, tick) ? new Evaluation(progress.plan, true, "sl", z, progress.notifyTp) : hitTarget(progress.plan, tick) ? new Evaluation(progress.plan, true, "tp", z, progress.notifyTp) : new Evaluation(progress.plan, true, null, z, progress.notifyTp);
            }
            return new Evaluation(jSONObject, false, null, false);
        }
        Progress progress2 = progress(jSONObject, tick);
        return hitStop(progress2.plan, tick) ? new Evaluation(progress2.plan, false, "sl", false, progress2.notifyTp) : hitTarget(progress2.plan, tick) ? new Evaluation(progress2.plan, false, "tp", false, progress2.notifyTp) : new Evaluation(progress2.plan, false, null, false, progress2.notifyTp);
    }

    public static JSONObject markNotified(JSONObject jSONObject, long j) throws Exception {
        JSONObject jSONObject2 = new JSONObject(jSONObject.toString());
        jSONObject2.put("activationNotified", true);
        jSONObject2.put("updatedAt", j);
        return jSONObject2;
    }

    public static String activationTitle(JSONObject jSONObject) {
        return NotificationCopy.statisMethodTitle(jSONObject.optString("symbol"), LockedPlanMethods.methodOf(jSONObject, jSONObject.optString("key")), "aktif", "short".equals(jSONObject.optString("side")) ? "SELL" : "BUY");
    }

    public static String activationBody(JSONObject jSONObject) {
        int optInt = jSONObject.optInt("decimals", 2);
        return "Harga menyentuh Entry " + format(jSONObject.optDouble("entry"), optInt) + " · SL " + format(jSONObject.optDouble("stopLoss"), optInt) + " · TP1 " + format(jSONObject.optDouble("takeProfit1"), optInt);
    }

    public static String finishTitle(JSONObject jSONObject, String str) {
        return NotificationCopy.statisMethodTitle(jSONObject.optString("symbol"), LockedPlanMethods.methodOf(jSONObject, jSONObject.optString("key")), str, "short".equals(jSONObject.optString("side")) ? "SELL" : "BUY");
    }

    public static String refreshNote(String str, String str2) {
        return "Rencana sebelumnya " + ("expired".equals(str) ? "kedaluwarsa" : "tp".equals(str) ? "mencapai TP" : "batal") + " — diperbarui otomatis " + str2 + " WIB";
    }

    private static final class Progress {
        final int notifyTp;
        final JSONObject plan;

        Progress(JSONObject jSONObject, int i) {
            this.plan = jSONObject;
            this.notifyTp = i;
        }
    }

    private static Progress progress(JSONObject jSONObject, Tick tick) throws Exception {
        int i = 1;
        boolean z = jSONObject.optBoolean("tp1Hit") || hitLevel(jSONObject, tick, jSONObject.optDouble("takeProfit1"));
        boolean z2 = jSONObject.optBoolean("tp2Hit") || hitLevel(jSONObject, tick, jSONObject.optDouble("takeProfit2"));
        boolean z3 = jSONObject.optBoolean("tp3Hit") || hitLevel(jSONObject, tick, jSONObject.optDouble("takeProfit3"));
        if (z3 && !jSONObject.optBoolean("tp3Hit")) {
            i = 3;
        } else if (z2 && !jSONObject.optBoolean("tp2Hit")) {
            i = 2;
        } else if (!z || jSONObject.optBoolean("tp1Hit")) {
            i = 0;
        }
        if (z == jSONObject.optBoolean("tp1Hit") && z2 == jSONObject.optBoolean("tp2Hit") && z3 == jSONObject.optBoolean("tp3Hit")) {
            return new Progress(jSONObject, 0);
        }
        JSONObject jSONObject2 = new JSONObject(jSONObject.toString());
        jSONObject2.put("tp1Hit", z);
        jSONObject2.put("tp2Hit", z2);
        jSONObject2.put("tp3Hit", z3);
        jSONObject2.put("updatedAt", tick.now);
        return new Progress(jSONObject2, i);
    }

    private static boolean triggered(JSONObject jSONObject, Tick tick) {
        String optString = jSONObject.optString("orderKind");
        double optDouble = jSONObject.optDouble("triggerPrice");
        if ("BUY STOP".equals(optString)) {
            return tick.price >= optDouble || tick.price >= optDouble;
        }
        if ("SELL STOP".equals(optString)) {
            return tick.price <= optDouble || tick.price <= optDouble;
        }
        return Math.min(tick.price, tick.price) <= jSONObject.optDouble("entryHigh") && Math.max(tick.price, tick.price) >= jSONObject.optDouble("entryLow");
    }

    private static boolean hitStop(JSONObject jSONObject, Tick tick) {
        double optDouble = jSONObject.optDouble("stopLoss");
        return "long".equals(jSONObject.optString("side")) ? tick.price < optDouble : tick.price > optDouble;
    }

    private static boolean hitLevel(JSONObject jSONObject, Tick tick, double d) {
        if (!Double.isFinite(d) || d == 0.0d) {
            return false;
        }
        return "long".equals(jSONObject.optString("side")) ? tick.high >= d || tick.price >= d : tick.low <= d || tick.price <= d;
    }

    private static boolean hitTarget(JSONObject jSONObject, Tick tick) {
        return jSONObject.optBoolean("tp1Hit") || hitLevel(jSONObject, tick, jSONObject.optDouble("takeProfit1"));
    }

    static String format(double d, int i) {
        return String.format(Locale.US, "%." + Math.max(0, i) + "f", Double.valueOf(d));
    }
}
