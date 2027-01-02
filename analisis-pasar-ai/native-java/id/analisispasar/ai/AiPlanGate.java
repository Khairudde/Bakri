package id.analisispasar.ai;

import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Build;
import androidx.core.app.NotificationCompat;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.SocketTimeoutException;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Gerbang AI sebelum rencana baru dirilis ke tab rencana terkunci.
 * Kunci kosong: biarkan mesin teknikal. Gagal/timeout/jebakan: jangan rilis rencana trading.
 */
public final class AiPlanGate {
    static final String PREFS_KEY = "aiSettings";
    private static final ThreadLocal<Context> BOUND = new ThreadLocal<Context>();
    private static final int TIMEOUT_MS = 12000;

    private AiPlanGate() {}

    public static void bind(Context context) {
        BOUND.set(context);
    }

    public static void unbind() {
        BOUND.remove();
    }

    public static boolean saveSettings(Context context, String json) {
        if (context == null) return false;
        try {
            SharedPreferences.Editor editor = MarketMonitorStore.prefs(context).edit();
            editor.putString(PREFS_KEY, json == null ? "{}" : json);
            return editor.commit();
        } catch (Exception unused) {
            return false;
        }
    }

    public static JSONObject reviewSignal(JSONObject plan, List<SignalEngine.Candle> candles) {
        if (plan == null) return null;
        try {
            if ("hold".equals(plan.optString("status", ""))) {
                plan.put("status", "waiting");
                plan.put("entry", 0);
                plan.put("stopLoss", 0);
                plan.put("takeProfit1", 0);
                plan.put("takeProfit2", 0);
                plan.put("takeProfit3", 0);
                plan.put("entryLow", 0);
                plan.put("entryHigh", 0);
            }
        } catch (Exception unused) {
        }
        return applyRenewed(plan, candles);
    }

    public static JSONObject applyRenewed(JSONObject plan, List<SignalEngine.Candle> candles) {
        if (plan == null) return null;
        Context context = BOUND.get();
        if (context == null) return plan;
        try {
            String status = plan.optString("status", "");
            if ("hold".equals(status)) return plan;
            JSONObject settings = loadSettings(context);
            isiNamaKoin(plan);
            McpCoinAssist.attach(context, plan);
            JSONObject vonisMcp = null;
            if ("mcp".equals(settings.optString("analisaRencana", "dalam"))
                    && McpCoinAssist.mcpTerhubung(context, settings)) {
                vonisMcp = McpCoinAssist.nilaiSinyal(context, settings, plan);
                if (vonisMcp == null || vonisMcp.optBoolean("jebakan", true) || isTrap(vonisMcp)) {
                    String reason = vonisMcp == null ? "" : vonisMcp.optString("alasan", "").trim();
                    if (reason.isEmpty()) reason = "MCP menilai setup ini jebakan. Rencana tidak dirilis.";
                    else reason = "MCP menilai jebakan: " + reason;
                    return hold(plan, reason);
                }
                try {
                    plan.put("mcpNote", vonisMcp.optString("alasan", "MCP menilai sinyal live."));
                    if (vonisMcp.optDouble("hargaLive", 0) > 0) plan.put("livePrice", vonisMcp.optDouble("hargaLive"));
                } catch (Exception unused) {
                }
            }
            if ("luar".equals(settings.optString("analisaRencana", "dalam"))) {
                return hold(plan, "Analisa rencana statis memakai AI Pendamping.");
            }
            if (!hasKey(settings)) {
                if (vonisMcp != null) {
                    JSONObject releasedMcp = applyLevels(plan, vonisMcp, candles);
                    if (releasedMcp == null) {
                        return hold(plan, "Level MCP tidak lolos validasi. Rencana baru tidak dirilis.");
                    }
                    isiNamaKoin(releasedMcp);
                    releasedMcp.put("source", "ai");
                    releasedMcp.put("sourceLabel", "MCP");
                    if (notificationsEnabled(context)) notifyReleased(context, releasedMcp);
                    return releasedMcp;
                }
                return hold(plan, "Isi kunci AI di Pengaturan sebelum rencana statis dirilis.");
            }
            JSONObject verdict = askAi(settings, plan, candles);
            if (verdict == null) {
                return hold(plan, "Jawaban AI tidak terbaca. Rencana baru tidak dirilis.");
            }
            if (isTrap(verdict)) {
                String reason = verdict.optString("alasan", "").trim();
                if (reason.isEmpty()) reason = "AI menilai setup ini jebakan. Rencana tidak dirilis.";
                else reason = "AI menilai jebakan: " + reason;
                return hold(plan, reason);
            }
            JSONObject released = applyLevels(plan, verdict, candles);
            if (released == null) {
                return hold(plan, "Level dari AI tidak lolos validasi. Rencana baru tidak dirilis.");
            }
            isiNamaKoin(released);
            if (vonisMcp != null) isiDetailMcp(released, vonisMcp);
            if (notificationsEnabled(context)) notifyReleased(context, released);
            return released;
        } catch (Exception error) {
            return hold(plan, alasanGagalAi(error));
        }
    }

