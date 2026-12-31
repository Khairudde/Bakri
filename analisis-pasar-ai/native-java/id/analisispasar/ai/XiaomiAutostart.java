package id.analisispasar.ai;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;

/* loaded from: classes.dex */
public final class XiaomiAutostart {
    private XiaomiAutostart() {
    }

    public static boolean isXiaomiFamily(String str, String str2) {
        StringBuilder sb = new StringBuilder();
        if (str == null) {
            str = "";
        }
        StringBuilder append = sb.append(str).append(" ");
        if (str2 == null) {
            str2 = "";
        }
        String lowerCase = append.append(str2).toString().toLowerCase(Locale.US);
        return lowerCase.contains("xiaomi") || lowerCase.contains("redmi") || lowerCase.contains("poco");
    }

    public static List<Intent> autostartIntents(String str) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(component("com.miui.securitycenter", "com.miui.permcenter.autostart.AutoStartManagementActivity"));
        Intent intent = new Intent("miui.intent.action.OP_AUTO_START");
        intent.addCategory("android.intent.category.DEFAULT");
        arrayList.add(intent);
        arrayList.add(component("com.miui.securitycenter", "com.miui.powercenter.PowerSettings"));
        arrayList.add(component("com.miui.securitycenter", "com.miui.permcenter.permissions.PermissionsEditorActivity"));
        Intent intent2 = new Intent(ExactAlarmPermission.ACTION_APPLICATION_DETAILS_SETTINGS);
        StringBuilder sb = new StringBuilder("package:");
        if (str == null) {
            str = "id.analisispasar.ai";
        }
        intent2.setData(Uri.parse(sb.append(str).toString()));
        arrayList.add(intent2);
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((Intent) it.next()).addFlags(268435456);
        }
        return arrayList;
    }

    public static boolean open(Context context) {
        if (context == null) {
            return false;
        }
        PackageManager packageManager = context.getPackageManager();
        for (Intent intent : autostartIntents(context.getPackageName())) {
            if (packageManager != null) {
                try {
                } catch (Exception unused) {
                    continue;
                }
                if (intent.resolveActivity(packageManager) == null && intent.getComponent() != null) {
                }
            }
            context.startActivity(intent);
            return true;
        }
        return false;
    }

    private static Intent component(String str, String str2) {
        Intent intent = new Intent();
        intent.setComponent(new ComponentName(str, str2));
        intent.setAction("android.intent.action.MAIN");
        return intent;
    }
}
