package id.analisispasar.ai;

import org.json.JSONObject;

public final class CryptoExchangeRouter {
    private CryptoExchangeRouter() {}

    public static String readPreferred(JSONObject config) {
        return "auto";
    }

    public static java.util.List<String> candleSources(String exchange) {
        return java.util.Collections.emptyList();
    }
}
