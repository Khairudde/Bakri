package id.analisispasar.ai;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

/* loaded from: classes.dex */
public class MarketMonitorAlarmReceiver extends BroadcastReceiver {

    public interface AlarmHost {
        void cancel();

        void scan();

        void scheduleNext();

        boolean shouldCancel();

        boolean shouldKeep();

        void startService();
    }

    public static void handleAlarm(AlarmHost alarmHost) {
        try {
            if (alarmHost == null) {
                return;
            }
            try {
                try {
                    alarmHost.scheduleNext();
                } catch (Exception unused) {
                    if (alarmHost.shouldCancel()) {
                        return;
                    }
                }
                if (alarmHost.shouldCancel()) {
                    alarmHost.cancel();
                    if (alarmHost.shouldCancel()) {
                        return;
                    }
                    alarmHost.scheduleNext();
                    return;
                }
                if (alarmHost.shouldKeep()) {
                    try {
                        alarmHost.startService();
                    } catch (Exception unused2) {
                    }
                    alarmHost.scan();
                }
            } finally {
                try {
                    if (!alarmHost.shouldCancel()) {
                        alarmHost.scheduleNext();
                    }
                } catch (Exception unused3) {
                }
            }
        } catch (Exception unused4) {
        }
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (context == null) {
            return;
        }
        final BroadcastReceiver.PendingResult goAsync = goAsync();
        final Context applicationContext = context.getApplicationContext();
        final String action = intent == null ? MarketMonitorAlarms.ACTION_SCAN : intent.getAction();
        new Thread(new Runnable() { // from class: id.analisispasar.ai.MarketMonitorAlarmReceiver$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                MarketMonitorAlarmReceiver.this.lambda$onReceive$0(applicationContext, action, goAsync);
            }
        }, "market-monitor-alarm").start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onReceive$0(final Context context, final String str, BroadcastReceiver.PendingResult pendingResult) {
        try {
            handleAlarm(new AlarmHost(this) { // from class: id.analisispasar.ai.MarketMonitorAlarmReceiver.1
                @Override // id.analisispasar.ai.MarketMonitorAlarmReceiver.AlarmHost
                public void scheduleNext() {
                    MarketMonitorAlarms.scheduleNext(context);
                }

                @Override // id.analisispasar.ai.MarketMonitorAlarmReceiver.AlarmHost
                public boolean shouldCancel() {
                    return MarketMonitorStore.shouldCancelAlarms(context);
                }

                @Override // id.analisispasar.ai.MarketMonitorAlarmReceiver.AlarmHost
                public boolean shouldKeep() {
                    return MarketMonitorStore.shouldKeepMonitoring(context);
                }

                @Override // id.analisispasar.ai.MarketMonitorAlarmReceiver.AlarmHost
                public void cancel() {
                    MarketMonitorAlarms.cancel(context);
                }

                @Override // id.analisispasar.ai.MarketMonitorAlarmReceiver.AlarmHost
                public void startService() {
                    MarketMonitorService.start(context);
                }

                @Override // id.analisispasar.ai.MarketMonitorAlarmReceiver.AlarmHost
                public void scan() {
                    if (MarketMonitorAlarms.ACTION_WATCHDOG.equals(str) && !MarketMonitorRearm.watchdogShouldScan(MarketMonitorStore.shouldKeepMonitoring(context), MarketMonitorStore.lastScanAt(context), System.currentTimeMillis()) && !LockedPlanCatchUp.needsCatchUp(MarketMonitorStore.lastScanAt(context), System.currentTimeMillis())) {
                        MarketMonitorRearm.revive(context, false);
                    } else {
                        MarketMonitorScanCycle.run(context);
                    }
                }
            });
        } finally {
            pendingResult.finish();
        }
    }
}
