package id.analisispasar.ai;

/* loaded from: classes.dex */
public final class NotificationCopy {
    private NotificationCopy() {
    }

    public static String liveTitle(String str, String str2, String str3) {
        return str + " (" + str2 + ") · LIVE · " + str3;
    }

    public static String statisTitle(String str, String str2, String str3, String str4) {
        return statisMethodTitle(str, LockedPlanMethods.fromLegacyTimeframe(str2), str3, str4);
    }

    public static String statisMethodTitle(String str, String str2, String str3, String str4) {
        String label = LockedPlanMethods.label(str2);
        if ("tp1".equals(str3)) {
            return str + " · STATIS " + label + " · TP1 TERCAPAI";
        }
        if ("tp2".equals(str3)) {
            return str + " · STATIS " + label + " · TP2 TERCAPAI";
        }
        if ("tp".equals(str3) || "tp3".equals(str3)) {
            return str + " · STATIS " + label + " · TP3 TERCAPAI";
        }
        if ("sl".equals(str3)) {
            return str + " · STATIS " + label + " · KENA SL";
        }
        if ("habis".equals(str3) || "expired".equals(str3)) {
            return str + " · STATIS " + label + " · BATAL (WAKTU HABIS)";
        }
        return str + " · STATIS " + label + " · AKTIF (" + ("SELL".equals(str4) ? "SELL" : "BUY") + ")";
    }

    public static String rapidTitle(String str, String str2, String str3) {
        return str + " (" + str2 + ") · HARGA · " + str3;
    }

    public static String radarTitle(String str, String str2, String str3) {
        return str + " (" + str2 + ") · RADAR A/B · " + str3;
    }

    public static String morningTitle() {
        return "RINGKASAN PAGI";
    }

    public static String testTitle(String str, String str2) {
        return str + " (" + str2 + ") · TES · NOTIFIKASI";
    }

    public static String monitorTitle() {
        return "PANTAU 24 JAM";
    }
}