    static String alasanGagalAi(Exception error) {
        if (error == null) return "Pemeriksaan AI gagal. Rencana baru tidak dirilis.";
        if (error instanceof SocketTimeoutException) {
            return "Pemeriksaan AI timeout. Rencana baru tidak dirilis.";
        }
        String message = error.getMessage() == null ? "" : error.getMessage().trim();
        String lower = message.toLowerCase(Locale.US);
        Throwable cause = error.getCause();
        if (cause instanceof SocketTimeoutException
                || lower.contains("timeout")
                || lower.contains("timed out")
                || lower.contains("etimedout")) {
            return "Pemeriksaan AI timeout. Rencana baru tidak dirilis.";
        }
        if (lower.contains("http 401")
                || lower.contains("http 403")
                || lower.contains("unauthorized")
                || lower.contains("invalid api")
                || lower.contains("incorrect api")
                || lower.contains("api_key")
                || lower.contains("api key")
                || lower.contains("permission denied")
                || (lower.contains("kunci") && lower.contains("tidak valid"))) {
            return message.isEmpty()
                    ? "Kunci AI ditolak. Rencana baru tidak dirilis."
                    : "Kunci AI ditolak: " + message + ". Rencana baru tidak dirilis.";
        }
        if (lower.contains("http 429")
                || lower.contains("quota")
                || lower.contains("kuota")
                || lower.contains("rate limit")
                || lower.contains("insufficient_quota")
                || lower.contains("billing")) {
            return message.isEmpty()
                    ? "Kuota AI habis. Rencana baru tidak dirilis."
                    : "Kuota AI habis: " + message + ". Rencana baru tidak dirilis.";
        }
        if (lower.contains("tidak terbaca")
                || lower.contains("tidak mengembalikan")
                || lower.contains("json")) {
            return message.isEmpty()
                    ? "Jawaban AI tidak terbaca. Rencana baru tidak dirilis."
                    : "Jawaban AI tidak terbaca: " + message + ". Rencana baru tidak dirilis.";
        }
        if (message.isEmpty()) return "Pemeriksaan AI gagal. Rencana baru tidak dirilis.";
        return "Pemeriksaan AI gagal: " + message + ". Rencana baru tidak dirilis.";
    }

    static JSONObject loadSettings(Context context) {
        try {
            String raw = MarketMonitorStore.prefs(context).getString(PREFS_KEY, "{}");
            if (raw == null || raw.trim().isEmpty()) return new JSONObject();
            return new JSONObject(raw);
        } catch (Exception unused) {
            return new JSONObject();
        }
    }

    static boolean notificationsEnabled(Context context) {
        try {
            String raw = MarketMonitorStore.prefs(context).getString("config", "{}");
            JSONObject config = new JSONObject(raw == null || raw.trim().isEmpty() ? "{}" : raw);
            return config.optBoolean("enabled", false);
        } catch (Exception unused) {
            return false;
        }
    }

