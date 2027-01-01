package id.analisispasar.ai;

import android.content.Context;
import androidx.work.ListenableWorker;
import androidx.work.Worker;
import androidx.work.WorkerParameters;

/* loaded from: classes.dex */
public class MarketMonitorWorker extends Worker {
    public MarketMonitorWorker(Context context, WorkerParameters workerParameters) {
        super(context, workerParameters);
    }

    @Override // androidx.work.Worker
    public ListenableWorker.Result doWork() {
        boolean z;
        Context applicationContext = getApplicationContext();
        try {
            try {
                MarketMonitorStore.migrateIfNeeded(applicationContext);
                if (!MarketMonitorStore.shouldCancelAlarms(applicationContext) && MarketMonitorStore.shouldKeepMonitoring(applicationContext)) {
                    MarketMonitorAlarms.scheduleNext(applicationContext);
                    MarketMonitorAlarms.scheduleWatchdog(applicationContext);
                    MarketMonitorStore.clearStaleRunning(applicationContext, System.currentTimeMillis(), MarketMonitorAlarms.RUNNING_STALE_MS);
                    try {
                        z = MarketMonitorService.start(applicationContext);
                    } catch (Exception unused) {
                        z = false;
                    }
                    boolean z2 = MarketMonitorRearm.watchdogShouldScan(true, MarketMonitorStore.lastScanAt(applicationContext), System.currentTimeMillis()) || LockedPlanCatchUp.needsCatchUp(MarketMonitorStore.lastScanAt(applicationContext), System.currentTimeMillis());
                    if (!z || z2) {
                        try {
                            MarketMonitorScanCycle.run(applicationContext);
                            MarketMonitorScanCycle.waitUntilIdle(MarketMonitorAlarms.SCAN_DEADLINE_MS);
                        } catch (Exception unused2) {
                        }
                    }
                    MarketMonitorAlarms.scheduleNext(applicationContext);
                    return ListenableWorker.Result.success();
                }
                return ListenableWorker.Result.success();
            } catch (Exception unused3) {
                try {
                    MarketMonitorScanCycle.run(applicationContext);
                    MarketMonitorScanCycle.waitUntilIdle(MarketMonitorAlarms.SCAN_DEADLINE_MS);
                } catch (Exception unused4) {
                }
                return ListenableWorker.Result.retry();
            }
        } catch (Exception unused5) {
            MarketMonitorAlarms.scheduleNext(applicationContext);
            MarketMonitorAlarms.scheduleWatchdog(applicationContext);
            MarketMonitorScanCycle.run(applicationContext);
            MarketMonitorScanCycle.waitUntilIdle(MarketMonitorAlarms.SCAN_DEADLINE_MS);
            return ListenableWorker.Result.retry();
        }
    }
}
