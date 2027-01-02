package id.analisispasar.ai;

public final class LockedPlanMethods {
    private LockedPlanMethods() {}

    public static String planKey(String assetId, String exchange, String marketType, String method) {
        return assetId + "::" + exchange + "::" + marketType + "::" + method;
    }

    public static String entryTimeframe(String method) {
        return "scalping".equals(method) ? "5m" : "swing".equals(method) ? "4H" : "1H";
    }

    public static String confirmTimeframe(String method) {
        return "swing".equals(method) ? "1D" : "scalping".equals(method) ? "15m" : "4H";
    }

    public static String trendTimeframe(String method) {
        return "scalping".equals(method) ? "1H" : "swing".equals(method) ? "1D" : "4H";
    }

    public static long lifetimeMs(String method) {
        if ("scalping".equals(method)) return 3600000L;
        return "swing".equals(method) ? 604800000L : 86400000L;
    }

    public static String fromLegacyTimeframe(String timeframe) {
        if ("1m".equals(timeframe) || "5m".equals(timeframe)) return "scalping";
        if ("4H".equals(timeframe) || "1D".equals(timeframe) || "1W".equals(timeframe)) return "swing";
        return "intraday";
    }

    public static String methodOf(org.json.JSONObject plan, String key) {
        String method = plan == null ? "" : plan.optString("method", "");
        if ("scalping".equals(method) || "intraday".equals(method) || "swing".equals(method)) return method;
        return "intraday";
    }
}
