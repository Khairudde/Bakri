package id.analisispasar.ai;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkRequest;
import android.os.Build;
import android.os.IBinder;
import androidx.core.app.NotificationCompat;

/* loaded from: classes.dex */
public class MarketMonitorService extends Service {
    public static final String CHANNEL_ID = "market-monitor-service";
    public static final int NOTIFICATION_ID = 2407;
    private ConnectivityManager.NetworkCallback networkCallback;
    private BroadcastReceiver unlockReceiver;

    public interface TaskRemovedHost {
        void ensureBackup();

        void scheduleNextScan();

        void scheduleRestart(long j);
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    public static void armAfterTaskRemoved(boolean z, TaskRemovedHost taskRemovedHost) {
        if (!z || taskRemovedHost == null) {
            return;
        }
        taskRemovedHost.scheduleRestart(MarketMonitorAlarms.TASK_RESTART_DELAY_MS);
        taskRemovedHost.ensureBackup();
        taskRemovedHost.scheduleNextScan();
    }

    public static boolean start(Context context) {
        if (context == null) {
            return false;
        }
        MarketMonitorAlarms.scheduleNext(context);
        try {
            Intent intent = new Intent(context, (Class<?>) MarketMonitorService.class);
            if (Build.VERSION.SDK_INT >= 26) {
                context.startForegroundService(intent);
                return true;
            }
            context.startService(intent);
            return true;
        } catch (Exception unused) {
            MarketMonitorStore.setRunning(context, false);
            return false;
        }
    }

    public static void stop(Context context) {
        MarketMonitorAlarms.cancel(context);
        stopServiceOnly(context);
    }

    public static void stopServiceOnly(Context context) {
        if (context == null) {
            return;
        }
        try {
            context.stopService(new Intent(context, (Class<?>) MarketMonitorService.class));
        } catch (Exception unused) {
        }
        MarketMonitorStore.setRunning(context, false);
    }

    public static boolean isStartNotAllowed(Throwable th) {
        if (th == null) {
            return false;
        }
        return th.getClass().getName().contains("ForegroundServiceStartNotAllowedException") || (th instanceof IllegalStateException);
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        try {
            try {
                ensureChannel(this);
                if (!startAsForeground()) {
                    MarketMonitorAlarms.scheduleNext(this);
                    stopSelf();
                    return;
                }
                MarketMonitorStore.setRunning(this, true);
                MarketMonitorAlarms.scheduleNext(this);
                MarketMonitorAlarms.scheduleWatchdog(this);
                MarketMonitorTicker.start(this);
                registerUnlockReceiver();
                registerNetworkCallback();
            } catch (Exception unused) {
            }
        } catch (Exception unused2) {
            MarketMonitorAlarms.scheduleNext(this);
        }
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        if (!startAsForeground()) {
            try {
                MarketMonitorAlarms.scheduleNext(this);
            } catch (Exception unused) {
            }
            stopSelf();
            return 2;
        }
        try {
            try {
            } catch (Exception unused2) {
                MarketMonitorAlarms.scheduleNext(this);
            }
        } catch (Exception unused3) {
        }
        if (MarketMonitorStore.shouldCancelAlarms(this)) {
            MarketMonitorAlarms.cancel(this);
            stopSelf();
            return 2;
        }
        if (!MarketMonitorStore.shouldKeepMonitoring(this)) {
            MarketMonitorAlarms.scheduleNext(this);
            return 1;
        }
        MarketMonitorStore.setRunning(this, true);
        MarketMonitorAlarms.scheduleNext(this);
        MarketMonitorAlarms.scheduleWatchdog(this);
        MarketMonitorTicker.start(this);
        new Thread(new Runnable() { // from class: id.analisispasar.ai.MarketMonitorService$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                MarketMonitorService.this.lambda$onStartCommand$0();
            }
        }, "market-monitor-start").start();
        return 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onStartCommand$0() {
        try {
            MarketMonitorScanCycle.run(getApplicationContext());
        } catch (Exception unused) {
        }
    }

    @Override // android.app.Service
    public void onTaskRemoved(Intent intent) {
        armAfterTaskRemoved(MarketMonitorStore.shouldKeepMonitoring(this), new TaskRemovedHost() { // from class: id.analisispasar.ai.MarketMonitorService.1
            @Override // id.analisispasar.ai.MarketMonitorService.TaskRemovedHost
            public void scheduleRestart(long j) {
                MarketMonitorAlarms.scheduleRestart(MarketMonitorService.this, j);
            }

            @Override // id.analisispasar.ai.MarketMonitorService.TaskRemovedHost
            public void ensureBackup() {
                BootReceiver.scheduleBackup(MarketMonitorService.this);
                MarketMonitorAlarms.scheduleWatchdog(MarketMonitorService.this);
            }

            @Override // id.analisispasar.ai.MarketMonitorService.TaskRemovedHost
            public void scheduleNextScan() {
                MarketMonitorAlarms.scheduleNext(MarketMonitorService.this);
            }
        });
        super.onTaskRemoved(intent);
    }

