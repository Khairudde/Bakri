package id.analisispasar.pendamping;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import org.json.JSONObject;

final class HttpKlien {
    private static final Set<HttpURLConnection> AKTIF = ConcurrentHashMap.newKeySet();

    private HttpKlien() {}

    static void batalkanSemua() {
        for (HttpURLConnection conn : AKTIF) {
            try {
                conn.disconnect();
            } catch (Exception ignored) {
            }
        }
        AKTIF.clear();
    }

    static JSONObject kirim(String url, String method, Map<String, String> headers, String body, int timeoutMs)
            throws Exception {
        HttpURLConnection conn = (HttpURLConnection) new URL(url).openConnection();
        AKTIF.add(conn);
        try {
            conn.setConnectTimeout(timeoutMs);
            conn.setReadTimeout(timeoutMs);
            conn.setRequestMethod(method);
            conn.setInstanceFollowRedirects(true);
            if (headers != null) {
                for (Map.Entry<String, String> entry : headers.entrySet()) {
                    conn.setRequestProperty(entry.getKey(), entry.getValue());
                }
            }
            if (body != null) {
                conn.setDoOutput(true);
                byte[] bytes = body.getBytes(StandardCharsets.UTF_8);
                try (OutputStream out = conn.getOutputStream()) {
                    out.write(bytes);
                }
            }
            int status = conn.getResponseCode();
            InputStream stream = status >= 400 ? conn.getErrorStream() : conn.getInputStream();
            String teks = baca(stream);
            JSONObject hasil = new JSONObject();
            hasil.put("status", status);
            hasil.put("body", teks);
            hasil.put("ok", status >= 200 && status < 300);
            if (status < 200 || status >= 300) {
                hasil.put("pesan", pesanHttp(status, teks));
            }
            return hasil;
        } finally {
            AKTIF.remove(conn);
            try {
                conn.disconnect();
            } catch (Exception ignored) {
            }
        }
    }

    private static String pesanHttp(int status, String body) {
        try {
            JSONObject json = new JSONObject(body);
            JSONObject err = json.optJSONObject("error");
            if (err != null && err.optString("message").trim().length() > 0) {
                return err.optString("message").trim();
            }
            if (json.optString("message").trim().length() > 0) {
                return json.optString("message").trim();
            }
        } catch (Exception ignored) {
        }
        if (status == 401) return "Kunci API tidak valid.";
        return "HTTP " + status;
    }

    private static String baca(InputStream stream) throws Exception {
        if (stream == null) return "";
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buf = new byte[4096];
        int n;
        while ((n = stream.read(buf)) >= 0) {
            out.write(buf, 0, n);
        }
        stream.close();
        return out.toString(StandardCharsets.UTF_8.name());
    }

    static void lepas(HttpURLConnection conn) {
        if (conn != null) AKTIF.remove(conn);
    }
}
