package id.analisispasar.ai;

import android.content.Context;
import android.os.PowerManager;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicLong;

public final class MarketMonitorScanCycle {
    private static final AtomicBoolean SCANNING = new AtomicBoolean(false);
    private static final AtomicLong SCAN_STARTED_AT = new AtomicLong(0);
    private static PowerManager.WakeLock cycleLock;

    public interface Host {
        void acquireWakeLock();

        void releaseWakeLock();

        void reschedule();

        void scan();

        boolean wakeLockHeld();
    }

    public static boolean scanInProgress(boolean scanning, long startedAt, long now, long deadlineMs) {
        return scanning && startedAt > 0 && now - startedAt <= deadlineMs;
    }

    private MarketMonitorScanCycle() {
    }

    public static void run(Host host) {
        try {
            host.reschedule();
        } catch (Exception unused) {
        }
        try {
            host.acquireWakeLock();
            host.scan();
        } catch (Throwable unused) {
        } finally {
            try {
                if (host.wakeLockHeld()) {
                    host.releaseWakeLock();
                }
            } catch (Exception unused) {
            }
            try {
                host.reschedule();
            } catch (Exception unused) {
            }
        }
    }

    /**
     * Mulai scan di thread sendiri lalu segera kembali. Penerima alarm tidak boleh
     * menunggu scan selesai: batas goAsync Android jauh lebih pendek dari satu siklus.
     */
    public static void run(Context context) {
        if (context == null) {
            return;
        }
        Context app = context.getApplicationContext() != null
                ? context.getApplicationContext()
                : context;
        MarketMonitorAlarms.scheduleNext(app);
        long now = System.currentTimeMillis();
        if (scanInProgress(SCANNING.get(), SCAN_STARTED_AT.get(), now, MarketMonitorAlarms.SCAN_DEADLINE_MS)) {
            MarketMonitorAlarms.scheduleNext(app);
            return;
        }
        SCANNING.set(true);
        SCAN_STARTED_AT.set(now);
        acquireCycleLock(app);
        new Thread(new ScanTask(app), "market-monitor-scan").start();
    }

    public static void waitUntilIdle(long timeoutMs) {
        long start = System.currentTimeMillis();
        while (SCANNING.get() && System.currentTimeMillis() - start < timeoutMs) {
            try {
                Thread.sleep(200L);
            } catch (InterruptedException unused) {
                Thread.currentThread().interrupt();
                return;
            }
        }
    }

    static void finishScan() {
        SCANNING.set(false);
        SCAN_STARTED_AT.set(0L);
        releaseCycleLock();
    }

    private static synchronized void acquireCycleLock(Context context) {
        try {
            PowerManager powerManager = (PowerManager) context.getSystemService(Context.POWER_SERVICE);
            if (powerManager == null) {
                return;
            }
            if (cycleLock == null) {
                cycleLock = powerManager.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, MarketMonitorAlarms.WAKE_LOCK_TAG + ":cycle");
                cycleLock.setReferenceCounted(false);
            }
            cycleLock.acquire(MarketMonitorAlarms.WAKE_LOCK_TIMEOUT_MS);
        } catch (Exception unused) {
        }
    }

    public static synchronized void touchWakeLock() {
        try {
            if (cycleLock != null) {
                cycleLock.acquire(MarketMonitorAlarms.WAKE_LOCK_TIMEOUT_MS);
            }
        } catch (Exception unused) {
        }
    }

    private static synchronized void releaseCycleLock() {
        try {
            if (cycleLock != null && cycleLock.isHeld()) {
                cycleLock.release();
            }
        } catch (Exception unused) {
        }
    }

    static final class ScanTask implements Runnable {
        private final Context app;

        ScanTask(Context app) {
            this.app = app;
        }

        @Override
        public void run() {
            try {
                MarketMonitorScanCycle.run(new ScanHost(app));
            } finally {
                finishScan();
            }
        }
    }

    static final class ScanHost implements Host {
        private final Context app;
        private PowerManager.WakeLock wakeLock;

        ScanHost(Context app) {
            this.app = app;
        }

        @Override
        public void acquireWakeLock() {
            PowerManager powerManager = (PowerManager) app.getSystemService(Context.POWER_SERVICE);
            if (powerManager == null) {
                return;
            }
            wakeLock = powerManager.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, MarketMonitorAlarms.WAKE_LOCK_TAG);
            wakeLock.setReferenceCounted(false);
            wakeLock.acquire(MarketMonitorAlarms.WAKE_LOCK_TIMEOUT_MS);
        }

        @Override
        public boolean wakeLockHeld() {
            return wakeLock != null && wakeLock.isHeld();
        }

        @Override
        public void releaseWakeLock() {
            if (wakeLock != null && wakeLock.isHeld()) {
                wakeLock.release();
            }
        }

        @Override
        public void scan() {
            if (MarketMonitorStore.shouldKeepMonitoring(app)) {
                long lastScanAt = MarketMonitorStore.lastScanAt(app);
                try {
                    MarketScanner.scanOnce(app);
                } catch (Throwable unused) {
                }
                try {
                    LockedPlanMonitor.evaluateAll(app, lastScanAt);
                } catch (Throwable unused) {
                }
            }
            MarketMonitorStore.setLastScanAt(app, System.currentTimeMillis());
        }

        @Override
        public void reschedule() {
            MarketMonitorAlarms.scheduleNext(app);
        }
    }
}
