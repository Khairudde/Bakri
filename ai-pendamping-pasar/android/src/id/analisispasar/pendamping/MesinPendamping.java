package id.analisispasar.pendamping;

import android.content.Context;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

final class MesinPendamping {
    private MesinPendamping() {}

    static void jalankanKarenaNotifikasi(Context context, String symbol) {
        String dicari = symbol == null ? "" : symbol.trim();
        for (int i = 0; i < 12; i++) {
            JSONObject hasil = jalankan(context);
            if (dicari.isEmpty() || berisiSimbol(hasil, dicari)) return;
            String pesan = hasil.optString("pesan", "");
            if (pesan.contains("URL MCP")) return;
            try {
                Thread.sleep(5000L);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                return;
            }
        }
    }

    private static boolean berisiSimbol(JSONObject hasil, String symbol) {
        JSONArray baris = hasil == null ? null : hasil.optJSONArray("hasil");
        if (baris == null) return false;
        for (int i = 0; i < baris.length(); i++) {
            JSONObject item = baris.optJSONObject(i);
            if (item != null && symbol.equalsIgnoreCase(item.optString("symbol", "").trim())) return true;
        }
        return false;
    }

    static JSONObject jalankanJikaTitipanBaru(Context context) {
        try {
            JSONObject setelan = Penyimpanan.bacaPengaturan(context);
            UraianMcp uraian = uraikan(setelan.optString("mcpUrl", "https://pasar-siaga.apps.grok.bot").trim());
            if (!uraian.ok || uraian.id.isEmpty()) {
                return new JSONObject(Penyimpanan.bacaHasil(context));
            }
            Map<String, String> headers = new HashMap<>();
            headers.put("Accept", "application/json");
            JSONObject jawab = HttpKlien.kirim(uraian.urlLengkap, "GET", headers, null, 15000);
            if (!jawab.optBoolean("ok")) {
                return new JSONObject(Penyimpanan.bacaHasil(context));
            }
            JSONObject isi = new JSONObject(jawab.optString("body", "{}"));
            String stempel = isi.optString("diperbarui", "") + "|" + isi.optInt("sinyal", 0);
            if (stempel.equals("|0") || stempel.equals(Penyimpanan.bacaStempelTitipan(context))) {
                return new JSONObject(Penyimpanan.bacaHasil(context));
            }
            Penyimpanan.simpanStempelTitipan(context, stempel);
            return jalankan(context);
        } catch (Exception e) {
            try {
                return new JSONObject(Penyimpanan.bacaHasil(context));
            } catch (Exception ignored) {
                return gagal("Titipan pasar belum bisa dibaca. Analisa tidak dikarang.");
            }
        }
    }

