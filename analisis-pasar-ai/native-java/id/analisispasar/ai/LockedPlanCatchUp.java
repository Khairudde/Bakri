package id.analisispasar.ai;

import id.analisispasar.ai.LockedPlanEngine;
import id.analisispasar.ai.SignalEngine;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.TimeZone;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class LockedPlanCatchUp {
    public static final long GAP_MS = 300000;
    public static final long LATE_MS = 600000;
    public static final int MAX_LIMIT = 1000;
    public static final long MAX_WINDOW_MS = 57600000;
    public static final int NORMAL_LIMIT = 200;

    public static long candleTimeMs(long j) {
        if (j <= 0) {
            return 0L;
        }
        return j > 10000000000L ? j : j * 1000;
    }

    public static boolean isLate(long j, long j2) {
        return j > 0 && j2 - j > LATE_MS;
    }

    public static boolean needsCatchUp(long j, long j2) {
        return j > 0 && j2 - j > 300000;
    }

    private LockedPlanCatchUp() {
    }

    public static int candleLimit(long j, long j2, String str) {
        if (needsCatchUp(j, j2)) {
            return Math.max(200, Math.min(1000, ((int) (Math.min(Math.max(0L, j2 - j), MAX_WINDOW_MS) / ("1m".equals(str) ? 60000L : 300000L))) + 15));
        }
        return 200;
    }

    public static long firstEventTimeMs(JSONObject jSONObject, List<SignalEngine.Candle> list, String str) {
        if (jSONObject == null || list == null || list.isEmpty()) {
            return 0L;
        }
        long optLong = jSONObject.optLong("lockBarTime", 0L);
        double optDouble = jSONObject.optDouble("priceOffset", 0.0d);
        for (SignalEngine.Candle candle : list) {
            if (candle != null && (optLong <= 0 || candle.time >= optLong)) {
                LockedPlanEngine.Tick tick = new LockedPlanEngine.Tick(candle.close + optDouble, candle.high + optDouble, candle.low + optDouble, candleTimeMs(candle.time));
                if (eventMatches(jSONObject, tick, str)) {
                    return tick.now;
                }
            }
        }
        SignalEngine.Candle candle2 = list.get(list.size() - 1);
        if (candle2 == null) {
            return 0L;
        }
        return candleTimeMs(candle2.time);
    }

    public static String lateSuffix(long j, long j2) {
        return !isLate(j, j2) ? "" : " (terdeteksi " + wibClock(j2) + ")";
    }

    public static String withLateLabel(String str, long j, long j2) {
        if (str == null) {
            str = "";
        }
        String lateSuffix = lateSuffix(j, j2);
        return (lateSuffix.isEmpty() || str.contains("(terdeteksi ")) ? str : str + lateSuffix;
    }

    public static String wibClock(long j) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("HH.mm", Locale.US);
        simpleDateFormat.setTimeZone(TimeZone.getTimeZone("Asia/Jakarta"));
        return simpleDateFormat.format(new Date(j));
    }

    private static boolean eventMatches(JSONObject jSONObject, LockedPlanEngine.Tick tick, String str) {
        if ("activation".equals(str)) {
            return triggered(jSONObject, tick);
        }
        if ("sl".equals(str)) {
            return hitStop(jSONObject, tick);
        }
        if ("tp1".equals(str)) {
            return hitLevel(jSONObject, tick, jSONObject.optDouble("takeProfit1"));
        }
        if ("tp2".equals(str)) {
            return hitLevel(jSONObject, tick, jSONObject.optDouble("takeProfit2"));
        }
        if ("tp3".equals(str) || "tp".equals(str)) {
            return hitLevel(jSONObject, tick, jSONObject.optDouble("takeProfit3"));
        }
        return false;
    }

    private static boolean triggered(JSONObject jSONObject, LockedPlanEngine.Tick tick) {
        String optString = jSONObject.optString("orderKind");
        double optDouble = jSONObject.optDouble("triggerPrice");
        if ("BUY STOP".equals(optString)) {
            return tick.high >= optDouble || tick.price >= optDouble;
        }
        if ("SELL STOP".equals(optString)) {
            return tick.low <= optDouble || tick.price <= optDouble;
        }
        return Math.min(tick.low, tick.price) <= jSONObject.optDouble("entryHigh") && Math.max(tick.high, tick.price) >= jSONObject.optDouble("entryLow");
    }

    private static boolean hitStop(JSONObject jSONObject, LockedPlanEngine.Tick tick) {
        double optDouble = jSONObject.optDouble("stopLoss");
        return "long".equals(jSONObject.optString("side")) ? tick.low <= optDouble || tick.price <= optDouble : tick.high >= optDouble || tick.price >= optDouble;
    }

    private static boolean hitLevel(JSONObject jSONObject, LockedPlanEngine.Tick tick, double d) {
        if (!Double.isFinite(d) || d == 0.0d) {
            return false;
        }
        return "long".equals(jSONObject.optString("side")) ? tick.high >= d || tick.price >= d : tick.low <= d || tick.price <= d;
    }
}