    static boolean hasKey(JSONObject settings) {
        if (settings == null) return false;
        String provider = settings.optString("provider", "openai");
        if ("gemini".equals(provider)) {
            return settings.optString("geminiKey", "").trim().length() > 0
                    && settings.optString("geminiModel", "gemini-2.0-flash").trim().length() > 0;
        }
        if ("koboillm".equals(provider)) return settings.optString("koboillmKey", "").trim().length() > 0;
        if ("custom".equals(provider)) {
            return settings.optString("customKey", "").trim().length() > 0
                    && settings.optString("customBaseUrl", "").trim().length() > 0
                    && settings.optString("customModel", "").trim().length() > 0;
        }
        return settings.optString("openaiKey", "").trim().length() > 0;
    }

    static boolean isTrap(JSONObject verdict) {
        if (verdict.optBoolean("jebakan", false)) return true;
        String flag = verdict.optString("jebakan", "").trim().toLowerCase(Locale.US);
        if ("true".equals(flag) || "ya".equals(flag) || "yes".equals(flag) || "1".equals(flag)) return true;
        String keputusan = verdict.optString("keputusan", "").trim().toLowerCase(Locale.US);
        return keputusan.contains("jebakan")
                || keputusan.contains("tunggu")
                || keputusan.contains("tolak")
                || "trap".equals(keputusan);
    }

    static JSONObject askAi(JSONObject settings, JSONObject plan, List<SignalEngine.Candle> candles) throws Exception {
        String prompt = buildPrompt(plan, candles);
        String provider = settings.optString("provider", "openai");
        String text;
        if ("gemini".equals(provider)) {
            text = callGemini(settings, prompt);
        } else {
            text = callOpenAiCompatible(settings, prompt);
        }
        JSONObject verdict = parseVerdict(text);
        if (verdict == null) throw new IllegalStateException("Jawaban AI tidak terbaca");
        return verdict;
    }

    static String buildPrompt(JSONObject plan, List<SignalEngine.Candle> candles) {
        StringBuilder candleText = new StringBuilder();
        if (candles != null) {
            int start = Math.max(0, candles.size() - 16);
            for (int i = start; i < candles.size(); i++) {
                SignalEngine.Candle c = candles.get(i);
                if (c == null) continue;
                if (candleText.length() > 0) candleText.append(" | ");
                candleText.append(c.time).append(':')
                        .append(c.open).append('/')
                        .append(c.high).append('/')
                        .append(c.low).append('/')
                        .append(c.close);
            }
        }
        String method = plan.optString("method", "intraday");
        return "Anda analis pasar. Nilai candle metode ini, tentukan apakah sinyal live ini jebakan atau peluang asli untuk rencana statis. "
                + "Jika peluang asli, susun strategi rencana statis: sisi open, harga entry, SL, dan TP sesuai metode. "
                + "Level rencana statis harus mengikuti metode. Jangan menyalin harga live, entry live, SL live, atau TP live secara mentah. "
                + "Harga live hanya acuan. Entry statis boleh berbeda dari harga live. "
                + "R:R ke TP1 rencana statis minimal 1,80. Jangan memakai aturan R:R live yang lebih longgar. "
                + "SL dan TP harus mengikuti struktur candle metode " + method + ", timeframe entry dan tren. Jangan memakai persen tetap yang menempel ke entry. Jangan menyalin level live. Sinyal live tetap berjalan. "
                + "Jangan mengarang sinyal statis. Pakai hanya candle, harga, dan data yang benar-benar ada. Jika data kurang atau tidak cocok, jangan buat rencana. "
                + "Jangan menjanjikan akurasi atau keuntungan. Jangan memakai HTML.\n"
                + "Aset: " + plan.optString("symbol") + "\n"
                + "Metode: " + method + "\n"
                + "Timeframe entry: " + plan.optString("timeframe") + "\n"
                + "Timeframe tren: " + plan.optString("trendTimeframe") + "\n"
                + "Batas SL metode: " + maxStopPct(method) + "%\n"
                + "Batas TP3 metode: " + maxTargetPct(method) + "%\n"
                + "Harga live saat sinyal: " + plan.optDouble("livePrice") + "\n"
                + "Sinyal live: " + plan.optString("liveBias") + "\n"
                + "Sisi mesin: " + plan.optString("side") + "\n"
                + "Order mesin: " + plan.optString("orderKind") + "\n"
                + "Zona mesin: " + plan.optDouble("entryLow") + " - " + plan.optDouble("entryHigh") + "\n"
                + "Entry mesin: " + plan.optDouble("entry") + "\n"
                + "SL mesin: " + plan.optDouble("stopLoss") + "\n"
                + "TP mesin: " + plan.optDouble("takeProfit1") + ", " + plan.optDouble("takeProfit2") + ", " + plan.optDouble("takeProfit3") + "\n"
                + "Candle (waktu:open/high/low/close): " + candleText + "\n"
                + mcpLine(plan)
                + "Balas HANYA JSON valid tanpa markdown:\n"
                + "{\"jebakan\":false,\"keputusan\":\"rilis\",\"alasan\":\"...\",\"side\":\"long|short\",\"orderKind\":\"BUY|SELL|BUY LIMIT|SELL LIMIT|BUY STOP|SELL STOP\",\"entry\":0,\"stopLoss\":0,\"takeProfit1\":0,\"takeProfit2\":0,\"takeProfit3\":0,\"notes\":[\"...\"],\"rules\":[\"...\"]}\n"
                + "jebakan true jika false break, stop hunt, atau setup tanggung. keputusan rilis hanya jika peluang asli.";
    }