    static JSONObject jalankan(Context context) {
        JSONObject hasil = new JSONObject();
        try {
            JSONObject setelan = Penyimpanan.bacaPengaturan(context);
            String mcpUrl = setelan.optString("mcpUrl", "https://pasar-siaga.apps.grok.bot").trim();
            UraianMcp uraian = uraikan(mcpUrl);
            if (!uraian.ok) {
                return gagal("URL MCP tidak sah. Analisa tidak dikarang.");
            }
            if (uraian.id.isEmpty()) {
                return gagal("URL MCP lengkap /mcp/id belum diisi. Analisa tidak dikarang.");
            }
            if (Thread.currentThread().isInterrupted()) {
                return gagal("Analisa dihentikan.");
            }
            rpc(uraian.urlLengkap, "initialize", new JSONObject()
                    .put("protocolVersion", "2024-11-05")
                    .put("capabilities", new JSONObject())
                    .put("clientInfo", new JSONObject().put("name", "ai-pendamping-pasar").put("version", "1.0.8")), 1);
            if (Thread.currentThread().isInterrupted()) return gagal("Analisa dihentikan.");
            String rencanaTeks = teksAlat(rpcAlat(uraian.urlLengkap, "daftar_rencana", 2));
            if (Thread.currentThread().isInterrupted()) return gagal("Analisa dihentikan.");
            String sinyalTeks = teksAlat(rpcAlat(uraian.urlLengkap, "daftar_sinyal", 3));
            if (Thread.currentThread().isInterrupted()) return gagal("Analisa dihentikan.");
            teksAlat(rpcAlat(uraian.urlLengkap, "daftar_analisa_siaga", 4));
            boolean adaTitipan = !(rencanaTeks + " " + sinyalTeks).contains("Belum ada titipan");
            if (!adaTitipan) {
                return gagal("Belum ada data MCP. Analisa tidak dikarang.");
            }
            JSONArray sinyal = kumpul(sinyalTeks, "sinyal");
            JSONArray baris = new JSONArray();
            JSONArray rencanaStatis = new JSONArray();
            JSONObject terlihat = new JSONObject();
            int diproses = 0;
            for (int i = 0; i < sinyal.length(); i++) {
                JSONObject item = sinyal.optJSONObject(i);
                if (item == null) continue;
                String symbol = item.optString("symbol", item.optString("assetId", "")).trim();
                if (symbol.isEmpty()) continue;
                String metode = item.optString("method", item.optString("metode", "")).trim().toLowerCase();
                String kunci = symbol + "|" + metode;
                if (terlihat.has(kunci)) continue;
                terlihat.put(kunci, true);
                diproses++;
                if (Thread.currentThread().isInterrupted()) return gagal("Analisa dihentikan.");
                JSONObject strategi = strategiDariSinyal(uraian.urlLengkap, item, symbol, metode, 10 + diproses);
                baris.put(strategi);
                if ("layak".equals(strategi.optString("status"))) {
                    rencanaStatis.put(strategi.optJSONObject("rencana"));
                }
            }
            hasil.put("waktu", System.currentTimeMillis());
            hasil.put("hasil", baris);
            hasil.put("rencanaStatis", rencanaStatis);
            JSONObject titip = titipRencanaPendamping(uraian, rencanaStatis);
            hasil.put("titipPendamping", titip);
            String pesanAnalisa = sinyal.length() == 0
                    ? "Tidak ada sinyal MCP yang sedang aktif. Rencana tidak dibuat."
                    : rencanaStatis.length() + " rencana statis dari sinyal MCP. R:R ke TP1 minimal 1,80.";
            hasil.put("pesan", pesanAnalisa + " " + titip.optString("pesan"));
            if (baris.length() > 0) {
                ringkasDenganAi(setelan, hasil);
            }
            Penyimpanan.simpanHasil(context, hasil.toString());
            return hasil;
        } catch (Exception e) {
            JSONObject gagal = gagal(e.getMessage() == null ? "Analisa MCP gagal." : e.getMessage());
            Penyimpanan.simpanHasil(context, gagal.toString());
            return gagal;
        }
    }

