package id.analisispasar.ai;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

/* loaded from: classes.dex */
public class MarketMonitorRearmReceiver extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (context == null || intent == null) {
            return;
        }
        String action = intent.getAction();
        if (MarketMonitorRearm.handles(action)) {
            final BroadcastReceiver.PendingResult goAsync = goAsync();
            final Context applicationContext = context.getApplicationContext();
            final boolean shouldScanImmediately = MarketMonitorRearm.shouldScanImmediately(action);
            new Thread(new Runnable() { // from class: id.analisispasar.ai.MarketMonitorRearmReceiver$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    MarketMonitorRearmReceiver.lambda$onReceive$0(applicationContext, shouldScanImmediately, goAsync);
                }
            }, "market-monitor-rearm").start();
        }
    }

    static /* synthetic */ void lambda$onReceive$0(Context context, boolean z, BroadcastReceiver.PendingResult pendingResult) {
        try {
            try {
                try {
                    MarketMonitorAlarms.scheduleNext(context);
                    MarketMonitorRearm.revive(context, z);
                } catch (Exception unused) {
                    MarketMonitorAlarms.scheduleNext(context);
                }
            } finally {
                pendingResult.finish();
            }
        } catch (Exception unused2) {
        }
    }
}
