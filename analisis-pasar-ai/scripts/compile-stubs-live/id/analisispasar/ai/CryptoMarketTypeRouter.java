package id.analisispasar.ai;

import org.json.JSONObject;

public final class CryptoMarketTypeRouter {
    private CryptoMarketTypeRouter() {}

    public static String readMarketType(JSONObject config) {
        return "spot";
    }

    public static java.util.List<String> futuresCandleSources(String exchange) {
        return java.util.Collections.emptyList();
    }

    public static String futuresCandleUrl(String exchange, String symbol, String interval) {
        return "";
    }
}
