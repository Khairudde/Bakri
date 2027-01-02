package id.analisispasar.pendamping;

import android.app.Activity;
import android.content.ClipData;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.provider.Settings;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import org.json.JSONObject;

final class PembaruanApp {
    private static final String APK_MIME = "application/vnd.android.package-archive";
    private static final Object LOCK = new Object();
    private static volatile boolean sibuk;
    private static volatile String pesan = "";
    private static volatile int persen;
    private static volatile String tahap = "idle";

    private PembaruanApp() {}

    static String versiJson(Activity activity) {
        try {
            PackageManager pm = activity.getPackageManager();
            android.content.pm.PackageInfo info = pm.getPackageInfo(activity.getPackageName(), 0);
            int kode = Build.VERSION.SDK_INT >= 28 ? (int) info.getLongVersionCode() : info.versionCode;
            return new JSONObject()
                    .put("versionName", info.versionName == null ? "" : info.versionName)
                    .put("versionCode", kode)
                    .toString();
        } catch (Exception e) {
            return "{\"versionName\":\"\",\"versionCode\":0}";
        }
    }

    static String statusJson() {
        try {
            return new JSONObject()
                    .put("sibuk", sibuk)
                    .put("tahap", tahap)
                    .put("persen", persen)
                    .put("pesan", pesan)
                    .toString();
        } catch (Exception e) {
            return "{\"sibuk\":false,\"pesan\":\"\"}";
        }
    }

