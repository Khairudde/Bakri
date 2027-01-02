package id.analisispasar.ai;

import android.content.Context;

public final class AlertDedupe {
    private AlertDedupe() {}

    public static String key(String assetId, String exchange, String market, String label, String dash, String kind) {
        return assetId;
    }

    public static boolean claim(Context context, String key, long now) {
        return true;
    }

    public static int notificationId(String key) {
        return 1;
    }
}
