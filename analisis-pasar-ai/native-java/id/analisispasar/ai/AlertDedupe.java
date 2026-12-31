package id.analisispasar.ai;

import android.content.Context;
import android.content.SharedPreferences;
import androidx.vectordrawable.graphics.drawable.PathInterpolatorCompat;
import java.util.ArrayList;
import java.util.Iterator;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class AlertDedupe {
    private static final String KEY_CLAIMS = "alertClaims";
    private static final int MAX_CLAIMS = 80;
    public static final long TTL_MS = 900000;

    private AlertDedupe() {
    }

    public static String key(String str, String str2, String str3, String str4, String str5, String str6) {
        return safe(str) + "|" + safe(str2) + "|" + safe(str3) + "|" + safe(str4) + "|" + safe(str5) + "|" + safe(str6);
    }

    public static int notificationId(String str) {
        if (str == null) {
            str = "";
        }
        int i = -2128831035;
        for (int i2 = 0; i2 < str.length(); i2++) {
            i = (i ^ str.charAt(i2)) * 16777619;
        }
        return Math.abs(i % 5000) + PathInterpolatorCompat.MAX_NUM_POINTS;
    }

    public static synchronized boolean claim(Context context, String str, long j) {
        boolean claim;
        synchronized (AlertDedupe.class) {
            claim = claim(MarketMonitorStore.prefs(context), str, j, 900000L);
        }
        return claim;
    }

    public static synchronized boolean claim(SharedPreferences sharedPreferences, String str, long j, long j2) {
        synchronized (AlertDedupe.class) {
            if (sharedPreferences != null && str != null) {
                if (!str.trim().isEmpty()) {
                    try {
                        JSONObject load = load(sharedPreferences);
                        prune(load, j, j2);
                        long optLong = load.optLong(str, 0L);
                        if (optLong > 0 && j - optLong < j2) {
                            return false;
                        }
                        load.put(str, j);
                        trim(load);
                        sharedPreferences.edit().putString(KEY_CLAIMS, load.toString()).commit();
                        return true;
                    } catch (Exception unused) {
                        return true;
                    }
                }
            }
            return false;
        }
    }

    public static synchronized void release(Context context, String str) {
        synchronized (AlertDedupe.class) {
            try {
                SharedPreferences prefs = MarketMonitorStore.prefs(context);
                JSONObject load = load(prefs);
                load.remove(str);
                prefs.edit().putString(KEY_CLAIMS, load.toString()).commit();
            } catch (Exception unused) {
            }
        }
    }

    private static JSONObject load(SharedPreferences sharedPreferences) {
        try {
            String string = sharedPreferences.getString(KEY_CLAIMS, "{}");
            if (string != null && !string.isEmpty()) {
                return new JSONObject(string);
            }
            return new JSONObject();
        } catch (Exception unused) {
            return new JSONObject();
        }
    }

    private static void prune(JSONObject jSONObject, long j, long j2) {
        Iterator<String> keys = jSONObject.keys();
        ArrayList arrayList = new ArrayList();
        while (keys.hasNext()) {
            String next = keys.next();
            if (j - jSONObject.optLong(next, 0L) >= j2) {
                arrayList.add(next);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            jSONObject.remove((String) it.next());
        }
    }

    private static void trim(JSONObject jSONObject) {
        if (jSONObject.length() <= MAX_CLAIMS) {
            return;
        }
        Iterator<String> keys = jSONObject.keys();
        String str = null;
        long j = Long.MAX_VALUE;
        while (keys.hasNext()) {
            String next = keys.next();
            long optLong = jSONObject.optLong(next, 0L);
            if (optLong < j) {
                str = next;
                j = optLong;
            }
        }
        if (str != null) {
            jSONObject.remove(str);
        }
    }

    private static String safe(String str) {
        if (str == null || str.trim().isEmpty()) {
            return "-";
        }
        return str.trim();
    }
}
