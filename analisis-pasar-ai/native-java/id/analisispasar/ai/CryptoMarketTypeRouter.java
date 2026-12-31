package id.analisispasar.ai;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import kotlinx.coroutines.DebugKt;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class CryptoMarketTypeRouter {
    public static final List<String> FUTURES_ORDER = Arrays.asList("binance", "bybit", "okx", "bitget", "gateio");

    private CryptoMarketTypeRouter() {
    }

    public static String readMarketType(JSONObject jSONObject) {
        String optString;
        return (jSONObject == null || (optString = jSONObject.optString("marketType", "spot")) == null || !"futures".equals(optString.trim().toLowerCase(Locale.US))) ? "spot" : "futures";
    }

    public static boolean supportsFutures(String str) {
        return str != null && FUTURES_ORDER.contains(str.trim().toLowerCase(Locale.US));
    }

    public static List<String> futuresCandleSources(String str) {
        String lowerCase = str == null ? DebugKt.DEBUG_PROPERTY_VALUE_AUTO : str.trim().toLowerCase(Locale.US);
        ArrayList arrayList = new ArrayList();
        if (supportsFutures(lowerCase)) {
            arrayList.add(lowerCase);
            return arrayList;
        }
        for (String str2 : FUTURES_ORDER) {
            if (!arrayList.contains(str2)) {
                arrayList.add(str2);
            }
        }
        return arrayList;
    }

    public static String futuresCandleUrl(String str, String str2, String str3) {
        String substring = str2.endsWith("USDT") ? str2.substring(0, str2.length() - 4) : str2;
        if ("binance".equals(str)) {
            return "https://fapi.binance.com/fapi/v1/klines?symbol=" + str2 + "&interval=" + str3 + "&limit=200";
        }
        if ("bybit".equals(str)) {
            return "https://api.bybit.com/v5/market/kline?category=linear&symbol=" + str2 + "&interval=" + bybitInterval(str3) + "&limit=200";
        }
        if ("okx".equals(str)) {
            return "https://www.okx.com/api/v5/market/candles?instId=" + substring + "-USDT-SWAP&bar=" + okxBar(str3) + "&limit=200";
        }
        if ("bitget".equals(str)) {
            return "https://api.bitget.com/api/v2/mix/market/candles?symbol=" + str2 + "&productType=USDT-FUTURES&granularity=" + bitgetFuturesBar(str3) + "&limit=200";
        }
        if ("gateio".equals(str)) {
            return "https://api.gateio.ws/api/v4/futures/usdt/candlesticks?contract=" + substring + "_USDT&interval=" + gateInterval(str3) + "&limit=200";
        }
        throw new IllegalArgumentException("Sumber futures tidak dikenal");
    }

    private static String bybitInterval(String str) {
        return "1m".equals(str) ? "1" : "5m".equals(str) ? "5" : "15m".equals(str) ? "15" : "4h".equals(str) ? "240" : "1d".equals(str) ? "D" : "60";
    }

    private static String okxBar(String str) {
        if ("1m".equals(str)) {
            return "1m";
        }
        if ("5m".equals(str)) {
            return "5m";
        }
        if ("15m".equals(str)) {
            return "15m";
        }
        return "4h".equals(str) ? "4H" : "1d".equals(str) ? "1D" : "1H";
    }

    private static String bitgetFuturesBar(String str) {
        if ("1m".equals(str)) {
            return "1m";
        }
        if ("5m".equals(str)) {
            return "5m";
        }
        if ("15m".equals(str)) {
            return "15m";
        }
        return "4h".equals(str) ? "4H" : "1d".equals(str) ? "1D" : "1H";
    }

    private static String gateInterval(String str) {
        if ("1m".equals(str)) {
            return "1m";
        }
        if ("5m".equals(str)) {
            return "5m";
        }
        if ("15m".equals(str)) {
            return "15m";
        }
        if ("4h".equals(str)) {
            return "4h";
        }
        if ("1d".equals(str)) {
            return "1d";
        }
        return "1h";
    }
}
