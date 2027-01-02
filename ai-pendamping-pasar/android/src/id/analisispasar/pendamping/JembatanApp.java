package id.analisispasar.pendamping;

import android.content.Context;
import android.webkit.JavascriptInterface;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import org.json.JSONObject;

public class JembatanApp {
    private final Context context;
    private final MainActivity activity;

    JembatanApp(MainActivity activity) {
        this.activity = activity;
        this.context = activity.getApplicationContext();
    }

    @JavascriptInterface
    public String bacaPengaturan() {
        return Penyimpanan.bacaPengaturan(context).toString();
    }

    @JavascriptInterface
    public void simpanPengaturan(String json) {
        Penyimpanan.simpanPengaturan(context, json);
    }

    @JavascriptInterface
    public String bacaHasil() {
        return Penyimpanan.bacaHasil(context);
    }

    @JavascriptInterface
    public void httpAsync(final String id, final String permintaanJson) {
        new Thread(new Runnable() {
            @Override
            public void run() {
                kirimHasil(id, jalankanHttp(permintaanJson));
            }
        }, "jembatan-http").start();
    }

    @JavascriptInterface
    public void jalankanAnalisaAsync(final String id) {
        new Thread(new Runnable() {
            @Override
            public void run() {
                kirimHasil(id, MesinPendamping.jalankan(context).toString());
            }
        }, "jembatan-analisa").start();
    }

    @JavascriptInterface
    public void pantauTitipanAsync(final String id) {
        new Thread(new Runnable() {
            @Override
            public void run() {
                kirimHasil(id, MesinPendamping.jalankanJikaTitipanBaru(context).toString());
            }
        }, "jembatan-pantau").start();
    }

    @JavascriptInterface
    public void setLatar(boolean aktif) {
        activity.terapkanLatarDariJembatan(aktif);
    }

    private String jalankanHttp(String permintaanJson) {
        try {
            JSONObject permintaan = new JSONObject(permintaanJson);
            String url = permintaan.optString("url");
            String method = permintaan.optString("method", "GET");
            String body = permintaan.has("body") ? permintaan.optString("body", null) : null;
            Map<String, String> headers = new HashMap<>();
            JSONObject headerJson = permintaan.optJSONObject("headers");
            if (headerJson != null) {
                Iterator<String> keys = headerJson.keys();
                while (keys.hasNext()) {
                    String key = keys.next();
                    headers.put(key, headerJson.optString(key));
                }
            }
            return HttpKlien.kirim(url, method, headers, body, 20000).toString();
        } catch (Exception e) {
            try {
                return new JSONObject()
                        .put("ok", false)
                        .put("status", 0)
                        .put("pesan", e.getMessage() == null ? "Jaringan gagal." : e.getMessage())
                        .toString();
            } catch (Exception ignored) {
                return "{\"ok\":false,\"pesan\":\"Jaringan gagal.\"}";
            }
        }
    }

    private void kirimHasil(String id, String json) {
        String amanId = JSONObject.quote(id == null ? "" : id);
        String amanJson = JSONObject.quote(json == null ? "{}" : json);
        activity.kirimKeLayar(
                "window.PendampingJembatan&&window.PendampingJembatan.selesai(" + amanId + "," + amanJson + ")");
    }

    @JavascriptInterface
    public String versiAplikasi() {
        return PembaruanApp.versiJson(activity);
    }

    @JavascriptInterface
    public String statusPembaruan() {
        return PembaruanApp.statusJson();
    }

    @JavascriptInterface
    public void mulaiPembaruan(String url) {
        PembaruanApp.mulai(activity, url == null ? "" : url.trim());
    }

    @JavascriptInterface
    public void bukaIzinPasang() {
        PembaruanApp.bukaIzin(activity);
    }

    @JavascriptInterface
    public String izinNotifikasi() {
        String aktif = android.provider.Settings.Secure.getString(
                context.getContentResolver(), "enabled_notification_listeners");
        boolean boleh = aktif != null && aktif.contains(context.getPackageName());
        return boleh ? "{\"boleh\":true}" : "{\"boleh\":false}";
    }

    @JavascriptInterface
    public void bukaIzinNotifikasi() {
        activity.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                android.content.Intent intent = new android.content.Intent(
                        "android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS");
                intent.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK);
                activity.startActivity(intent);
            }
        });
    }
}
