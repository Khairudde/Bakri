package id.analisispasar.pendamping;

import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

final class NilaiCandlePasar {
    private NilaiCandlePasar() {}

    static JSONObject nilai(JSONObject sinyal) throws Exception {
        String symbol = sinyal.optString("symbol", sinyal.optString("assetId", "")).trim();
        if (symbol.isEmpty()) symbol = "koin ini";
        String metode = sinyal.optString("method", sinyal.optString("metode", "")).trim().toLowerCase();
        if (!candleMilikKoinIni(sinyal)) {
            return tunggu("Candle yang menempel pada " + symbol + " bukan candle koin itu. Candle koin lain tidak dipakai. Rencana tidak dibuat.");
        }
        List<Candle> candles = baca(sinyal);
        if (candles.isEmpty()) {
            return tunggu("Candle aktif " + symbol + " belum ada di titipan pasar. Candle koin lain tidak dipakai. Rencana tidak dibuat.");
        }
        if (candles.size() < 35) {
            return tunggu("Candle metode " + symbol + " belum cukup. Rencana tidak dibuat.");
        }
        double struktur = "scalping".equals(metode) ? 1.2 : "swing".equals(metode) ? 2.0 : 1.5;
        double harga = candles.get(candles.size() - 1).close;
        double nilaiAtr = atr(candles);
        if (!(harga > 0 && nilaiAtr > 0)) {
            return tunggu("Harga atau ATR candle pasar tidak tersedia. Rencana tidak dibuat.");
        }
        String arah = arah(candles);
        if ("netral".equals(arah)) {
            return tunggu("Struktur candle pasar belum searah. Sinyal ditahan.");
        }
        String bias = sinyal.optString("bias", sinyal.optString("side", "")).toUpperCase();
        if (bias.contains("SELL") && !"short".equals(arah)) {
            return tunggu("Arah candle " + symbol + " tidak cocok dengan sinyal SELL.");
        }
        if (bias.contains("BUY") && !"long".equals(arah)) {
            return tunggu("Arah candle " + symbol + " tidak cocok dengan sinyal BUY.");
        }
        boolean jual = "short".equals(arah);
        double swing = swing(candles, jual, harga);
        double jarak = Math.max(nilaiAtr * struktur, swing > 0 ? Math.abs(harga - swing) : 0);
        double entry = harga;
        double stop = jual ? entry + jarak : entry - jarak;
        double risk = Math.abs(entry - stop);
        if (!(risk > 0 && stop > 0)) {
            return tunggu("SL dari struktur candle pasar tidak sah. Rencana tidak dibuat.");
        }
        double tp1 = target(candles, entry, risk, jual, 1.8);
        double tp2 = target(candles, entry, risk, jual, 2.5);
        double tp3 = target(candles, entry, risk, jual, 3.5);
        if (!(tp1 > 0)) tp1 = jual ? entry - risk * 1.8 : entry + risk * 1.8;
        if (!(tp2 > 0) || (jual ? !(tp2 < tp1) : !(tp2 > tp1))) tp2 = jual ? entry - risk * 2.5 : entry + risk * 2.5;
        if (!(tp3 > 0) || (jual ? !(tp3 < tp2) : !(tp3 > tp2))) tp3 = jual ? entry - risk * 3.5 : entry + risk * 3.5;
        boolean urut = jual
                ? tp3 < tp2 && tp2 < tp1 && tp1 < entry && stop > entry
                : tp3 > tp2 && tp2 > tp1 && tp1 > entry && stop < entry;
        if (!urut) {
            return tunggu("Level struktur candle pasar tidak tersusun rapi. Rencana tidak dibuat.");
        }
        double rr = Math.abs(tp1 - entry) / risk;
        if (rr + 1e-8 < 1.8) {
            return tunggu("R:R ke TP1 di bawah 1,80. Rencana tidak dibuat.");
        }
        JSONObject vonis = new JSONObject();
        vonis.put("jebakan", false);
        vonis.put("keputusan", "rilis");
        vonis.put("alasan", "Struktur candle pasar searah. Level dari candle aktif titipan pasar.");
        vonis.put("side", arah);
        vonis.put("orderKind", jual ? "SELL LIMIT" : "BUY LIMIT");
        vonis.put("entry", entry);
        vonis.put("stopLoss", stop);
        vonis.put("takeProfit1", tp1);
        vonis.put("takeProfit2", tp2);
        vonis.put("takeProfit3", tp3);
        vonis.put("riskReward", rr);
        vonis.put("jumlahCandle", candles.size());
        return vonis;
    }

    private static JSONObject tunggu(String alasan) throws Exception {
        return new JSONObject().put("jebakan", true).put("keputusan", "tunggu").put("alasan", alasan);
    }

    private static String kunciKoin(String nilai) {
        if (nilai == null) return "";
        return nilai.trim().toUpperCase().replaceAll("[^A-Z0-9]+", "");
    }

