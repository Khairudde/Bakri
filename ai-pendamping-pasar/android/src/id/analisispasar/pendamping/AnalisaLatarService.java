package id.analisispasar.pendamping;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Intent;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.PowerManager;

public class AnalisaLatarService extends Service {
    private static final String KANAL = "pendamping_latar";
    private static final int NOTIF_ID = 41;
    private static final long JEDA_MS = 5_000L;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private PowerManager.WakeLock wakeLock;
    private volatile boolean berjalan;
    private final Runnable putaran = new PutaranAnalisa();

    static void mintaBerhenti() {
        new Thread(new Runnable() {
            @Override
            public void run() {
                HttpKlien.batalkanSemua();
            }
        }, "hentikan-jaringan-latar").start();
    }

    private final class PutaranAnalisa implements Runnable {
        @Override
        public void run() {
            if (!berjalan) return;
            new Thread(new JalankanAnalisa(), "analisa-pendamping").start();
            handler.postDelayed(this, JEDA_MS);
        }
    }

    private final class JalankanAnalisa implements Runnable {
        @Override
        public void run() {
            if (!berjalan) return;
            MesinPendamping.jalankanJikaTitipanBaru(AnalisaLatarService.this);
        }
    }

    @Override
    public void onCreate() {
        super.onCreate();
        berjalan = true;
        buatKanal();
        startForeground(NOTIF_ID, notifikasi());
        PowerManager pm = (PowerManager) getSystemService(POWER_SERVICE);
        if (pm != null) {
            wakeLock = pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "pendamping:analisa");
            wakeLock.setReferenceCounted(false);
            wakeLock.acquire(10 * 60 * 1000L);
        }
        handler.post(putaran);
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        if (!Penyimpanan.latarAktif(this)) {
            stopSelf();
            return START_NOT_STICKY;
        }
        return START_STICKY;
    }

    @Override
    public void onDestroy() {
        berjalan = false;
        handler.removeCallbacks(putaran);
        mintaBerhenti();
        if (wakeLock != null && wakeLock.isHeld()) wakeLock.release();
        if (Build.VERSION.SDK_INT >= 24) {
            stopForeground(STOP_FOREGROUND_REMOVE);
        } else {
            stopForeground(true);
        }
        super.onDestroy();
    }

    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }

    private void buatKanal() {
        if (Build.VERSION.SDK_INT < 26) return;
        NotificationChannel kanal = new NotificationChannel(
                KANAL, getString(R.string.kanal_latar), NotificationManager.IMPORTANCE_LOW);
        kanal.setDescription("Status layanan latar. Bukan notifikasi sinyal pasar.");
        NotificationManager nm = getSystemService(NotificationManager.class);
        if (nm != null) nm.createNotificationChannel(kanal);
    }

    private Notification notifikasi() {
        Intent buka = new Intent(this, MainActivity.class);
        PendingIntent pi = PendingIntent.getActivity(
                this, 0, buka, PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
        Notification.Builder builder = Build.VERSION.SDK_INT >= 26
                ? new Notification.Builder(this, KANAL)
                : new Notification.Builder(this);
        return builder
                .setContentTitle(getString(R.string.notif_latar_judul))
                .setContentText(getString(R.string.notif_latar_teks))
                .setSmallIcon(android.R.drawable.stat_notify_sync)
                .setContentIntent(pi)
                .setOngoing(true)
                .build();
    }
}
