package id.analisispasar.ai;

import android.content.Context;
import org.json.JSONObject;

public final class PendampingRencana {
    private PendampingRencana() {}

    public static JSONObject bacaLokal(Context context) {
        return new JSONObject();
    }

    public static void simpanLokal(Context context, JSONObject payload) {}

    public static JSONObject rapikan(JSONObject raw) {
        return raw == null ? new JSONObject() : raw;
    }
}
