package id.analisispasar.ai;

import org.json.JSONObject;

/* loaded from: classes.dex */
public final class LockedPlanMethods {
    public static String confirmTimeframe(String str) {
        return "swing".equals(str) ? "1D" : "scalping".equals(str) ? "15m" : "4H";
    }

    private LockedPlanMethods() {
    }

    public static boolean isMethod(String str) {
        return "scalping".equals(str) || "intraday".equals(str) || "swing".equals(str);
    }

    public static String fromLegacyTimeframe(String str) {
        if ("1m".equals(str) || "5m".equals(str)) {
            return "scalping";
        }
        if ("4H".equals(str) || "1D".equals(str) || "1W".equals(str)) {
            return "swing";
        }
        return "intraday";
    }

    public static String methodOf(JSONObject jSONObject, String str) {
        String str2 = "";
        String optString = jSONObject == null ? "" : jSONObject.optString("method", "");
        if (isMethod(optString)) {
            return optString;
        }
        if (str != null && str.contains("::")) {
            str2 = str.substring(str.lastIndexOf("::") + 2);
        }
        if (isMethod(str2)) {
            return str2;
        }
        if (str2.isEmpty()) {
            return fromLegacyTimeframe(jSONObject != null ? jSONObject.optString("timeframe", "1H") : "1H");
        }
        return fromLegacyTimeframe(str2);
    }

    public static String planKey(String str, String str2, String str3, String str4) {
        return str + "::" + str2 + "::" + str3 + "::" + str4;
    }

    public static long lifetimeMs(String str) {
        if ("scalping".equals(str)) {
            return 3600000L;
        }
        return "swing".equals(str) ? 604800000L : 86400000L;
    }

    public static String entryTimeframe(String str) {
        return "scalping".equals(str) ? "5m" : "swing".equals(str) ? "4H" : "1H";
    }

    public static String trendTimeframe(String str) {
        return "scalping".equals(str) ? "1H" : "swing".equals(str) ? "1D" : "4H";
    }

    public static String evalTimeframe(String str) {
        return "scalping".equals(str) ? "1m" : "5m";
    }

    public static double maxStopPct(String str) {
        if ("scalping".equals(str)) {
            return 2.0d;
        }
        return "swing".equals(str) ? 12.0d : 5.0d;
    }

    public static double maxStopAtr(String str) {
        return "scalping".equals(str) ? 3.0d : 0.0d;
    }

    public static double maxTargetPct(String str) {
        if ("scalping".equals(str)) {
            return 7.0d;
        }
        return "swing".equals(str) ? 36.0d : 16.0d;
    }

    public static String label(String str) {
        return "scalping".equals(str) ? "SCALPING" : "swing".equals(str) ? "SWING" : "INTRADAY";
    }

    public static double minStopAtr(String str) {
        if ("scalping".equals(str)) return 1.2d;
        return "swing".equals(str) ? 2.0d : 1.5d;
    }
}
