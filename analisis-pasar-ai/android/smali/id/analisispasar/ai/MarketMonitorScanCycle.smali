.class public final Lid/analisispasar/ai/MarketMonitorScanCycle;
.super Ljava/lang/Object;
.source "MarketMonitorScanCycle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lid/analisispasar/ai/MarketMonitorScanCycle$Host;
    }
.end annotation


# static fields
.field private static final SCANNING:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final SCAN_STARTED_AT:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 9
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lid/analisispasar/ai/MarketMonitorScanCycle;->SCANNING:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 10
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lid/analisispasar/ai/MarketMonitorScanCycle;->SCAN_STARTED_AT:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Landroid/content/Context;)V
    .locals 4

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 61
    :try_start_0
    new-instance v3, Lid/analisispasar/ai/MarketMonitorScanCycle$1;

    invoke-direct {v3, p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$1;-><init>(Landroid/content/Context;)V

    invoke-static {v3}, Lid/analisispasar/ai/MarketMonitorScanCycle;->run(Lid/analisispasar/ai/MarketMonitorScanCycle$Host;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 106
    sget-object p0, Lid/analisispasar/ai/MarketMonitorScanCycle;->SCANNING:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 107
    sget-object p0, Lid/analisispasar/ai/MarketMonitorScanCycle;->SCAN_STARTED_AT:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    return-void

    :catchall_0
    move-exception p0

    .line 106
    sget-object v3, Lid/analisispasar/ai/MarketMonitorScanCycle;->SCANNING:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 107
    sget-object v2, Lid/analisispasar/ai/MarketMonitorScanCycle;->SCAN_STARTED_AT:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 108
    throw p0
.end method

.method public static run(Landroid/content/Context;)V
    .locals 9

    if-nez p0, :cond_0

    goto :goto_1

    .line 50
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 51
    :cond_1
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    .line 52
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 53
    sget-object v7, Lid/analisispasar/ai/MarketMonitorScanCycle;->SCANNING:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    sget-object v8, Lid/analisispasar/ai/MarketMonitorScanCycle;->SCAN_STARTED_AT:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    const-wide/32 v5, 0x2bf20

    invoke-static/range {v0 .. v6}, Lid/analisispasar/ai/MarketMonitorScanCycle;->scanInProgress(ZJJJ)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 54
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    return-void

    :cond_2
    const/4 v0, 0x1

    .line 57
    invoke-virtual {v7, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 58
    invoke-virtual {v8, v3, v4}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 59
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lid/analisispasar/ai/MarketMonitorScanCycle$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    const-string v2, "market-monitor-scan"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 110
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const-wide/32 v1, 0x2bf20

    .line 112
    :try_start_0
    invoke-virtual {v0, v1, v2}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 114
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 116
    :goto_0
    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 117
    sget-object v0, Lid/analisispasar/ai/MarketMonitorScanCycle;->SCANNING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 118
    sget-object v0, Lid/analisispasar/ai/MarketMonitorScanCycle;->SCAN_STARTED_AT:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 119
    invoke-static {p0, v1}, Lid/analisispasar/ai/MarketMonitorStore;->setRunning(Landroid/content/Context;Z)V

    .line 120
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public static run(Lid/analisispasar/ai/MarketMonitorScanCycle$Host;)V
    .locals 2

    .line 28
    :try_start_0
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->reschedule()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 32
    :catch_0
    :try_start_1
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->acquireWakeLock()V

    .line 33
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->scan()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 38
    :try_start_2
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->wakeLockHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->releaseWakeLock()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 42
    :catch_1
    :cond_0
    :try_start_3
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->reschedule()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_5

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 38
    :try_start_4
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->wakeLockHeld()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->releaseWakeLock()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 42
    :catch_2
    :cond_1
    :try_start_5
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->reschedule()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    .line 45
    :catch_3
    throw v0

    .line 38
    :catch_4
    :try_start_6
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->wakeLockHeld()Z

    move-result v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    if-eqz v0, :cond_0

    goto :goto_0

    :catch_5
    :goto_1
    return-void
.end method

.method public static scanInProgress(ZJJJ)Z
    .locals 2

    if-eqz p0, :cond_0

    const-wide/16 v0, 0x0

    cmp-long p0, p1, v0

    if-lez p0, :cond_0

    sub-long/2addr p3, p1

    cmp-long p0, p3, p5

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
