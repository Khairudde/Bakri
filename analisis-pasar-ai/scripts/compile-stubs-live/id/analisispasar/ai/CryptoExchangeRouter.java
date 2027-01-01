package id.analisispasar.ai;

import org.json.JSONObject;

public final class CryptoExchangeRouter {
    private CryptoExchangeRouter() {}

    public static String readPreferred(JSONObject config) {
        return "auto";
    }
}
