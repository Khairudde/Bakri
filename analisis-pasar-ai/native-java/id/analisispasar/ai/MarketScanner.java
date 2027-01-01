package id.analisispasar.ai;

import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.media.AudioAttributes;
import android.media.RingtoneManager;
import android.os.Build;
import androidx.core.app.NotificationCompat;
import id.analisispasar.ai.SignalEngine;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class MarketScanner {
    private static final int SCAN_BATCH = 8;
    public static final String SIGNAL_CHANNEL = "market_signals_v3";

    private MarketScanner() {
    }

    public static void scanOnce(Context context) {
        JSONObject loadConfig = MarketMonitorStore.loadConfig(context);
        if (!MarketMonitorStore.shouldKeepMonitoring(context) || !loadConfig.optBoolean("signalChanges", true)) {
            MarketMonitorStore.setLastScanAt(context, System.currentTimeMillis());
            return;
        }
        LiveStaticPlan.beginCycle();
        LiveStaticPlan.drainQueue(context);
        List<JSONObject> scopedAssets = scopedAssets(loadConfig);
        if (scopedAssets.isEmpty()) {
            MarketMonitorStore.setLastScanAt(context, System.currentTimeMillis());
            return;
        }
        int i = MarketMonitorStore.prefs(context).getInt("scanCursor", 0);
        int min = Math.min(8, scopedAssets.size());
        for (int i2 = 0; i2 < min; i2++) {
            try {
                evaluateAsset(context, scopedAssets.get((i + i2) % scopedAssets.size()));
            } catch (Exception unused) {
            }
            try {
                Thread.sleep(250L);
            } catch (InterruptedException unused2) {
                Thread.currentThread().interrupt();
            }
        }
        MarketMonitorStore.prefs(context).edit().putInt("scanCursor", (i + min) % scopedAssets.size()).apply();
        LiveStaticPlan.drainQueue(context);
        MarketMonitorStore.setLastScanAt(context, System.currentTimeMillis());
    }

    private static List<JSONObject> scopedAssets(JSONObject jSONObject) {
        ArrayList arrayList = new ArrayList();
        JSONArray optJSONArray = jSONObject.optJSONArray("assets");
        if (optJSONArray != null) {
            String optString = jSONObject.optString("scope", "all");
            HashSet hashSet = new HashSet();
            JSONArray optJSONArray2 = jSONObject.optJSONArray("watchlist");
            if (optJSONArray2 != null) {
                for (int i = 0; i < optJSONArray2.length(); i++) {
                    hashSet.add(optJSONArray2.optString(i));
                }
            }
            for (int i2 = 0; i2 < optJSONArray.length(); i2++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
                if (optJSONObject != null && (!"watchlist".equals(optString) || hashSet.contains(optJSONObject.optString("id")))) {
                    arrayList.add(optJSONObject);
                }
            }
        }
        return arrayList;
    }

    static final String[][] LIVE_METHODS = {
            {"scalping", "15m", "1h", "SCALPING", "15m", "1H"},
            {"intraday", "1h", "4h", "INTRADAY", "1H", "4H"},
            {"swing", "1d", "1w", "SWING", "1D", "1W"},
    };

    private static void evaluateAsset(Context context, JSONObject jSONObject) throws Exception {
        String assetId = jSONObject.optString("id");
        String symbol = jSONObject.optString("symbol");
        String category = jSONObject.optString("category");
        String yahoo = jSONObject.optString("yahoo");
        String binanceSymbol = jSONObject.optString("binanceSymbol");
        boolean crypto = "crypto".equals(category) || yahoo.endsWith("-USD");
        JSONObject config = MarketMonitorStore.loadConfig(context);
        String exchange = crypto ? CryptoExchangeRouter.readPreferred(config) : "macro";
        String marketType = crypto ? CryptoMarketTypeRouter.readMarketType(config) : "spot";
        for (int m = 0; m < LIVE_METHODS.length; m++) {
            String method = LIVE_METHODS[m][0];
            String entryIv = LIVE_METHODS[m][1];
            String htfIv = LIVE_METHODS[m][2];
            String label = LIVE_METHODS[m][3] + " " + LIVE_METHODS[m][4];
            String tfLabel = LIVE_METHODS[m][4];
            String htfLabel = LIVE_METHODS[m][5];
            try {
                List<SignalEngine.Candle> entryCandles;
                List<SignalEngine.Candle> htfCandles;
                if (crypto && binanceSymbol != null && !binanceSymbol.isEmpty()) {
                    entryCandles = fetchCryptoCandles(jSONObject, binanceSymbol, entryIv, exchange, marketType);
                    try {
                        htfCandles = fetchCryptoCandles(jSONObject, binanceSymbol, htfIv, exchange, marketType);
                    } catch (Exception unused) {
                        htfCandles = entryCandles;
                    }
                } else {
                    entryCandles = fetchYahooInterval(yahoo, tfLabel);
                    try {
                        htfCandles = fetchYahooInterval(yahoo, htfLabel);
                    } catch (Exception unused) {
                        htfCandles = entryCandles;
                    }
                }
                SignalEngine.Result analyze = SignalEngine.analyze(entryCandles, htfCandles, tfLabel, htfLabel);
                String biasKey = assetId + "::" + method;
                String lastBias = MarketMonitorStore.lastBias(context, biasKey);
                boolean hydrated = MarketMonitorStore.hydrated(context, biasKey);
                MarketMonitorStore.saveBias(context, biasKey, analyze.bias);
                long now = System.currentTimeMillis();
                if (SignalEngine.shouldNotify(lastBias, analyze.bias, hydrated) && MarketMonitorStore.canNotify(context, biasKey, now)) {
                    String key = AlertDedupe.key(assetId, exchange, marketType, label, "-", "signal:" + method + ":" + analyze.bias);
                    if (AlertDedupe.claim(context, key, now)) {
                        MarketMonitorStore.markNotified(context, biasKey, now);
                        notifySignal(context, assetId, symbol, analyze, jSONObject.optInt("decimals", 2), key, exchange, marketType, now, label);
                    }
                }
                if (analyze.actionable()) {
                    LiveStaticPlan.consider(context, jSONObject, method, exchange, marketType, analyze, entryCandles);
                }
            } catch (Exception unused) {
            }
            try {
                Thread.sleep(120L);
            } catch (InterruptedException interrupted) {
                Thread.currentThread().interrupt();
            }
        }
    }

    static List<SignalEngine.Candle> loadCandles(Context context, JSONObject asset, String interval) throws Exception {
        String category = asset.optString("category");
        String yahoo = asset.optString("yahoo");
        String binanceSymbol = asset.optString("binanceSymbol");
        boolean crypto = "crypto".equals(category) || yahoo.endsWith("-USD");
        if (crypto && binanceSymbol != null && !binanceSymbol.isEmpty()) {
            JSONObject config = MarketMonitorStore.loadConfig(context);
            return fetchCryptoCandles(
                    asset,
                    binanceSymbol,
                    interval,
                    CryptoExchangeRouter.readPreferred(config),
                    CryptoMarketTypeRouter.readMarketType(config));
        }
        return fetchYahooInterval(yahoo, interval);
    }

    private static List<SignalEngine.Candle> fetchYahooInterval(String yahoo, String timeframe) throws Exception {
        if ("15m".equals(timeframe) || "15m".equalsIgnoreCase(timeframe)) {
            return fetchYahoo(yahoo, "15m", "10d");
        }
        if ("1H".equals(timeframe) || "1h".equals(timeframe)) {
            return fetchYahoo(yahoo, "60m", "3mo");
        }
        if ("4H".equals(timeframe) || "4h".equals(timeframe)) {
            return resample4h(fetchYahoo(yahoo, "60m", "6mo"));
        }
        if ("1W".equals(timeframe) || "1w".equals(timeframe)) {
            return fetchYahoo(yahoo, "1wk", "5y");
        }
        if ("5m".equals(timeframe)) {
            return fetchYahoo(yahoo, "5m", "60d");
        }
        if ("1m".equals(timeframe)) {
            return fetchYahoo(yahoo, "1m", "7d");
        }
        return fetchYahoo(yahoo, "1d", "1y");
    }

    private static List<SignalEngine.Candle> resample4h(List<SignalEngine.Candle> hourly) {
        java.util.ArrayList<SignalEngine.Candle> out = new java.util.ArrayList<SignalEngine.Candle>();
        int i = 0;
        while (i < hourly.size()) {
            SignalEngine.Candle first = hourly.get(i);
            double high = first.high;
            double low = first.low;
            double close = first.close;
            int count = 0;
            while (i < hourly.size() && count < 4) {
                SignalEngine.Candle candle = hourly.get(i);
                high = Math.max(high, candle.high);
                low = Math.min(low, candle.low);
                close = candle.close;
                count++;
                i++;
            }
            if (count == 4) {
                out.add(new SignalEngine.Candle(first.open, high, low, close));
            }
        }
        return out;
    }

    private static List<SignalEngine.Candle> fetchCryptoCandles(JSONObject jSONObject, String str, String str2, String str3, String str4) throws Exception {
        List<SignalEngine.Candle> fetchExchangeCandles = null;
        List<SignalEngine.Candle> fetchFuturesCandles = null;
        Exception e = null;
        if ("futures".equals(str4)) {
            Iterator<String> it = CryptoMarketTypeRouter.futuresCandleSources(str3).iterator();
            while (it.hasNext()) {
                try {
                    fetchFuturesCandles = fetchFuturesCandles(str, str2, it.next());
                } catch (Exception e2) {
                    e = e2;
                }
                if (fetchFuturesCandles != null && fetchFuturesCandles.size() >= 50) {
                    return fetchFuturesCandles;
                }
            }
        }
        Iterator<String> it2 = CryptoExchangeRouter.candleSources(str3).iterator();
        while (it2.hasNext()) {
            try {
                fetchExchangeCandles = fetchExchangeCandles(jSONObject, str, str2, it2.next());
            } catch (Exception e3) {
                e = e3;
            }
            if (fetchExchangeCandles != null && fetchExchangeCandles.size() >= 50) {
                return fetchExchangeCandles;
            }
        }
        if (str3 != null && !"auto".equals(str3)) {
            if (e != null) {
                throw e;
            }
            throw new IllegalStateException("Candle broker terpilih tidak tersedia");
        }
        try {
            String optString = jSONObject.optString("yahoo");
            if ("1m".equals(str2)) {
                return fetchYahoo(optString, "1m", "7d");
            }
            if ("5m".equals(str2)) {
                return fetchYahoo(optString, "5m", "60d");
            }
            if ("15m".equals(str2)) {
                return fetchYahoo(optString, "15m", "10d");
            }
            if ("4h".equals(str2)) {
                return resample4h(fetchYahoo(optString, "60m", "6mo"));
            }
            if ("1w".equals(str2)) {
                return fetchYahoo(optString, "1wk", "5y");
            }
            if ("1d".equals(str2)) {
                return fetchYahoo(optString, "1d", "1y");
            }
            return "1h".equals(str2) ? fetchYahoo(optString, "60m", "3mo") : fetchYahoo(optString, "1d", "1y");
        } catch (Exception e4) {
            if (e != null) {
                throw e;
            }
            throw e4;
        }
    }

    private static List<SignalEngine.Candle> fetchExchangeCandles(JSONObject jSONObject, String str, String str2, String str3) throws Exception {
        String substring = str.endsWith("USDT") ? str.substring(0, str.length() - 4) : str;
        if ("binance".equals(str3)) {
            return fetchBinance(str, str2);
        }
        if ("bybit".equals(str3)) {
            return fetchBybit(str, str2);
        }
        if ("okx".equals(str3)) {
            return fetchOkx(substring, str2);
        }
        if ("bitget".equals(str3)) {
            return fetchBitget(str, str2);
        }
        if ("gateio".equals(str3)) {
            return fetchGate(substring, str2);
        }
        if ("coinbase".equals(str3)) {
            return fetchCoinbase(substring, str2);
        }
        if ("kraken".equals(str3)) {
            return fetchKraken(substring, str2);
        }
        throw new IllegalStateException("Sumber candle tidak dikenal");
    }

    private static List<SignalEngine.Candle> fetchFuturesCandles(String str, String str2, String str3) throws Exception {
        String futuresCandleUrl = CryptoMarketTypeRouter.futuresCandleUrl(str3, str, str2);
        if ("binance".equals(str3)) {
            return parseBinanceStyleKlines(httpGet(futuresCandleUrl), "Candle Binance Futures terlalu sedikit");
        }
        if ("bybit".equals(str3)) {
            return parseBybitStyleKlines(httpGet(futuresCandleUrl), "Candle Bybit Futures terlalu sedikit");
        }
        if ("okx".equals(str3)) {
            return parseOkxStyleKlines(httpGet(futuresCandleUrl), "Candle OKX Futures terlalu sedikit");
        }
        if ("bitget".equals(str3)) {
            return parseBitgetStyleKlines(httpGet(futuresCandleUrl), "Candle Bitget Futures terlalu sedikit");
        }
        if ("gateio".equals(str3)) {
            return parseGateFuturesKlines(httpGet(futuresCandleUrl));
        }
        throw new IllegalStateException("Sumber candle futures tidak dikenal");
    }

    private static List<SignalEngine.Candle> parseBinanceStyleKlines(String str, String str2) throws Exception {
        JSONArray jSONArray = new JSONArray(str);
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONArray jSONArray2 = jSONArray.getJSONArray(i);
            arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(1), jSONArray2.getDouble(2), jSONArray2.getDouble(3), jSONArray2.getDouble(4)));
        }
        if (arrayList.size() >= 50) {
            return arrayList;
        }
        throw new IllegalStateException(str2);
    }

    private static List<SignalEngine.Candle> parseBybitStyleKlines(String str, String str2) throws Exception {
        JSONArray jSONArray = new JSONObject(str).getJSONObject("result").getJSONArray("list");
        ArrayList arrayList = new ArrayList();
        for (int length = jSONArray.length() - 1; length >= 0; length--) {
            JSONArray jSONArray2 = jSONArray.getJSONArray(length);
            arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(1), jSONArray2.getDouble(2), jSONArray2.getDouble(3), jSONArray2.getDouble(4)));
        }
        if (arrayList.size() >= 50) {
            return arrayList;
        }
        throw new IllegalStateException(str2);
    }

    private static List<SignalEngine.Candle> parseOkxStyleKlines(String str, String str2) throws Exception {
        JSONArray jSONArray = new JSONObject(str).getJSONArray("data");
        ArrayList arrayList = new ArrayList();
        for (int length = jSONArray.length() - 1; length >= 0; length--) {
            JSONArray jSONArray2 = jSONArray.getJSONArray(length);
            arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(1), jSONArray2.getDouble(2), jSONArray2.getDouble(3), jSONArray2.getDouble(4)));
        }
        if (arrayList.size() >= 50) {
            return arrayList;
        }
        throw new IllegalStateException(str2);
    }

    private static List<SignalEngine.Candle> parseBitgetStyleKlines(String str, String str2) throws Exception {
        JSONArray jSONArray = new JSONObject(str).getJSONArray("data");
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONArray jSONArray2 = jSONArray.getJSONArray(i);
            arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(1), jSONArray2.getDouble(2), jSONArray2.getDouble(3), jSONArray2.getDouble(4)));
        }
        if (arrayList.size() >= 50) {
            return arrayList;
        }
        throw new IllegalStateException(str2);
    }

    private static List<SignalEngine.Candle> parseGateFuturesKlines(String str) throws Exception {
        JSONArray jSONArray = new JSONArray(str);
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONObject jSONObject = jSONArray.getJSONObject(i);
            arrayList.add(new SignalEngine.Candle(jSONObject.getDouble("o"), jSONObject.getDouble("h"), jSONObject.getDouble("l"), jSONObject.getDouble("c")));
        }
        if (arrayList.size() >= 50) {
            return arrayList;
        }
        throw new IllegalStateException("Candle Gate Futures terlalu sedikit");
    }

    private static List<SignalEngine.Candle> fetchBinance(String str, String str2) throws Exception {
        JSONArray jSONArray = new JSONArray(httpGet("https://data-api.binance.vision/api/v3/klines?symbol=" + str + "&interval=" + str2 + "&limit=200"));
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONArray jSONArray2 = jSONArray.getJSONArray(i);
            arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(1), jSONArray2.getDouble(2), jSONArray2.getDouble(3), jSONArray2.getDouble(4)));
        }
        if (arrayList.size() >= 50) {
            return arrayList;
        }
        throw new IllegalStateException("Candle Binance Vision terlalu sedikit");
    }

    private static List<SignalEngine.Candle> fetchBybit(String str, String str2) throws Exception {
        JSONArray jSONArray = new JSONObject(httpGet("https://api.bybit.com/v5/market/kline?category=spot&symbol=" + str + "&interval=" + ("1m".equals(str2) ? "1" : "5m".equals(str2) ? "5" : "15m".equals(str2) ? "15" : "4h".equals(str2) ? "240" : "1d".equals(str2) ? "D" : "1w".equals(str2) ? "W" : "60") + "&limit=200")).getJSONObject("result").getJSONArray("list");
        ArrayList arrayList = new ArrayList();
        for (int length = jSONArray.length() - 1; length >= 0; length--) {
            JSONArray jSONArray2 = jSONArray.getJSONArray(length);
            arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(1), jSONArray2.getDouble(2), jSONArray2.getDouble(3), jSONArray2.getDouble(4)));
        }
        if (arrayList.size() >= 50) {
            return arrayList;
        }
        throw new IllegalStateException("Candle Bybit terlalu sedikit");
    }

    private static List<SignalEngine.Candle> fetchOkx(String str, String str2) throws Exception {
        String str3 = "1m";
        if (!"1m".equals(str2)) {
            str3 = "5m";
            if (!"5m".equals(str2)) {
                str3 = "15m";
                if (!"15m".equals(str2)) {
                    str3 = "4h".equals(str2) ? "4H" : "1d".equals(str2) ? "1D" : "1w".equals(str2) ? "1W" : "1H";
                }
            }
        }
        JSONArray jSONArray = new JSONObject(httpGet("https://www.okx.com/api/v5/market/candles?instId=" + str + "-USDT&bar=" + str3 + "&limit=200")).getJSONArray("data");
        ArrayList arrayList = new ArrayList();
        for (int length = jSONArray.length() - 1; length >= 0; length--) {
            JSONArray jSONArray2 = jSONArray.getJSONArray(length);
            arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(1), jSONArray2.getDouble(2), jSONArray2.getDouble(3), jSONArray2.getDouble(4)));
        }
        if (arrayList.size() >= 50) {
            return arrayList;
        }
        throw new IllegalStateException("Candle OKX terlalu sedikit");
    }

    private static List<SignalEngine.Candle> fetchBitget(String str, String str2) throws Exception {
        JSONArray jSONArray = new JSONObject(httpGet("https://api.bitget.com/api/v2/spot/market/candles?symbol=" + str + "&granularity=" + ("1m".equals(str2) ? "1min" : "5m".equals(str2) ? "5min" : "15m".equals(str2) ? "15min" : "4h".equals(str2) ? "4h" : "1d".equals(str2) ? "1day" : "1w".equals(str2) ? "1week" : "1h") + "&limit=200")).getJSONArray("data");
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONArray jSONArray2 = jSONArray.getJSONArray(i);
            arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(1), jSONArray2.getDouble(2), jSONArray2.getDouble(3), jSONArray2.getDouble(4)));
        }
        if (arrayList.size() >= 50) {
            return arrayList;
        }
        throw new IllegalStateException("Candle Bitget terlalu sedikit");
    }

    private static List<SignalEngine.Candle> fetchGate(String str, String str2) throws Exception {
        String str3 = "1m";
        if (!"1m".equals(str2)) {
            str3 = "5m";
            if (!"5m".equals(str2)) {
                str3 = "15m";
                if (!"15m".equals(str2)) {
                    str3 = "4h";
                    if (!"4h".equals(str2)) {
                        str3 = "1d";
                        if (!"1d".equals(str2)) {
                            str3 = "1w".equals(str2) ? "7d" : "1h";
                        }
                    }
                }
            }
        }
        JSONArray jSONArray = new JSONArray(httpGet("https://api.gateio.ws/api/v4/spot/candlesticks?currency_pair=" + str + "_USDT&interval=" + str3 + "&limit=200"));
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONArray jSONArray2 = jSONArray.getJSONArray(i);
            arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(5), jSONArray2.getDouble(3), jSONArray2.getDouble(4), jSONArray2.getDouble(2)));
        }
        if (arrayList.size() >= 50) {
            return arrayList;
        }
        throw new IllegalStateException("Candle Gate terlalu sedikit");
    }

    private static List<SignalEngine.Candle> fetchCoinbase(String str, String str2) throws Exception {
        int i;
        JSONArray jSONArray = new JSONArray(httpGet("https://api.exchange.coinbase.com/products/" + str + "-USD/candles?granularity=" + ("1m".equals(str2) ? 60 : "5m".equals(str2) ? 300 : "15m".equals(str2) ? 900 : "1d".equals(str2) ? 86400 : 3600)));
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        int length = jSONArray.length() - 1;
        while (true) {
            i = 0;
            if (length < 0) {
                break;
            }
            JSONArray jSONArray2 = jSONArray.getJSONArray(length);
            arrayList.add(new long[]{jSONArray2.getLong(0)});
            arrayList2.add(new SignalEngine.Candle(jSONArray2.getDouble(3), jSONArray2.getDouble(2), jSONArray2.getDouble(1), jSONArray2.getDouble(4)));
            length--;
        }
        if (!"4h".equals(str2)) {
            if (arrayList2.size() >= 50) {
                return arrayList2;
            }
            throw new IllegalStateException("Candle Coinbase terlalu sedikit");
        }
        ArrayList arrayList3 = new ArrayList();
        int i2 = 0;
        while (i2 < arrayList2.size()) {
            long j = ((long[]) arrayList.get(i2))[i] / 14400;
            SignalEngine.Candle candle = (SignalEngine.Candle) arrayList2.get(i2);
            double d = candle.high;
            double d2 = candle.low;
            int i3 = i;
            double d3 = candle.close;
            int i4 = i3;
            for (long j2 = 14400; i2 < arrayList2.size() && ((long[]) arrayList.get(i2))[i3] / j2 == j; j2 = 14400) {
                SignalEngine.Candle candle2 = (SignalEngine.Candle) arrayList2.get(i2);
                d = Math.max(d, candle2.high);
                d2 = Math.min(d2, candle2.low);
                i4++;
                i2++;
                d3 = candle2.close;
            }
            if (i4 == 4) {
                arrayList3.add(new SignalEngine.Candle(candle.open, d, d2, d3));
            }
            i = i3;
        }
        if (arrayList3.size() >= 50) {
            return arrayList3;
        }
        throw new IllegalStateException("Candle Coinbase 4H terlalu sedikit");
    }

    private static List<SignalEngine.Candle> fetchKraken(String str, String str2) throws Exception {
        JSONArray jSONArray;
        JSONObject jSONObject = new JSONObject(httpGet("https://api.kraken.com/0/public/OHLC?pair=" + ("BTC".equals(str) ? "XBTUSD" : "DOGE".equals(str) ? "XDGUSD" : str + "USD") + "&interval=" + ("1m".equals(str2) ? 1 : "5m".equals(str2) ? 5 : "15m".equals(str2) ? 15 : "4h".equals(str2) ? 240 : "1d".equals(str2) ? 1440 : 60))).getJSONObject("result");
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
            arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(1), jSONArray2.getDouble(2), jSONArray2.getDouble(3), jSONArray2.getDouble(4)));
        }
        if (arrayList.size() >= 50) {
            return arrayList;
        }
        throw new IllegalStateException("Candle Kraken terlalu sedikit");
    }

    private static List<SignalEngine.Candle> fetchYahoo(String str, String str2, String str3) throws Exception {
        JSONArray jSONArray = new JSONObject(httpGet("https://query1.finance.yahoo.com/v8/finance/chart/" + str + "?interval=" + str2 + "&range=" + str3 + "&includePrePost=false")).getJSONObject("chart").getJSONArray("result");
        JSONObject jSONObject = jSONArray.getJSONObject(0).getJSONObject("indicators").getJSONArray("quote").getJSONObject(0);
        JSONArray jSONArray2 = jSONObject.getJSONArray("open");
        JSONArray jSONArray3 = jSONObject.getJSONArray("high");
        JSONArray jSONArray4 = jSONObject.getJSONArray("low");
        JSONArray jSONArray5 = jSONObject.getJSONArray("close");
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray5.length(); i++) {
            if (!jSONArray2.isNull(i) && !jSONArray3.isNull(i) && !jSONArray4.isNull(i) && !jSONArray5.isNull(i)) {
                arrayList.add(new SignalEngine.Candle(jSONArray2.getDouble(i), jSONArray3.getDouble(i), jSONArray4.getDouble(i), jSONArray5.getDouble(i)));
            }
        }
        if (arrayList.size() >= 50) {
            return arrayList;
        }
        throw new IllegalStateException("Candle Yahoo terlalu sedikit");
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

    private static void notifySignal(Context context, String str, String str2, SignalEngine.Result result, int i, String str3, String str4, String str5, long j, String timeframe) {
        ensureSignalChannel(context);
        Intent intent = new Intent(context, (Class<?>) MainActivity.class);
        intent.setFlags(603979776);
        NotificationTarget.apply(intent, NotificationTarget.liveExtras(str, str2, str4, str5, timeframe, result.bias, j));
        int notificationId = AlertDedupe.notificationId(str3);
        PendingIntent activity = PendingIntent.getActivity(context, notificationId, intent, 201326592);
        String format = String.format(Locale.US, "Harga %s · Entry %s · SL %s · TP1 %s", format(result.price, i), format(result.entry, i), format(result.stopLoss, i), format(result.takeProfit1, i));
        NotificationCompat.Builder contentIntent = new NotificationCompat.Builder(context, SIGNAL_CHANNEL).setSmallIcon(android.R.drawable.stat_notify_more).setContentTitle(NotificationCopy.liveTitle(str2, timeframe, result.bias)).setContentText(format).setStyle(new NotificationCompat.BigTextStyle().bigText(format)).setPriority(1).setCategory(NotificationCompat.CATEGORY_ALARM).setVisibility(1).setDefaults(-1).setAutoCancel(true).setContentIntent(activity);
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (notificationManager != null) {
            notificationManager.notify(notificationId, contentIntent.build());
        }
    }

    private static void ensureSignalChannel(Context context) {
        NotificationManager notificationManager;
        if (Build.VERSION.SDK_INT >= 26 && (notificationManager = (NotificationManager) context.getSystemService("notification")) != null) {
            NotificationChannel notificationChannel = new NotificationChannel(SIGNAL_CHANNEL, "Sinyal Trading", 4);
            notificationChannel.setDescription("Perubahan sinyal BUY/SELL di layar kunci");
            notificationChannel.enableVibration(true);
            notificationChannel.setVibrationPattern(new long[]{0, 250, 150, 250});
            notificationChannel.setLockscreenVisibility(1);
            notificationChannel.setSound(RingtoneManager.getDefaultUri(2), new AudioAttributes.Builder().setUsage(5).setContentType(4).build());
            notificationManager.createNotificationChannel(notificationChannel);
        }
    }

    private static String format(double d, int i) {
        return String.format(Locale.US, "%." + Math.max(0, i) + "f", Double.valueOf(d));
    }
}
