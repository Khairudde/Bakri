package id.analisispasar.ai;

import android.content.Context;
import android.os.PowerManager;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicLong;

/* loaded from: classes.dex */
public final class MarketMonitorScanCycle {
    private static final AtomicBoolean SCANNING = new AtomicBoolean(false);
    private static final AtomicLong SCAN_STARTED_AT = new AtomicLong(0);

    public interface Host {
        void acquireWakeLock();

        void releaseWakeLock();

        void reschedule();

        void scan();

        boolean wakeLockHeld();
    }

    public static boolean scanInProgress(boolean z, long j, long j2, long j3) {
        return z && j > 0 && j2 - j <= j3;
    }

    private MarketMonitorScanCycle() {
    }

    /* JADX WARN: Code restructure failed: missing block: B:20:0x0028, code lost:
    
        if (r2.wakeLockHeld() == false) goto L26;
     */
    /* JADX WARN: Code restructure failed: missing block: B:7:0x000d, code lost:
    
        if (r2.wakeLockHeld() != false) goto L6;
     */
    /* JADX WARN: Code restructure failed: missing block: B:8:0x000f, code lost:
    
        r2.releaseWakeLock();
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static void run(Host host) {
        try {
            host.reschedule();
        } catch (Exception unused) {
        }
        try {
            try {
                host.acquireWakeLock();
                host.scan();
            } catch (Exception unused2) {
            } catch (Throwable th) {
                try {
                    if (host.wakeLockHeld()) {
                        host.releaseWakeLock();
                    }
                } catch (Exception unused3) {
                }
                try {
                    host.reschedule();
                    throw th;
                } catch (Exception unused4) {
                    throw th;
                }
            }
        } catch (Exception unused5) {
        }
        try {
            host.reschedule();
        } catch (Exception unused6) {
        }
    }

    public static void run(final Context context) {
        if (context == null) {
            return;
        }
        if (context.getApplicationContext() != null) {
            context = context.getApplicationContext();
        }
        MarketMonitorAlarms.scheduleNext(context);
        long currentTimeMillis = System.currentTimeMillis();
        AtomicBoolean atomicBoolean = SCANNING;
        boolean z = atomicBoolean.get();
        AtomicLong atomicLong = SCAN_STARTED_AT;
        if (scanInProgress(z, atomicLong.get(), currentTimeMillis, 180000L)) {
            MarketMonitorAlarms.scheduleNext(context);
            return;
        }
        atomicBoolean.set(true);
        atomicLong.set(currentTimeMillis);
        Thread thread = new Thread(new Runnable() { // from class: id.analisispasar.ai.MarketMonitorScanCycle$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                MarketMonitorScanCycle.lambda$run$0(context);
            }
        }, "market-monitor-scan");
        thread.start();
        try {
            thread.join(180000L);
        } catch (InterruptedException unused) {
            Thread.currentThread().interrupt();
        }
        if (thread.isAlive()) {
            SCANNING.set(false);
            SCAN_STARTED_AT.set(0L);
            MarketMonitorStore.setRunning(context, false);
            MarketMonitorAlarms.scheduleNext(context);
        }
    }

    static /* synthetic */ void lambda$run$0(final Context context) {
        try {
            run(new Host() { // from class: id.analisispasar.ai.MarketMonitorScanCycle.1
                private PowerManager.WakeLock wakeLock;

                @Override // id.analisispasar.ai.MarketMonitorScanCycle.Host
                public void acquireWakeLock() {
                    PowerManager powerManager = (PowerManager) context.getSystemService("power");
                    if (powerManager == null) {
                        return;
                    }
                    PowerManager.WakeLock newWakeLock = powerManager.newWakeLock(1, MarketMonitorAlarms.WAKE_LOCK_TAG);
                    this.wakeLock = newWakeLock;
                    newWakeLock.setReferenceCounted(false);
                    this.wakeLock.acquire(MarketMonitorAlarms.WAKE_LOCK_TIMEOUT_MS);
                }

                @Override // id.analisispasar.ai.MarketMonitorScanCycle.Host
                public boolean wakeLockHeld() {
                    PowerManager.WakeLock wakeLock = this.wakeLock;
                    return wakeLock != null && wakeLock.isHeld();
                }

                @Override // id.analisispasar.ai.MarketMonitorScanCycle.Host
                public void releaseWakeLock() {
                    PowerManager.WakeLock wakeLock = this.wakeLock;
                    if (wakeLock == null || !wakeLock.isHeld()) {
                        return;
                    }
                    this.wakeLock.release();
                }

                @Override // id.analisispasar.ai.MarketMonitorScanCycle.Host
                public void scan() {
                    if (MarketMonitorStore.shouldKeepMonitoring(context)) {
                        long lastScanAt = MarketMonitorStore.lastScanAt(context);
                        try {
                            MarketScanner.scanOnce(context);
                        } catch (Exception unused) {
                        }
                        try {
                            LockedPlanMonitor.evaluateAll(context, lastScanAt);
                        } catch (Exception unused2) {
                        }
                    }
                    MarketMonitorStore.setLastScanAt(context, System.currentTimeMillis());
                }

                @Override // id.analisispasar.ai.MarketMonitorScanCycle.Host
                public void reschedule() {
                    MarketMonitorAlarms.scheduleNext(context);
                }
            });
        } finally {
            SCANNING.set(false);
            SCAN_STARTED_AT.set(0L);
        }
    }
}
