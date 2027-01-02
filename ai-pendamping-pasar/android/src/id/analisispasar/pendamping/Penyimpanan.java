package id.analisispasar.pendamping;

import android.content.Context;
import android.content.SharedPreferences;
import org.json.JSONObject;

final class Penyimpanan {
    private static final String PREF = "pendamping";
    private static final String KUNCI_PENGATURAN = "pengaturan";
    private static final String KUNCI_HASIL = "hasil";
    private static final String KUNCI_STEMPEL = "stempelTitipan";

    private Penyimpanan() {}

    static SharedPreferences pref(Context context) {
        return context.getApplicationContext().getSharedPreferences(PREF, Context.MODE_PRIVATE);
    }

    static JSONObject bacaPengaturan(Context context) {
        try {
            return new JSONObject(pref(context).getString(KUNCI_PENGATURAN, "{}"));
        } catch (Exception e) {
            return new JSONObject();
        }
    }

    static void simpanPengaturan(Context context, String json) {
        try {
            JSONObject data = new JSONObject(json == null ? "{}" : json);
            pref(context).edit().putString(KUNCI_PENGATURAN, data.toString()).apply();
        } catch (Exception ignored) {
        }
    }

    static String bacaHasil(Context context) {
        return pref(context).getString(KUNCI_HASIL, "{\"hasil\":[],\"pesan\":\"Belum ada hasil. Analisa hanya dari data MCP.\"}");
    }

    static void simpanHasil(Context context, String json) {
        pref(context).edit().putString(KUNCI_HASIL, json == null ? "{}" : json).apply();
    }

    static String bacaStempelTitipan(Context context) {
        return pref(context).getString(KUNCI_STEMPEL, "");
    }

    static void simpanStempelTitipan(Context context, String stempel) {
        pref(context).edit().putString(KUNCI_STEMPEL, stempel == null ? "" : stempel).apply();
    }

    static boolean latarAktif(Context context) {
        JSONObject p = bacaPengaturan(context);
        if (!p.optBoolean("latarAktif", false)) return false;
        return modeOtomatis(context);
    }

    static boolean modeOtomatis(Context context) {
        JSONObject p = bacaPengaturan(context);
        String mode = p.optString("modeAnalisa", "");
        if (mode.isEmpty()) return p.optBoolean("latarAktif", false);
        return "otomatis".equals(mode);
    }
}
