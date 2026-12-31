package id.analisispasar.ai;

import android.content.Intent;
import android.net.Uri;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.util.LinkedHashMap;
import java.util.Map;
import kotlin.text.Typography;

/* loaded from: classes.dex */
public final class NotificationTarget {
    private NotificationTarget() {
    }

    public static Map<String, String> liveExtras(String str, String str2, String str3, String str4, String str5, String str6, long j) {
        Map<String, String> assetBase = assetBase(str, str2, str3, str4, str5);
        assetBase.put("source", "live");
        assetBase.put("section", "setup-live");
        if (str6 != null && !str6.trim().isEmpty()) {
            assetBase.put("signal", str6.trim());
        }
        if (j > 0) {
            assetBase.put("notifiedAt", Long.toString(j));
        }
        return assetBase;
    }

    public static Map<String, String> statisExtras(String str, String str2, String str3, String str4, String str5, String str6, long j) {
        return statisExtras(str, str2, str3, str4, str5, str6, j, null);
    }

    public static Map<String, String> statisExtras(String str, String str2, String str3, String str4, String str5, String str6, long j, String str7) {
        Map<String, String> assetBase = assetBase(str, str2, str3, str4, str5);
        assetBase.put("source", "statis");
        assetBase.put("section", "locked-plan");
        if (str6 != null && !str6.trim().isEmpty()) {
            assetBase.put("signal", str6.trim());
        }
        if (j > 0) {
            assetBase.put("notifiedAt", Long.toString(j));
        }
        if (str7 != null && !str7.trim().isEmpty()) {
            assetBase.put("method", str7.trim());
        }
        return assetBase;
    }

    public static Map<String, String> morningExtras() {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        linkedHashMap.put("notify", "morning");
        linkedHashMap.put("source", "pagi");
        linkedHashMap.put("section", "morning-brief");
        return linkedHashMap;
    }

    public static void apply(Intent intent, Map<String, String> map) {
        if (intent == null || map == null) {
            return;
        }
        for (Map.Entry<String, String> entry : map.entrySet()) {
            intent.putExtra(entry.getKey(), entry.getValue());
        }
        intent.setData(Uri.parse("https://localhost/?" + query(map)));
    }

    public static Map<String, String> read(Intent intent) {
        String str;
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        if (intent != null) {
            String[] strArr = {"notify", "assetId", "symbol", "timeframe", "exchange", "market", "source", "section", "signal", "notifiedAt", "method"};
            for (int i = 0; i < 11; i++) {
                String str2 = strArr[i];
                String stringExtra = intent.getStringExtra(str2);
                if (stringExtra != null && !stringExtra.trim().isEmpty()) {
                    linkedHashMap.put(str2, stringExtra.trim());
                }
            }
            Uri data = intent.getData();
            if (data != null && data.getQuery() != null) {
                Map<String, String> parseQuery = parseQuery(data.getQuery());
                for (int i2 = 0; i2 < 11; i2++) {
                    String str3 = strArr[i2];
                    if (!linkedHashMap.containsKey(str3) && (str = parseQuery.get(str3)) != null && !str.trim().isEmpty()) {
                        linkedHashMap.put(str3, str.trim());
                    }
                }
            }
        }
        return linkedHashMap;
    }

    public static Map<String, String> parseQuery(String str) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        if (str != null && !str.trim().isEmpty()) {
            if (str.startsWith("?")) {
                str = str.substring(1);
            }
            for (String str2 : str.split("&")) {
                if (!str2.isEmpty()) {
                    int indexOf = str2.indexOf(61);
                    String decode = decode(indexOf < 0 ? str2 : str2.substring(0, indexOf));
                    String decode2 = indexOf < 0 ? "" : decode(str2.substring(indexOf + 1));
                    if (!decode.isEmpty() && !decode2.trim().isEmpty()) {
                        linkedHashMap.put(decode, decode2.trim());
                    }
                }
            }
        }
        return linkedHashMap;
    }

    public static String query(Map<String, String> map) {
        StringBuilder sb = new StringBuilder();
        if (map == null) {
            return "";
        }
        for (Map.Entry<String, String> entry : map.entrySet()) {
            if (entry.getValue() != null && !entry.getValue().trim().isEmpty()) {
                if (sb.length() > 0) {
                    sb.append(Typography.amp);
                }
                sb.append(encode(entry.getKey())).append('=').append(encode(entry.getValue()));
            }
        }
        return sb.toString();
    }

    public static String launchUrl(String str, Map<String, String> map) {
        if (str == null || str.trim().isEmpty()) {
            str = "https://localhost";
        }
        String query = query(map);
        if (query.isEmpty()) {
            return str;
        }
        return str + (str.contains("?") ? "&" : "?") + query;
    }

    private static Map<String, String> assetBase(String str, String str2, String str3, String str4, String str5) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        linkedHashMap.put("notify", "asset");
        if (str == null) {
            str = "";
        }
        linkedHashMap.put("assetId", str);
        if (str2 == null) {
            str2 = "";
        }
        linkedHashMap.put("symbol", str2);
        if (str5 != null && !str5.trim().isEmpty()) {
            linkedHashMap.put("timeframe", str5.trim());
        }
        if (str3 != null && !str3.trim().isEmpty()) {
            linkedHashMap.put("exchange", str3.trim());
        }
        if (str4 != null && !str4.trim().isEmpty()) {
            linkedHashMap.put("market", str4.trim());
        }
        return linkedHashMap;
    }

    private static String encode(String str) {
        try {
            return URLEncoder.encode(str, "UTF-8").replace("+", "%20");
        } catch (UnsupportedEncodingException unused) {
            return str;
        }
    }

    private static String decode(String str) {
        try {
            return URLDecoder.decode(str, "UTF-8");
        } catch (Exception unused) {
            return str;
        }
    }
}