    private static boolean candleMilikKoinIni(JSONObject sinyal) {
        String assetId = sinyal.optString("assetId", "").trim();
        String idSinyal = kunciKoin(assetId.isEmpty() ? sinyal.optString("symbol", "") : assetId);
        String candleAssetId = sinyal.optString("candleAssetId", "");
        String candleSymbol = sinyal.optString("candleSymbol", "");
        String idCandle = kunciKoin(candleAssetId.isEmpty() ? candleSymbol : candleAssetId);
        if (idCandle.isEmpty() || idSinyal.isEmpty()) return true;
        return idCandle.equals(idSinyal) || kunciKoin(candleSymbol).equals(kunciKoin(sinyal.optString("symbol", "")));
    }

    private static List<Candle> baca(JSONObject sinyal) {
        if (!candleMilikKoinIni(sinyal)) return new ArrayList<>();
        JSONArray daftar = sinyal.optJSONArray("candles");
        if (daftar == null) daftar = sinyal.optJSONArray("candle");
        if (daftar == null) daftar = sinyal.optJSONArray("candleAktif");
        if (daftar == null) daftar = sinyal.optJSONArray("ohlc");
        List<Candle> hasil = new ArrayList<>();
        if (daftar == null) return hasil;
        for (int i = 0; i < daftar.length(); i++) {
            JSONObject item = daftar.optJSONObject(i);
            if (item == null) continue;
            double open = angka(item, "open", "o");
            double high = angka(item, "high", "h");
            double low = angka(item, "low", "l");
            double close = angka(item, "close", "c");
            if (open > 0 && high > 0 && low > 0 && close > 0 && high >= low) {
                hasil.add(new Candle(open, high, low, close));
            }
        }
        return hasil;
    }

    private static double angka(JSONObject item, String utama, String cadangan) {
        double nilai = item.optDouble(utama, 0);
        return nilai > 0 ? nilai : item.optDouble(cadangan, 0);
    }

    private static double atr(List<Candle> candles) {
        int mulai = Math.max(1, candles.size() - 14);
        double jumlah = 0;
        int hitung = 0;
        for (int i = mulai; i < candles.size(); i++) {
            Candle kini = candles.get(i);
            Candle lalu = candles.get(i - 1);
            double tr = Math.max(kini.high - kini.low, Math.max(Math.abs(kini.high - lalu.close), Math.abs(kini.low - lalu.close)));
            if (tr > 0) {
                jumlah += tr;
                hitung++;
            }
        }
        return hitung == 0 ? 0 : jumlah / hitung;
    }

    private static double sma(List<Candle> candles, int n) {
        if (candles.size() < n) return 0;
        double jumlah = 0;
        for (int i = candles.size() - n; i < candles.size(); i++) jumlah += candles.get(i).close;
        return jumlah / n;
    }

    private static String arah(List<Candle> candles) {
        double close = candles.get(candles.size() - 1).close;
        double cepat = sma(candles, 20);
        double lambat = sma(candles, 50);
        if (!(lambat > 0)) lambat = sma(candles, 35);
        if (!(cepat > 0 && lambat > 0 && close > 0)) return "netral";
        if (close > cepat && cepat > lambat) return "long";
        if (close < cepat && cepat < lambat) return "short";
        return "netral";
    }

    private static double swing(List<Candle> candles, boolean jual, double harga) {
        for (int i = candles.size() - 4; i >= 3; i--) {
            Candle pivot = candles.get(i);
            boolean ok = true;
            for (int j = i - 3; j <= i + 3; j++) {
                if (j == i || j < 0 || j >= candles.size()) continue;
                Candle lain = candles.get(j);
                if (jual ? lain.high >= pivot.high : lain.low <= pivot.low) {
                    ok = false;
                    break;
                }
            }
            if (!ok) continue;
            if (jual && pivot.high > harga) return pivot.high;
            if (!jual && pivot.low < harga) return pivot.low;
        }
        return 0;
    }

    private static double target(List<Candle> candles, double entry, double risk, boolean jual, double kelipatan) {
        double terbaik = 0;
        int mulai = Math.max(0, candles.size() - 24);
        for (int i = mulai; i < candles.size(); i++) {
            Candle candle = candles.get(i);
            double level = jual ? candle.low : candle.high;
            double reward = jual ? entry - level : level - entry;
            if (reward + 1e-12 < risk * kelipatan) continue;
            if (terbaik == 0 || (jual ? level > terbaik : level < terbaik)) terbaik = level;
        }
        return terbaik;
    }

    private static final class Candle {
        final double open;
        final double high;
        final double low;
        final double close;

        Candle(double open, double high, double low, double close) {
            this.open = open;
            this.high = high;
            this.low = low;
            this.close = close;
        }
    }
}
