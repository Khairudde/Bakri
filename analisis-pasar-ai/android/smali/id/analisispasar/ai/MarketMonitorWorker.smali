.class public Lid/analisispasar/ai/MarketMonitorWorker;
.super Landroidx/work/Worker;
.source "MarketMonitorWorker.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V
    .locals 0

    .line 10
    invoke-direct {p0, p1, p2}, Landroidx/work/Worker;-><init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V

    return-void
.end method


# virtual methods
.method public doWork()Landroidx/work/ListenableWorker$Result;
    .locals 8

    .line 16
    invoke-virtual {p0}, Lid/analisispasar/ai/MarketMonitorWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 18
    :try_start_0
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorStore;->migrateIfNeeded(Landroid/content/Context;)V

    .line 19
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldCancelAlarms(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Landroidx/work/ListenableWorker$Result;->success()Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    return-object v0

    .line 20
    :cond_0
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {}, Landroidx/work/ListenableWorker$Result;->success()Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    return-object v0

    .line 21
    :cond_1
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    .line 22
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleWatchdog(Landroid/content/Context;)V

    .line 23
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/32 v3, 0x3a980

    invoke-static {v0, v1, v2, v3, v4}, Lid/analisispasar/ai/MarketMonitorStore;->clearStaleRunning(Landroid/content/Context;JJ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v1, 0x0

    .line 26
    :try_start_1
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorService;->start(Landroid/content/Context;)Z

    move-result v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move v2, v1

    .line 32
    :goto_0
    :try_start_2
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorStore;->lastScanAt(Landroid/content/Context;)J

    move-result-wide v3

    .line 33
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const/4 v7, 0x1

    .line 30
    invoke-static {v7, v3, v4, v5, v6}, Lid/analisispasar/ai/MarketMonitorRearm;->watchdogShouldScan(ZJJ)Z

    move-result v3

    if-nez v3, :cond_2

    .line 34
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorStore;->lastScanAt(Landroid/content/Context;)J

    move-result-wide v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Lid/analisispasar/ai/LockedPlanCatchUp;->needsCatchUp(JJ)Z

    move-result v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    if-eqz v3, :cond_3

    :cond_2
    move v1, v7

    :cond_3
    if-eqz v2, :cond_4

    if-eqz v1, :cond_5

    .line 37
    :cond_4
    :try_start_3
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorScanCycle;->run(Landroid/content/Context;)V

    const-wide/32 v1, 0x2bf20

    invoke-static {v1, v2}, Lid/analisispasar/ai/MarketMonitorScanCycle;->waitUntilIdle(J)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 41
    :catch_1
    :cond_5
    :try_start_4
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    .line 42
    invoke-static {}, Landroidx/work/ListenableWorker$Result;->success()Landroidx/work/ListenableWorker$Result;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    return-object v0

    .line 45
    :catch_2
    :try_start_5
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    .line 46
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleWatchdog(Landroid/content/Context;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    .line 50
    :catch_3
    :try_start_6
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorScanCycle;->run(Landroid/content/Context;)V

    const-wide/32 v1, 0x2bf20

    invoke-static {v1, v2}, Lid/analisispasar/ai/MarketMonitorScanCycle;->waitUntilIdle(J)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    .line 53
    :catch_4
    invoke-static {}, Landroidx/work/ListenableWorker$Result;->retry()Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    return-object v0
.end method
