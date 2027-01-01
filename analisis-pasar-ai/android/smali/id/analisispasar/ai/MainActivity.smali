.class public Lid/analisispasar/ai/MainActivity;
.super Lcom/getcapacitor/BridgeActivity;
.source "MainActivity.java"


# direct methods
.method public static synthetic $r8$lambda$E51_T4u8ojm3P3W125-Ple7JxH0(Lid/analisispasar/ai/MainActivity;Ljava/util/Map;)V
    .locals 0

    invoke-direct {p0, p1}, Lid/analisispasar/ai/MainActivity;->lambda$openAssetFromIntent$1(Ljava/util/Map;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lcom/getcapacitor/BridgeActivity;-><init>()V

    return-void
.end method

.method private clearNotifyExtras(Landroid/content/Intent;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 74
    :cond_0
    const-string v0, "assetId"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 75
    const-string v0, "symbol"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 76
    const-string v0, "notify"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 77
    const-string v0, "timeframe"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 78
    const-string v0, "exchange"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 79
    const-string v0, "market"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 80
    const-string v0, "source"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 81
    const-string v0, "section"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 82
    const-string v0, "signal"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 83
    const-string v0, "notifiedAt"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 84
    const-string v0, "method"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 85
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    return-void
.end method

.method private synthetic lambda$openAssetFromIntent$1(Ljava/util/Map;)V
    .locals 2

    .line 65
    invoke-virtual {p0}, Lid/analisispasar/ai/MainActivity;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lid/analisispasar/ai/MainActivity;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/getcapacitor/Bridge;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 66
    :cond_0
    invoke-virtual {p0}, Lid/analisispasar/ai/MainActivity;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/getcapacitor/Bridge;->getLocalUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 67
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    const-string v0, "https://localhost"

    .line 68
    :cond_2
    invoke-virtual {p0}, Lid/analisispasar/ai/MainActivity;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object v1

    invoke-virtual {v1}, Lcom/getcapacitor/Bridge;->getWebView()Landroid/webkit/WebView;

    move-result-object v1

    invoke-static {v0, p1}, Lid/analisispasar/ai/NotificationTarget;->launchUrl(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method static synthetic lambda$rearmMonitor$0(Landroid/content/Context;)V
    .locals 1

    .line 37
    :try_start_0
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 38
    invoke-static {p0, v0}, Lid/analisispasar/ai/MarketMonitorRearm;->revive(Landroid/content/Context;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private openAssetFromIntent(Landroid/content/Intent;)V
    .locals 4

    .line 57
    invoke-static {p1}, Lid/analisispasar/ai/NotificationTarget;->read(Landroid/content/Intent;)Ljava/util/Map;

    move-result-object p1

    .line 58
    const-string v0, "notify"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 59
    const-string v1, "asset"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "morning"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 61
    const-string v0, "assetId"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 62
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    :goto_0
    return-void

    .line 64
    :cond_2
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lid/analisispasar/ai/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lid/analisispasar/ai/MainActivity$$ExternalSyntheticLambda0;-><init>(Lid/analisispasar/ai/MainActivity;Ljava/util/Map;)V

    const-wide/16 v2, 0x384

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private rearmMonitor()V
    .locals 3

    .line 34
    :try_start_0
    invoke-virtual {p0}, Lid/analisispasar/ai/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 35
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lid/analisispasar/ai/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lid/analisispasar/ai/MainActivity$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;)V

    const-string v0, "market-monitor-resume"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 42
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 14
    :try_start_0
    const-class v0, Lid/analisispasar/ai/MarketMonitorPlugin;

    invoke-virtual {p0, v0}, Lid/analisispasar/ai/MainActivity;->registerPlugin(Ljava/lang/Class;)V

    const-class v0, Lid/analisispasar/ai/AppUpdatePlugin;

    invoke-virtual {p0, v0}, Lid/analisispasar/ai/MainActivity;->registerPlugin(Ljava/lang/Class;)V

    const-class v0, Lid/analisispasar/ai/McpServerPlugin;

    invoke-virtual {p0, v0}, Lid/analisispasar/ai/MainActivity;->registerPlugin(Ljava/lang/Class;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    :catch_0
    invoke-super {p0, p1}, Lcom/getcapacitor/BridgeActivity;->onCreate(Landroid/os/Bundle;)V

    .line 19
    :try_start_1
    invoke-virtual {p0}, Lid/analisispasar/ai/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/analisispasar/ai/MainActivity;->openAssetFromIntent(Landroid/content/Intent;)V

    .line 20
    invoke-virtual {p0}, Lid/analisispasar/ai/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/analisispasar/ai/MainActivity;->clearNotifyExtras(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 23
    :catch_1
    invoke-direct {p0}, Lid/analisispasar/ai/MainActivity;->rearmMonitor()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 50
    invoke-super {p0, p1}, Lcom/getcapacitor/BridgeActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 51
    invoke-virtual {p0, p1}, Lid/analisispasar/ai/MainActivity;->setIntent(Landroid/content/Intent;)V

    .line 52
    invoke-direct {p0, p1}, Lid/analisispasar/ai/MainActivity;->openAssetFromIntent(Landroid/content/Intent;)V

    .line 53
    invoke-direct {p0, p1}, Lid/analisispasar/ai/MainActivity;->clearNotifyExtras(Landroid/content/Intent;)V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 28
    invoke-super {p0}, Lcom/getcapacitor/BridgeActivity;->onResume()V

    .line 29
    invoke-direct {p0}, Lid/analisispasar/ai/MainActivity;->rearmMonitor()V

    return-void
.end method