    private static void ringkasDenganAi(JSONObject setelan, JSONObject hasil) {
        try {
            String provider = setelan.optString("provider", "openai");
            String prompt =
                    "Anda pendamping analisa. Pakai HANYA JSON data MCP berikut. Jangan mengarang sinyal, harga, atau level. "
                            + "Jika data kurang, katakan data kurang. R:R ke TP1 minimal 1,80. Jangan kirim notifikasi pasar.\n"
                            + hasil.toString();
            String catatan = "";
            if ("gemini".equals(provider)) {
                String kunci = setelan.optString("geminiKey", "").trim();
                String model = setelan.optString("geminiModel", "").trim();
                String base = rapikan(setelan.optString("geminiBaseUrl"), "https://generativelanguage.googleapis.com/v1beta");
                if (kunci.isEmpty() || model.isEmpty() || base.isEmpty()) return;
                String url = base + "/models/" + model + ":generateContent?key=" + java.net.URLEncoder.encode(kunci, "UTF-8");
                JSONObject body = new JSONObject()
                        .put("contents", new JSONArray().put(new JSONObject().put("parts", new JSONArray().put(new JSONObject().put("text", prompt)))));
                Map<String, String> headers = new HashMap<>();
                headers.put("Content-Type", "application/json");
                headers.put("Authorization", "Bearer " + kunci);
                headers.put("x-goog-api-key", kunci);
                JSONObject jawab = HttpKlien.kirim(url, "POST", headers, body.toString(), 25000);
                if (!jawab.optBoolean("ok")) {
                    JSONObject bodyOpenAi = new JSONObject()
                            .put("model", model)
                            .put(
                                    "messages",
                                    new JSONArray()
                                            .put(new JSONObject().put("role", "system").put("content", "Balas hanya ringkasan data yang diberikan."))
                                            .put(new JSONObject().put("role", "user").put("content", prompt)));
                    jawab = HttpKlien.kirim(base + "/chat/completions", "POST", headers, bodyOpenAi.toString(), 25000);
                    if (!jawab.optBoolean("ok")) return;
                    JSONObject jsonOpenAi = new JSONObject(jawab.optString("body"));
                    catatan = jsonOpenAi.optJSONArray("choices").optJSONObject(0).optJSONObject("message").optString("content");
                } else {
                    JSONObject json = new JSONObject(jawab.optString("body"));
                    catatan = json.optJSONArray("candidates")
                            .optJSONObject(0)
                            .optJSONObject("content")
                            .optJSONArray("parts")
                            .optJSONObject(0)
                            .optString("text");
                }
            } else {
                boolean custom = "custom".equals(provider);
                String base = rapikan(custom ? setelan.optString("customBaseUrl") : setelan.optString("openaiBaseUrl"), custom ? "" : "https://api.openai.com/v1");
                String kunci = (custom ? setelan.optString("customKey") : setelan.optString("openaiKey")).trim();
                String model = (custom ? setelan.optString("customModel") : setelan.optString("openaiModel")).trim();
                if (base.isEmpty() || kunci.isEmpty() || model.isEmpty()) return;
                JSONObject body = new JSONObject()
                        .put("model", model)
                        .put(
                                "messages",
                                new JSONArray()
                                        .put(new JSONObject().put("role", "system").put("content", "Balas hanya ringkasan data yang diberikan."))
                                        .put(new JSONObject().put("role", "user").put("content", prompt)));
                Map<String, String> headers = new HashMap<>();
                headers.put("Content-Type", "application/json");
                headers.put("Authorization", "Bearer " + kunci);
                JSONObject jawab = HttpKlien.kirim(base + "/chat/completions", "POST", headers, body.toString(), 25000);
                if (!jawab.optBoolean("ok")) return;
                JSONObject json = new JSONObject(jawab.optString("body"));
                catatan = json.optJSONArray("choices").optJSONObject(0).optJSONObject("message").optString("content");
            }
            if (catatan != null && catatan.trim().length() > 0) {
                hasil.put("catatanAi", catatan.trim());
            }
        } catch (Exception ignored) {
        }
    }

