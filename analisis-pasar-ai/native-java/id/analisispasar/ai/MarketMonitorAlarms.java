package id.analisispasar.ai;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.SystemClock;
import androidx.core.app.NotificationCompat;

/* loaded from: classes.dex */
public final class MarketMonitorAlarms {
    public static final String ACTION_RESTART = "id.analisispasar.ai.MARKET_MONITOR_RESTART";
    public static final String ACTION_SCAN = "id.analisispasar.ai.MARKET_MONITOR_SCAN";
    public static final String ACTION_WATCHDOG = "id.analisispasar.ai.MARKET_MONITOR_WATCHDOG";
    private static final int REQUEST_CODE = 2411;
    private static final int RESTART_REQUEST_CODE = 2412;
    public static final long RUNNING_STALE_MS = 240000;
    public static final long SCAN_DEADLINE_MS = 2700000;
    public static final long SCAN_INTERVAL_MS = 120000;
    public static final long TASK_RESTART_DELAY_MS = 8000;
    public static final String WAKE_LOCK_TAG = "id.analisispasar.ai:MarketMonitorScan";
    public static final long WAKE_LOCK_TIMEOUT_MS = 2700000;
    public static final long WATCHDOG_INTERVAL_MS = 900000;
    private static final int WATCHDOG_REQUEST_CODE = 2413;

    public static long nextTriggerElapsed(long j) {
        return j + SCAN_INTERVAL_MS;
    }

    public static boolean shouldUseExactAlarm(int i, boolean z) {
        return i >= 31 ? z : i >= 23;
    }

    private MarketMonitorAlarms() {
    }

    public static String alarmMode(int i, boolean z) {
        if (i < 23) {
            return "wakeup";
        }
        return shouldUseExactAlarm(i, z) ? "exact_while_idle" : "while_idle";
    }

    public static void scheduleNext(Context context) {
        if (context == null) {
            return;
        }
        MarketMonitorStore.migrateIfNeeded(context);
        if (MarketMonitorStore.shouldCancelAlarms(context)) {
            cancel(context);
        } else if (MarketMonitorStore.shouldKeepMonitoring(context)) {
            arm(context, pendingIntent(context), nextTriggerElapsed(SystemClock.elapsedRealtime()), SCAN_INTERVAL_MS);
        }
    }

    public static void scheduleRestart(Context context, long j) {
        if (context == null || MarketMonitorStore.shouldCancelAlarms(context) || !MarketMonitorStore.shouldKeepMonitoring(context)) {
            return;
        }
        arm(context, restartIntent(context), Math.max(1000L, j) + SystemClock.elapsedRealtime(), j);
    }

    public static void scheduleWatchdog(Context context) {
        AlarmManager alarmManager;
        if (context == null) {
            return;
        }
        if (MarketMonitorStore.shouldCancelAlarms(context)) {
            cancelWatchdog(context);
        } else if (MarketMonitorStore.shouldKeepMonitoring(context) && (alarmManager = (AlarmManager) context.getSystemService(NotificationCompat.CATEGORY_ALARM)) != null) {
            try {
                alarmManager.setInexactRepeating(2, SystemClock.elapsedRealtime() + 900000, 900000L, watchdogIntent(context));
            } catch (Exception unused) {
            }
        }
    }

    public static void cancel(Context context) {
        AlarmManager alarmManager;
        if (context == null || (alarmManager = (AlarmManager) context.getSystemService(NotificationCompat.CATEGORY_ALARM)) == null) {
            return;
        }
        try {
            alarmManager.cancel(pendingIntent(context));
            alarmManager.cancel(restartIntent(context));
            alarmManager.cancel(watchdogIntent(context));
        } catch (Exception unused) {
        }
    }

    static PendingIntent pendingIntent(Context context) {
        return broadcast(context, ACTION_SCAN, REQUEST_CODE);
    }

    static PendingIntent restartIntent(Context context) {
        return broadcast(context, ACTION_RESTART, RESTART_REQUEST_CODE);
    }

    static PendingIntent watchdogIntent(Context context) {
        return broadcast(context, ACTION_WATCHDOG, WATCHDOG_REQUEST_CODE);
    }

    private static void cancelWatchdog(Context context) {
        AlarmManager alarmManager = (AlarmManager) context.getSystemService(NotificationCompat.CATEGORY_ALARM);
        if (alarmManager == null) {
            return;
        }
        try {
            alarmManager.cancel(watchdogIntent(context));
        } catch (Exception unused) {
        }
    }

    private static PendingIntent broadcast(Context context, String str, int i) {
        Intent intent = new Intent(context, (Class<?>) MarketMonitorAlarmReceiver.class);
        intent.setAction(str);
        intent.setPackage(context.getPackageName());
        return PendingIntent.getBroadcast(context, i, intent, 201326592);
    }

    private static void arm(Context context, PendingIntent pendingIntent, long j, long j2) {
        boolean z;
        AlarmManager alarmManager = (AlarmManager) context.getSystemService(NotificationCompat.CATEGORY_ALARM);
        if (alarmManager == null) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 31) {
            try {
                z = alarmManager.canScheduleExactAlarms();
            } catch (Exception unused) {
                z = false;
            }
        } else {
            z = true;
        }
        String alarmMode = alarmMode(Build.VERSION.SDK_INT, z);
        try {
            if ("exact_while_idle".equals(alarmMode)) {
                alarmManager.setExactAndAllowWhileIdle(2, j, pendingIntent);
            } else if ("while_idle".equals(alarmMode)) {
                alarmManager.setAndAllowWhileIdle(2, j, pendingIntent);
            } else {
                alarmManager.set(2, j, pendingIntent);
            }
        } catch (Exception unused2) {
            fallbackArm(alarmManager, pendingIntent, j, j2);
        }
    }

    private static void fallbackArm(AlarmManager alarmManager, PendingIntent pendingIntent, long j, long j2) {
        try {
            alarmManager.setAlarmClock(new AlarmManager.AlarmClockInfo(System.currentTimeMillis() + Math.max(1000L, j2), pendingIntent), pendingIntent);
        } catch (Exception unused) {
            try {
                alarmManager.setAndAllowWhileIdle(2, j, pendingIntent);
            } catch (Exception unused2) {
            }
        }
    }
}