    @Override // android.app.Service
    public void onDestroy() {
        unregisterUnlockReceiver();
        unregisterNetworkCallback();
        MarketMonitorTicker.stop();
        MarketMonitorStore.setRunning(this, false);
        if (MarketMonitorStore.shouldKeepMonitoring(this)) {
            MarketMonitorAlarms.scheduleNext(this);
            MarketMonitorAlarms.scheduleWatchdog(this);
            BootReceiver.scheduleBackup(this);
        }
        super.onDestroy();
    }

    @Override // android.app.Service
    public void onTimeout(int i) {
        handleForegroundTimeout();
    }

    public void onTimeout(int i, int i2) {
        handleForegroundTimeout();
    }

    private void handleForegroundTimeout() {
        try {
            MarketMonitorAlarms.scheduleNext(this);
            MarketMonitorAlarms.scheduleWatchdog(this);
            BootReceiver.scheduleBackup(this);
        } catch (Exception unused) {
        }
        stopSelf();
    }

    private boolean startAsForeground() {
        try {
            Notification buildNotification = buildNotification();
            try {
                try {
                    if (Build.VERSION.SDK_INT >= 34) {
                        startForeground(NOTIFICATION_ID, buildNotification, foregroundType());
                    } else {
                        startForeground(NOTIFICATION_ID, buildNotification);
                    }
                    return true;
                } catch (Exception unused) {
                    MarketMonitorAlarms.scheduleNext(this);
                    return false;
                }
            } catch (Exception unused2) {
                startForeground(NOTIFICATION_ID, buildNotification);
                return true;
            }
        } catch (Exception unused3) {
        }
    }

    static int foregroundType() {
        return Build.VERSION.SDK_INT >= 34 ? 1073741824 : 0;
    }

    private Notification buildNotification() {
        Intent intent = new Intent(this, (Class<?>) MainActivity.class);
        intent.setFlags(603979776);
        return new NotificationCompatBuilder(this).build(PendingIntent.getActivity(this, 17, intent, 201326592));
    }

    static void ensureChannel(Context context) {
        NotificationManager notificationManager;
        if (Build.VERSION.SDK_INT < 26 || context == null || (notificationManager = (NotificationManager) context.getSystemService("notification")) == null) {
            return;
        }
        NotificationChannel notificationChannel = new NotificationChannel(CHANNEL_ID, "Pantau Sinyal 24 Jam", 2);
        notificationChannel.setDescription("Layanan latar belakang pemantau sinyal");
        notificationChannel.setSound(null, null);
        notificationChannel.enableVibration(false);
        notificationManager.createNotificationChannel(notificationChannel);
    }

    private void registerUnlockReceiver() {
        if (this.unlockReceiver != null) {
            return;
        }
        this.unlockReceiver = new MarketMonitorRearmReceiver();
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.intent.action.USER_PRESENT");
        intentFilter.addAction("android.intent.action.SCREEN_ON");
        intentFilter.addAction("android.intent.action.TIME_SET");
        intentFilter.addAction("android.intent.action.TIMEZONE_CHANGED");
        try {
            try {
                if (Build.VERSION.SDK_INT >= 33) {
                    registerReceiver(this.unlockReceiver, intentFilter, 4);
                } else {
                    registerReceiver(this.unlockReceiver, intentFilter);
                }
            } catch (Exception unused) {
                this.unlockReceiver = null;
            }
        } catch (Exception unused2) {
            registerReceiver(this.unlockReceiver, intentFilter);
        }
    }

    private void unregisterUnlockReceiver() {
        BroadcastReceiver broadcastReceiver = this.unlockReceiver;
        if (broadcastReceiver == null) {
            return;
        }
        try {
            unregisterReceiver(broadcastReceiver);
        } catch (Exception unused) {
        }
        this.unlockReceiver = null;
    }

    private void registerNetworkCallback() {
        if (this.networkCallback == null) {
            try {
                ConnectivityManager connectivityManager = (ConnectivityManager) getSystemService("connectivity");
                if (connectivityManager == null) {
                    return;
                }
                this.networkCallback = new ConnectivityManager.NetworkCallback() { // from class: id.analisispasar.ai.MarketMonitorService.2
                    @Override // android.net.ConnectivityManager.NetworkCallback
                    public void onAvailable(Network network) {
                        MarketMonitorRearm.revive(MarketMonitorService.this.getApplicationContext(), true);
                    }
                };
                connectivityManager.registerNetworkCallback(new NetworkRequest.Builder().build(), this.networkCallback);
            } catch (Exception unused) {
                this.networkCallback = null;
            }
        }
    }

    private void unregisterNetworkCallback() {
        if (this.networkCallback == null) {
            return;
        }
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) getSystemService("connectivity");
            if (connectivityManager != null) {
                connectivityManager.unregisterNetworkCallback(this.networkCallback);
            }
        } catch (Exception unused) {
        }
        this.networkCallback = null;
    }

    private static final class NotificationCompatBuilder {
        private final Context context;

        NotificationCompatBuilder(Context context) {
            this.context = context;
        }

        Notification build(PendingIntent pendingIntent) {
            return new NotificationCompat.Builder(this.context, MarketMonitorService.CHANNEL_ID).setSmallIcon(android.R.drawable.stat_notify_sync).setContentTitle(NotificationCopy.monitorTitle()).setContentText("Pemantauan latar belakang aktif").setOngoing(true).setSilent(true).setPriority(-1).setContentIntent(pendingIntent).build();
        }
    }
}
