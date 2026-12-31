package id.analisispasar.ai;

import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.net.Uri;
import android.os.Build;
import android.provider.Settings;
import androidx.core.content.FileProvider;
import com.getcapacitor.JSObject;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.List;

@CapacitorPlugin(name = "AppUpdate")
public class AppUpdatePlugin extends Plugin {
    private static final String FILE_PROVIDER = "id.analisispasar.ai.fileprovider";
    private static final String APK_MIME = "application/vnd.android.package-archive";
    private static final Object LOCK = new Object();

    private volatile boolean busy;
    private volatile String tahap = "idle";
    private volatile int persen;
    private volatile long terunduh;
    private volatile long total;
    private volatile String pesan = "";
    private volatile String apkPath = "";

    @PluginMethod
    public void getStatus(PluginCall call) {
        call.resolve(statusObject());
    }

    @PluginMethod
    public void bukaIzinPasang(PluginCall call) {
        try {
            bukaPengaturanIzin();
            JSObject out = statusObject();
            out.put("dibuka", true);
            call.resolve(out);
        } catch (Exception e) {
            call.reject(e.getMessage() == null ? "Pengaturan izin pasang tidak bisa dibuka." : e.getMessage());
        }
    }

    @PluginMethod
    public void unduhDanPasang(PluginCall call) {
        String url = call.getString("url", "");
        if (url == null) url = "";
        url = url.trim();
        if (!url.startsWith("https://")) {
            call.reject("URL unduhan harus HTTPS.");
            return;
        }
        synchronized (LOCK) {
            if (busy) {
                call.reject("Pembaruan masih berjalan.");
                return;
            }
            busy = true;
        }
        call.setKeepAlive(Boolean.TRUE);
        final String apkUrl = url;
        new Thread(() -> jalankanUnduhDanPasang(call, apkUrl), "app-update-download").start();
    }

    private void jalankanUnduhDanPasang(PluginCall call, String url) {
        try {
            if (!bolehPasang()) {
                setStatus("izin", 0, 0, 0, "Izinkan pemasangan dari aplikasi ini, lalu ketuk Update lagi.");
                emit();
                Activity activity = getActivity();
                if (activity != null) {
                    activity.runOnUiThread(this::bukaPengaturanIzin);
                } else {
                    bukaPengaturanIzin();
                }
                JSObject out = statusObject();
                out.put("perluIzin", true);
                call.resolve(out);
                return;
            }

            File apk = unduhApk(url);
            apkPath = apk.getAbsolutePath();
            setStatus("pasang", 100, apk.length(), apk.length(), "Unduhan selesai. Konfirmasi pasang di Android.");
            emit();
            pasangApk(apk);
            setStatus(
                "minta_buka_ulang",
                100,
                apk.length(),
                apk.length(),
                "Konfirmasi pasang di Android. Setelah selesai, buka ulang aplikasi."
            );
            emit();
            JSObject out = statusObject();
            out.put("siapPasang", true);
            call.resolve(out);
        } catch (Exception e) {
            String msg = e.getMessage() == null || e.getMessage().trim().isEmpty()
                ? "Gagal mengunduh atau memasang pembaruan."
                : e.getMessage();
            setStatus("gagal", persen, terunduh, total, msg);
            emit();
            call.reject(msg);
        } finally {
            busy = false;
            call.setKeepAlive(Boolean.FALSE);
        }
    }

    private File unduhApk(String url) throws Exception {
        File dir = new File(getContext().getCacheDir(), "updates");
        if (!dir.exists() && !dir.mkdirs()) {
            throw new Exception("Folder unduhan tidak bisa dibuat.");
        }
        File tujuan = new File(dir, "analisis-pasar-ai-update.apk");
        File sementara = new File(dir, "analisis-pasar-ai-update.apk.part");
        if (sementara.exists() && !sementara.delete()) {
            throw new Exception("Sisa unduhan lama tidak bisa dihapus.");
        }

        setStatus("unduh", 0, 0, 0, "Mengunduh pembaruan…");
        emit();

        HttpURLConnection conn = null;
        InputStream in = null;
        FileOutputStream out = null;
        try {
            conn = bukaKoneksi(url);
            int code = conn.getResponseCode();
            if (code < 200 || code >= 300) {
                throw new Exception("Unduhan gagal (HTTP " + code + ").");
            }
            long panjang = conn.getContentLengthLong();
            if (panjang < 0) panjang = 0;
            in = conn.getInputStream();
            out = new FileOutputStream(sementara);
            byte[] buf = new byte[16 * 1024];
            long sudah = 0;
            int n;
            int lastPct = -1;
            while ((n = in.read(buf)) != -1) {
                out.write(buf, 0, n);
                sudah += n;
                int pct = panjang > 0 ? (int) Math.min(99, (sudah * 100) / panjang) : 0;
                if (pct != lastPct || panjang <= 0) {
                    lastPct = pct;
                    String ket = panjang > 0
                        ? ("Mengunduh pembaruan… " + pct + "%")
                        : ("Mengunduh pembaruan… " + sudah + " byte");
                    setStatus("unduh", pct, sudah, panjang, ket);
                    emit();
                }
            }
            out.flush();
        } finally {
            if (out != null) try { out.close(); } catch (Exception ignored) {}
            if (in != null) try { in.close(); } catch (Exception ignored) {}
            if (conn != null) conn.disconnect();
        }

        if (!sementara.isFile() || sementara.length() < 100000) {
            throw new Exception("Berkas unduhan terlalu kecil atau rusak.");
        }
        if (!tampakApk(sementara)) {
            throw new Exception("Berkas unduhan bukan APK.");
        }
        if (tujuan.exists() && !tujuan.delete()) {
            throw new Exception("APK lama tidak bisa diganti.");
        }
        if (!sementara.renameTo(tujuan)) {
            throw new Exception("APK unduhan tidak bisa disimpan.");
        }
        setStatus("unduh", 100, tujuan.length(), tujuan.length(), "Unduhan selesai.");
        emit();
        return tujuan;
    }