    private static JSONObject strategiDariSinyal(
            String url, JSONObject sinyal, String symbol, String metode, int id) throws Exception {
        JSONObject baris = new JSONObject();
        baris.put("symbol", symbol);
        baris.put("method", metode);
        baris.put("waktu", System.currentTimeMillis());
        if (!"scalping".equals(metode) && !"intraday".equals(metode) && !"swing".equals(metode)) {
            baris.put("status", "dilewati");
            baris.put("alasan", "Metode sinyal tidak ada di data MCP. Rencana tidak dibuat.");
            return baris;
        }
        String bias = sinyal.optString("bias", sinyal.optString("side", sinyal.optString("arah", ""))).trim();
        if (bias.isEmpty()) {
            baris.put("status", "dilewati");
            baris.put("alasan", "Arah sinyal tidak ada di data MCP. Rencana tidak dibuat.");
            return baris;
        }
        JSONObject vonis = NilaiCandlePasar.nilai(sinyal);
        baris.put("bias", bias);
        baris.put("jumlahCandle", vonis.optInt("jumlahCandle", 0));
        if (!vonis.has("jebakan") || vonis.optBoolean("jebakan", true) || !"rilis".equals(vonis.optString("keputusan"))) {
            baris.put("status", "dilewati");
            baris.put("alasan", vonis.optString("alasan", "MCP tidak merilis rencana untuk sinyal ini."));
            return baris;
        }
        double entry = vonis.optDouble("entry", 0);
        double sl = vonis.optDouble("stopLoss", 0);
        double tp1 = vonis.optDouble("takeProfit1", 0);
        double tp2 = vonis.optDouble("takeProfit2", 0);
        double tp3 = vonis.optDouble("takeProfit3", 0);
        double rr = vonis.optDouble("riskReward", 0);
        if (rr <= 0 && entry > 0 && sl > 0 && tp1 > 0 && Math.abs(entry - sl) > 0) {
            rr = Math.abs(tp1 - entry) / Math.abs(entry - sl);
        }
        baris.put("entry", entry > 0 ? entry : JSONObject.NULL);
        baris.put("stopLoss", sl > 0 ? sl : JSONObject.NULL);
        baris.put("takeProfit1", tp1 > 0 ? tp1 : JSONObject.NULL);
        baris.put("riskReward", rr > 0 ? rr : JSONObject.NULL);
        if (!(entry > 0 && sl > 0 && tp1 > 0 && tp2 > 0 && tp3 > 0)) {
            baris.put("status", "dilewati");
            baris.put("alasan", "Data MCP kurang. Rencana tidak dibuat.");
            return baris;
        }
        if (rr + 1e-8 < 1.8) {
            baris.put("status", "dilewati");
            baris.put("alasan", "R:R ke TP1 di bawah 1,80. Rencana tidak dibuat.");
            return baris;
        }
        String side = vonis.optString("side", "");
        if (!"long".equals(side) && !"short".equals(side)) {
            baris.put("status", "dilewati");
            baris.put("alasan", "Sisi rencana tidak ada di data MCP. Rencana tidak dibuat.");
            return baris;
        }
        boolean urut = "short".equals(side)
                ? tp3 < tp2 && tp2 < tp1 && tp1 < entry && sl > entry
                : tp3 > tp2 && tp2 > tp1 && tp1 > entry && sl < entry;
        if (!urut) {
            baris.put("status", "dilewati");
            baris.put("alasan", "Level MCP tidak tersusun rapi. Rencana tidak dibuat.");
            return baris;
        }
        long sekarang = System.currentTimeMillis();
        JSONObject rencana = new JSONObject();
        rencana.put("source", "ai");
        rencana.put("sourceLabel", "Pendamping");
        rencana.put("status", "waiting");
        rencana.put("tp1Hit", false);
        rencana.put("symbol", symbol);
        rencana.put("assetId", sinyal.optString("assetId", symbol));
        rencana.put("method", metode);
        rencana.put("side", side);
        rencana.put("orderKind", vonis.optString("orderKind", "short".equals(side) ? "SELL LIMIT" : "BUY LIMIT"));
        rencana.put("entry", entry);
        rencana.put("stopLoss", sl);
        rencana.put("takeProfit1", tp1);
        rencana.put("takeProfit2", tp2);
        rencana.put("takeProfit3", tp3);
        rencana.put("riskReward", rr);
        rencana.put("lockedAt", sekarang);
        rencana.put("expiresAt", sekarang + masaBerlakuMs(metode));
        rencana.put("alasan", vonis.optString("alasan", "Level dari candle MCP."));
        baris.put("status", "layak");
        baris.put("alasan", "Rencana statis dari sinyal MCP. R:R ke TP1 minimal 1,80.");
        baris.put("rencana", rencana);
        return baris;
    }

