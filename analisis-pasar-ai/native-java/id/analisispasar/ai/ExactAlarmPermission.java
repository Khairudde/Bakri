package id.analisispasar.ai;

/* loaded from: classes.dex */
public final class ExactAlarmPermission {
    public static final String ACTION_APPLICATION_DETAILS_SETTINGS = "android.settings.APPLICATION_DETAILS_SETTINGS";
    public static final String ACTION_REQUEST_SCHEDULE_EXACT_ALARM = "android.settings.REQUEST_SCHEDULE_EXACT_ALARM";

    public static boolean canScheduleExactAlarms(int i, boolean z) {
        if (i < 31) {
            return true;
        }
        return z;
    }

    private ExactAlarmPermission() {
    }

    public static String requestAction(int i) {
        return i >= 31 ? ACTION_REQUEST_SCHEDULE_EXACT_ALARM : ACTION_APPLICATION_DETAILS_SETTINGS;
    }

    public static String packageUri(String str) {
        return "package:" + str;
    }
}
