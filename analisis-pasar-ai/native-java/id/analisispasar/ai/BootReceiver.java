package id.analisispasar.ai;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import androidx.work.Constraints;
import androidx.work.ExistingPeriodicWorkPolicy;
import androidx.work.ExistingWorkPolicy;
import androidx.work.ListenableWorker;
import androidx.work.NetworkType;
import androidx.work.OneTimeWorkRequest;
import androidx.work.PeriodicWorkRequest;
import androidx.work.WorkManager;
import java.util.concurrent.TimeUnit;

/* loaded from: classes.dex */
public class BootReceiver extends BroadcastReceiver {
    public static final String LEGACY_BACKUP_WORK = "market-monitor-backup";
    public static final String REVIVE_WORK = "market-monitor-revive";
    public static final String WATCHDOG_WORK = "market-monitor-watchdog";

    @Override // android.content.BroadcastReceiver
    public void onReceive(final Context context, Intent intent) {
        if (context == null || intent == null) {
            return;
        }
        String action = intent.getAction();
        if (MarketMonitorRearm.handles(action)) {
            try {
                final BroadcastReceiver.PendingResult goAsync = goAsync();
                Context applicationContext = context.getApplicationContext();
                if (applicationContext != null) {
                    context = applicationContext;
                }
                final boolean z = MarketMonitorRearm.shouldScanImmediately(action) || "android.intent.action.BOOT_COMPLETED".equals(action) || "android.intent.action.LOCKED_BOOT_COMPLETED".equals(action);
                new Thread(new Runnable() { // from class: id.analisispasar.ai.BootReceiver$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        BootReceiver.lambda$onReceive$0(context, z, goAsync);
                    }
                }, "market-monitor-boot").start();
            } catch (Exception unused) {
            }
        }
    }

    static /* synthetic */ void lambda$onReceive$0(Context context, boolean z, BroadcastReceiver.PendingResult pendingResult) {
        try {
            try {
                try {
                    scheduleBackup(context);
                    MarketMonitorAlarms.scheduleNext(context);
                    MarketMonitorRearm.revive(context, z);
                } catch (Exception unused) {
                    MarketMonitorAlarms.scheduleNext(context);
                }
            } catch (Exception unused2) {
            }
        } finally {
            pendingResult.finish();
        }
    }

    public static void scheduleBackup(Context context) {
        if (context == null) {
            return;
        }
        try {
            PeriodicWorkRequest build = new PeriodicWorkRequest.Builder((Class<? extends ListenableWorker>) MarketMonitorWorker.class, 15L, TimeUnit.MINUTES).setConstraints(new Constraints.Builder().setRequiredNetworkType(NetworkType.NOT_REQUIRED).build()).build();
            WorkManager workManager = WorkManager.getInstance(context);
            workManager.cancelUniqueWork(LEGACY_BACKUP_WORK);
            workManager.enqueueUniquePeriodicWork(WATCHDOG_WORK, ExistingPeriodicWorkPolicy.KEEP, build);
        } catch (Exception unused) {
        }
    }

    public static void enqueueRevive(Context context) {
        if (context == null) {
            return;
        }
        try {
            WorkManager.getInstance(context).enqueueUniqueWork(REVIVE_WORK, ExistingWorkPolicy.KEEP, new OneTimeWorkRequest.Builder((Class<? extends ListenableWorker>) MarketMonitorWorker.class).build());
        } catch (Exception unused) {
        }
    }
}