    static String callOpenAiCompatible(JSONObject settings, String prompt) throws Exception {
        String provider = settings.optString("provider", "openai");
        String base;
        String key;
        String model;
        if ("koboillm".equals(provider)) {
            base = trimSlash(settings.optString("koboillmBaseUrl", "https://api.koboillm.com/v1"));
            key = settings.optString("koboillmKey", "").trim();
            model = settings.optString("koboillmModel", "openai/gpt-4o-mini").trim();
        } else if ("custom".equals(provider)) {
            base = trimSlash(settings.optString("customBaseUrl", ""));
            key = settings.optString("customKey", "").trim();
            model = settings.optString("customModel", "").trim();
        } else {
            base = trimSlash(settings.optString("openaiBaseUrl", "https://api.openai.com/v1"));
            key = settings.optString("openaiKey", "").trim();
            model = settings.optString("openaiModel", "gpt-4o-mini").trim();
        }
        if (base.isEmpty() || key.isEmpty() || model.isEmpty()) throw new IllegalStateException("Kunci AI belum lengkap");
        JSONObject body = new JSONObject();
        body.put("model", model);
        body.put("temperature", 0.1);
        JSONArray messages = new JSONArray();
        messages.put(new JSONObject().put("role", "system").put("content", "Balas hanya JSON. Jangan menjanjikan keuntungan."));
        messages.put(new JSONObject().put("role", "user").put("content", prompt));
        body.put("messages", messages);
        String raw = httpPost(base + "/chat/completions", body.toString(), "Bearer " + key);
        JSONObject parsed = new JSONObject(raw);
        JSONArray choices = parsed.optJSONArray("choices");
        if (choices == null || choices.length() == 0) throw new IllegalStateException("AI tidak mengembalikan jawaban");
        JSONObject message = choices.getJSONObject(0).optJSONObject("message");
        String content = message == null ? "" : message.optString("content", "");
        if (content.trim().isEmpty()) throw new IllegalStateException("AI tidak mengembalikan jawaban");
        return content;
    }

