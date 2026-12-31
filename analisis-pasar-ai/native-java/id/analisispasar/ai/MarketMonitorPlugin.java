package id.analisispasar.ai;

import android.app.AlarmManager;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.PowerManager;
import androidx.core.app.NotificationCompat;
import com.getcapacitor.JSObject;
import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;
import kotlinx.coroutines.DebugKt;
import org.json.JSONObject;

@CapacitorPlugin(name = "MarketMonitor")
/* loaded from: classes.dex */
public class MarketMonitorPlugin extends Plugin {
    @PluginMethod
    public void syncConfig(PluginCall pluginCall) {
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("enabled", pluginCall.getBoolean("enabled", false));
            jSONObject.put("background24h", pluginCall.getBoolean("background24h", true));
            jSONObject.put("scope", pluginCall.getString("scope", "all"));
            jSONObject.put("signalChanges", pluginCall.getBoolean("signalChanges", true));
            jSONObject.put("cryptoExchange", pluginCall.getString("cryptoExchange", DebugKt.DEBUG_PROPERTY_VALUE_AUTO));
            jSONObject.put("marketType", pluginCall.getString("marketType", "spot"));
            if (pluginCall.getArray("watchlist") != null) {
                jSONObject.put("watchlist", pluginCall.getArray("watchlist"));
            }
            if (pluginCall.getArray("assets") != null) {
                jSONObject.put("assets", pluginCall.getArray("assets"));
            }
            if (pluginCall.getArray("customSymbols") != null) {
                jSONObject.put("customSymbols", pluginCall.getArray("customSymbols"));
            }
            MarketMonitorStore.saveConfig(getContext(), jSONObject);
            BootReceiver.scheduleBackup(getContext());
            if (MarketMonitorStore.shouldKeepMonitoring(getContext())) {
                reviveInBackground(true);
            } else if (MarketMonitorStore.shouldCancelAlarms(getContext())) {
                MarketMonitorService.stop(getContext());
            }
            pluginCall.resolve(status());
        } catch (Exception e) {
            pluginCall.reject(e.getMessage());
        }
    }

    @PluginMethod
    public void startMonitor(PluginCall pluginCall) {
        try {
            BootReceiver.scheduleBackup(getContext());
            if (MarketMonitorStore.shouldKeepMonitoring(getContext())) {
                reviveInBackground(true);
            }
            pluginCall.resolve(status());
        } catch (Exception e) {
            pluginCall.reject(e.getMessage());
        }
    }

    @PluginMethod
    public void stopMonitor(PluginCall pluginCall) {
        MarketMonitorService.stop(getContext());
        pluginCall.resolve(status());
    }

    @PluginMethod
    public void getStatus(PluginCall pluginCall) {
        pluginCall.resolve(status());
    }

    @PluginMethod
    public void requestExactAlarmPermission(PluginCall pluginCall) {
        try {
            try {
                Intent intent = new Intent(ExactAlarmPermission.requestAction(Build.VERSION.SDK_INT));
                intent.setData(Uri.parse(ExactAlarmPermission.packageUri(getContext().getPackageName())));
                intent.addFlags(268435456);
                getContext().startActivity(intent);
                pluginCall.resolve();
            } catch (Exception unused) {
                Intent intent2 = new Intent(ExactAlarmPermission.ACTION_APPLICATION_DETAILS_SETTINGS);
                intent2.setData(Uri.parse(ExactAlarmPermission.packageUri(getContext().getPackageName())));
                intent2.addFlags(268435456);
                getContext().startActivity(intent2);
                pluginCall.resolve();
            }
        } catch (Exception e) {
            pluginCall.reject(e.getMessage());
        }
    }

    @PluginMethod
    public void syncLockedPlans(PluginCall pluginCall) {
        String str = "{}";
        try {
            String string = pluginCall.getString("plansJson", "{}");
            if (string != null && !string.isEmpty()) {
                str = string;
            }
            if (!MarketMonitorStore.saveLockedPlans(getContext(), MarketMonitorStore.mergeLockedPlans(MarketMonitorStore.loadLockedPlans(getContext()), new JSONObject(str)))) {
                pluginCall.reject("Gagal menyimpan rencana terkunci");
            } else {
                pluginCall.resolve();
            }
        } catch (Exception e) {
            pluginCall.reject(e.getMessage());
        }
    }

    @PluginMethod
    public void claimAlert(PluginCall pluginCall) {
        JSObject jSObject = new JSObject();
        jSObject.put("claimed", AlertDedupe.claim(getContext(), pluginCall.getString("key", ""), System.currentTimeMillis()));
        pluginCall.resolve(jSObject);
    }

    @PluginMethod
    public void getLockedPlans(PluginCall pluginCall) {
        JSObject jSObject = new JSObject();
        try {
            jSObject.put("plansJson", MarketMonitorStore.loadLockedPlans(getContext()).toString());
        } catch (Exception unused) {
            jSObject.put("plansJson", "{}");
        }
        pluginCall.resolve(jSObject);
    }

    @PluginMethod
    public void clearPlanRecap(PluginCall pluginCall) {
        PlanRecapStore.clear(getContext());
        pluginCall.resolve();
    }

    @PluginMethod
    public void getPlanRecap(PluginCall pluginCall) {
        JSObject jSObject = new JSObject();
        try {
            jSObject.put("recapJson", PlanRecapStore.load(getContext()).toString());
        } catch (Exception unused) {
            jSObject.put("recapJson", "[]");
        }
        pluginCall.resolve(jSObject);
    }

    @PluginMethod
    public void openXiaomiAutostart(PluginCall pluginCall) {
        try {
            if (!XiaomiAutostart.open(getContext())) {
                pluginCall.reject("Pengaturan autostart Xiaomi tidak tersedia");
            } else {
                pluginCall.resolve();
            }
        } catch (Exception e) {
            pluginCall.reject(e.getMessage());
        }
    }

    @PluginMethod
    public void requestIgnoreBatteryOptimizations(PluginCall pluginCall) {
        try {
            try {
                Intent intent = new Intent("android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS");
                intent.setData(Uri.parse("package:" + getContext().getPackageName()));
                intent.addFlags(268435456);
                getContext().startActivity(intent);
                pluginCall.resolve();
            } catch (Exception e) {
                pluginCall.reject(e.getMessage());
            }
        } catch (Exception unused) {
            Intent intent2 = new Intent("android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS");
            intent2.addFlags(268435456);
            getContext().startActivity(intent2);
            pluginCall.resolve();
        }
    }

    private void reviveInBackground(final boolean z) {
        final Context applicationContext = getContext().getApplicationContext();
        new Thread(new Runnable() { // from class: id.analisispasar.ai.MarketMonitorPlugin$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                MarketMonitorRearm.revive(applicationContext, z);
            }
        }, "market-monitor-plugin").start();
    }

    private JSObject status() {
        String str;
        JSObject jSObject = new JSObject();
        boolean optBoolean = MarketMonitorStore.loadConfig(getContext()).optBoolean("enabled", false);
        boolean optBoolean2 = MarketMonitorStore.loadConfig(getContext()).optBoolean("background24h", true);
        boolean isRunning = MarketMonitorStore.isRunning(getContext());
        jSObject.put("running", isRunning);
        jSObject.put("enabled", optBoolean);
        jSObject.put("background24h", optBoolean2);
        long lastScanAt = MarketMonitorStore.lastScanAt(getContext());
        if (lastScanAt > 0) {
            jSObject.put("lastScanAt", lastScanAt);
        } else {
            jSObject.put("lastScanAt", JSObject.NULL);
        }
        jSObject.put("ignoringBatteryOptimizations", ignoringBatteryOptimizations());
        jSObject.put("canScheduleExactAlarms", canScheduleExactAlarms());
        jSObject.put("xiaomiDevice", XiaomiAutostart.isXiaomiFamily(Build.MANUFACTURER, Build.BRAND));
        if (isRunning) {
            str = "Aktif · berjalan di latar belakang";
        } else {
            str = (optBoolean2 && optBoolean) ? "Menunggu layanan Android" : "Nonaktif";
        }
        jSObject.put("detail", str);
        return jSObject;
    }

    private boolean ignoringBatteryOptimizations() {
        try {
            PowerManager powerManager = (PowerManager) getContext().getSystemService("power");
            if (powerManager == null) {
                return false;
            }
            return powerManager.isIgnoringBatteryOptimizations(getContext().getPackageName());
        } catch (Exception unused) {
            return false;
        }
    }

    private boolean canScheduleExactAlarms() {
        if (Build.VERSION.SDK_INT < 31) {
            return true;
        }
        try {
            AlarmManager alarmManager = (AlarmManager) getContext().getSystemService(NotificationCompat.CATEGORY_ALARM);
            if (alarmManager != null) {
                if (alarmManager.canScheduleExactAlarms()) {
                    return true;
                }
            }
        } catch (Exception unused) {
        }
        return false;
    }
}
