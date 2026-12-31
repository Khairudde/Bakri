.class public final Lid/analisispasar/ai/MarketMonitorRearm;
.super Ljava/lang/Object;
.source "MarketMonitorRearm.java"


# static fields
.field public static final STALE_SCAN_MS:J = 0x2bf20L


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static handles(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 17
    :cond_0
    const-string v1, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "android.intent.action.LOCKED_BOOT_COMPLETED"

    .line 18
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "android.intent.action.MY_PACKAGE_REPLACED"

    .line 19
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "android.intent.action.USER_PRESENT"

    .line 20
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "android.intent.action.SCREEN_ON"

    .line 21
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "android.intent.action.TIME_SET"

    .line 22
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    .line 23
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    .line 24
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "id.analisispasar.ai.MARKET_MONITOR_SCAN"

    .line 25
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "id.analisispasar.ai.MARKET_MONITOR_RESTART"

    .line 26
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "id.analisispasar.ai.MARKET_MONITOR_WATCHDOG"

    .line 27
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isUnlockAction(Ljava/lang/String;)Z
    .locals 1

    .line 31
    const-string v0, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static networkAvailable(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x0

    .line 82
    :try_start_0
    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    if-nez p0, :cond_0

    return v0

    .line 85
    :cond_0
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v1

    if-nez v1, :cond_1

    return v0

    .line 87
    :cond_1
    invoke-virtual {p0, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object p0

    if-eqz p0, :cond_2

    const/16 v1, 0xc

    .line 88
    invoke-virtual {p0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_2
    return v0
.end method

.method public static revive(Landroid/content/Context;Z)V
    .locals 5

    if-nez p0, :cond_0

    goto :goto_0

    .line 51
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 52
    :cond_1
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->migrateIfNeeded(Landroid/content/Context;)V

    .line 53
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x3a980

    .line 54
    invoke-static {p0, v0, v1, v2, v3}, Lid/analisispasar/ai/MarketMonitorStore;->clearStaleRunning(Landroid/content/Context;JJ)V

    .line 55
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldCancelAlarms(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 56
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->cancel(Landroid/content/Context;)V

    .line 57
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorService;->stopServiceOnly(Landroid/content/Context;)V

    return-void

    .line 60
    :cond_2
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_3

    :goto_0
    return-void

    .line 61
    :cond_3
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    .line 62
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleWatchdog(Landroid/content/Context;)V

    .line 63
    invoke-static {p0}, Lid/analisispasar/ai/BootReceiver;->scheduleBackup(Landroid/content/Context;)V

    .line 66
    :try_start_0
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorService;->start(Landroid/content/Context;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const/4 v2, 0x0

    :goto_1
    if-nez p1, :cond_5

    .line 70
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->lastScanAt(Landroid/content/Context;)J

    move-result-wide v3

    invoke-static {v3, v4, v0, v1}, Lid/analisispasar/ai/LockedPlanCatchUp;->needsCatchUp(JJ)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    if-nez v2, :cond_6

    .line 73
    :cond_5
    :goto_2
    :try_start_1
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle;->run(Landroid/content/Context;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 77
    :catch_1
    :cond_6
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    return-void
.end method

.method public static shouldScanImmediately(Ljava/lang/String;)Z
    .locals 1

    .line 35
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorRearm;->isUnlockAction(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.intent.action.BOOT_COMPLETED"

    .line 36
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.intent.action.MY_PACKAGE_REPLACED"

    .line 37
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.net.conn.CONNECTIVITY_CHANGE"

    .line 38
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "id.analisispasar.ai.MARKET_MONITOR_SCAN"

    .line 39
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "id.analisispasar.ai.MARKET_MONITOR_RESTART"

    .line 40
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "id.analisispasar.ai.MARKET_MONITOR_WATCHDOG"

    .line 41
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static watchdogShouldScan(ZJJ)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-wide/16 v1, 0x0

    cmp-long p0, p1, v1

    if-lez p0, :cond_2

    sub-long/2addr p3, p1

    const-wide/32 p0, 0x2bf20

    cmp-long p0, p3, p0

    if-ltz p0, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method