    static String callGemini(JSONObject settings, String prompt) throws Exception {
        String key = settings == null ? "" : settings.optString("geminiKey", "").trim();
        if (key.isEmpty()) throw new IllegalStateException("Kunci API Gemini belum diisi");
        String base = settings.optString("geminiBaseUrl", "").trim().replaceAll("/+$", "");
        if (base.isEmpty()) base = "https://generativelanguage.googleapis.com/v1beta";
        String model = settings.optString("geminiModel", "").trim();
        if (model.startsWith("models/")) model = model.substring("models/".length());
        if (model.isEmpty()) model = "gemini-2.0-flash";
        JSONObject body = new JSONObject();
        JSONArray contents = new JSONArray();
        JSONObject partWrap = new JSONObject();
        JSONArray parts = new JSONArray();
        parts.put(new JSONObject().put("text", prompt));
        partWrap.put("parts", parts);
        contents.put(partWrap);
        body.put("contents", contents);
        String url = base + "/models/" + model + ":generateContent?key=" + key;
        String raw = httpPost(url, body.toString(), null);
        JSONObject parsed = new JSONObject(raw);
        JSONArray candidates = parsed.optJSONArray("candidates");
        if (candidates == null || candidates.length() == 0) throw new IllegalStateException("Gemini tidak mengembalikan jawaban");
        JSONObject content = candidates.getJSONObject(0).optJSONObject("content");
        JSONArray partsOut = content == null ? null : content.optJSONArray("parts");
        if (partsOut == null || partsOut.length() == 0) throw new IllegalStateException("Gemini tidak mengembalikan jawaban");
        String text = partsOut.getJSONObject(0).optString("text", "");
        if (text.trim().isEmpty()) throw new IllegalStateException("Gemini tidak mengembalikan jawaban");
        return text;
    }

    static String httpPost(String url, String body, String authorization) throws Exception {
        HttpURLConnection conn = (HttpURLConnection) new URL(url).openConnection();
        conn.setConnectTimeout(TIMEOUT_MS);
        conn.setReadTimeout(TIMEOUT_MS);
        conn.setRequestMethod("POST");
        conn.setDoOutput(true);
        conn.setRequestProperty("Content-Type", "application/json");
        conn.setRequestProperty("Accept", "application/json");
        if (authorization != null) conn.setRequestProperty("Authorization", authorization);
        byte[] bytes = body.getBytes(StandardCharsets.UTF_8);
        conn.setFixedLengthStreamingMode(bytes.length);
        OutputStream out = conn.getOutputStream();
        out.write(bytes);
        out.close();
        int code = conn.getResponseCode();
        InputStream stream = code >= 400 ? conn.getErrorStream() : conn.getInputStream();
        String raw = readAll(stream);
        conn.disconnect();
        if (code < 200 || code >= 300) {
            String detail = raw == null ? "" : raw.trim().replace('\n', ' ');
            if (detail.length() > 180) detail = detail.substring(0, 180);
            throw new IllegalStateException(detail.isEmpty() ? "HTTP " + code : "HTTP " + code + ": " + detail);
        }
        return raw;
    }

    static String readAll(InputStream stream) throws Exception {
        if (stream == null) return "";
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buf = new byte[4096];
        int n;
        while ((n = stream.read(buf)) >= 0) out.write(buf, 0, n);
        stream.close();
        return new String(out.toByteArray(), StandardCharsets.UTF_8);
    }

    static JSONObject parseVerdict(String text) {
        if (text == null) return null;
        String cleaned = text.replace("```json", "").replace("```", "").trim();
        int start = cleaned.indexOf('{');
        int end = cleaned.lastIndexOf('}');
        if (start < 0 || end <= start) return null;
        try {
            return new JSONObject(cleaned.substring(start, end + 1));
        } catch (Exception unused) {
            return null;
        }
    }

    static JSONObject applyLevels(JSONObject plan, JSONObject verdict) throws Exception {
        return applyLevels(plan, verdict, null);
    }

