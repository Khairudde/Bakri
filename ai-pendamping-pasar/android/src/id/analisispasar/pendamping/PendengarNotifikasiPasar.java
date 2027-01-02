package id.analisispasar.pendamping;

import android.app.Notification;
import android.os.Bundle;
import android.service.notification.NotificationListenerService;
import android.service.notification.StatusBarNotification;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class PendengarNotifikasiPasar extends NotificationListenerService {
    static final String PAKET_PASAR = "id.analisispasar.ai";
    private static final Pattern JUDUL_AKTIF =
            Pattern.compile("^(.+?) · STATIS .+ · AKTIF \\((BUY|SELL)\\)$");
    private static final Pattern JUDUL_LIVE =
            Pattern.compile("^(.+?) \\([^)]+\\) · LIVE · (.+)$");
    private static final long JENDELA_MS = 120_000L;
    private static volatile String terakhir = "";
    private static volatile long terakhirPada;

    @Override
    public void onListenerConnected() {
        StatusBarNotification[] aktif = getActiveNotifications();
        if (aktif == null) return;
        long sekarang = System.currentTimeMillis();
        for (StatusBarNotification sbn : aktif) {
            if (sbn != null && sekarang - sbn.getPostTime() <= JENDELA_MS) {
                tangani(sbn);
            }
        }
    }

    @Override
    public void onNotificationPosted(StatusBarNotification sbn) {
        tangani(sbn);
    }

    private void tangani(StatusBarNotification sbn) {
        if (sbn == null || !PAKET_PASAR.equals(sbn.getPackageName())) return;
        Notification notifikasi = sbn.getNotification();
        if (notifikasi == null) return;
        Bundle extras = notifikasi.extras;
        if (extras == null) return;
        CharSequence judulMentah = extras.getCharSequence(Notification.EXTRA_TITLE);
        String judul = judulMentah == null ? "" : judulMentah.toString().trim();
        Matcher statis = JUDUL_AKTIF.matcher(judul);
        Matcher live = JUDUL_LIVE.matcher(judul);
        final String symbol;
        if (statis.matches()) {
            symbol = statis.group(1).trim();
        } else if (live.matches() && live.group(2).toUpperCase().matches(".*(BUY|SELL).*")) {
            symbol = live.group(1).trim();
        } else {
            return;
        }
        if (!Penyimpanan.modeOtomatis(this)) return;
        String kunci = sbn.getKey() + "|" + judul;
        long sekarang = System.currentTimeMillis();
        synchronized (PendengarNotifikasiPasar.class) {
            if (kunci.equals(terakhir) && sekarang - terakhirPada < 15_000L) return;
            terakhir = kunci;
            terakhirPada = sekarang;
        }
        new Thread(new Runnable() {
            @Override
            public void run() {
                MesinPendamping.jalankanKarenaNotifikasi(getApplicationContext(), symbol);
                MainActivity.muatHasilJikaTerbuka();
            }
        }, "analisa-notifikasi-statis").start();
    }
}
