package id.analisispasar.ai;

import android.content.Intent;
import java.util.Map;

public final class NotificationTarget {
    private NotificationTarget() {}

    public static Map<String, String> statisExtras(
            String assetId, String symbol, String exchange, String market, String timeframe, String signal, long notifiedAt, String method) {
        return null;
    }

    public static Map<String, String> liveExtras(
            String assetId, String symbol, String exchange, String market, String timeframe, String bias, long notifiedAt) {
        return null;
    }

    public static void apply(Intent intent, Map<String, String> extras) {}
}
