package id.analisispasar.ai;

import android.content.Context;
import android.content.SharedPreferences;
import org.json.JSONObject;

public final class MarketMonitorStore {
    private MarketMonitorStore() {}

    public static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    public static final String PREFS = "apa_market_monitor";

    public static JSONObject loadConfig(Context context) {
        return new JSONObject();
    }

    public static JSONObject loadLockedPlans(Context context) {
        return new JSONObject();
    }

    public static boolean saveLockedPlans(Context context, JSONObject plans) {
        return true;
    }

    public static boolean shouldKeepMonitoring(Context context) {
        return true;
    }

    public static boolean shouldCancelAlarms(Context context) {
        return false;
    }

    public static void migrateIfNeeded(Context context) {}

    public static void setLastScanAt(Context context, long at) {}

    public static long lastScanAt(Context context) {
        return 0L;
    }

    public static String lastBias(Context context, String key) {
        return "";
    }

    public static boolean hydrated(Context context, String key) {
        return false;
    }

    public static void saveBias(Context context, String key, String bias) {}

    public static boolean canNotify(Context context, String key, long now) {
        return true;
    }

    public static void markNotified(Context context, String key, long now) {}
}
