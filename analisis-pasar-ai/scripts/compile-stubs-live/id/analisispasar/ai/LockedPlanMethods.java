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
}
