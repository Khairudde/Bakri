package id.analisispasar.ai;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;

/* loaded from: classes.dex */
public final class MarketMonitorRearm {
    public static final long STALE_SCAN_MS = 180000;

    public static boolean watchdogShouldScan(boolean z, long j, long j2) {
        if (z) {
            return j <= 0 || j2 - j >= 180000;
        }
        return false;
    }

    private MarketMonitorRearm() {
    }

    public static boolean handles(String str) {
        if (str == null) {
            return false;
        }
        return "android.intent.action.BOOT_COMPLETED".equals(str) || "android.intent.action.LOCKED_BOOT_COMPLETED".equals(str) || "android.intent.action.MY_PACKAGE_REPLACED".equals(str) || "android.intent.action.USER_PRESENT".equals(str) || "android.intent.action.SCREEN_ON".equals(str) || "android.intent.action.TIME_SET".equals(str) || "android.intent.action.TIMEZONE_CHANGED".equals(str) || "android.net.conn.CONNECTIVITY_CHANGE".equals(str) || MarketMonitorAlarms.ACTION_SCAN.equals(str) || MarketMonitorAlarms.ACTION_RESTART.equals(str) || MarketMonitorAlarms.ACTION_WATCHDOG.equals(str);
    }

    public static boolean isUnlockAction(String str) {
        return "android.intent.action.USER_PRESENT".equals(str) || "android.intent.action.SCREEN_ON".equals(str);
    }

    public static boolean shouldScanImmediately(String str) {
        return isUnlockAction(str) || "android.intent.action.BOOT_COMPLETED".equals(str) || "android.intent.action.MY_PACKAGE_REPLACED".equals(str) || "android.net.conn.CONNECTIVITY_CHANGE".equals(str) || MarketMonitorAlarms.ACTION_SCAN.equals(str) || MarketMonitorAlarms.ACTION_RESTART.equals(str) || MarketMonitorAlarms.ACTION_WATCHDOG.equals(str);
    }

    public static void revive(Context context, boolean z) {
        boolean z2;
        if (context == null) {
            return;
        }
        if (context.getApplicationContext() != null) {
            context = context.getApplicationContext();
        }
        MarketMonitorStore.migrateIfNeeded(context);
        long currentTimeMillis = System.currentTimeMillis();
        MarketMonitorStore.clearStaleRunning(context, currentTimeMillis, MarketMonitorAlarms.RUNNING_STALE_MS);
        if (MarketMonitorStore.shouldCancelAlarms(context)) {
            MarketMonitorAlarms.cancel(context);
            MarketMonitorService.stopServiceOnly(context);
            return;
        }
        if (MarketMonitorStore.shouldKeepMonitoring(context)) {
            MarketMonitorAlarms.scheduleNext(context);
            MarketMonitorAlarms.scheduleWatchdog(context);
            BootReceiver.scheduleBackup(context);
            try {
                z2 = MarketMonitorService.start(context);
            } catch (Exception unused) {
                z2 = false;
            }
            if (z || LockedPlanCatchUp.needsCatchUp(MarketMonitorStore.lastScanAt(context), currentTimeMillis) || !z2) {
                try {
                    MarketMonitorScanCycle.run(context);
                } catch (Exception unused2) {
                }
            }
            MarketMonitorAlarms.scheduleNext(context);
        }
    }

    public static boolean networkAvailable(Context context) {
        Network activeNetwork;
        NetworkCapabilities networkCapabilities;
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
            if (connectivityManager != null && (activeNetwork = connectivityManager.getActiveNetwork()) != null && (networkCapabilities = connectivityManager.getNetworkCapabilities(activeNetwork)) != null) {
                if (networkCapabilities.hasCapability(12)) {
                    return true;
                }
            }
        } catch (Exception unused) {
        }
        return false;
    }
}
