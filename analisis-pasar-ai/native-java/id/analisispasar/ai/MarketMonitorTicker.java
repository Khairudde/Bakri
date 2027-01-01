package id.analisispasar.ai;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;

/**
 * Detak di dalam MarketMonitorService. Alarm tetap jadi cadangan saat CPU tidur,
 * tetapi selama layanan latar belakang hidup, scan tidak menunggu UI atau alarm.
 */
public final class MarketMonitorTicker {
    private static final Handler HANDLER = new Handler(Looper.getMainLooper());
    private static Context app;
    private static boolean started;

    private static final Runnable TICK = new Runnable() {
        @Override
        public void run() {
            Context context = app;
            if (!started || context == null) {
                return;
            }
            try {
                if (!MarketMonitorStore.shouldKeepMonitoring(context)) {
                    stop();
                    return;
                }
                MarketMonitorAlarms.scheduleNext(context);
                MarketMonitorScanCycle.run(context);
            } catch (Exception unused) {
            }
            if (started) {
                HANDLER.postDelayed(this, MarketMonitorAlarms.SCAN_INTERVAL_MS);
            }
        }
    };

    private MarketMonitorTicker() {}

    public static synchronized void start(Context context) {
        if (context == null) {
            return;
        }
        Context application = context.getApplicationContext();
        app = application != null ? application : context;
        if (started) {
            return;
        }
        started = true;
        HANDLER.removeCallbacks(TICK);
        HANDLER.postDelayed(TICK, MarketMonitorAlarms.SCAN_INTERVAL_MS);
    }

    public static synchronized void stop() {
        started = false;
        HANDLER.removeCallbacks(TICK);
    }
}