    private static JSONObject titipRencanaPendamping(UraianMcp uraian, JSONArray rencanaStatis) {
        JSONObject titip = new JSONObject();
        String url = uraian.basis + "/titip-pendamping/" + uraian.id;
        try {
            titip.put("url", url);
            titip.put("jumlah", rencanaStatis.length());
            JSONObject body = new JSONObject();
            body.put("rencana", rencanaStatis);
            body.put("rencanaStatis", rencanaStatis);
            Map<String, String> headers = new HashMap<>();
            headers.put("Content-Type", "application/json");
            headers.put("Accept", "application/json");
            JSONObject jawab = HttpKlien.kirim(url, "POST", headers, body.toString(), 20000);
            int status = jawab.optInt("status", 0);
            titip.put("status", status);
            if (status == 404) {
                titip.put("ok", false);
                titip.put("hidup", false);
                titip.put("pesan", "Jalur /titip-pendamping belum hidup (HTTP 404). Rencana tetap di pendamping dan belum terkirim.");
                return titip;
            }
            if (!jawab.optBoolean("ok")) {
                titip.put("ok", false);
                titip.put("hidup", status > 0);
                titip.put("pesan", "Titip rencana pendamping gagal. " + jawab.optString("pesan", "HTTP " + status));
                return titip;
            }
            titip.put("ok", true);
            titip.put("hidup", true);
            JSONObject isi = new JSONObject(jawab.optString("body", "{}"));
            titip.put("diterima", isi.optInt("diterima", rencanaStatis.length()));
            titip.put("pesan", "Rencana lolos dikirim ke /titip-pendamping. Diterima " + titip.optInt("diterima") + ".");
            return titip;
        } catch (Exception e) {
            try {
                titip.put("ok", false);
                titip.put("hidup", false);
                titip.put("pesan", "Titip rencana pendamping gagal. Rencana tetap di pendamping.");
            } catch (Exception ignored) {
            }
            return titip;
        }
    }

    private static JSONObject rpcAlatArgs(String url, String nama, JSONObject args, int id) throws Exception {
        JSONObject params = new JSONObject().put("name", nama).put("arguments", args);
        return rpc(url, "tools/call", params, id, 45000);
    }

    private static long masaBerlakuMs(String metode) {
        if ("scalping".equals(metode)) return 36L * 60L * 1000L;
        if ("swing".equals(metode)) return 7L * 24L * 60L * 60L * 1000L;
        return 24L * 60L * 60L * 1000L;
    }

    private static JSONObject nilai(JSONObject item, String symbol, String metode) throws Exception {
        double entry = angka(item, "entry");
        double sl = item.has("stopLoss") ? angka(item, "stopLoss") : angka(item, "sl");
        double tp1 = item.has("takeProfit1") ? angka(item, "takeProfit1") : angka(item, "tp1");
        double rr = angka(item, "riskReward");
        if (rr <= 0 && entry > 0 && sl > 0 && tp1 > 0 && Math.abs(entry - sl) > 0) {
            rr = Math.abs(tp1 - entry) / Math.abs(entry - sl);
        }
        JSONObject baris = new JSONObject();
        baris.put("symbol", symbol);
        baris.put("method", metode);
        baris.put("entry", entry > 0 ? entry : JSONObject.NULL);
        baris.put("stopLoss", sl > 0 ? sl : JSONObject.NULL);
        baris.put("takeProfit1", tp1 > 0 ? tp1 : JSONObject.NULL);
        baris.put("riskReward", rr > 0 ? rr : JSONObject.NULL);
        baris.put("waktu", System.currentTimeMillis());
        if (item.optBoolean("jebakan", false) || (item.has("layak") && !item.optBoolean("layak", true))) {
            baris.put("status", "dilewati");
            baris.put("alasan", item.optString("alasan", "MCP menandai setup ini tidak layak."));
            return baris;
        }
        if (!(entry > 0 && sl > 0 && tp1 > 0)) {
            baris.put("status", "dilewati");
            baris.put("alasan", "Data MCP kurang. Rencana tidak dibuat.");
            return baris;
        }
        if (rr + 1e-8 < 1.8) {
            baris.put("status", "dilewati");
            baris.put("alasan", "R:R ke TP1 di bawah 1,80. Rencana tidak dibuat.");
            return baris;
        }
        baris.put("status", "layak");
        baris.put("alasan", "Level dari data MCP. R:R ke TP1 minimal 1,80.");
        return baris;
    }

    private static JSONObject rpcAlat(String url, String nama, int id) throws Exception {
        JSONObject params = new JSONObject().put("name", nama).put("arguments", new JSONObject());
        return rpc(url, "tools/call", params, id);
    }

