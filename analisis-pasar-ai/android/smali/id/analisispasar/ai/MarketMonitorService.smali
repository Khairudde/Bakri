.class public Lid/analisispasar/ai/MarketMonitorService;
.super Landroid/app/Service;
.source "MarketMonitorService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lid/analisispasar/ai/MarketMonitorService$TaskRemovedHost;,
        Lid/analisispasar/ai/MarketMonitorService$NotificationCompatBuilder;
    }
.end annotation


# static fields
.field public static final CHANNEL_ID:Ljava/lang/String; = "market-monitor-service"

.field public static final NOTIFICATION_ID:I = 0x967


# instance fields
.field private networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

.field private unlockReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public static synthetic $r8$lambda$3ToGHUXBKB9MhhbWKzscinPePV8(Lid/analisispasar/ai/MarketMonitorService;)V
    .locals 0

    invoke-direct {p0}, Lid/analisispasar/ai/MarketMonitorService;->lambda$onStartCommand$0()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method public static armAfterTaskRemoved(ZLid/analisispasar/ai/MarketMonitorService$TaskRemovedHost;)V
    .locals 2

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x1f40

    .line 34
    invoke-interface {p1, v0, v1}, Lid/analisispasar/ai/MarketMonitorService$TaskRemovedHost;->scheduleRestart(J)V

    .line 35
    invoke-interface {p1}, Lid/analisispasar/ai/MarketMonitorService$TaskRemovedHost;->ensureBackup()V

    .line 36
    invoke-interface {p1}, Lid/analisispasar/ai/MarketMonitorService$TaskRemovedHost;->scheduleNextScan()V

    :cond_1
    :goto_0
    return-void
.end method

.method private buildNotification()Landroid/app/Notification;
    .locals 3

    .line 231
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lid/analisispasar/ai/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x24000000

    .line 232
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/16 v1, 0x11

    const/high16 v2, 0xc000000

    .line 233
    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 239
    new-instance v1, Lid/analisispasar/ai/MarketMonitorService$NotificationCompatBuilder;

    invoke-direct {v1, p0}, Lid/analisispasar/ai/MarketMonitorService$NotificationCompatBuilder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Lid/analisispasar/ai/MarketMonitorService$NotificationCompatBuilder;->build(Landroid/app/PendingIntent;)Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method

.method static ensureChannel(Landroid/content/Context;)V
    .locals 4

    .line 243
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    .line 244
    :cond_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    if-nez p0, :cond_1

    goto :goto_0

    .line 246
    :cond_1
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "Pantau Sinyal 24 Jam"

    const/4 v2, 0x2

    const-string v3, "market-monitor-service"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 251
    const-string v1, "Layanan latar belakang pemantau sinyal"

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 252
    invoke-virtual {v0, v1, v1}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    const/4 v1, 0x0

    .line 253
    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 254
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_2
    :goto_0
    return-void
.end method

