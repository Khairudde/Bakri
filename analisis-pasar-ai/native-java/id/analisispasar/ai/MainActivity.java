package id.analisispasar.ai;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import com.getcapacitor.BridgeActivity;
import java.util.Map;

/* loaded from: classes.dex */
public class MainActivity extends BridgeActivity {
    @Override // com.getcapacitor.BridgeActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        try {
            registerPlugin(MarketMonitorPlugin.class);
            registerPlugin(AppUpdatePlugin.class);
            registerPlugin(McpServerPlugin.class);
        } catch (Exception unused) {
        }
        super.onCreate(bundle);
        try {
            openAssetFromIntent(getIntent());
            clearNotifyExtras(getIntent());
        } catch (Exception unused2) {
        }
        rearmMonitor();
    }

    @Override // com.getcapacitor.BridgeActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onResume() {
        super.onResume();
        rearmMonitor();
    }

    private void rearmMonitor() {
        try {
            final Context applicationContext = getApplicationContext();
            new Thread(new Runnable() { // from class: id.analisispasar.ai.MainActivity$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.lambda$rearmMonitor$0(applicationContext);
                }
            }, "market-monitor-resume").start();
        } catch (Exception unused) {
        }
    }

    static /* synthetic */ void lambda$rearmMonitor$0(Context context) {
        try {
            if (MarketMonitorStore.shouldKeepMonitoring(context)) {
                MarketMonitorRearm.revive(context, true);
            }
        } catch (Exception unused) {
        }
    }

    @Override // com.getcapacitor.BridgeActivity, androidx.activity.ComponentActivity, android.app.Activity
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        openAssetFromIntent(intent);
        clearNotifyExtras(intent);
    }

    private void openAssetFromIntent(Intent intent) {
        String str;
        final Map<String, String> read = NotificationTarget.read(intent);
        String str2 = read.get("notify");
        if ("asset".equals(str2) || "morning".equals(str2)) {
            if ("asset".equals(str2) && ((str = read.get("assetId")) == null || str.trim().isEmpty())) {
                return;
            }
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() { // from class: id.analisispasar.ai.MainActivity$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.this.lambda$openAssetFromIntent$1(read);
                }
            }, 900L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$openAssetFromIntent$1(Map map) {
        if (getBridge() == null || getBridge().getWebView() == null) {
            return;
        }
        String localUrl = getBridge().getLocalUrl();
        if (localUrl == null || localUrl.isEmpty()) {
            localUrl = "https://localhost";
        }
        getBridge().getWebView().loadUrl(NotificationTarget.launchUrl(localUrl, map));
    }

    private void clearNotifyExtras(Intent intent) {
        if (intent == null) {
            return;
        }
        intent.removeExtra("assetId");
        intent.removeExtra("symbol");
        intent.removeExtra("notify");
        intent.removeExtra("timeframe");
        intent.removeExtra("exchange");
        intent.removeExtra("market");
        intent.removeExtra("source");
        intent.removeExtra("section");
        intent.removeExtra("signal");
        intent.removeExtra("notifiedAt");
        intent.removeExtra("method");
        intent.setData(null);
    }
}