    static void mulai(final MainActivity activity, final String url) {
        synchronized (LOCK) {
            if (sibuk) return;
            sibuk = true;
        }
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    jalankan(activity, url);
                } finally {
                    sibuk = false;
                }
            }
        }, "pembaruan-pendamping").start();
    }

    static void bukaIzin(final MainActivity activity) {
        activity.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                bukaPengaturanIzin(activity);
            }
        });
    }

    private static void jalankan(MainActivity activity, String url) {
        try {
            if (url == null || !url.startsWith("https://")) {
                throw new Exception("URL unduhan harus HTTPS.");
            }
            if (!bolehPasang(activity)) {
                setStatus("izin", 0, "Izinkan pemasangan dari aplikasi ini, lalu ketuk Update lagi.");
                bukaIzin(activity);
                return;
            }
            File apk = unduh(activity, url);
            setStatus("pasang", 100, "Unduhan selesai. Konfirmasi pasang di Android.");
            pasang(activity, apk);
            setStatus("minta_buka_ulang", 100, "Konfirmasi pasang di Android. Setelah selesai, buka ulang aplikasi.");
        } catch (Exception e) {
            setStatus("gagal", persen, e.getMessage() == null ? "Gagal memperbarui aplikasi." : e.getMessage());
        }
    }

    private static File unduh(Activity activity, String url) throws Exception {
        File dir = new File(activity.getCacheDir(), "updates");
        if (!dir.exists() && !dir.mkdirs()) throw new Exception("Folder unduhan tidak bisa dibuat.");
        File tujuan = new File(dir, "ai-pendamping-pasar-update.apk");
        File sementara = new File(dir, "ai-pendamping-pasar-update.apk.part");
        if (sementara.exists() && !sementara.delete()) throw new Exception("Sisa unduhan lama tidak bisa dihapus.");
        setStatus("unduh", 0, "Mengunduh pembaruan…");
        HttpURLConnection conn = buka(url);
        InputStream in = null;
        FileOutputStream out = null;
        try {
            int code = conn.getResponseCode();
            if (code < 200 || code >= 300) throw new Exception("Unduhan gagal (HTTP " + code + ").");
            long panjang = conn.getContentLength();
            in = conn.getInputStream();
            out = new FileOutputStream(sementara);
            byte[] buf = new byte[16 * 1024];
            long sudah = 0;
            int n;
            while ((n = in.read(buf)) != -1) {
                out.write(buf, 0, n);
                sudah += n;
                int pct = panjang > 0 ? (int) Math.min(99, (sudah * 100) / panjang) : 0;
                setStatus("unduh", pct, panjang > 0 ? "Mengunduh pembaruan… " + pct + "%" : "Mengunduh pembaruan…");
            }
            out.flush();
        } finally {
            if (out != null) try { out.close(); } catch (Exception ignored) {}
            if (in != null) try { in.close(); } catch (Exception ignored) {}
            conn.disconnect();
        }
        if (!sementara.isFile() || sementara.length() < 10000) throw new Exception("Berkas unduhan terlalu kecil atau rusak.");
        if (!tampakApk(sementara)) throw new Exception("Berkas unduhan bukan APK.");
        if (tujuan.exists() && !tujuan.delete()) throw new Exception("APK lama tidak bisa diganti.");
        if (!sementara.renameTo(tujuan)) throw new Exception("APK unduhan tidak bisa disimpan.");
        return tujuan;
    }

    private static HttpURLConnection buka(String url) throws Exception {
        URL current = new URL(url);
        for (int i = 0; i < 5; i++) {
            if (!"https".equalsIgnoreCase(current.getProtocol())) throw new Exception("Pengalihan unduhan harus HTTPS.");
            HttpURLConnection conn = (HttpURLConnection) current.openConnection();
            conn.setInstanceFollowRedirects(false);
            conn.setConnectTimeout(20000);
            conn.setReadTimeout(30000);
            conn.setRequestProperty("Accept", APK_MIME + ",application/octet-stream,*/*");
            conn.setRequestProperty("User-Agent", "AIPendampingPasar-Update");
            int code = conn.getResponseCode();
            if (code == HttpURLConnection.HTTP_MOVED_PERM
                    || code == HttpURLConnection.HTTP_MOVED_TEMP
                    || code == HttpURLConnection.HTTP_SEE_OTHER
                    || code == 307
                    || code == 308) {
                String loc = conn.getHeaderField("Location");
                conn.disconnect();
                if (loc == null || loc.trim().isEmpty()) throw new Exception("Pengalihan unduhan tanpa tujuan.");
                current = new URL(current, loc);
                continue;
            }
            return conn;
        }
        throw new Exception("Terlalu banyak pengalihan unduhan.");
    }

    private static boolean tampakApk(File file) {
        FileInputStream in = null;
        try {
            in = new FileInputStream(file);
            return in.read() == 'P' && in.read() == 'K';
        } catch (Exception e) {
            return false;
        } finally {
            if (in != null) try { in.close(); } catch (Exception ignored) {}
        }
    }

    private static void pasang(final MainActivity activity, File apk) throws Exception {
        final Uri uri = Uri.parse("content://" + ApkBerkasProvider.AUTHORITY + "/pembaruan.apk");
        final Intent intent = new Intent(Intent.ACTION_VIEW);
        intent.setDataAndType(uri, APK_MIME);
        intent.setClipData(ClipData.newRawUri("apk", uri));
        intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        activity.grantUriPermission("com.android.packageinstaller", uri, Intent.FLAG_GRANT_READ_URI_PERMISSION);
        activity.grantUriPermission("com.google.android.packageinstaller", uri, Intent.FLAG_GRANT_READ_URI_PERMISSION);
        final Exception[] gagal = new Exception[1];
        final Object selesai = new Object();
        activity.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                try {
                    activity.startActivity(intent);
                } catch (Exception e) {
                    gagal[0] = e;
                }
                synchronized (selesai) {
                    selesai.notifyAll();
                }
            }
        });
        synchronized (selesai) {
            selesai.wait(8000);
        }
        if (gagal[0] != null) {
            throw new Exception(gagal[0].getMessage() == null ? "Pemasang Android tidak bisa dibuka." : gagal[0].getMessage());
        }
    }

    private static boolean bolehPasang(Activity activity) {
        if (Build.VERSION.SDK_INT < 26) return true;
        return activity.getPackageManager().canRequestPackageInstalls();
    }

    private static void bukaPengaturanIzin(Activity activity) {
        Intent intent = new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES);
        intent.setData(Uri.parse("package:" + activity.getPackageName()));
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        activity.startActivity(intent);
    }

    private static void setStatus(String tahapBaru, int persenBaru, String pesanBaru) {
        tahap = tahapBaru;
        persen = persenBaru;
        pesan = pesanBaru == null ? "" : pesanBaru;
    }
}