    static JSONObject applyLevels(JSONObject plan, JSONObject verdict, List<SignalEngine.Candle> candles) throws Exception {
        String side = verdict.optString("side", plan.optString("side", "long")).trim().toLowerCase(Locale.US);
        if (!"short".equals(side)) side = "long";
        double entry = number(verdict, "entry", plan.optDouble("entry"));
        double stop = number(verdict, "stopLoss", number(verdict, "sl", plan.optDouble("stopLoss")));
        double tp1 = number(verdict, "takeProfit1", number(verdict, "tp1", plan.optDouble("takeProfit1")));
        double tp2 = number(verdict, "takeProfit2", number(verdict, "tp2", plan.optDouble("takeProfit2")));
        double tp3 = number(verdict, "takeProfit3", number(verdict, "tp3", plan.optDouble("takeProfit3")));
        if (!(entry > 0 && stop > 0 && tp1 > 0 && tp2 > 0 && tp3 > 0)) return null;
        double planLow = plan.optDouble("entryLow", entry);
        double planHigh = plan.optDouble("entryHigh", entry);
        if (!(planLow > 0)) planLow = entry;
        if (!(planHigh > 0)) planHigh = entry;
        double low = Math.min(planLow, entry);
        double high = Math.max(planHigh, entry);
        if ("long".equals(side)) {
            if (!(stop < low && tp1 > high && tp2 > tp1 && tp3 > tp2)) return null;
        } else {
            if (!(stop > high && tp1 < low && tp2 < tp1 && tp3 < tp2)) return null;
        }
        String method = plan.optString("method", "intraday");
        double stopPct = Math.abs(stop - entry) / entry * 100.0;
        double targetPct = Math.abs(tp3 - entry) / entry * 100.0;
        if (stopPct > maxStopPct(method) + 1e-9) return null;
        double atr = atrCandle(candles);
        if (atr > 0 && Math.abs(stop - entry) + 1e-12 < atr * minStopAtr(method)) return null;
        if (targetPct > maxTargetPct(method) + 1e-9) return null;
        double risk = Math.abs(entry - stop);
        double reward = Math.abs(tp1 - entry);
        double rr = risk > 0 ? reward / risk : 0;
        if (rr + 1e-8 < 1.8) return null;
        double livePrice = plan.optDouble("livePrice", 0);
        double liveStop = plan.optDouble("liveStop", 0);
        double liveTp = plan.optDouble("liveTakeProfit1", 0);
        if (livePrice > 0 && liveStop > 0 && liveTp > 0) {
            double tol = Math.max(Math.abs(livePrice) * 0.0002, 1e-8);
            if (Math.abs(entry - livePrice) <= tol
                    && Math.abs(stop - liveStop) <= tol
                    && Math.abs(tp1 - liveTp) <= tol) {
                return null;
            }
        }
        String order = verdict.optString("orderKind", "").trim().toUpperCase(Locale.US);
        if (!validOrder(order)) order = "long".equals(side) ? "BUY" : "SELL";
        plan.put("side", side);
        plan.put("orderKind", order);
        plan.put("entry", entry);
        plan.put("triggerPrice", entry);
        plan.put("entryLow", low);
        plan.put("entryHigh", high);
        plan.put("stopLoss", stop);
        plan.put("takeProfit1", tp1);
        plan.put("takeProfit2", tp2);
        plan.put("takeProfit3", tp3);
        plan.put("riskReward", rr);
        plan.put("source", "ai");
        plan.put("sourceLabel", "AI");
        plan.put("summaryLocked", true);
        JSONArray notes = verdict.optJSONArray("notes");
        if (notes != null && notes.length() > 0) plan.put("notes", notes);
        JSONArray rules = verdict.optJSONArray("rules");
        if (rules != null && rules.length() > 0) plan.put("rules", rules);
        String alasan = verdict.optString("alasan", "").trim();
        if (!alasan.isEmpty()) plan.put("refreshNote", alasan);
        isiDetailMcp(plan, verdict);
        return plan;
    }

    static void isiDetailMcp(JSONObject plan, JSONObject verdict) throws Exception {
        if (plan == null || verdict == null) return;
        String alasan = verdict.optString("alasan", "").trim();
        if (alasan.isEmpty()) alasan = "Sinyal live dinilai asli setelah candle berjalan dicek.";
        String tf = verdict.optString("timeframe", plan.optString("timeframe", ""));
        JSONArray notes = plan.optJSONArray("notes");
        if (notes == null) notes = new JSONArray();
        notes.put("MCP menilai sinyal asli. Alasan: " + alasan);
        if (verdict.has("candleClose")) {
            notes.put("Candle berjalan " + tf + ": open " + verdict.optDouble("candleOpen")
                    + ", high " + verdict.optDouble("candleHigh")
                    + ", low " + verdict.optDouble("candleLow")
                    + ", close " + verdict.optDouble("candleClose") + ".");
        }
        notes.put("Rencana statis dikunci dan tidak menyalin level live. Alasan: entry, SL, dan target harus tetap sampai pemicu, SL, TP, atau batas waktu.");
        plan.put("notes", notes);
        JSONArray rules = plan.optJSONArray("rules");
        if (rules == null) rules = new JSONArray();
        rules.put("Masuk hanya setelah harga menyentuh entry terkunci. Alasan: level rencana tidak mengikuti harga live.");
        rules.put("Keluar di SL, TP1, TP2, TP3, atau batas waktu. Alasan: strategi dikunci saat rencana dibuat.");
        plan.put("rules", rules);
        plan.put("mcpNote", alasan);
    }

