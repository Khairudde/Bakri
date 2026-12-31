package id.analisispasar.ai;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import kotlinx.coroutines.DebugKt;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class CryptoExchangeRouter {
    public static final List<String> FALLBACK_ORDER = Arrays.asList("binance", "bybit", "okx", "bitget", "gateio", "coinbase", "kraken");

    private CryptoExchangeRouter() {
    }

    public static String readPreferred(JSONObject jSONObject) {
        String optString;
        if (jSONObject == null || (optString = jSONObject.optString("cryptoExchange", DebugKt.DEBUG_PROPERTY_VALUE_AUTO)) == null) {
            return DebugKt.DEBUG_PROPERTY_VALUE_AUTO;
        }
        String lowerCase = optString.trim().toLowerCase(Locale.US);
        return FALLBACK_ORDER.contains(lowerCase) ? lowerCase : DebugKt.DEBUG_PROPERTY_VALUE_AUTO;
    }

    public static List<String> candleSources(String str) {
        String lowerCase = str == null ? DebugKt.DEBUG_PROPERTY_VALUE_AUTO : str.trim().toLowerCase(Locale.US);
        ArrayList arrayList = new ArrayList();
        List<String> list = FALLBACK_ORDER;
        if (list.contains(lowerCase)) {
            arrayList.add(lowerCase);
            return arrayList;
        }
        for (String str2 : list) {
            if (!arrayList.contains(str2)) {
                arrayList.add(str2);
            }
        }
        return arrayList;
    }

    public static String displayName(String str) {
        return "binance".equals(str) ? "Binance" : "bybit".equals(str) ? "Bybit" : "okx".equals(str) ? "OKX" : "bitget".equals(str) ? "Bitget" : "gateio".equals(str) ? "Gate.io" : "coinbase".equals(str) ? "Coinbase" : "kraken".equals(str) ? "Kraken" : "Otomatis";
    }
}
