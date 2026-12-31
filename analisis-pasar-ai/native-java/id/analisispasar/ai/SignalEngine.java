package id.analisispasar.ai;

import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public final class SignalEngine {
    public static final double MAX_EXTENSION_ATR = 1.5d;
    public static final double MIN_ADX = 16.0d;
    public static final double MIN_RR = 1.55d;

    private SignalEngine() {
    }

    public static final class Candle {
        public final double close;
        public final double high;
        public final double low;
        public final double open;
        public final long time;

        public Candle(double d, double d2, double d3, double d4) {
            this(d, d2, d3, d4, 0L);
        }

        public Candle(double d, double d2, double d3, double d4, long j) {
            this.open = d;
            this.high = d2;
            this.low = d3;
            this.close = d4;
            this.time = j;
        }
    }

    public static final class Result {
        public final String bias;
        public final double entry;
        public final String orderKind;
        public final double price;
        public final String reason;
        public final double riskReward;
        public final double stopLoss;
        public final double takeProfit1;

        public Result(String str, double d, double d2, double d3, double d4, double d5, String str2) {
            this(str, d, d2, d3, d4, d5, str2, str);
        }

        public Result(String str, double d, double d2, double d3, double d4, double d5, String str2, String str3) {
            this.bias = str;
            this.price = d;
            this.entry = d2;
            this.stopLoss = d3;
            this.takeProfit1 = d4;
            this.riskReward = d5;
            this.reason = str2;
            this.orderKind = str3;
        }

        public boolean actionable() {
            return "BUY".equals(this.bias) || "STRONG BUY".equals(this.bias) || "SELL".equals(this.bias) || "STRONG SELL".equals(this.bias);
        }
    }

    public static Result analyze(List<Candle> list, List<Candle> list2) {
        return analyze(list, list2, "1H", "4H");
    }

    /* JADX WARN: Unreachable blocks removed: 2, instructions: 14 */
    public static Result analyze(List<Candle> list, List<Candle> list2, String str, String str2) {
        int i;
        String str3;
        double d;
        String str4;
        double d2;
        String str5;
        double d3;
        String str6;
        double d4;
        String str7;
        double d5;
        String str8;
        double d6;
        String str9;
        if (list == null || list.size() < 50) {
            return hold(0.0d, "Data candle belum cukup");
        }
        double[] closes = closes(list);
        boolean z = true;
        double d7 = closes[closes.length - 1];
        Double last = last(ema(closes, 20));
        Double last2 = last(ema(closes, 50));
        Double last3 = last(rsi(closes, 14));
        Double last4 = last(atr(list, 14));
        Adx adx = adx(list, 14);
        double doubleValue = (last4 == null || last4.doubleValue() <= 0.0d) ? 0.01d * d7 : last4.doubleValue();
        if (last == null || last2 == null) {
            i = 0;
        } else {
            i = (d7 <= last.doubleValue() || last.doubleValue() <= last2.doubleValue()) ? 0 : 2;
            if (d7 < last.doubleValue() && last.doubleValue() < last2.doubleValue()) {
                i -= 2;
            }
        }
        if (last3 != null) {
            if (last3.doubleValue() >= 55.0d) {
                i++;
            }
            if (last3.doubleValue() <= 45.0d) {
                i--;
            }
        }
        if (adx.adx != null && adx.plusDi != null && adx.minusDi != null && adx.adx.doubleValue() >= 18.0d) {
            if (adx.plusDi.doubleValue() > adx.minusDi.doubleValue()) {
                i++;
            }
            if (adx.minusDi.doubleValue() > adx.plusDi.doubleValue()) {
                i--;
            }
        }
        if (i >= 3) {
            str3 = "STRONG BUY";
        } else if (i >= 2) {
            str3 = "BUY";
        } else if (i <= -3) {
            str3 = "STRONG SELL";
        } else {
            str3 = i <= -2 ? "SELL" : "NETRAL / TUNGGU";
        }
        int side = side(str3);
        htfBias(list2);
        if (isActionable(str3) && adx.adx != null && adx.adx.doubleValue() < 16.0d) {
            return hold(d7, "Pasar sideways (ADX lemah)");
        }
        if (isActionable(str3)) {
            boolean emaTangled = emaTangled(d7, last, last2, doubleValue);
            d = doubleValue;
            if (emaTangled && momentumConflicts(last3, side)) {
                return hold(d7, "Pasar sideways (EMA kusut dan momentum bertentangan)");
            }
        } else {
            d = doubleValue;
        }
        double recentLow = recentLow(list);
        double recentHigh = recentHigh(list);
        Double nextSwingHigh = nextSwingHigh(list, d7);
        Double nextSwingLow = nextSwingLow(list, d7);
        String str10 = str3;
        if (!isOverextended(d7, last, d, str10)) {
            double d8 = d;
            boolean chasingNearbyBarrier = chasingNearbyBarrier(d7, d8, str10, nextSwingLow, nextSwingHigh);
            str10 = str10;
            d = d8;
            if (!chasingNearbyBarrier) {
                z = false;
            }
        }
        if (z && last == null) {
            return hold(d7, "Harga terlalu jauh dari EMA20 dan struktur pullback belum jelas — tunggu");
        }
        if (side(str10) > 0) {
            if (!z || last == null) {
                d4 = d;
                str7 = str10;
                d5 = d7;
            } else {
                double min = Math.min(d7 - (d * 0.05d), last.doubleValue() + (d * 0.35d));
                double d9 = d;
                str7 = str10;
                d5 = min;
                d4 = d9;
            }
            double min2 = Math.min(recentLow, d5 - (d4 * 0.9d)) - (d4 * 0.25d);
            double d10 = d5 - min2;
            double max = (Math.max(d10, d4 * 0.8d) * 1.55d) + d5;
            Double nextSwingHigh2 = nextSwingHigh(list, d5);
            if (nextSwingHigh2 != null && nextSwingHigh2.doubleValue() < max) {
                max = nextSwingHigh2.doubleValue();
            }
            double d11 = max;
            double max2 = (max - d5) / Math.max(d10, 1.0E-9d);
            if (min2 >= d5 || d11 <= d5) {
                return hold(d7, "Struktur entry/SL/TP belum valid — tunggu konfirmasi");
            }
            if (max2 < 1.55d) {
                return hold(d7, "R:R ke TP1 di bawah 1,55 — tunggu setup yang lebih layak");
            }
            if (z) {
                str9 = str7;
                d6 = d7;
                str8 = "BUY LIMIT";
            } else {
                str8 = str7;
                d6 = d7;
                str9 = str8;
            }
            return new Result(str9, d6, d5, min2, d11, max2, z ? "Harga overextended; tunggu pullback" : "", str8);
        }
        double d12 = d;
        if (side(str10) < 0) {
            if (!z || last == null) {
                str4 = str10;
                d2 = d7;
            } else {
                str4 = str10;
                d2 = Math.max((d12 * 0.05d) + d7, last.doubleValue() - (d12 * 0.35d));
            }
            double max3 = Math.max(recentHigh, (d12 * 0.9d) + d2) + (d12 * 0.25d);
            double d13 = max3 - d2;
            double max4 = d2 - (Math.max(d13, d12 * 0.8d) * 1.55d);
            Double nextSwingLow2 = nextSwingLow(list, d2);
            if (nextSwingLow2 != null && nextSwingLow2.doubleValue() > max4) {
                max4 = nextSwingLow2.doubleValue();
            }
            double d14 = max4;
            double max5 = (d2 - max4) / Math.max(d13, 1.0E-9d);
            if (max3 <= d2 || d14 >= d2) {
                return hold(d7, "Struktur entry/SL/TP belum valid — tunggu konfirmasi");
            }
            if (max5 < 1.55d) {
                return hold(d7, "R:R ke TP1 di bawah 1,55 — tunggu setup yang lebih layak");
            }
            if (z) {
                str6 = str4;
                d3 = d7;
                str5 = "SELL LIMIT";
            } else {
                str5 = str4;
                d3 = d7;
                str6 = str5;
            }
            return new Result(str6, d3, d2, max3, d14, max5, z ? "Harga overextended; tunggu pullback" : "", str5);
        }
        return hold(d7, "");
    }

    public static boolean isActionable(String str) {
        return "BUY".equals(str) || "STRONG BUY".equals(str) || "SELL".equals(str) || "STRONG SELL".equals(str);
    }

    public static boolean shouldNotify(String str, String str2, boolean z) {
        if (!isActionable(str2)) {
            return false;
        }
        return str == null || !str2.equals(str);
    }

    private static Result hold(double d, String str) {
        return new Result("NETRAL / TUNGGU", d, d, d, d, 0.0d, str);
    }

    private static int side(String str) {
        if ("BUY".equals(str) || "STRONG BUY".equals(str)) {
            return 1;
        }
        return ("SELL".equals(str) || "STRONG SELL".equals(str)) ? -1 : 0;
    }

    private static boolean emaTangled(double d, Double d2, Double d3, double d4) {
        return d2 != null && d3 != null && Math.abs(d2.doubleValue() - d3.doubleValue()) <= 0.18d * d4 && Math.abs(d - d2.doubleValue()) <= d4 * 0.45d;
    }

    private static boolean momentumConflicts(Double d, int i) {
        if (d != null && i != 0) {
            if (i > 0) {
                return d.doubleValue() < 48.0d;
            }
            if (d.doubleValue() > 52.0d) {
                return true;
            }
        }
        return false;
    }

    private static boolean isOverextended(double d, Double d2, double d3, String str) {
        if (d2 != null && d3 > 0.0d) {
            double doubleValue = (d - d2.doubleValue()) / d3;
            if (side(str) > 0) {
                return doubleValue > 1.5d;
            }
            if (side(str) < 0 && doubleValue < -1.5d) {
                return true;
            }
        }
        return false;
    }

    private static boolean chasingNearbyBarrier(double d, double d2, String str, Double d3, Double d4) {
        if (d2 <= 0.0d) {
            return false;
        }
        return side(str) > 0 ? d4 != null && d4.doubleValue() > d && d4.doubleValue() - d <= d2 * 0.8d : side(str) < 0 && d3 != null && d3.doubleValue() < d && d - d3.doubleValue() <= d2 * 0.8d;
    }

    private static Double nextSwingHigh(List<Candle> list, double d) {
        Double d2 = null;
        for (int i = 3; i < list.size() - 3; i++) {
            double d3 = list.get(i).high;
            boolean z = true;
            for (int i2 = 1; i2 <= 3; i2++) {
                if (list.get(i - i2).high >= d3 || list.get(i + i2).high >= d3) {
                    z = false;
                }
            }
            if (z && d3 > d && (d2 == null || d3 < d2.doubleValue())) {
                d2 = Double.valueOf(d3);
            }
        }
        return d2;
    }

    private static Double nextSwingLow(List<Candle> list, double d) {
        Double d2 = null;
        for (int i = 3; i < list.size() - 3; i++) {
            double d3 = list.get(i).low;
            boolean z = true;
            for (int i2 = 1; i2 <= 3; i2++) {
                if (list.get(i - i2).low <= d3 || list.get(i + i2).low <= d3) {
                    z = false;
                }
            }
            if (z && d3 < d && (d2 == null || d3 > d2.doubleValue())) {
                d2 = Double.valueOf(d3);
            }
        }
        return d2;
    }

    private static int htfBias(List<Candle> list) {
        if (list != null && list.size() >= 50) {
            double[] closes = closes(list);
            Double last = last(ema(closes, 50));
            if (last == null) {
                return 0;
            }
            double d = closes[closes.length - 1];
            if (d > last.doubleValue()) {
                return 1;
            }
            if (d < last.doubleValue()) {
                return -1;
            }
        }
        return 0;
    }

    private static double[] closes(List<Candle> list) {
        double[] dArr = new double[list.size()];
        for (int i = 0; i < list.size(); i++) {
            dArr[i] = list.get(i).close;
        }
        return dArr;
    }

    private static Double[] ema(double[] dArr, int i) {
        Double[] dArr2 = new Double[dArr.length];
        if (dArr.length >= i) {
            double d = 0.0d;
            for (int i2 = 0; i2 < i; i2++) {
                d += dArr[i2];
            }
            double d2 = d / i;
            dArr2[i - 1] = Double.valueOf(d2);
            double d3 = 2.0d / (i + 1);
            while (i < dArr.length) {
                d2 = (d2 * (1.0d - d3)) + (dArr[i] * d3);
                dArr2[i] = Double.valueOf(d2);
                i++;
            }
        }
        return dArr2;
    }

    private static Double[] rsi(double[] dArr, int i) {
        double[] dArr2 = dArr;
        int i2 = i;
        Double[] dArr3 = new Double[dArr2.length];
        if (dArr2.length > i2) {
            double d = 0.0d;
            double d2 = 0.0d;
            for (int i3 = 1; i3 <= i2; i3++) {
                double d3 = dArr2[i3] - dArr2[i3 - 1];
                if (d3 >= 0.0d) {
                    d += d3;
                } else {
                    d2 -= d3;
                }
            }
            double d4 = i2;
            double d5 = d / d4;
            double d6 = d2 / d4;
            double d7 = 1.0d;
            dArr3[i2] = Double.valueOf(d6 == 0.0d ? 100.0d : 100.0d - (100.0d / ((d5 / d6) + 1.0d)));
            int i4 = i2 + 1;
            while (i4 < dArr2.length) {
                double d8 = d7;
                double d9 = dArr2[i4] - dArr2[i4 - 1];
                double d10 = i2 - 1;
                d5 = ((d5 * d10) + Math.max(d9, 0.0d)) / d4;
                d6 = ((d6 * d10) + Math.max(-d9, 0.0d)) / d4;
                dArr3[i4] = Double.valueOf(d6 == 0.0d ? 100.0d : 100.0d - (100.0d / ((d5 / d6) + d8)));
                i4++;
                dArr2 = dArr;
                i2 = i;
                d7 = d8;
            }
        }
        return dArr3;
    }

    private static Double[] atr(List<Candle> list, int i) {
        Double[] dArr = new Double[list.size()];
        if (list.size() > i) {
            double d = 0.0d;
            for (int i2 = 1; i2 <= i; i2++) {
                d += trueRange(list, i2);
            }
            double d2 = i;
            double d3 = d / d2;
            dArr[i] = Double.valueOf(d3);
            for (int i3 = i + 1; i3 < list.size(); i3++) {
                d3 = ((d3 * (i - 1)) + trueRange(list, i3)) / d2;
                dArr[i3] = Double.valueOf(d3);
            }
        }
        return dArr;
    }

    private static final class Adx {
        final Double adx;
        final Double minusDi;
        final Double plusDi;

        Adx(Double d, Double d2, Double d3) {
            this.adx = d;
            this.plusDi = d2;
            this.minusDi = d3;
        }
    }

    private static Adx adx(List<Candle> list, int i) {
        char c;
        if (list.size() <= i * 2) {
            return new Adx(null, null, null);
        }
        double d = 0.0d;
        int i2 = 1;
        double d2 = 0.0d;
        double d3 = 0.0d;
        double d4 = 0.0d;
        while (true) {
            c = 0;
            if (i2 > i) {
                break;
            }
            double[] directional = directional(list, i2);
            d3 += directional[0];
            d4 += directional[1];
            d2 += trueRange(list, i2);
            i2++;
        }
        double d5 = 100.0d;
        double d6 = d2 == 0.0d ? 0.0d : (d3 * 100.0d) / d2;
        double d7 = d2 == 0.0d ? 0.0d : (d4 * 100.0d) / d2;
        int i3 = i + 1;
        double d8 = 0.0d;
        double d9 = 0.0d;
        int i4 = 0;
        while (i3 < list.size()) {
            double[] directional2 = directional(list, i3);
            double d10 = d;
            double d11 = i;
            d3 = (d3 - (d3 / d11)) + directional2[c];
            d4 = (d4 - (d4 / d11)) + directional2[1];
            d2 = (d2 - (d2 / d11)) + trueRange(list, i3);
            d6 = d2 == d10 ? d10 : (d3 * d5) / d2;
            d7 = d2 == d10 ? d10 : (d4 * d5) / d2;
            double d12 = d6 + d7;
            double abs = d12 == d10 ? d10 : (Math.abs(d6 - d7) * d5) / d12;
            if (i4 < i) {
                d9 += abs;
                i4++;
                if (i4 == i) {
                    d8 = d9 / d11;
                }
            } else {
                d8 = ((d8 * (i - 1)) + abs) / d11;
            }
            i3++;
            d = d10;
            c = 0;
            d5 = 100.0d;
        }
        return new Adx(i4 >= i ? Double.valueOf(d8) : null, Double.valueOf(d6), Double.valueOf(d7));
    }

    private static double[] directional(List<Candle> list, int i) {
        int i2 = i - 1;
        double d = list.get(i).high - list.get(i2).high;
        double d2 = list.get(i2).low - list.get(i).low;
        double d3 = (d <= d2 || d <= 0.0d) ? 0.0d : d;
        if (d2 <= d || d2 <= 0.0d) {
            d2 = 0.0d;
        }
        return new double[]{d3, d2};
    }

    private static double trueRange(List<Candle> list, int i) {
        Candle candle = list.get(i);
        double d = list.get(i - 1).close;
        return Math.max(candle.high - candle.low, Math.max(Math.abs(candle.high - d), Math.abs(candle.low - d)));
    }

    private static Double last(Double[] dArr) {
        for (int length = dArr.length - 1; length >= 0; length--) {
            Double d = dArr[length];
            if (d != null) {
                return d;
            }
        }
        return null;
    }

    private static double recentLow(List<Candle> list) {
        double d = Double.POSITIVE_INFINITY;
        for (int max = Math.max(0, list.size() - 20); max < list.size(); max++) {
            d = Math.min(d, list.get(max).low);
        }
        return d;
    }

    private static double recentHigh(List<Candle> list) {
        double d = Double.NEGATIVE_INFINITY;
        for (int max = Math.max(0, list.size() - 20); max < list.size(); max++) {
            d = Math.max(d, list.get(max).high);
        }
        return d;
    }

    public static List<Candle> trend(boolean z, int i, double d, double d2) {
        ArrayList arrayList = new ArrayList();
        for (int i2 = 0; i2 < i; i2++) {
            double sin = d + ((z ? i2 : -i2) * d2) + (Math.sin(i2 / 3.2d) * 0.8d);
            arrayList.add(new Candle(sin - 0.2d, sin + 0.6d, sin - 0.6d, sin));
        }
        return arrayList;
    }
}
