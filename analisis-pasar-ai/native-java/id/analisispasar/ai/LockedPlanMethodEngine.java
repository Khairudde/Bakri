package id.analisispasar.ai;

import androidx.core.app.NotificationCompat;
import id.analisispasar.ai.SignalEngine;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import kotlinx.coroutines.DebugKt;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class LockedPlanMethodEngine {
    private LockedPlanMethodEngine() {
    }

    public static final class Decision {
        public final double entry;
        public final double entryHigh;
        public final double entryLow;
        public final String grade;
        public final boolean hold;
        public final String orderKind;
        public final String reason;
        public final double riskReward;
        public final String side;
        public final double stopLoss;
        public final double takeProfit1;
        public final double takeProfit2;
        public final double takeProfit3;
        public final double triggerPrice;

        Decision(boolean z, String str, String str2, String str3, double d, double d2, double d3, double d4, double d5, double d6, double d7, double d8, double d9, String str4) {
            this.hold = z;
            this.reason = str;
            this.side = str2;
            this.orderKind = str3;
            this.entry = d;
            this.entryLow = d2;
            this.entryHigh = d3;
            this.triggerPrice = d4;
            this.stopLoss = d5;
            this.takeProfit1 = d6;
            this.takeProfit2 = d7;
            this.takeProfit3 = d8;
            this.riskReward = d9;
            this.grade = str4;
        }
    }

    /* JADX WARN: Unreachable blocks removed: 4, instructions: 5 */
    public static Decision decide(String str, List<SignalEngine.Candle> list, List<SignalEngine.Candle> list2, List<SignalEngine.Candle> list3) {
        String str2;
        String str3;
        String str4;
        String str5;
        double d;
        String str6;
        if (list == null || list3 == null || list.size() < 35 || list3.size() < 50) {
            return hold("Candle belum cukup untuk menyusun setup.");
        }
        String trendDirection = trendDirection(list3);
        String entryDirection = entryDirection(list);
        String entryDirection2 = (list2 == null || list2.size() < 35) ? entryDirection : entryDirection(list2);
        if ("netral".equals(trendDirection)) {
            return hold("Tren " + LockedPlanMethods.trendTimeframe(str) + " belum searah EMA dan struktur.");
        }
        if (!trendDirection.equals(entryDirection)) {
            return hold("Entry belum searah tren " + LockedPlanMethods.trendTimeframe(str) + ".");
        }
        "netral".equals(entryDirection2);
        double d2 = list.get(list.size() - 1).close;
        double atr = atr(list, 14);
        if (atr <= 0.0d) {
            atr = 0.01d * d2;
        }
        boolean equals = "long".equals(trendDirection);
        double d3 = 0.25d * atr;
        double swing = equals ? swing(list, false) - d3 : swing(list, true) + d3;
        double d4 = 1.2d * atr;
        double d5 = equals ? d2 - d4 : d4 + d2;
        double min = equals ? Math.min(swing, d5) : Math.max(swing, d5);
        double abs = Math.abs(d2 - min);
        if (abs <= 0.0d) {
            return hold("Stop loss tidak valid.");
        }
        double d6 = abs * 1.55d;
        double d7 = equals ? d6 + d2 : d2 - d6;
        double d8 = 2.5d * abs;
        double d9 = equals ? d8 + d2 : d2 - d8;
        double d10 = abs * 3.5d;
        double d11 = equals ? d10 + d2 : d2 - d10;
        double d12 = 0.15d * atr;
        double d13 = d2 - d12;
        double d14 = d12 + d2;
        double d15 = (d13 + d14) / 2.0d;
        double abs2 = Math.abs(d7 - d15) / Math.abs(d15 - min);
        if (abs2 + 1.0E-8d < 1.55d) {
            return hold("R:R ke TP1 di bawah 1,55.");
        }
        if (!equals ? !(min <= d14 || d7 >= d13 || d9 >= d7 || d11 >= d9) : !(min >= d13 || d7 <= d14 || d9 <= d7 || d11 <= d9)) {
            return hold(equals ? "Level BUY tidak tersusun rapi." : "Level SELL tidak tersusun rapi.");
        }
        double d16 = min - d15;
        double abs3 = (Math.abs(d16) / d15) * 100.0d;
        double abs4 = (Math.abs(d11 - d15) / d15) * 100.0d;
        if (abs3 > LockedPlanMethods.maxStopPct(str) + 1.0E-9d) {
            return hold("SL melewati batas jarak metode.");
        }
        double maxStopAtr = LockedPlanMethods.maxStopAtr(str);
        if (maxStopAtr > 0.0d && Math.abs(d16) > (atr * maxStopAtr) + 1.0E-12d) {
            return hold("SL melewati batas ATR timeframe entry.");
        }
        if (abs4 > LockedPlanMethods.maxTargetPct(str) + 1.0E-9d) {
            return hold("TP3 melewati batas jarak metode.");
        }
        boolean z = d2 >= d13 && d2 <= d14;
        if (equals) {
            if (z) {
                str4 = "BUY";
                str5 = str4;
                d = d14;
                d14 = d2;
            } else if (d14 < d2) {
                str2 = "BUY LIMIT";
                str5 = str2;
                d = d14;
            } else {
                str3 = "BUY STOP";
                str5 = str3;
                d = d14;
                d14 = d13;
            }
        } else if (z) {
            str4 = "SELL";
            str5 = str4;
            d = d14;
            d14 = d2;
        } else if (d13 > d2) {
            str3 = "SELL LIMIT";
            str5 = str3;
            d = d14;
            d14 = d13;
        } else {
            str2 = "SELL STOP";
            str5 = str2;
            d = d14;
        }
        if (abs2 >= 2.2d) {
            str6 = "A";
        } else {
            str6 = abs2 >= 1.55d ? "B" : "C";
        }
        return new Decision(false, null, equals ? "long" : "short", str5, d2, d13, d, d14, min, d7, d9, d11, abs2, str6);
    }

    public static JSONObject toPlan(JSONObject jSONObject, Decision decision, String str, String str2, String str3, long j, String str4, String str5, SignalEngine.Candle candle) throws Exception {
        JSONObject jSONObject2 = new JSONObject();
        String planKey = LockedPlanMethods.planKey(jSONObject.optString("assetId"), jSONObject.optString("exchange", DebugKt.DEBUG_PROPERTY_VALUE_AUTO), jSONObject.optString("marketType", "spot"), str);
        double optDouble = jSONObject.optDouble("priceOffset", 0.0d);
        jSONObject2.put("key", planKey);
        jSONObject2.put("assetId", jSONObject.optString("assetId"));
        jSONObject2.put("symbol", jSONObject.optString("symbol"));
        jSONObject2.put("exchange", jSONObject.optString("exchange"));
        jSONObject2.put("marketType", jSONObject.optString("marketType"));
        jSONObject2.put("method", str);
        jSONObject2.put("timeframe", str2);
        jSONObject2.put("trendTimeframe", LockedPlanMethods.trendTimeframe(str));
        jSONObject2.put("fallbackNote", str3 == null ? JSONObject.NULL : str3);
        jSONObject2.put("decimals", jSONObject.optInt("decimals", 2));
        jSONObject2.put("priceOffset", optDouble);
        jSONObject2.put("lockedAt", j);
        jSONObject2.put("updatedAt", j);
        jSONObject2.put("activationNotified", false);
        jSONObject2.put("activatedAt", JSONObject.NULL);
        jSONObject2.put("tp1Hit", false);
        jSONObject2.put("tp2Hit", false);
        jSONObject2.put("tp3Hit", false);
        jSONObject2.put("source", "technical");
        jSONObject2.put("sourceLabel", "Mesin Teknikal");
        jSONObject2.put("summaryLocked", true);
        jSONObject2.put("refreshNote", str4 == null ? JSONObject.NULL : LockedPlanEngine.refreshNote(str4, str5));
        if (candle != null) {
            jSONObject2.put("lockBarTime", candle.time);
            jSONObject2.put("lockBarHigh", candle.high);
            jSONObject2.put("lockBarLow", candle.low);
        }
        if (decision.hold) {
            jSONObject2.put(NotificationCompat.CATEGORY_STATUS, "hold");
            jSONObject2.put("holdReason", decision.reason);
            jSONObject2.put("expiresAt", j + MarketMonitorAlarms.SCAN_INTERVAL_MS);
            jSONObject2.put("orderKind", "BUY STOP");
            jSONObject2.put("side", "long");
            jSONObject2.put("grade", "D");
            jSONObject2.put("entryLow", 0);
            jSONObject2.put("entryHigh", 0);
            jSONObject2.put("entry", 0);
            jSONObject2.put("triggerPrice", 0);
            jSONObject2.put("stopLoss", 0);
            jSONObject2.put("takeProfit1", 0);
            jSONObject2.put("takeProfit2", 0);
            jSONObject2.put("takeProfit3", 0);
            jSONObject2.put("riskReward", 0);
            JSONArray jSONArray = new JSONArray();
            jSONArray.put(decision.reason);
            jSONObject2.put("notes", jSONArray);
            JSONArray jSONArray2 = new JSONArray();
            jSONArray2.put("Jangan memaksa entry. Setup dicek ulang pada pemindaian berikutnya.");
            jSONObject2.put("rules", jSONArray2);
            return jSONObject2;
        }
        jSONObject2.put(NotificationCompat.CATEGORY_STATUS, "waiting");
        jSONObject2.put("holdReason", JSONObject.NULL);
        jSONObject2.put("expiresAt", j + LockedPlanMethods.lifetimeMs(str));
        jSONObject2.put("orderKind", decision.orderKind);
        jSONObject2.put("side", decision.side);
        jSONObject2.put("grade", decision.grade);
        jSONObject2.put("entryLow", decision.entryLow + optDouble);
        jSONObject2.put("entryHigh", decision.entryHigh + optDouble);
        jSONObject2.put("entry", decision.entry + optDouble);
        jSONObject2.put("triggerPrice", decision.triggerPrice + optDouble);
        jSONObject2.put("stopLoss", decision.stopLoss + optDouble);
        jSONObject2.put("takeProfit1", decision.takeProfit1 + optDouble);
        jSONObject2.put("takeProfit2", decision.takeProfit2 + optDouble);
        jSONObject2.put("takeProfit3", decision.takeProfit3 + optDouble);
        jSONObject2.put("riskReward", decision.riskReward);
        JSONArray jSONArray3 = new JSONArray();
        jSONArray3.put("Metode " + str + ": level dikunci oleh mesin teknikal.");
        jSONArray3.put("R:R ke TP1 " + String.format(Locale.US, "%.2f", Double.valueOf(decision.riskReward)) + ".");
        jSONObject2.put("notes", jSONArray3);
        JSONArray jSONArray4 = new JSONArray();
        jSONArray4.put("Masuk hanya setelah pemicu tercapai.");
        jSONArray4.put("Jangan menggeser Stop Loss menjauh.");
        jSONArray4.put("Rencana selesai di TP3, SL, atau batas waktu.");
        jSONObject2.put("rules", jSONArray4);
        return jSONObject2;
    }

    private static Decision hold(String str) {
        return new Decision(true, str, "long", "BUY STOP", 0.0d, 0.0d, 0.0d, 0.0d, 0.0d, 0.0d, 0.0d, 0.0d, 0.0d, "D");
    }

    private static String trendDirection(List<SignalEngine.Candle> list) {
        double[] closes = closes(list);
        double d = closes[closes.length - 1];
        Double last = last(ema(closes, 20));
        Double last2 = last(ema(closes, 50));
        Double last3 = last(ema(closes, Math.min(200, Math.max(50, closes.length - 1))));
        if (last != null && last2 != null && last3 != null) {
            String structureBias = structureBias(list);
            boolean z = last.doubleValue() > last2.doubleValue() && d >= last3.doubleValue() && !"short".equals(structureBias);
            boolean z2 = last.doubleValue() < last2.doubleValue() && d <= last3.doubleValue() && !"long".equals(structureBias);
            if (z && !z2) {
                return "long";
            }
            if (z2 && !z) {
                return "short";
            }
        }
        return "netral";
    }

    private static String structureBias(List<SignalEngine.Candle> list) {
        if (list.size() < 8) {
            return "netral";
        }
        int size = list.size() - 4;
        double d = Double.POSITIVE_INFINITY;
        double d2 = Double.NEGATIVE_INFINITY;
        double d3 = Double.POSITIVE_INFINITY;
        double d4 = Double.NEGATIVE_INFINITY;
        for (int max = Math.max(0, list.size() - 8); max < size; max++) {
            d4 = Math.max(d4, list.get(max).high);
            d3 = Math.min(d3, list.get(max).low);
        }
        while (size < list.size()) {
            d2 = Math.max(d2, list.get(size).high);
            d = Math.min(d, list.get(size).low);
            size++;
        }
        if (d2 <= d4 || d <= d3) {
            return (d2 >= d4 || d >= d3) ? "netral" : "short";
        }
        return "long";
    }

    /* JADX WARN: Removed duplicated region for block: B:11:0x0056  */
    /* JADX WARN: Removed duplicated region for block: B:13:0x0058  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x0072  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x007e A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0081  */
    /* JADX WARN: Removed duplicated region for block: B:28:0x0074  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static String entryDirection(List<SignalEngine.Candle> list) {
        int i;
        Double last;
        Double last2;
        double macdHist;
        int i2;
        double[] closes = closes(list);
        Double last3 = last(rsi(closes, 14));
        int i3 = -1;
        if (last3 != null) {
            if (last3.doubleValue() >= 55.0d) {
                i = 1;
            } else if (last3.doubleValue() <= 45.0d) {
                i = -1;
            }
            last = last(ema(closes, 20));
            last2 = last(ema(closes, 50));
            if (last != null && last2 != null) {
                i += last.doubleValue() <= last2.doubleValue() ? 1 : last.doubleValue() < last2.doubleValue() ? -1 : 0;
            }
            macdHist = macdHist(closes);
            if (macdHist <= 0.0d) {
                i3 = 1;
            } else if (macdHist >= 0.0d) {
                i3 = 0;
            }
            i2 = i + i3;
            if (i2 < 2) {
                return "long";
            }
            if (i2 <= -2) {
                return "short";
            }
            return "netral";
        }
        i = 0;
        last = last(ema(closes, 20));
        last2 = last(ema(closes, 50));
        if (last != null) {
            i += last.doubleValue() <= last2.doubleValue() ? 1 : last.doubleValue() < last2.doubleValue() ? -1 : 0;
        }
        macdHist = macdHist(closes);
        if (macdHist <= 0.0d) {
        }
        i2 = i + i3;
        if (i2 < 2) {
        }
    }

    private static double[] closes(List<SignalEngine.Candle> list) {
        double[] dArr = new double[list.size()];
        for (int i = 0; i < list.size(); i++) {
            dArr[i] = list.get(i).close;
        }
        return dArr;
    }

    private static Double[] ema(double[] dArr, int i) {
        Double[] dArr2 = new Double[dArr.length];
        if (i > 0 && dArr.length >= i) {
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

    private static double macdHist(double[] dArr) {
        Double[] ema = ema(dArr, 12);
        Double[] ema2 = ema(dArr, 26);
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < dArr.length; i++) {
            Double d = ema[i];
            if (d != null && ema2[i] != null) {
                arrayList.add(Double.valueOf(d.doubleValue() - ema2[i].doubleValue()));
            }
        }
        if (arrayList.size() < 9) {
            return 0.0d;
        }
        int size = arrayList.size();
        double[] dArr2 = new double[size];
        for (int i2 = 0; i2 < arrayList.size(); i2++) {
            dArr2[i2] = ((Double) arrayList.get(i2)).doubleValue();
        }
        Double[] ema3 = ema(dArr2, 9);
        Double valueOf = Double.valueOf(dArr2[size - 1]);
        Double last = last(ema3);
        if (last == null) {
            return 0.0d;
        }
        return valueOf.doubleValue() - last.doubleValue();
    }

    private static double atr(List<SignalEngine.Candle> list, int i) {
        double d = 0.0d;
        if (list.size() <= i) {
            return 0.0d;
        }
        for (int size = list.size() - i; size < list.size(); size++) {
            SignalEngine.Candle candle = list.get(size);
            double d2 = list.get(size - 1).close;
            d += Math.max(candle.high - candle.low, Math.max(Math.abs(candle.high - d2), Math.abs(candle.low - d2)));
        }
        return d / i;
    }

    /* JADX WARN: Code restructure failed: missing block: B:13:0x0062, code lost:
    
        r2 = r2 - 1;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static double swing(List<SignalEngine.Candle> list, boolean z) {
        double d = list.get(list.size() - 1).close;
        int size = list.size() - 4;
        while (size >= 3) {
            int i = size - 3;
            while (true) {
                if (i <= size + 3) {
                    if (i != size) {
                        SignalEngine.Candle candle = list.get(i);
                        if (z) {
                            if (candle.high >= list.get(size).high) {
                                break;
                            }
                        } else if (candle.low <= list.get(size).low) {
                            break;
                        }
                    }
                    i++;
                } else {
                    SignalEngine.Candle candle2 = list.get(size);
                    double d2 = z ? candle2.high : candle2.low;
                    if (z) {
                        if (d2 > d) {
                            return d2;
                        }
                    } else if (d2 < d) {
                        return d2;
                    }
                }
            }
        }
        return d;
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
}