    private HttpURLConnection bukaKoneksi(String url) throws Exception {
        URL current = new URL(url);
        for (int i = 0; i < 5; i++) {
            if (!"https".equalsIgnoreCase(current.getProtocol())) {
                throw new Exception("Pengalihan unduhan harus HTTPS.");
            }
            HttpURLConnection conn = (HttpURLConnection) current.openConnection();
            conn.setInstanceFollowRedirects(false);
            conn.setConnectTimeout(20000);
            conn.setReadTimeout(30000);
            conn.setRequestProperty("Accept", APK_MIME + ",application/octet-stream,*/*");
            conn.setRequestProperty("User-Agent", "AnalisisPasarAI-AppUpdate");
            int code = conn.getResponseCode();
            if (code == HttpURLConnection.HTTP_MOVED_PERM
                || code == HttpURLConnection.HTTP_MOVED_TEMP
                || code == HttpURLConnection.HTTP_SEE_OTHER
                || code == 307
                || code == 308) {
                String loc = conn.getHeaderField("Location");
                conn.disconnect();
                if (loc == null || loc.trim().isEmpty()) {
                    throw new Exception("Pengalihan unduhan tanpa tujuan.");
                }
                current = new URL(current, loc);
                continue;
            }
            return conn;
        }
        throw new Exception("Terlalu banyak pengalihan unduhan.");
    }

    private boolean tampakApk(File file) {
        FileInputStream in = null;
        try {
            in = new FileInputStream(file);
            int a = in.read();
            int b = in.read();
            return a == 'P' && b == 'K';
        } catch (Exception e) {
            return false;
        } finally {
            if (in != null) try { in.close(); } catch (Exception ignored) {}
        }
    }

    private void pasangApk(File apk) throws Exception {
        Activity activity = getActivity();
        if (activity == null) {
            throw new Exception("Aplikasi belum siap membuka pemasang.");
        }
        Uri uri = FileProvider.getUriForFile(getContext(), FILE_PROVIDER, apk);
        Intent intent = new Intent(Intent.ACTION_VIEW);
        intent.setDataAndType(uri, APK_MIME);
        intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);

        PackageManager pm = getContext().getPackageManager();
        List<ResolveInfo> daftar = pm.queryIntentActivities(intent, PackageManager.MATCH_DEFAULT_ONLY);
        if (daftar != null) {
            for (ResolveInfo info : daftar) {
                if (info.activityInfo == null) continue;
                getContext().grantUriPermission(
                    info.activityInfo.packageName,
                    uri,
                    Intent.FLAG_GRANT_READ_URI_PERMISSION
                );
            }
        }

        final Exception[] gagal = new Exception[1];
        final Object done = new Object();
        activity.runOnUiThread(() -> {
            try {
                activity.startActivity(intent);
            } catch (Exception e) {
                gagal[0] = e;
            }
            synchronized (done) {
                done.notifyAll();
            }
        });
        synchronized (done) {
            done.wait(8000);
        }
        if (gagal[0] != null) {
            throw new Exception(
                gagal[0].getMessage() == null
                    ? "Pemasang Android tidak bisa dibuka."
                    : gagal[0].getMessage()
            );
        }
    }

    private boolean bolehPasang() {
        if (Build.VERSION.SDK_INT < 26) return true;
        try {
            return getContext().getPackageManager().canRequestPackageInstalls();
        } catch (Exception e) {
            return false;
        }
    }

    private void bukaPengaturanIzin() {
        Activity activity = getActivity();
        Intent intent;
        if (Build.VERSION.SDK_INT >= 26) {
            intent = new Intent(
                Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                Uri.parse("package:" + getContext().getPackageName())
            );
        } else {
            intent = new Intent(Settings.ACTION_SECURITY_SETTINGS);
        }
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        if (activity != null) {
            activity.startActivity(intent);
        } else {
            getContext().startActivity(intent);
        }
    }

    private void setStatus(String tahapBaru, int persenBaru, long terunduhBaru, long totalBaru, String pesanBaru) {
        tahap = tahapBaru;
        persen = persenBaru;
        terunduh = terunduhBaru;
        total = totalBaru;
        pesan = pesanBaru == null ? "" : pesanBaru;
    }

    private JSObject statusObject() {
        JSObject out = new JSObject();
        out.put("tahap", tahap);
        out.put("persen", persen);
        out.put("terunduh", terunduh);
        out.put("total", total);
        out.put("pesan", pesan);
        out.put("sibuk", busy);
        out.put("bolehPasang", bolehPasang());
        out.put("apkPath", apkPath);
        return out;
    }

    private void emit() {
        try {
            notifyListeners("progres", statusObject());
        } catch (Exception ignored) {
        }
    }
}
