package id.analisispasar.ai;

import android.content.Context;
import android.content.SharedPreferences;
import org.json.JSONObject;

public final class MarketMonitorStore {
    private MarketMonitorStore() {}

    public static SharedPreferences prefs(Context context) {
        return null;
    }

    public static JSONObject loadConfig(Context context) {
        return new JSONObject();
    }

    public static JSONObject loadLockedPlans(Context context) {
        return new JSONObject();
    }

    public static boolean saveLockedPlans(Context context, JSONObject plans) {
        return true;
    }
}