    private static JSONObject rpc(String url, String method, JSONObject params, int id) throws Exception {
        return rpc(url, method, params, id, 20000);
    }

    private static JSONObject rpc(String url, String method, JSONObject params, int id, int timeoutMs) throws Exception {
        JSONObject body = new JSONObject()
                .put("jsonrpc", "2.0")
                .put("id", id)
                .put("method", method)
                .put("params", params);
        Map<String, String> headers = new HashMap<>();
        headers.put("Content-Type", "application/json");
        headers.put("Accept", "application/json");
        JSONObject jawab = HttpKlien.kirim(url, "POST", headers, body.toString(), timeoutMs);
        if (!jawab.optBoolean("ok")) {
            throw new Exception(jawab.optString("pesan", "MCP gagal."));
        }
        return new JSONObject(jawab.optString("body"));
    }

    private static String teksAlat(JSONObject rpc) {
        JSONObject result = rpc.optJSONObject("result");
        if (result == null) return "";
        JSONArray content = result.optJSONArray("content");
        if (content != null && content.optJSONObject(0) != null) {
            return content.optJSONObject(0).optString("text");
        }
        return "";
    }

    private static JSONArray kumpul(String teks, String kunci) {
        JSONArray kosong = new JSONArray();
        if (teks == null) return kosong;
        String trim = teks.trim();
        if (trim.isEmpty() || (trim.charAt(0) != '{' && trim.charAt(0) != '[')) {
            return kosong;
        }
        try {
            if (teks.trim().startsWith("[")) return new JSONArray(teks);
            JSONObject json = new JSONObject(teks);
            JSONArray arr = json.optJSONArray(kunci);
            if (arr != null) return arr;
            arr = json.optJSONArray("rencana");
            if (arr != null) return arr;
            arr = json.optJSONArray("hasil");
            if (arr != null) return arr;
            arr = json.optJSONArray("sinyal");
            return arr == null ? kosong : arr;
        } catch (Exception e) {
            return kosong;
        }
    }

    private static void gabung(JSONArray tujuan, JSONArray sumber) {
        for (int i = 0; i < sumber.length(); i++) {
            tujuan.put(sumber.opt(i));
        }
    }

    private static double angka(JSONObject item, String kunci) {
        return item.optDouble(kunci, 0);
    }

    private static String rapikan(String url, String cadangan) {
        String bersih = url == null ? "" : url.trim().replaceAll("/+$", "");
        return bersih.isEmpty() ? cadangan : bersih;
    }

    private static JSONObject gagal(String pesan) {
        JSONObject hasil = new JSONObject();
        try {
            hasil.put("waktu", System.currentTimeMillis());
            hasil.put("pesan", pesan);
            hasil.put("hasil", new JSONArray());
            hasil.put("rencanaStatis", new JSONArray());
        } catch (Exception ignored) {
        }
        return hasil;
    }

    static UraianMcp uraikan(String urlMentah) {
        UraianMcp hasil = new UraianMcp();
        String mentah = urlMentah == null ? "" : urlMentah.trim().replaceAll("/+$", "");
        if (mentah.isEmpty()) mentah = "https://pasar-siaga.apps.grok.bot";
        java.util.regex.Matcher cocok = java.util.regex.Pattern.compile(
                        "^(https?://[A-Za-z0-9.-]+(?::\\d+)?)(?:/mcp/([A-Za-z0-9_-]{16,80}))?$",
                        java.util.regex.Pattern.CASE_INSENSITIVE)
                .matcher(mentah);
        if (!cocok.matches()) {
            hasil.ok = false;
            return hasil;
        }
        hasil.ok = true;
        hasil.basis = cocok.group(1);
        hasil.id = cocok.group(2) == null ? "" : cocok.group(2);
        hasil.urlLengkap = hasil.id.isEmpty() ? hasil.basis : hasil.basis + "/mcp/" + hasil.id;
        return hasil;
    }

    static final class UraianMcp {
        boolean ok;
        String basis = "";
        String id = "";
        String urlLengkap = "";
    }
}