    static JSONObject hold(JSONObject plan, String reason) {
        try {
            long now = plan.optLong("lockedAt", System.currentTimeMillis());
            plan.put("status", "hold");
            plan.put("holdReason", reason);
            plan.put("expiresAt", now + 120000L);
            plan.put("orderKind", "BUY STOP");
            plan.put("side", "long");
            plan.put("grade", "D");
            plan.put("entryLow", 0);
            plan.put("entryHigh", 0);
            plan.put("entry", 0);
            plan.put("triggerPrice", 0);
            plan.put("stopLoss", 0);
            plan.put("takeProfit1", 0);
            plan.put("takeProfit2", 0);
            plan.put("takeProfit3", 0);
            plan.put("riskReward", 0);
            plan.put("source", "ai");
            plan.put("sourceLabel", "AI");
            plan.put("summaryLocked", true);
            JSONArray notes = new JSONArray();
            notes.put(reason);
            plan.put("notes", notes);
            JSONArray rules = new JSONArray();
            rules.put("Jangan merilis rencana sebelum AI menyatakan peluang asli.");
            plan.put("rules", rules);
            return plan;
        } catch (Exception unused) {
            return plan;
        }
    }

    static void notifyReleased(Context context, JSONObject plan) {
        try {
            String planKey = plan.optString("key");
            long lockedAt = plan.optLong("lockedAt");
            String key = planKey + ":" + lockedAt + ":rilis";
            String jsKey = kosongJadiStrip(plan.optString("assetId", ""))
                    + "|" + kosongJadiStrip(plan.optString("exchange", ""))
                    + "|" + kosongJadiStrip(plan.optString("marketType", ""))
                    + "|" + kosongJadiStrip(plan.optString("method", "intraday"))
                    + "|" + planKey + ":" + lockedAt
                    + "|rilis";
            long now = System.currentTimeMillis();
            if (!AlertDedupe.claim(context, jsKey, now)) return;
            AlertDedupe.claim(context, key, now);
            isiNamaKoin(plan);
            String symbol = plan.optString("symbol", "");
            String method = plan.optString("method", "intraday");
            String side = "short".equals(plan.optString("side")) ? "SELL" : "BUY";
            String title = NotificationCopy.statisMethodTitle(symbol, method, "aktif", side);
            int decimals = desimalTampil(plan);
            String body = "Entry " + hargaTampil(plan.optDouble("entry"), decimals)
                    + " · SL " + hargaTampil(plan.optDouble("stopLoss"), decimals)
                    + " · TP1 " + hargaTampil(plan.optDouble("takeProfit1"), decimals);
            NotificationManager manager = (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
            if (manager == null) return;
            if (Build.VERSION.SDK_INT >= 26) {
                NotificationChannel channel = new NotificationChannel(
                        "market_signals_v3", "Sinyal Trading", NotificationManager.IMPORTANCE_HIGH);
                manager.createNotificationChannel(channel);
            }
            Intent intent = new Intent(context, MainActivity.class);
            intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
            NotificationTarget.apply(intent, NotificationTarget.statisExtras(
                    plan.optString("assetId", ""),
                    symbol,
                    plan.optString("exchange", ""),
                    plan.optString("marketType", ""),
                    plan.optString("timeframe", ""),
                    side,
                    System.currentTimeMillis(),
                    method));
            int flags = PendingIntent.FLAG_UPDATE_CURRENT;
            if (Build.VERSION.SDK_INT >= 23) flags |= PendingIntent.FLAG_IMMUTABLE;
            PendingIntent pending = PendingIntent.getActivity(
                    context, AlertDedupe.notificationId(key), intent, flags);
            NotificationCompat.Builder builder = new NotificationCompat.Builder(context, "market_signals_v3")
                    .setSmallIcon(android.R.drawable.stat_notify_more)
                    .setContentTitle(title)
                    .setContentText(body)
                    .setStyle(new NotificationCompat.BigTextStyle().bigText(body))
                    .setPriority(NotificationCompat.PRIORITY_HIGH)
                    .setCategory(NotificationCompat.CATEGORY_ALARM)
                    .setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
                    .setDefaults(-1)
                    .setAutoCancel(true)
                    .setContentIntent(pending);
            manager.notify(AlertDedupe.notificationId(key), builder.build());
        } catch (Exception unused) {
        }
    }

    static double number(JSONObject obj, String key, double fallback) {
        if (obj == null || !obj.has(key) || obj.isNull(key)) return fallback;
        double value = obj.optDouble(key, Double.NaN);
        return Double.isFinite(value) && value > 0 ? value : fallback;
    }

    static boolean validOrder(String order) {
        return "BUY".equals(order) || "SELL".equals(order)
                || "BUY LIMIT".equals(order) || "SELL LIMIT".equals(order)
                || "BUY STOP".equals(order) || "SELL STOP".equals(order);
    }

    static int desimalTampil(JSONObject plan) {
        int decimals = plan == null ? 2 : plan.optInt("decimals", 2);
        if (decimals <= 0) return 2;
        return Math.min(8, decimals);
    }

    static String hargaTampil(double value, int decimals) {
        int n = decimals <= 0 ? 2 : Math.min(8, decimals);
        return String.format(java.util.Locale.US, "%." + n + "f", value);
    }

    static double atrCandle(List<SignalEngine.Candle> candles) {
        if (candles == null || candles.size() < 2) return 0;
        int start = Math.max(1, candles.size() - 14);
        double sum = 0;
        int n = 0;
        for (int i = start; i < candles.size(); i++) {
            SignalEngine.Candle cur = candles.get(i);
            SignalEngine.Candle prev = candles.get(i - 1);
            if (cur == null || prev == null) continue;
            double tr = Math.max(cur.high - cur.low, Math.max(Math.abs(cur.high - prev.close), Math.abs(cur.low - prev.close)));
            if (tr > 0) {
                sum += tr;
                n++;
            }
        }
        return n > 0 ? sum / n : 0;
    }

    static String instruksiMcpRencanaStatis() {
        return McpCoinAssist.instruksiMcpRencanaStatis();
    }

    static double minStopPct(String method) {
        if ("scalping".equals(method)) return 0.4;
        if ("swing".equals(method)) return 1.8;
        return 0.9;
    }

    static double minStopAtr(String method) {
        if ("scalping".equals(method)) return 1.2;
        if ("swing".equals(method)) return 2.0;
        return 1.5;
    }

    static double maxStopPct(String method) {
        if ("scalping".equals(method)) return 2.0;
        if ("swing".equals(method)) return 12.0;
        return 5.0;
    }

    static double maxTargetPct(String method) {
        if ("scalping".equals(method)) return 7.0;
        if ("swing".equals(method)) return 36.0;
        return 16.0;
    }

    static void isiNamaKoin(JSONObject plan) {
        if (plan == null) return;
        try {
            String symbol = McpCoinAssist.namaKoin(plan.optString("symbol", ""), plan.optString("assetId", ""));
            if (symbol.isEmpty()) symbol = "Koin";
            plan.put("symbol", symbol);
        } catch (Exception unused) {
        }
    }

    static String mcpLine(JSONObject plan) {
        String note = McpCoinAssist.noteOf(plan);
        if (note.isEmpty()) return "";
        return "Catatan MCP untuk analisis koin: " + note + "\n";
    }

    static String kosongJadiStrip(String value) {
        if (value == null) return "-";
        String trimmed = value.trim();
        return trimmed.isEmpty() ? "-" : trimmed;
    }

    static String trimSlash(String value) {
        if (value == null) return "";
        String trimmed = value.trim();
        while (trimmed.endsWith("/")) trimmed = trimmed.substring(0, trimmed.length() - 1);
        return trimmed;
    }
}
