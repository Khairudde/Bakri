package id.analisispasar.ai;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.UserManager;
import androidx.core.app.NotificationCompat;
import java.util.Iterator;
import java.util.LinkedHashSet;
import kotlinx.coroutines.DebugKt;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class MarketMonitorStore {
    private static final String KEY_BIAS = "bias_";
    private static final String KEY_CONFIG = "config";
    private static final String KEY_COOLDOWN = "cooldown_";
    private static final String KEY_HYDRATED = "hydrated_";
    private static final String KEY_LAST_GOOD_CONFIG = "lastGoodConfig";
    private static final String KEY_LAST_KNOWN_ENABLED = "lastKnownEnabled";
    private static final String KEY_LAST_SCAN = "lastScanAt";
    private static final String KEY_LOCKED_PLANS = "lockedPlans";
    private static final String KEY_RUNNING = "running";
    private static final String KEY_RUNNING_SINCE = "runningSince";
    public static final String PREFS = "apa_market_monitor";
    public static final int STATE_DISABLED = 0;
    public static final int STATE_ENABLED = 1;
    public static final int STATE_UNKNOWN = -1;

    public static boolean isStaleRunning(boolean z, long j, long j2, long j3) {
        return z && j > 0 && j2 - j > j3;
    }

    public static boolean shouldCancelAlarms(int i) {
        return i == 0;
    }

    public static boolean shouldKeepMonitoring(int i, boolean z) {
        if (i == 1) {
            return true;
        }
        if (i == 0) {
            return false;
        }
        return z;
    }

    private MarketMonitorStore() {
    }

    public static Context safeContext(Context context) {
        Context createDeviceProtectedStorageContext;
        if (context == null) {
            return null;
        }
        try {
            createDeviceProtectedStorageContext = context.createDeviceProtectedStorageContext();
        } catch (Exception unused) {
        }
        return createDeviceProtectedStorageContext != null ? createDeviceProtectedStorageContext : context;
    }

    public static SharedPreferences prefs(Context context) {
        return safeContext(context).getSharedPreferences(PREFS, 0);
    }

    public static void migrateIfNeeded(Context context) {
        if (context == null) {
            return;
        }
        try {
            SharedPreferences prefs = prefs(context);
            String string = prefs.getString(KEY_CONFIG, "");
            if ((string == null || string.isEmpty()) && !context.isDeviceProtectedStorage()) {
                UserManager userManager = (UserManager) context.getSystemService("user");
                if (userManager == null || userManager.isUserUnlocked()) {
                    boolean z = false;
                    SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS, 0);
                    String string2 = sharedPreferences.getString(KEY_CONFIG, "");
                    if (string2 != null && !string2.isEmpty()) {
                        SharedPreferences.Editor edit = prefs.edit();
                        edit.putString(KEY_CONFIG, string2);
                        edit.putString(KEY_LAST_GOOD_CONFIG, string2);
                        try {
                            JSONObject jSONObject = new JSONObject(string2);
                            if (jSONObject.optBoolean("enabled", false) && jSONObject.optBoolean("background24h", true)) {
                                z = true;
                            }
                            edit.putBoolean(KEY_LAST_KNOWN_ENABLED, z);
                        } catch (Exception unused) {
                        }
                        copyLong(sharedPreferences, prefs, edit, KEY_LAST_SCAN);
                        copyBoolean(sharedPreferences, prefs, edit, KEY_RUNNING);
                        String string3 = sharedPreferences.getString(KEY_LOCKED_PLANS, "");
                        if (string3 != null && !string3.isEmpty()) {
                            edit.putString(KEY_LOCKED_PLANS, string3);
                        }
                        edit.apply();
                    }
                }
            }
        } catch (Exception unused2) {
        }
    }

    public static void saveConfig(Context context, JSONObject jSONObject) {
        migrateIfNeeded(context);
        if (jSONObject == null) {
            jSONObject = defaultConfig();
        }
        String jSONObject2 = jSONObject.toString();
        boolean z = false;
        try {
            JSONObject jSONObject3 = new JSONObject(jSONObject2);
            if (jSONObject3.optBoolean("enabled", false)) {
                if (jSONObject3.optBoolean("background24h", true)) {
                    z = true;
                }
            }
        } catch (Exception unused) {
        }
        prefs(context).edit().putString(KEY_CONFIG, jSONObject2).putString(KEY_LAST_GOOD_CONFIG, jSONObject2).putBoolean(KEY_LAST_KNOWN_ENABLED, z).apply();
        mirrorCredentialConfig(context, jSONObject2, z);
    }

    public static JSONObject loadConfig(Context context) {
        migrateIfNeeded(context);
        ConfigRead readConfig = readConfig(context);
        if (readConfig.state != -1 && readConfig.config != null) {
            return readConfig.config;
        }
        JSONObject readLastGood = readLastGood(context);
        return readLastGood != null ? readLastGood : defaultConfig();
    }

    public static JSONObject defaultConfig() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("enabled", false);
            jSONObject.put("background24h", true);
            jSONObject.put("scope", "all");
            jSONObject.put("watchlist", new JSONArray());
            jSONObject.put("assets", new JSONArray());
            jSONObject.put("cryptoExchange", DebugKt.DEBUG_PROPERTY_VALUE_AUTO);
            jSONObject.put("marketType", "spot");
        } catch (Exception unused) {
        }
        return jSONObject;
    }

    public static int configState(String str, boolean z) {
        if (z) {
            return -1;
        }
        if (str == null || str.isEmpty()) {
            return 0;
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (jSONObject.optBoolean("enabled", false)) {
                return jSONObject.optBoolean("background24h", true) ? 1 : 0;
            }
            return 0;
        } catch (Exception unused) {
            return -1;
        }
    }

    public static int configState(Context context) {
        migrateIfNeeded(context);
        return readConfig(context).state;
    }

    public static boolean lastKnownEnabled(Context context) {
        try {
            return prefs(context).getBoolean(KEY_LAST_KNOWN_ENABLED, false);
        } catch (Exception unused) {
            return false;
        }
    }

    public static boolean shouldCancelAlarms(Context context) {
        return shouldCancelAlarms(configState(context));
    }

    public static boolean shouldKeepMonitoring(Context context) {
        return shouldKeepMonitoring(configState(context), lastKnownEnabled(context));
    }

    public static boolean isEnabled(Context context) {
        return shouldKeepMonitoring(context);
    }

    public static void setRunning(Context context, boolean z) {
        SharedPreferences.Editor putBoolean = prefs(context).edit().putBoolean(KEY_RUNNING, z);
        if (z) {
            putBoolean.putLong(KEY_RUNNING_SINCE, System.currentTimeMillis());
        } else {
            putBoolean.putLong(KEY_RUNNING_SINCE, 0L);
        }
        putBoolean.apply();
    }

    public static boolean isRunning(Context context) {
        return prefs(context).getBoolean(KEY_RUNNING, false);
    }

    public static long runningSince(Context context) {
        return prefs(context).getLong(KEY_RUNNING_SINCE, 0L);
    }

    public static void clearStaleRunning(Context context, long j, long j2) {
        if (context != null && isStaleRunning(isRunning(context), runningSince(context), j, j2)) {
            setRunning(context, false);
        }
    }

    public static void setLastScanAt(Context context, long j) {
        setLastScanAt(prefs(context), j);
    }

    public static long lastScanAt(Context context) {
        return lastScanAt(prefs(context));
    }

    public static void setLastScanAt(SharedPreferences sharedPreferences, long j) {
        sharedPreferences.edit().putLong(KEY_LAST_SCAN, j).apply();
    }

    public static long lastScanAt(SharedPreferences sharedPreferences) {
        return sharedPreferences.getLong(KEY_LAST_SCAN, 0L);
    }

    public static boolean saveLockedPlans(Context context, JSONObject jSONObject) {
        return saveLockedPlans(prefs(context), jSONObject);
    }

    public static JSONObject loadLockedPlans(Context context) {
        migrateIfNeeded(context);
        return loadLockedPlans(prefs(context));
    }

    public static boolean saveLockedPlans(SharedPreferences sharedPreferences, JSONObject jSONObject) {
        return sharedPreferences.edit().putString(KEY_LOCKED_PLANS, jSONObject == null ? "{}" : jSONObject.toString()).commit();
    }

    public static JSONObject loadLockedPlans(SharedPreferences sharedPreferences) {
        try {
            String string = sharedPreferences.getString(KEY_LOCKED_PLANS, "{}");
            if (string != null && !string.isEmpty()) {
                return migrateLockedPlans(new JSONObject(string));
            }
            return new JSONObject();
        } catch (Exception unused) {
            return new JSONObject();
        }
    }

    public static JSONObject migrateLockedPlans(JSONObject jSONObject) {
        JSONObject jSONObject2 = new JSONObject();
        if (jSONObject != null) {
            try {
                Iterator<String> keys = jSONObject.keys();
                while (keys.hasNext()) {
                    String next = keys.next();
                    JSONObject optJSONObject = jSONObject.optJSONObject(next);
                    if (optJSONObject != null) {
                        String methodOf = LockedPlanMethods.methodOf(optJSONObject, next);
                        optJSONObject.put("method", methodOf);
                        String optString = optJSONObject.optString("assetId", "");
                        String optString2 = optJSONObject.optString("exchange", DebugKt.DEBUG_PROPERTY_VALUE_AUTO);
                        String str = "futures".equals(optJSONObject.optString("marketType")) ? "futures" : "spot";
                        if (!optString.isEmpty()) {
                            String planKey = LockedPlanMethods.planKey(optString, optString2, str, methodOf);
                            optJSONObject.put("key", planKey);
                            JSONObject optJSONObject2 = jSONObject2.optJSONObject(planKey);
                            if (optJSONObject2 == null || optJSONObject.optLong("lockedAt", 0L) >= optJSONObject2.optLong("lockedAt", 0L)) {
                                jSONObject2.put(planKey, optJSONObject);
                            }
                        }
                    }
                }
            } catch (Exception unused) {
            }
        }
        return jSONObject2;
    }

    /* JADX WARN: Removed duplicated region for block: B:35:0x00c5  */
    /* JADX WARN: Removed duplicated region for block: B:49:0x011d A[Catch: Exception -> 0x0189, TryCatch #0 {Exception -> 0x0189, blocks: (B:19:0x0064, B:92:0x006c, B:87:0x0074, B:23:0x0078, B:85:0x008a, B:81:0x0098, B:28:0x009c, B:30:0x00b3, B:36:0x00e3, B:38:0x00f3, B:40:0x00fb, B:41:0x0102, B:43:0x0108, B:47:0x0114, B:49:0x011d, B:53:0x0129, B:55:0x0132, B:59:0x013e, B:61:0x0149, B:65:0x0155, B:73:0x00c7, B:75:0x00d1, B:78:0x00dd), top: B:18:0x0064 }] */
    /* JADX WARN: Removed duplicated region for block: B:55:0x0132 A[Catch: Exception -> 0x0189, TryCatch #0 {Exception -> 0x0189, blocks: (B:19:0x0064, B:92:0x006c, B:87:0x0074, B:23:0x0078, B:85:0x008a, B:81:0x0098, B:28:0x009c, B:30:0x00b3, B:36:0x00e3, B:38:0x00f3, B:40:0x00fb, B:41:0x0102, B:43:0x0108, B:47:0x0114, B:49:0x011d, B:53:0x0129, B:55:0x0132, B:59:0x013e, B:61:0x0149, B:65:0x0155, B:73:0x00c7, B:75:0x00d1, B:78:0x00dd), top: B:18:0x0064 }] */
    /* JADX WARN: Removed duplicated region for block: B:61:0x0149 A[Catch: Exception -> 0x0189, TryCatch #0 {Exception -> 0x0189, blocks: (B:19:0x0064, B:92:0x006c, B:87:0x0074, B:23:0x0078, B:85:0x008a, B:81:0x0098, B:28:0x009c, B:30:0x00b3, B:36:0x00e3, B:38:0x00f3, B:40:0x00fb, B:41:0x0102, B:43:0x0108, B:47:0x0114, B:49:0x011d, B:53:0x0129, B:55:0x0132, B:59:0x013e, B:61:0x0149, B:65:0x0155, B:73:0x00c7, B:75:0x00d1, B:78:0x00dd), top: B:18:0x0064 }] */
    /* JADX WARN: Removed duplicated region for block: B:73:0x00c7 A[Catch: Exception -> 0x0189, TryCatch #0 {Exception -> 0x0189, blocks: (B:19:0x0064, B:92:0x006c, B:87:0x0074, B:23:0x0078, B:85:0x008a, B:81:0x0098, B:28:0x009c, B:30:0x00b3, B:36:0x00e3, B:38:0x00f3, B:40:0x00fb, B:41:0x0102, B:43:0x0108, B:47:0x0114, B:49:0x011d, B:53:0x0129, B:55:0x0132, B:59:0x013e, B:61:0x0149, B:65:0x0155, B:73:0x00c7, B:75:0x00d1, B:78:0x00dd), top: B:18:0x0064 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static JSONObject mergeLockedPlans(JSONObject jSONObject, JSONObject jSONObject2) {
        JSONObject jSONObject3;
        boolean z;
        String optString;
        boolean z2;
        boolean z3;
        boolean z4;
        boolean z5;
        String str = "updatedAt";
        String str2 = "tp3Hit";
        String str3 = "tp2Hit";
        String str4 = "tp1Hit";
        String str5 = "activationNotified";
        String str6 = "hold";
        String str7 = "active";
        JSONObject migrateLockedPlans = migrateLockedPlans(jSONObject);
        JSONObject migrateLockedPlans2 = migrateLockedPlans(jSONObject2);
        JSONObject jSONObject4 = new JSONObject();
        try {
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            Iterator<String> keys = migrateLockedPlans.keys();
            while (keys.hasNext()) {
                linkedHashSet.add(keys.next());
            }
            Iterator<String> keys2 = migrateLockedPlans2.keys();
            while (keys2.hasNext()) {
                linkedHashSet.add(keys2.next());
            }
            Iterator it = linkedHashSet.iterator();
            while (it.hasNext()) {
                String str8 = (String) it.next();
                JSONObject optJSONObject = migrateLockedPlans.optJSONObject(str8);
                jSONObject3 = migrateLockedPlans;
                try {
                    JSONObject optJSONObject2 = migrateLockedPlans2.optJSONObject(str8);
                    if (optJSONObject == null) {
                        if (optJSONObject2 != null) {
                            jSONObject4.put(str8, optJSONObject2);
                        }
                    } else if (optJSONObject2 == null) {
                        jSONObject4.put(str8, optJSONObject);
                    } else {
                        String str9 = str;
                        String str10 = str2;
                        long optLong = optJSONObject.optLong("lockedAt", 0L);
                        long optLong2 = optJSONObject2.optLong("lockedAt", 0L);
                        if (optLong2 > optLong) {
                            jSONObject4.put(str8, optJSONObject2);
                        } else if (optLong > optLong2) {
                            jSONObject4.put(str8, optJSONObject);
                        } else {
                            JSONObject jSONObject5 = new JSONObject(optJSONObject.toString());
                            if (!str7.equals(optJSONObject.optString(NotificationCompat.CATEGORY_STATUS)) && !str7.equals(optJSONObject2.optString(NotificationCompat.CATEGORY_STATUS))) {
                                z = false;
                                if (z) {
                                    optString = (str6.equals(optJSONObject.optString(NotificationCompat.CATEGORY_STATUS)) && str6.equals(optJSONObject2.optString(NotificationCompat.CATEGORY_STATUS))) ? str6 : optJSONObject.optString(NotificationCompat.CATEGORY_STATUS, "waiting");
                                } else {
                                    optString = str7;
                                }
                                jSONObject5.put(NotificationCompat.CATEGORY_STATUS, optString);
                                String str11 = str6;
                                String str12 = str7;
                                if (optJSONObject.optLong("activatedAt", 0L) <= 0 && optJSONObject2.optLong("activatedAt", 0L) > 0) {
                                    jSONObject5.put("activatedAt", optJSONObject2.optLong("activatedAt"));
                                }
                                if (!optJSONObject.optBoolean(str5) && !optJSONObject2.optBoolean(str5)) {
                                    z2 = false;
                                    jSONObject5.put(str5, z2);
                                    if (!optJSONObject.optBoolean(str4) && !optJSONObject2.optBoolean(str4)) {
                                        z3 = false;
                                        jSONObject5.put(str4, z3);
                                        if (!optJSONObject.optBoolean(str3) && !optJSONObject2.optBoolean(str3)) {
                                            z4 = false;
                                            jSONObject5.put(str3, z4);
                                            if (!optJSONObject.optBoolean(str10) && !optJSONObject2.optBoolean(str10)) {
                                                z5 = false;
                                                jSONObject5.put(str10, z5);
                                                String str13 = str4;
                                                String str14 = str5;
                                                String str15 = str3;
                                                jSONObject5.put(str9, Math.max(optJSONObject.optLong(str9, 0L), optJSONObject2.optLong(str9, 0L)));
                                                jSONObject4.put(str8, jSONObject5);
                                                migrateLockedPlans = jSONObject3;
                                                str2 = str10;
                                                str = str9;
                                                str3 = str15;
                                                str4 = str13;
                                                str5 = str14;
                                                str7 = str12;
                                                str6 = str11;
                                            }
                                            z5 = true;
                                            jSONObject5.put(str10, z5);
                                            String str132 = str4;
                                            String str142 = str5;
                                            String str152 = str3;
                                            jSONObject5.put(str9, Math.max(optJSONObject.optLong(str9, 0L), optJSONObject2.optLong(str9, 0L)));
                                            jSONObject4.put(str8, jSONObject5);
                                            migrateLockedPlans = jSONObject3;
                                            str2 = str10;
                                            str = str9;
                                            str3 = str152;
                                            str4 = str132;
                                            str5 = str142;
                                            str7 = str12;
                                            str6 = str11;
                                        }
                                        z4 = true;
                                        jSONObject5.put(str3, z4);
                                        if (!optJSONObject.optBoolean(str10)) {
                                            z5 = false;
                                            jSONObject5.put(str10, z5);
                                            String str1322 = str4;
                                            String str1422 = str5;
                                            String str1522 = str3;
                                            jSONObject5.put(str9, Math.max(optJSONObject.optLong(str9, 0L), optJSONObject2.optLong(str9, 0L)));
                                            jSONObject4.put(str8, jSONObject5);
                                            migrateLockedPlans = jSONObject3;
                                            str2 = str10;
                                            str = str9;
                                            str3 = str1522;
                                            str4 = str1322;
                                            str5 = str1422;
                                            str7 = str12;
                                            str6 = str11;
                                        }
                                        z5 = true;
                                        jSONObject5.put(str10, z5);
                                        String str13222 = str4;
                                        String str14222 = str5;
                                        String str15222 = str3;
                                        jSONObject5.put(str9, Math.max(optJSONObject.optLong(str9, 0L), optJSONObject2.optLong(str9, 0L)));
                                        jSONObject4.put(str8, jSONObject5);
                                        migrateLockedPlans = jSONObject3;
                                        str2 = str10;
                                        str = str9;
                                        str3 = str15222;
                                        str4 = str13222;
                                        str5 = str14222;
                                        str7 = str12;
                                        str6 = str11;
                                    }
                                    z3 = true;
                                    jSONObject5.put(str4, z3);
                                    if (!optJSONObject.optBoolean(str3)) {
                                        z4 = false;
                                        jSONObject5.put(str3, z4);
                                        if (!optJSONObject.optBoolean(str10)) {
                                        }
                                        z5 = true;
                                        jSONObject5.put(str10, z5);
                                        String str132222 = str4;
                                        String str142222 = str5;
                                        String str152222 = str3;
                                        jSONObject5.put(str9, Math.max(optJSONObject.optLong(str9, 0L), optJSONObject2.optLong(str9, 0L)));
                                        jSONObject4.put(str8, jSONObject5);
                                        migrateLockedPlans = jSONObject3;
                                        str2 = str10;
                                        str = str9;
                                        str3 = str152222;
                                        str4 = str132222;
                                        str5 = str142222;
                                        str7 = str12;
                                        str6 = str11;
                                    }
                                    z4 = true;
                                    jSONObject5.put(str3, z4);
                                    if (!optJSONObject.optBoolean(str10)) {
                                    }
                                    z5 = true;
                                    jSONObject5.put(str10, z5);
                                    String str1322222 = str4;
                                    String str1422222 = str5;
                                    String str1522222 = str3;
                                    jSONObject5.put(str9, Math.max(optJSONObject.optLong(str9, 0L), optJSONObject2.optLong(str9, 0L)));
                                    jSONObject4.put(str8, jSONObject5);
                                    migrateLockedPlans = jSONObject3;
                                    str2 = str10;
                                    str = str9;
                                    str3 = str1522222;
                                    str4 = str1322222;
                                    str5 = str1422222;
                                    str7 = str12;
                                    str6 = str11;
                                }
                                z2 = true;
                                jSONObject5.put(str5, z2);
                                if (!optJSONObject.optBoolean(str4)) {
                                    z3 = false;
                                    jSONObject5.put(str4, z3);
                                    if (!optJSONObject.optBoolean(str3)) {
                                    }
                                    z4 = true;
                                    jSONObject5.put(str3, z4);
                                    if (!optJSONObject.optBoolean(str10)) {
                                    }
                                    z5 = true;
                                    jSONObject5.put(str10, z5);
                                    String str13222222 = str4;
                                    String str14222222 = str5;
                                    String str15222222 = str3;
                                    jSONObject5.put(str9, Math.max(optJSONObject.optLong(str9, 0L), optJSONObject2.optLong(str9, 0L)));
                                    jSONObject4.put(str8, jSONObject5);
                                    migrateLockedPlans = jSONObject3;
                                    str2 = str10;
                                    str = str9;
                                    str3 = str15222222;
                                    str4 = str13222222;
                                    str5 = str14222222;
                                    str7 = str12;
                                    str6 = str11;
                                }
                                z3 = true;
                                jSONObject5.put(str4, z3);
                                if (!optJSONObject.optBoolean(str3)) {
                                }
                                z4 = true;
                                jSONObject5.put(str3, z4);
                                if (!optJSONObject.optBoolean(str10)) {
                                }
                                z5 = true;
                                jSONObject5.put(str10, z5);
                                String str132222222 = str4;
                                String str142222222 = str5;
                                String str152222222 = str3;
                                jSONObject5.put(str9, Math.max(optJSONObject.optLong(str9, 0L), optJSONObject2.optLong(str9, 0L)));
                                jSONObject4.put(str8, jSONObject5);
                                migrateLockedPlans = jSONObject3;
                                str2 = str10;
                                str = str9;
                                str3 = str152222222;
                                str4 = str132222222;
                                str5 = str142222222;
                                str7 = str12;
                                str6 = str11;
                            }
                            z = true;
                            if (z) {
                            }
                            jSONObject5.put(NotificationCompat.CATEGORY_STATUS, optString);
                            String str112 = str6;
                            String str122 = str7;
                            if (optJSONObject.optLong("activatedAt", 0L) <= 0) {
                                jSONObject5.put("activatedAt", optJSONObject2.optLong("activatedAt"));
                            }
                            if (!optJSONObject.optBoolean(str5)) {
                                z2 = false;
                                jSONObject5.put(str5, z2);
                                if (!optJSONObject.optBoolean(str4)) {
                                }
                                z3 = true;
                                jSONObject5.put(str4, z3);
                                if (!optJSONObject.optBoolean(str3)) {
                                }
                                z4 = true;
                                jSONObject5.put(str3, z4);
                                if (!optJSONObject.optBoolean(str10)) {
                                }
                                z5 = true;
                                jSONObject5.put(str10, z5);
                                String str1322222222 = str4;
                                String str1422222222 = str5;
                                String str1522222222 = str3;
                                jSONObject5.put(str9, Math.max(optJSONObject.optLong(str9, 0L), optJSONObject2.optLong(str9, 0L)));
                                jSONObject4.put(str8, jSONObject5);
                                migrateLockedPlans = jSONObject3;
                                str2 = str10;
                                str = str9;
                                str3 = str1522222222;
                                str4 = str1322222222;
                                str5 = str1422222222;
                                str7 = str122;
                                str6 = str112;
                            }
                            z2 = true;
                            jSONObject5.put(str5, z2);
                            if (!optJSONObject.optBoolean(str4)) {
                            }
                            z3 = true;
                            jSONObject5.put(str4, z3);
                            if (!optJSONObject.optBoolean(str3)) {
                            }
                            z4 = true;
                            jSONObject5.put(str3, z4);
                            if (!optJSONObject.optBoolean(str10)) {
                            }
                            z5 = true;
                            jSONObject5.put(str10, z5);
                            String str13222222222 = str4;
                            String str14222222222 = str5;
                            String str15222222222 = str3;
                            jSONObject5.put(str9, Math.max(optJSONObject.optLong(str9, 0L), optJSONObject2.optLong(str9, 0L)));
                            jSONObject4.put(str8, jSONObject5);
                            migrateLockedPlans = jSONObject3;
                            str2 = str10;
                            str = str9;
                            str3 = str15222222222;
                            str4 = str13222222222;
                            str5 = str14222222222;
                            str7 = str122;
                            str6 = str112;
                        }
                        migrateLockedPlans = jSONObject3;
                        str = str9;
                        str2 = str10;
                    }
                    migrateLockedPlans = jSONObject3;
                } catch (Exception unused) {
                    return migrateLockedPlans2.length() > 0 ? migrateLockedPlans2 : jSONObject3;
                }
            }
            return jSONObject4;
        } catch (Exception unused2) {
            jSONObject3 = migrateLockedPlans;
        }
    }

    public static String lastBias(Context context, String str) {
        return prefs(context).getString(KEY_BIAS + str, null);
    }

    public static boolean hydrated(Context context, String str) {
        return prefs(context).getBoolean(KEY_HYDRATED + str, false);
    }

    public static void saveBias(Context context, String str, String str2) {
        prefs(context).edit().putString(KEY_BIAS + str, str2).putBoolean(KEY_HYDRATED + str, true).apply();
    }

    public static boolean canNotify(Context context, String str, long j) {
        long j2 = prefs(context).getLong(KEY_COOLDOWN + str, 0L);
        return j2 == 0 || j - j2 >= 900000;
    }

    public static void markNotified(Context context, String str, long j) {
        prefs(context).edit().putLong(KEY_COOLDOWN + str, j).apply();
    }

    private static ConfigRead readConfig(Context context) {
        try {
            String string = prefs(context).getString(KEY_CONFIG, "");
            int configState = configState(string, false);
            if (configState == -1) {
                return new ConfigRead(-1, null);
            }
            if (string != null && !string.isEmpty()) {
                return new ConfigRead(configState, new JSONObject(string));
            }
            return new ConfigRead(0, defaultConfig());
        } catch (Exception unused) {
            return new ConfigRead(-1, null);
        }
    }

    private static JSONObject readLastGood(Context context) {
        try {
            String string = prefs(context).getString(KEY_LAST_GOOD_CONFIG, "");
            if (string != null && !string.isEmpty()) {
                return new JSONObject(string);
            }
        } catch (Exception unused) {
        }
        return null;
    }

    private static void mirrorCredentialConfig(Context context, String str, boolean z) {
        try {
            UserManager userManager = (UserManager) context.getSystemService("user");
            if (userManager == null || userManager.isUserUnlocked()) {
                context.getSharedPreferences(PREFS, 0).edit().putString(KEY_CONFIG, str).putBoolean(KEY_LAST_KNOWN_ENABLED, z).apply();
            }
        } catch (Exception unused) {
        }
    }

    private static void copyLong(SharedPreferences sharedPreferences, SharedPreferences sharedPreferences2, SharedPreferences.Editor editor, String str) {
        if (!sharedPreferences.contains(str) || sharedPreferences2.contains(str)) {
            return;
        }
        editor.putLong(str, sharedPreferences.getLong(str, 0L));
    }

    private static void copyBoolean(SharedPreferences sharedPreferences, SharedPreferences sharedPreferences2, SharedPreferences.Editor editor, String str) {
        if (!sharedPreferences.contains(str) || sharedPreferences2.contains(str)) {
            return;
        }
        editor.putBoolean(str, sharedPreferences.getBoolean(str, false));
    }

    private static final class ConfigRead {
        final JSONObject config;
        final int state;

        ConfigRead(int i, JSONObject jSONObject) {
            this.state = i;
            this.config = jSONObject;
        }
    }
}
