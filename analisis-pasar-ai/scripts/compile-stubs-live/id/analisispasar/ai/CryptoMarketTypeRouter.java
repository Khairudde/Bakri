package id.analisispasar.ai;

import org.json.JSONObject;

public final class CryptoMarketTypeRouter {
    private CryptoMarketTypeRouter() {}

    public static String readMarketType(JSONObject config) {
        return "spot";
    }
}
