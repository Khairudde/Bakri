package id.analisispasar.pendamping;

import android.Manifest;
import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.Bundle;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;

public class MainActivity extends Activity {
    private static volatile MainActivity terbuka;
    private WebView webView;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        webView = new WebView(this);
        setContentView(webView);
        WebSettings settings = webView.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setAllowFileAccess(true);
        webView.setWebViewClient(new WebViewClient());
        webView.addJavascriptInterface(new JembatanApp(this), "PendampingNative");
        webView.setBackgroundColor(0xFF070B12);
        webView.loadUrl("file:///android_asset/www/index.html");
        if (Build.VERSION.SDK_INT >= 33
                && checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED) {
            requestPermissions(new String[] {Manifest.permission.POST_NOTIFICATIONS}, 7);
        }
        if (Penyimpanan.latarAktif(this)) {
            terapkanLatar(true);
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        terbuka = this;
        if (webView != null) {
            webView.evaluateJavascript(
                    "window.PendampingLayar && window.PendampingLayar.muatHasil && window.PendampingLayar.muatHasil();"
                            + "window.PendampingLayar && window.PendampingLayar.perbaruiIzinNotifikasi && window.PendampingLayar.perbaruiIzinNotifikasi()",
                    null);
        }
    }

    @Override
    protected void onPause() {
        if (terbuka == this) terbuka = null;
        super.onPause();
    }

    static void muatHasilJikaTerbuka() {
        MainActivity layar = terbuka;
        if (layar == null) return;
        layar.kirimKeLayar(
                "window.PendampingLayar && window.PendampingLayar.muatHasil && window.PendampingLayar.muatHasil()");
    }

    void terapkanLatarDariJembatan(final boolean aktif) {
        runOnUiThread(new TerapkanLatar(aktif));
    }

    private final class TerapkanLatar implements Runnable {
        private final boolean aktif;

        TerapkanLatar(boolean aktif) {
            this.aktif = aktif;
        }

        @Override
        public void run() {
            terapkanLatar(aktif);
        }
    }

    void terapkanLatar(boolean aktif) {
        Intent intent = new Intent(this, AnalisaLatarService.class);
        if (aktif) {
            if (Build.VERSION.SDK_INT >= 26) {
                startForegroundService(intent);
            } else {
                startService(intent);
            }
            return;
        }
        AnalisaLatarService.mintaBerhenti();
        stopService(intent);
    }

    void kirimKeLayar(final String skrip) {
        runOnUiThread(new KirimKeLayar(skrip));
    }

    private final class KirimKeLayar implements Runnable {
        private final String skrip;

        KirimKeLayar(String skrip) {
            this.skrip = skrip;
        }

        @Override
        public void run() {
            if (webView != null) webView.evaluateJavascript(skrip, null);
        }
    }

    @Override
    public void onBackPressed() {
        if (webView != null && webView.canGoBack()) {
            webView.goBack();
            return;
        }
        super.onBackPressed();
    }
}
