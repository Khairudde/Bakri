package id.analisispasar.ai;

import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import androidx.core.app.NotificationCompat;
import id.analisispasar.ai.LockedPlanMethodEngine;
import id.analisispasar.ai.SignalEngine;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.TimeZone;
import java.util.function.Supplier;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class LockedPlanMonitor {
    private static final ThreadLocal<Integer> CANDLE_LIMIT;

    private LockedPlanMonitor() {
    }

    static {
        final Supplier supplier = new Supplier() { // from class: id.analisispasar.ai.LockedPlanMonitor$$ExternalSyntheticLambda0
            @Override // java.util.function.Supplier
            public final Object get() {
                return LockedPlanMonitor.lambda$static$0();
            }
        };
        CANDLE_LIMIT = new ThreadLocal() { // from class: id.analisispasar.ai.LockedPlanMonitor$$ExternalSyntheticThreadLocal1
            @Override // java.lang.ThreadLocal
            protected /* synthetic */ Object initialValue() {
                return supplier.get();
            }
        };
    }

    static /* synthetic */ Integer lambda$static$0() {
        return 200;
    }

    public static void evaluateAll(Context context) {
        evaluateAll(context, context == null ? 0L : MarketMonitorStore.lastScanAt(context));
    }

    /*  JADX ERROR: Type inference failed
        jadx.core.utils.exceptions.JadxOverflowException: Type inference error: updates count limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:77)
        */
    public static void evaluateAll(android.content.Context r33, long r34) {
        /*
            Method dump skipped, instructions count: 947
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: id.analisispasar.ai.LockedPlanMonitor.evaluateAll(android.content.Context, long):void");
    }

    static int candleLimit() {
        Integer num = CANDLE_LIMIT.get();
        if (num == null) {
            return 200;
        }
        return num.intValue();
    }

    static String withLimit(String str) {
        if (str == null) {
            return "";
        }
        return str.replace("limit=200", "limit=" + candleLimit());
    }

    /* JADX WARN: Can't wrap try/catch for region: R(15:0|1|(3:27|28|(14:30|(1:44)(2:35|36)|37|38|39|4|(1:26)|8|9|10|(2:14|15)|(1:21)|22|23))|3|4|(1:6)|26|8|9|10|(3:12|14|15)|(2:19|21)|22|23|(1:(0))) */
    /* JADX WARN: Removed duplicated region for block: B:12:0x006c A[Catch: Exception -> 0x007f, TryCatch #0 {Exception -> 0x007f, blocks: (B:10:0x0066, B:12:0x006c, B:14:0x0072), top: B:9:0x0066 }] */
    /* JADX WARN: Removed duplicated region for block: B:18:0x0081 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:6:0x005b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static JSONObject renew(JSONObject jSONObject, JSONObject jSONObject2, List<SignalEngine.Candle> list, String str, long j) throws Exception {
        String str2;
        List<SignalEngine.Candle> list2;
        List<SignalEngine.Candle> list3;
        List<SignalEngine.Candle> list4;
        String str3;
        List<SignalEngine.Candle> fetchEvalCandles;
        String str4 = "15m";
        String methodOf = LockedPlanMethods.methodOf(jSONObject, jSONObject.optString("key"));
        String entryTimeframe = LockedPlanMethods.entryTimeframe(methodOf);
        SignalEngine.Candle candle = null;
        if (jSONObject2 != null) {
            try {
            } catch (Exception unused) {
                str4 = entryTimeframe;
                str2 = null;
            }
            if (jSONObject2.length() > 0) {
                list2 = fetchCandles(jSONObject2, jSONObject, entryTimeframe);
                if (!"scalping".equals(methodOf) || (list2 != null && list2.size() >= 35)) {
                    str4 = entryTimeframe;
                    str2 = null;
                } else {
                    list2 = fetchCandles(jSONObject2, jSONObject, "15m");
                    str2 = "Data M5 tidak tersedia; entry memakai M15.";
                }
                try {
                    list3 = fetchCandles(jSONObject2, jSONObject, LockedPlanMethods.confirmTimeframe(methodOf));
                    list4 = fetchCandles(jSONObject2, jSONObject, LockedPlanMethods.trendTimeframe(methodOf));
                    String str5 = str2;
                    entryTimeframe = str4;
                    str3 = str5;
                    String str6 = entryTimeframe;
                    str2 = str3;
                    str4 = str6;
                } catch (Exception unused2) {
                    list2 = list;
                    list3 = list2;
                    list4 = list3;
                    if (list2 != null) {
                    }
                    list2 = list;
                    LockedPlanMethodEngine.Decision decide = LockedPlanMethodEngine.decide(methodOf, list2, list3, list4);
                    fetchEvalCandles = fetchEvalCandles(jSONObject2, jSONObject);
                    if (fetchEvalCandles != null) {
                    }
                    if (candle == null) {
                    }
                    return LockedPlanMethodEngine.toPlan(jSONObject, decide, methodOf, str4, str2, j, str, wibClock(j), candle);
                }
                if (list2 != null || list2.isEmpty()) {
                    list2 = list;
                }
                LockedPlanMethodEngine.Decision decide2 = LockedPlanMethodEngine.decide(methodOf, list2, list3, list4);
                fetchEvalCandles = fetchEvalCandles(jSONObject2, jSONObject);
                if (fetchEvalCandles != null && !fetchEvalCandles.isEmpty()) {
                    candle = fetchEvalCandles.get(fetchEvalCandles.size() - 1);
                }
                if (candle == null && list2 != null && !list2.isEmpty()) {
                    candle = list2.get(list2.size() - 1);
                }
                return LockedPlanMethodEngine.toPlan(jSONObject, decide2, methodOf, str4, str2, j, str, wibClock(j), candle);
            }
        }
        list2 = list;
        list3 = list2;
        list4 = list3;
        str3 = null;
        String str62 = entryTimeframe;
        str2 = str3;
        str4 = str62;
        if (list2 != null) {
        }
        list2 = list;
        LockedPlanMethodEngine.Decision decide22 = LockedPlanMethodEngine.decide(methodOf, list2, list3, list4);
        fetchEvalCandles = fetchEvalCandles(jSONObject2, jSONObject);
        if (fetchEvalCandles != null) {
            candle = fetchEvalCandles.get(fetchEvalCandles.size() - 1);
        }
        if (candle == null) {
            candle = list2.get(list2.size() - 1);
        }
        return LockedPlanMethodEngine.toPlan(jSONObject, decide22, methodOf, str4, str2, j, str, wibClock(j), candle);
    }

    private static String higherTimeframe(String str) {
        if ("15m".equals(str) || "1m".equals(str) || "5m".equals(str)) {
            return "1H";
        }
        if ("1H".equals(str) || "30m".equals(str)) {
            return "4H";
        }
        return "1D";
    }

    private static JSONObject findAsset(JSONArray jSONArray, String str) {
        if (jSONArray == null) {
            return new JSONObject();
        }
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONObject optJSONObject = jSONArray.optJSONObject(i);
            if (optJSONObject != null && str.equals(optJSONObject.optString("id"))) {
                return optJSONObject;
            }
        }
        return new JSONObject();
    }

    private static List<SignalEngine.Candle> fetchEvalCandles(JSONObject jSONObject, JSONObject jSONObject2) throws Exception {
        String methodOf = LockedPlanMethods.methodOf(jSONObject2, jSONObject2.optString("key"));
        try {
            List<SignalEngine.Candle> fetchCandles = fetchCandles(jSONObject, jSONObject2, LockedPlanMethods.evalTimeframe(methodOf));
            if (fetchCandles.size() >= 2) {
                return fetchCandles;
            }
        } catch (Exception unused) {
        }
        try {
            List<SignalEngine.Candle> fetchCandles2 = fetchCandles(jSONObject, jSONObject2, "5m");
            if (fetchCandles2.size() >= 2) {
                return fetchCandles2;
            }
        } catch (Exception unused2) {
        }
        return fetchCandles(jSONObject, jSONObject2, jSONObject2.optString("timeframe", LockedPlanMethods.entryTimeframe(methodOf)));
    }

    private static List<SignalEngine.Candle> fetchCandles(JSONObject jSONObject, JSONObject jSONObject2) throws Exception {
        return fetchCandles(jSONObject, jSONObject2, jSONObject2.optString("timeframe", "1H"));
    }

    private static List<SignalEngine.Candle> fetchCandles(JSONObject jSONObject, JSONObject jSONObject2, String str) throws Exception {
        List<SignalEngine.Candle> fetchSpot;
        List<SignalEngine.Candle> fetchFutures;
        String optString = jSONObject.optString("binanceSymbol");
        boolean z = "crypto".equals(jSONObject.optString("category")) || jSONObject.optString("yahoo").endsWith("-USD");
        String optString2 = jSONObject2.optString("exchange", "binance");
        if (z && optString != null && !optString.isEmpty()) {
            String binanceInterval = binanceInterval(str);
            Exception e = null;
            if ("futures".equals(jSONObject2.optString("marketType", "spot"))) {
                Iterator<String> it = CryptoMarketTypeRouter.futuresCandleSources(optString2).iterator();
                while (it.hasNext()) {
                    try {
                        fetchFutures = fetchFutures(it.next(), optString, binanceInterval);
                    } catch (Exception e2) {
                        e = e2;
                    }
                    if (fetchFutures.size() >= 2) {
                        return fetchFutures;
                    }
                }
            }
            Iterator<String> it2 = CryptoExchangeRouter.candleSources(optString2).iterator();
            while (it2.hasNext()) {
                try {
                    fetchSpot = fetchSpot(it2.next(), optString, binanceInterval, str);
                } catch (Exception e3) {
                    e = e3;
                }
                if (fetchSpot.size() >= 2) {
                    return fetchSpot;
                }
            }
            if (optString2 != null && !"auto".equals(optString2)) {
                if (e != null) {
                    throw e;
                }
                throw new IllegalStateException("Candle broker terpilih tidak tersedia");
            }
            if (e != null) {
                if (jSONObject.optString("yahoo") == null) {
                    throw e;
                }
                if (jSONObject.optString("yahoo").isEmpty()) {
                    throw e;
                }
            }
        }
        String optString3 = jSONObject.optString("yahoo");
        if (optString3 == null || optString3.isEmpty()) {
            throw new IllegalStateException("Yahoo kosong");
        }
        if ("4H".equals(str)) {
            return resample4h(parseYahoo(httpGet("https://query1.finance.yahoo.com/v8/finance/chart/" + optString3 + "?interval=60m&range=6mo")));
        }
        return parseYahoo(httpGet("https://query1.finance.yahoo.com/v8/finance/chart/" + optString3 + "?interval=" + yahooInterval(str) + "&range=" + yahooRange(str)));
    }

    private static List<SignalEngine.Candle> fetchSpot(String str, String str2, String str3, String str4) throws Exception {
        String substring = str2.endsWith("USDT") ? str2.substring(0, str2.length() - 4) : str2;
        if ("binance".equals(str)) {
            return parseBinance(httpGet(withLimit("https://data-api.binance.vision/api/v3/klines?symbol=" + str2 + "&interval=" + str3 + "&limit=200")));
        }
        String str5 = "1d";
        String str6 = "4h";
        String str7 = "15m";
        if ("bybit".equals(str)) {
            return parseBybit(httpGet(withLimit("https://api.bybit.com/v5/market/kline?category=spot&symbol=" + str2 + "&interval=" + ("1m".equals(str3) ? "1" : "5m".equals(str3) ? "5" : "15m".equals(str3) ? "15" : "4h".equals(str3) ? "240" : "1d".equals(str3) ? "D" : "60") + "&limit=200")));
        }
        if ("okx".equals(str)) {
            if ("1m".equals(str3)) {
                str7 = "1m";
            } else if ("5m".equals(str3)) {
                str7 = "5m";
            } else if (!"15m".equals(str3)) {
                str7 = "4h".equals(str3) ? "4H" : "1d".equals(str3) ? "1D" : "1H";
            }
            return parseOkx(httpGet(withLimit("https://www.okx.com/api/v5/market/candles?instId=" + substring + "-USDT&bar=" + str7 + "&limit=200")));
        }
        if ("bitget".equals(str)) {
            if ("1m".equals(str3)) {
                str6 = "1min";
            } else if ("5m".equals(str3)) {
                str6 = "5min";
            } else if ("15m".equals(str3)) {
                str6 = "15min";
            } else if (!"4h".equals(str3)) {
                str6 = "1d".equals(str3) ? "1day" : "1h";
            }
            return parseBitget(httpGet(withLimit("https://api.bitget.com/api/v2/spot/market/candles?symbol=" + str2 + "&granularity=" + str6 + "&limit=200")));
        }
        if ("gateio".equals(str)) {
            if ("1m".equals(str3)) {
                str5 = "1m";
            } else if ("5m".equals(str3)) {
                str5 = "5m";
            } else if ("15m".equals(str3)) {
                str5 = "15m";
            } else if ("4h".equals(str3)) {
                str5 = "4h";
            } else if (!"1d".equals(str3)) {
                str5 = "1h";
            }
            return parseGateSpot(httpGet(withLimit("https://api.gateio.ws/api/v4/spot/candlesticks?currency_pair=" + substring + "_USDT&interval=" + str5 + "&limit=200")));
        }
        if ("coinbase".equals(str)) {
            List<SignalEngine.Candle> parseCoinbase = parseCoinbase(httpGet("https://api.exchange.coinbase.com/products/" + substring + "-USD/candles?granularity=" + ("1m".equals(str3) ? 60 : "5m".equals(str3) ? 300 : "15m".equals(str3) ? 900 : "1d".equals(str3) ? 86400 : 3600)));
            return "4H".equals(str4) ? resample4h(parseCoinbase) : parseCoinbase;
        }
        if ("kraken".equals(str)) {
            String str8 = "BTC".equals(substring) ? "XBTUSD" : "DOGE".equals(substring) ? "XDGUSD" : substring + "USD";
            if ("1m".equals(str3)) {
                r1 = 1;
            } else if ("5m".equals(str3)) {
                r1 = 5;
            } else if ("15m".equals(str3)) {
                r1 = 15;
            } else if ("4h".equals(str3)) {
                r1 = 240;
            } else if ("1d".equals(str3)) {
                r1 = 1440;
            }
            return parseKraken(httpGet("https://api.kraken.com/0/public/OHLC?pair=" + str8 + "&interval=" + r1));
        }
        throw new IllegalStateException("Sumber candle tidak dikenal");
    }

    private static List<SignalEngine.Candle> fetchFutures(String str, String str2, String str3) throws Exception {
        String withLimit = withLimit(CryptoMarketTypeRouter.futuresCandleUrl(str, str2, str3));
        if ("binance".equals(str)) {
            return parseBinance(httpGet(withLimit));
        }
        if ("bybit".equals(str)) {
            return parseBybit(httpGet(withLimit));
        }
        if ("okx".equals(str)) {
            return parseOkx(httpGet(withLimit));
        }
        if ("bitget".equals(str)) {
            return parseBitget(httpGet(withLimit));
        }
        if ("gateio".equals(str)) {
            return parseGateFutures(httpGet(withLimit));
        }
        throw new IllegalStateException("Sumber futures tidak dikenal");
    }

    static List<SignalEngine.Candle> resample4h(List<SignalEngine.Candle> list) {
        ArrayList arrayList = new ArrayList();
        int i = 0;
        while (i < list.size()) {
            SignalEngine.Candle candle = list.get(i);
            long j = candle.time / 14400;
            double d = candle.high;
            double d2 = candle.low;
            double d3 = candle.close;
            double d4 = d2;
            double d5 = d;
            while (i < list.size() && list.get(i).time / 14400 == j) {
                SignalEngine.Candle candle2 = list.get(i);
                d5 = Math.max(d5, candle2.high);
                d4 = Math.min(d4, candle2.low);
                i++;
                d3 = candle2.close;
            }
            arrayList.add(new SignalEngine.Candle(candle.open, d5, d4, d3, j * 14400));
        }
        return arrayList;
    }

    private static long seconds(long j) {
        return j > 10000000000L ? j / 1000 : j;
    }

    private static List<SignalEngine.Candle> parseBybit(String str) throws Exception {
        JSONArray jSONArray = new JSONObject(str).getJSONObject("result").getJSONArray("list");
        ArrayList arrayList = new ArrayList();
        for (int length = jSONArray.length() - 1; length >= 0; length--) {
            JSONArray jSONArray2 = jSONArray.getJSONArray(length);
            arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(1), jSONArray2.getDouble(2), jSONArray2.getDouble(3), jSONArray2.getDouble(4), seconds(jSONArray2.getLong(0))));
        }
        return arrayList;
    }

    private static List<SignalEngine.Candle> parseOkx(String str) throws Exception {
        JSONArray jSONArray = new JSONObject(str).getJSONArray("data");
        ArrayList arrayList = new ArrayList();
        for (int length = jSONArray.length() - 1; length >= 0; length--) {
            JSONArray jSONArray2 = jSONArray.getJSONArray(length);
            arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(1), jSONArray2.getDouble(2), jSONArray2.getDouble(3), jSONArray2.getDouble(4), seconds(jSONArray2.getLong(0))));
        }
        return arrayList;
    }

    private static List<SignalEngine.Candle> parseBitget(String str) throws Exception {
        JSONArray jSONArray = new JSONObject(str).getJSONArray("data");
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONArray jSONArray2 = jSONArray.getJSONArray(i);
            arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(1), jSONArray2.getDouble(2), jSONArray2.getDouble(3), jSONArray2.getDouble(4), seconds(jSONArray2.getLong(0))));
        }
        return arrayList;
    }

    private static List<SignalEngine.Candle> parseGateSpot(String str) throws Exception {
        JSONArray jSONArray = new JSONArray(str);
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONArray jSONArray2 = jSONArray.getJSONArray(i);
            arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(5), jSONArray2.getDouble(3), jSONArray2.getDouble(4), jSONArray2.getDouble(2), seconds(jSONArray2.getLong(0))));
        }
        return arrayList;
    }

    private static List<SignalEngine.Candle> parseGateFutures(String str) throws Exception {
        JSONArray jSONArray = new JSONArray(str);
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONObject jSONObject = jSONArray.getJSONObject(i);
            arrayList.add(new SignalEngine.Candle(jSONObject.getDouble("o"), jSONObject.getDouble("h"), jSONObject.getDouble("l"), jSONObject.getDouble("c"), seconds(jSONObject.optLong("t", 0L))));
        }
        return arrayList;
    }

    private static List<SignalEngine.Candle> parseCoinbase(String str) throws Exception {
        JSONArray jSONArray = new JSONArray(str);
        ArrayList arrayList = new ArrayList();
        for (int length = jSONArray.length() - 1; length >= 0; length--) {
            JSONArray jSONArray2 = jSONArray.getJSONArray(length);
            arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(3), jSONArray2.getDouble(2), jSONArray2.getDouble(1), jSONArray2.getDouble(4), seconds(jSONArray2.getLong(0))));
        }
        return arrayList;
    }

    private static List<SignalEngine.Candle> parseKraken(String str) throws Exception {
        JSONArray jSONArray;
        JSONObject jSONObject = new JSONObject(str).getJSONObject("result");
        Iterator<String> keys = jSONObject.keys();
        while (true) {
            if (!keys.hasNext()) {
                jSONArray = null;
                break;
            }
            String next = keys.next();
            if (!"last".equals(next)) {
                jSONArray = jSONObject.getJSONArray(next);
                break;
            }
        }
        if (jSONArray == null) {
            throw new IllegalStateException("Candle Kraken kosong");
        }
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONArray jSONArray2 = jSONArray.getJSONArray(i);
            arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(1), jSONArray2.getDouble(2), jSONArray2.getDouble(3), jSONArray2.getDouble(4), seconds(jSONArray2.getLong(0))));
        }
        return arrayList;
    }

    private static String binanceInterval(String str) {
        if ("15m".equals(str) || "1m".equals(str) || "5m".equals(str) || "30m".equals(str)) {
            return str;
        }
        if ("4H".equals(str)) {
            return "4h";
        }
        if ("1D".equals(str) || "1W".equals(str)) {
            return "1d";
        }
        return "1h";
    }

    private static String yahooInterval(String str) {
        if ("1m".equals(str)) {
            return "1m";
        }
        if ("5m".equals(str)) {
            return "5m";
        }
        if ("15m".equals(str)) {
            return "15m";
        }
        if ("1D".equals(str) || "1W".equals(str)) {
            return "1d";
        }
        "4H".equals(str);
        return "60m";
    }

    private static String yahooRange(String str) {
        if ("1m".equals(str)) {
            return "7d";
        }
        if ("5m".equals(str) || "15m".equals(str)) {
            return "60d";
        }
        if ("1D".equals(str) || "1W".equals(str)) {
            return "1y";
        }
        return "3mo";
    }

    private static List<SignalEngine.Candle> parseBinance(String str) throws Exception {
        JSONArray jSONArray = new JSONArray(str);
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONArray jSONArray2 = jSONArray.getJSONArray(i);
            long j = jSONArray2.getLong(0);
            if (j > 10000000000L) {
                j /= 1000;
            }
            arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(1), jSONArray2.getDouble(2), jSONArray2.getDouble(3), jSONArray2.getDouble(4), j));
        }
        return arrayList;
    }

    private static List<SignalEngine.Candle> parseYahoo(String str) throws Exception {
        JSONObject jSONObject = new JSONObject(str).getJSONObject("chart").getJSONArray("result").getJSONObject(0);
        JSONObject jSONObject2 = jSONObject.getJSONObject("indicators").getJSONArray("quote").getJSONObject(0);
        JSONArray optJSONArray = jSONObject.optJSONArray("timestamp");
        JSONArray jSONArray = jSONObject2.getJSONArray("open");
        JSONArray jSONArray2 = jSONObject2.getJSONArray("high");
        JSONArray jSONArray3 = jSONObject2.getJSONArray("low");
        JSONArray jSONArray4 = jSONObject2.getJSONArray("close");
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray4.length(); i++) {
            if (!jSONArray.isNull(i) && !jSONArray2.isNull(i) && !jSONArray3.isNull(i) && !jSONArray4.isNull(i)) {
                long j = (optJSONArray == null || optJSONArray.isNull(i)) ? 0L : optJSONArray.getLong(i);
                if (j > 10000000000L) {
                    j /= 1000;
                }
                arrayList.add(new SignalEngine.Candle(jSONArray.getDouble(i), jSONArray2.getDouble(i), jSONArray3.getDouble(i), jSONArray4.getDouble(i), j));
            }
        }
        return arrayList;
    }

    private static void notifyPlan(Context context, JSONObject jSONObject, String str, long j, String str2, String str3) {
        Intent intent = new Intent(context, (Class<?>) MainActivity.class);
        intent.setFlags(603979776);
        NotificationTarget.apply(intent, NotificationTarget.statisExtras(jSONObject.optString("assetId"), jSONObject.optString("symbol"), jSONObject.optString("exchange"), jSONObject.optString("marketType"), jSONObject.optString("timeframe"), "short".equals(jSONObject.optString("side")) ? "SELL" : "BUY", j, LockedPlanMethods.methodOf(jSONObject, jSONObject.optString("key"))));
        int notificationId = AlertDedupe.notificationId(str);
        NotificationCompat.Builder contentIntent = new NotificationCompat.Builder(context, MarketScanner.SIGNAL_CHANNEL).setSmallIcon(android.R.drawable.stat_notify_more).setContentTitle(str2).setContentText(str3).setStyle(new NotificationCompat.BigTextStyle().bigText(str3)).setPriority(1).setCategory(NotificationCompat.CATEGORY_ALARM).setVisibility(1).setDefaults(-1).setAutoCancel(true).setContentIntent(PendingIntent.getActivity(context, notificationId, intent, 201326592));
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (notificationManager != null) {
            notificationManager.notify(notificationId, contentIntent.build());
        }
    }

    private static String wibClock(long j) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("HH.mm", Locale.US);
        simpleDateFormat.setTimeZone(TimeZone.getTimeZone("Asia/Jakarta"));
        return simpleDateFormat.format(new Date(j));
    }

    private static String httpGet(String str) throws Exception {
        long[] jArr = {0, 400, 1200};
        Exception e = null;
        for (int i = 0; i < 3; i++) {
            long j = jArr[i];
            if (j > 0) {
                try {
                    Thread.sleep(j);
                } catch (InterruptedException e2) {
                    Thread.currentThread().interrupt();
                    throw e2;
                }
            }
            try {
                return httpGetOnce(str);
            } catch (Exception e3) {
                e = e3;
            }
        }
        if (e == null) {
            throw new IllegalStateException("HTTP gagal");
        }
        throw e;
    }

    private static String httpGetOnce(String str) throws Exception {
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
        httpURLConnection.setConnectTimeout(12000);
        httpURLConnection.setReadTimeout(12000);
        httpURLConnection.setRequestProperty("Accept", "application/json");
        httpURLConnection.setRequestProperty("User-Agent", "Mozilla/5.0 AnalisisPasarAI/2.12.2");
        int responseCode = httpURLConnection.getResponseCode();
        if (responseCode < 200 || responseCode >= 300) {
            httpURLConnection.disconnect();
            throw new IllegalStateException("HTTP " + responseCode);
        }
        StringBuilder sb = new StringBuilder();
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream(), StandardCharsets.UTF_8));
            while (true) {
                try {
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        bufferedReader.close();
                        httpURLConnection.disconnect();
                        return sb.toString();
                    }
                    sb.append(readLine);
                } finally {
                }
            }
        } catch (Throwable th) {
            httpURLConnection.disconnect();
            throw th;
        }
    }
}
