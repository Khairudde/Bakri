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
        if (webView != null) {
            webView.evaluateJavascript(
                    "window.PendampingLayar && window.PendampingLayar.muatHasil && window.PendampingLayar.muatHasil()",
                    null);
        }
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
        } else {
            stopService(intent);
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
