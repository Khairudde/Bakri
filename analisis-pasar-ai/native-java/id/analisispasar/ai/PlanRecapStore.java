package id.analisispasar.ai;

import android.content.Context;
import android.content.SharedPreferences;
import androidx.core.app.NotificationCompat;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class PlanRecapStore {
    private static final String KEY = "planRecap";
    private static final int LIMIT = 500;

    private PlanRecapStore() {
    }

    public static JSONArray load(Context context) {
        return load(MarketMonitorStore.prefs(context));
    }

    public static JSONArray load(SharedPreferences sharedPreferences) {
        try {
            String string = sharedPreferences.getString(KEY, "[]");
            if (string != null && !string.isEmpty()) {
                return new JSONArray(string);
            }
            return new JSONArray();
        } catch (Exception unused) {
            return new JSONArray();
        }
    }

    public static void clear(Context context) {
        if (context == null) {
            return;
        }
        try {
            MarketMonitorStore.prefs(context).edit().putString(KEY, "[]").commit();
        } catch (Exception unused) {
        }
    }

    public static void append(Context context, JSONObject jSONObject) {
        if (context == null || jSONObject == null) {
            return;
        }
        try {
            JSONArray load = load(context);
            JSONArray jSONArray = new JSONArray();
            String optString = jSONObject.optString("id");
            for (int i = 0; i < load.length(); i++) {
                JSONObject optJSONObject = load.optJSONObject(i);
                if (optJSONObject != null && !optString.equals(optJSONObject.optString("id"))) {
                    jSONArray.put(optJSONObject);
                }
            }
            jSONArray.put(jSONObject);
            JSONArray jSONArray2 = new JSONArray();
            for (int max = Math.max(0, jSONArray.length() - 500); max < jSONArray.length(); max++) {
                jSONArray2.put(jSONArray.get(max));
            }
            MarketMonitorStore.prefs(context).edit().putString(KEY, jSONArray2.toString()).commit();
        } catch (Exception unused) {
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:38:0x0047, code lost:
    
        if (r18.optBoolean("tp1Hit") != false) goto L22;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static JSONObject fromPlan(JSONObject jSONObject, String str, long j) throws Exception {
        String str2;
        long j2;
        int i = 0;
        int i2 = 1;
        boolean z = jSONObject.optLong("activatedAt", 0L) > 0 || "active".equals(jSONObject.optString(NotificationCompat.CATEGORY_STATUS));
        if (jSONObject.optBoolean("tp3Hit") || "tp".equals(str)) {
            i2 = 3;
        } else {
            if (jSONObject.optBoolean("tp2Hit")) {
                i = 2;
            }
            i2 = i;
        }
        if ("tp".equals(str) || i2 == 3) {
            str2 = "TP3";
        } else if ("sl".equals(str)) {
            str2 = "SL";
        } else {
            str2 = ("expired".equals(str) && z) ? "BATAL-active expired" : "BATAL-not triggered";
        }
        String str3 = str2;
        String str4 = "short".equals(jSONObject.optString("side")) ? "SELL" : "BUY";
        double optDouble = jSONObject.optDouble("entry");
        double optDouble2 = jSONObject.optDouble("stopLoss");
        JSONObject jSONObject2 = new JSONObject();
        boolean z2 = z;
        int i3 = i2;
        jSONObject2.put("id", jSONObject.optString("key") + ":" + jSONObject.optLong("lockedAt"));
        jSONObject2.put("assetId", jSONObject.optString("assetId"));
        jSONObject2.put("symbol", jSONObject.optString("symbol"));
        jSONObject2.put("exchange", jSONObject.optString("exchange"));
        jSONObject2.put("marketType", jSONObject.optString("marketType"));
        jSONObject2.put("method", LockedPlanMethods.methodOf(jSONObject, jSONObject.optString("key")));
        jSONObject2.put("direction", str4);
        jSONObject2.put("entry", optDouble);
        jSONObject2.put("stopLoss", optDouble2);
        jSONObject2.put("takeProfit1", jSONObject.optDouble("takeProfit1"));
        jSONObject2.put("takeProfit2", jSONObject.optDouble("takeProfit2"));
        jSONObject2.put("takeProfit3", jSONObject.optDouble("takeProfit3"));
        jSONObject2.put("createdAt", jSONObject.optLong("lockedAt"));
        if (z2) {
            j2 = j;
            jSONObject2.put("triggeredAt", jSONObject.optLong("activatedAt", j2));
        } else {
            j2 = j;
            jSONObject2.put("triggeredAt", JSONObject.NULL);
        }
        jSONObject2.put("closedAt", j2);
        jSONObject2.put("outcome", str3);
        jSONObject2.put("highestTp", i3);
        jSONObject2.put("rAchieved", rAchieved(str4, optDouble, optDouble2, jSONObject, str3, i3));
        return jSONObject2;
    }

    private static double rAchieved(String str, double d, double d2, JSONObject jSONObject, String str2, int i) {
        String str3;
        double abs = Math.abs(d - d2);
        if (abs <= 0.0d) {
            return 0.0d;
        }
        if ("SL".equals(str2) && i <= 0) {
            return -1.0d;
        }
        int i2 = 3;
        if (!"TP3".equals(str2) && i != 3) {
            i2 = (i == 2 || "TP2".equals(str2)) ? 2 : (i == 1 || "TP1".equals(str2)) ? 1 : 0;
        }
        if (!"SL".equals(str2) || i <= 0) {
            i = i2;
        }
        if (i <= 0) {
            return 0.0d;
        }
        if (i == 1) {
            str3 = "takeProfit1";
        } else {
            str3 = i == 2 ? "takeProfit2" : "takeProfit3";
        }
        double optDouble = jSONObject.optDouble(str3);
        return ("BUY".equals(str) ? optDouble - d : d - optDouble) / abs;
    }
}