.method static foregroundType()I
    .locals 2

    .line 226
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_0

    const/high16 v0, 0x40000000    # 2.0f

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private handleForegroundTimeout()V
    .locals 0

    .line 188
    :try_start_0
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    .line 189
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleWatchdog(Landroid/content/Context;)V

    .line 190
    invoke-static {p0}, Lid/analisispasar/ai/BootReceiver;->scheduleBackup(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 193
    :catch_0
    invoke-virtual {p0}, Lid/analisispasar/ai/MarketMonitorService;->stopSelf()V

    return-void
.end method

.method public static isStartNotAllowed(Ljava/lang/Throwable;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 69
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 70
    const-string v2, "ForegroundServiceStartNotAllowedException"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    instance-of p0, p0, Ljava/lang/IllegalStateException;

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$onStartCommand$0()V
    .locals 1

    .line 122
    :try_start_0
    invoke-virtual {p0}, Lid/analisispasar/ai/MarketMonitorService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorScanCycle;->run(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private registerNetworkCallback()V
    .locals 3

    .line 290
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorService;->networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    if-nez v0, :cond_1

    .line 292
    :try_start_0
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Lid/analisispasar/ai/MarketMonitorService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    if-nez v0, :cond_0

    goto :goto_0

    .line 294
    :cond_0
    new-instance v1, Lid/analisispasar/ai/MarketMonitorService$2;

    invoke-direct {v1, p0}, Lid/analisispasar/ai/MarketMonitorService$2;-><init>(Lid/analisispasar/ai/MarketMonitorService;)V

    iput-object v1, p0, Lid/analisispasar/ai/MarketMonitorService;->networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 300
    new-instance v1, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    invoke-virtual {v1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v1

    .line 301
    iget-object v2, p0, Lid/analisispasar/ai/MarketMonitorService;->networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v0, v1, v2}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/4 v0, 0x0

    .line 303
    iput-object v0, p0, Lid/analisispasar/ai/MarketMonitorService;->networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    :cond_1
    :goto_0
    return-void
.end method

.method private registerUnlockReceiver()V
    .locals 3

    .line 258
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorService;->unlockReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 259
    :cond_0
    new-instance v0, Lid/analisispasar/ai/MarketMonitorRearmReceiver;

    invoke-direct {v0}, Lid/analisispasar/ai/MarketMonitorRearmReceiver;-><init>()V

    iput-object v0, p0, Lid/analisispasar/ai/MarketMonitorService;->unlockReceiver:Landroid/content/BroadcastReceiver;

    .line 260
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 261
    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 262
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 263
    const-string v1, "android.intent.action.TIME_SET"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 264
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 266
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_1

    .line 267
    iget-object v1, p0, Lid/analisispasar/ai/MarketMonitorService;->unlockReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x4

    invoke-virtual {p0, v1, v0, v2}, Lid/analisispasar/ai/MarketMonitorService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void

    .line 269
    :cond_1
    iget-object v1, p0, Lid/analisispasar/ai/MarketMonitorService;->unlockReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lid/analisispasar/ai/MarketMonitorService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 273
    :catch_0
    :try_start_1
    iget-object v1, p0, Lid/analisispasar/ai/MarketMonitorService;->unlockReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lid/analisispasar/ai/MarketMonitorService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    const/4 v0, 0x0

    .line 275
    iput-object v0, p0, Lid/analisispasar/ai/MarketMonitorService;->unlockReceiver:Landroid/content/BroadcastReceiver;

    :goto_0
    return-void
.end method

.method public static start(Landroid/content/Context;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 41
    :cond_0
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    .line 43
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lid/analisispasar/ai/MarketMonitorService;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 44
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_1

    invoke-virtual {p0, v1}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 45
    :cond_1
    invoke-virtual {p0, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    const/4 p0, 0x1

    return p0

    .line 48
    :catch_0
    invoke-static {p0, v0}, Lid/analisispasar/ai/MarketMonitorStore;->setRunning(Landroid/content/Context;Z)V

    return v0
.end method

.method private startAsForeground()Z
    .locals 6

    const/4 v0, 0x0

    .line 199
    :try_start_0
    invoke-direct {p0}, Lid/analisispasar/ai/MarketMonitorService;->buildNotification()Landroid/app/Notification;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v2, 0x1

    const/16 v3, 0x967

    .line 204
    :try_start_1
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x22

    if-lt v4, v5, :cond_0

    .line 205
    invoke-static {}, Lid/analisispasar/ai/MarketMonitorService;->foregroundType()I

    move-result v4

    invoke-virtual {p0, v3, v1, v4}, Lid/analisispasar/ai/MarketMonitorService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_0

    .line 207
    :cond_0
    invoke-virtual {p0, v3, v1}, Lid/analisispasar/ai/MarketMonitorService;->startForeground(ILandroid/app/Notification;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :goto_0
    return v2

    .line 213
    :catch_0
    :try_start_2
    invoke-virtual {p0, v3, v1}, Lid/analisispasar/ai/MarketMonitorService;->startForeground(ILandroid/app/Notification;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    return v2

    .line 217
    :catch_1
    :try_start_3
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    :catch_2
    return v0
.end method

.method public static stop(Landroid/content/Context;)V
    .locals 0

    .line 54
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->cancel(Landroid/content/Context;)V

    .line 55
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorService;->stopServiceOnly(Landroid/content/Context;)V

    return-void
.end method

.method public static stopServiceOnly(Landroid/content/Context;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 61
    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lid/analisispasar/ai/MarketMonitorService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    .line 64
    invoke-static {p0, v0}, Lid/analisispasar/ai/MarketMonitorStore;->setRunning(Landroid/content/Context;Z)V

    return-void
.end method

.method private unregisterNetworkCallback()V
    .locals 2

    .line 308
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorService;->networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    if-nez v0, :cond_0

    return-void

    .line 310
    :cond_0
    :try_start_0
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Lid/analisispasar/ai/MarketMonitorService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    if-eqz v0, :cond_1

    .line 311
    iget-object v1, p0, Lid/analisispasar/ai/MarketMonitorService;->networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    const/4 v0, 0x0

    .line 314
    iput-object v0, p0, Lid/analisispasar/ai/MarketMonitorService;->networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    return-void
.end method

.method private unregisterUnlockReceiver()V
    .locals 1

    .line 281
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorService;->unlockReceiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_0

    return-void

    .line 283
    :cond_0
    :try_start_0
    invoke-virtual {p0, v0}, Lid/analisispasar/ai/MarketMonitorService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    .line 286
    iput-object v0, p0, Lid/analisispasar/ai/MarketMonitorService;->unlockReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 1

    .line 76
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 78
    :try_start_0
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorService;->ensureChannel(Landroid/content/Context;)V

    .line 79
    invoke-direct {p0}, Lid/analisispasar/ai/MarketMonitorService;->startAsForeground()Z

    move-result v0

    if-nez v0, :cond_0

    .line 80
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    .line 81
    invoke-virtual {p0}, Lid/analisispasar/ai/MarketMonitorService;->stopSelf()V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 84
    invoke-static {p0, v0}, Lid/analisispasar/ai/MarketMonitorStore;->setRunning(Landroid/content/Context;Z)V

    .line 85
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    .line 86
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleWatchdog(Landroid/content/Context;)V

    .line 87
    invoke-direct {p0}, Lid/analisispasar/ai/MarketMonitorService;->registerUnlockReceiver()V

    .line 88
    invoke-direct {p0}, Lid/analisispasar/ai/MarketMonitorService;->registerNetworkCallback()V

    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorTicker;->start(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 91
    :catch_0
    :try_start_1
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 160
    invoke-direct {p0}, Lid/analisispasar/ai/MarketMonitorService;->unregisterUnlockReceiver()V

    .line 161
    invoke-direct {p0}, Lid/analisispasar/ai/MarketMonitorService;->unregisterNetworkCallback()V

    invoke-static {}, Lid/analisispasar/ai/MarketMonitorTicker;->stop()V

    const/4 v0, 0x0

    .line 162
    invoke-static {p0, v0}, Lid/analisispasar/ai/MarketMonitorStore;->setRunning(Landroid/content/Context;Z)V

    .line 163
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 164
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    .line 165
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleWatchdog(Landroid/content/Context;)V

    .line 166
    invoke-static {p0}, Lid/analisispasar/ai/BootReceiver;->scheduleBackup(Landroid/content/Context;)V

    .line 168
    :cond_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 1

    .line 99
    invoke-direct {p0}, Lid/analisispasar/ai/MarketMonitorService;->startAsForeground()Z

    move-result p1

    const/4 p2, 0x2

    if-nez p1, :cond_0

    .line 101
    :try_start_0
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 104
    :catch_0
    invoke-virtual {p0}, Lid/analisispasar/ai/MarketMonitorService;->stopSelf()V

    return p2

    :cond_0
    const/4 p1, 0x1

    .line 108
    :try_start_1
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldCancelAlarms(Landroid/content/Context;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 109
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->cancel(Landroid/content/Context;)V

    .line 110
    invoke-virtual {p0}, Lid/analisispasar/ai/MarketMonitorService;->stopSelf()V

    return p2

    .line 113
    :cond_1
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 114
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    return p1

    .line 117
    :cond_2
    invoke-static {p0, p1}, Lid/analisispasar/ai/MarketMonitorStore;->setRunning(Landroid/content/Context;Z)V

    .line 118
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    .line 119
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleWatchdog(Landroid/content/Context;)V

    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorTicker;->start(Landroid/content/Context;)V

    .line 120
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lid/analisispasar/ai/MarketMonitorService$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0}, Lid/analisispasar/ai/MarketMonitorService$$ExternalSyntheticLambda0;-><init>(Lid/analisispasar/ai/MarketMonitorService;)V

    const-string v0, "market-monitor-start"

    invoke-direct {p2, p3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 126
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 129
    :catch_1
    :try_start_2
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :goto_0
    return p1
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 2

    .line 138
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result v0

    new-instance v1, Lid/analisispasar/ai/MarketMonitorService$1;

    invoke-direct {v1, p0}, Lid/analisispasar/ai/MarketMonitorService$1;-><init>(Lid/analisispasar/ai/MarketMonitorService;)V

    invoke-static {v0, v1}, Lid/analisispasar/ai/MarketMonitorService;->armAfterTaskRemoved(ZLid/analisispasar/ai/MarketMonitorService$TaskRemovedHost;)V

    .line 155
    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    return-void
.end method

.method public onTimeout(I)V
    .locals 0

    .line 173
    invoke-direct {p0}, Lid/analisispasar/ai/MarketMonitorService;->handleForegroundTimeout()V

    return-void
.end method

.method public onTimeout(II)V
    .locals 0

    .line 178
    invoke-direct {p0}, Lid/analisispasar/ai/MarketMonitorService;->handleForegroundTimeout()V

    return-void
.end method
