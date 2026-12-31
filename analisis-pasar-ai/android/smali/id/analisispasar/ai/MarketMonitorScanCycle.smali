.class public final Lid/analisispasar/ai/MarketMonitorScanCycle;
.super Ljava/lang/Object;
.source "MarketMonitorScanCycle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lid/analisispasar/ai/MarketMonitorScanCycle$Host;,
        Lid/analisispasar/ai/MarketMonitorScanCycle$ScanTask;,
        Lid/analisispasar/ai/MarketMonitorScanCycle$ScanHost;
    }
.end annotation


# static fields
.field private static final SCANNING:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final SCAN_STARTED_AT:Ljava/util/concurrent/atomic/AtomicLong;

.field private static cycleLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method static constructor <clinit>()V
    .registers 3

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
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method private static declared-synchronized acquireCycleLock(Landroid/content/Context;)V
    .registers 4

    const-class v0, Lid/analisispasar/ai/MarketMonitorScanCycle;

    monitor-enter v0

    .line 98
    :try_start_3
    const-string v1, "power"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_b} :catch_2c
    .catchall {:try_start_3 .. :try_end_b} :catchall_29

    .line 99
    if-nez p0, :cond_f

    .line 100
    monitor-exit v0

    return-void

    .line 102
    :cond_f
    :try_start_f
    sget-object v1, Lid/analisispasar/ai/MarketMonitorScanCycle;->cycleLock:Landroid/os/PowerManager$WakeLock;

    if-nez v1, :cond_20

    .line 103
    const-string v1, "id.analisispasar.ai:MarketMonitorScan:cycle"

    const/4 v2, 0x1

    invoke-virtual {p0, v2, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p0

    sput-object p0, Lid/analisispasar/ai/MarketMonitorScanCycle;->cycleLock:Landroid/os/PowerManager$WakeLock;

    .line 104
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 106
    :cond_20
    sget-object p0, Lid/analisispasar/ai/MarketMonitorScanCycle;->cycleLock:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v1, 0x33450

    invoke-virtual {p0, v1, v2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_28} :catch_2c
    .catchall {:try_start_f .. :try_end_28} :catchall_29

    .line 108
    goto :goto_2d

    .line 97
    :catchall_29
    move-exception p0

    monitor-exit v0

    throw p0

    .line 107
    :catch_2c
    move-exception p0

    .line 109
    :goto_2d
    monitor-exit v0

    return-void
.end method

.method static finishScan()V
    .registers 3

    .line 91
    sget-object v0, Lid/analisispasar/ai/MarketMonitorScanCycle;->SCANNING:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 92
    sget-object v0, Lid/analisispasar/ai/MarketMonitorScanCycle;->SCAN_STARTED_AT:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 93
    invoke-static {}, Lid/analisispasar/ai/MarketMonitorScanCycle;->releaseCycleLock()V

    .line 94
    return-void
.end method

.method private static declared-synchronized releaseCycleLock()V
    .registers 2

    const-class v0, Lid/analisispasar/ai/MarketMonitorScanCycle;

    monitor-enter v0

    .line 113
    :try_start_3
    sget-object v1, Lid/analisispasar/ai/MarketMonitorScanCycle;->cycleLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v1, :cond_12

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 114
    sget-object v1, Lid/analisispasar/ai/MarketMonitorScanCycle;->cycleLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_12} :catch_16
    .catchall {:try_start_3 .. :try_end_12} :catchall_13

    .line 117
    :cond_12
    goto :goto_17

    .line 112
    :catchall_13
    move-exception v1

    monitor-exit v0

    throw v1

    .line 116
    :catch_16
    move-exception v1

    .line 118
    :goto_17
    monitor-exit v0

    return-void
.end method

.method public static run(Landroid/content/Context;)V
    .registers 12

    .line 60
    if-nez p0, :cond_3

    .line 61
    return-void

    .line 63
    :cond_3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 64
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_f

    .line 65
    :cond_e
    nop

    .line 66
    :goto_f
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    .line 67
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 68
    sget-object v9, Lid/analisispasar/ai/MarketMonitorScanCycle;->SCANNING:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    sget-object v10, Lid/analisispasar/ai/MarketMonitorScanCycle;->SCAN_STARTED_AT:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v10}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    const-wide/32 v5, 0x2bf20

    move-wide v3, v7

    invoke-static/range {v0 .. v6}, Lid/analisispasar/ai/MarketMonitorScanCycle;->scanInProgress(ZJJJ)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 69
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    .line 70
    return-void

    .line 72
    :cond_30
    const/4 v0, 0x1

    invoke-virtual {v9, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 73
    invoke-virtual {v10, v7, v8}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 74
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle;->acquireCycleLock(Landroid/content/Context;)V

    .line 75
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanTask;

    invoke-direct {v1, p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanTask;-><init>(Landroid/content/Context;)V

    const-string p0, "market-monitor-scan"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 76
    return-void
.end method

.method public static run(Lid/analisispasar/ai/MarketMonitorScanCycle$Host;)V
    .registers 3

    .line 34
    :try_start_0
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->reschedule()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_4

    .line 36
    goto :goto_5

    .line 35
    :catch_4
    move-exception v0

    .line 38
    :goto_5
    :try_start_5
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->acquireWakeLock()V

    .line 39
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->scan()V
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_b} :catch_2e
    .catchall {:try_start_5 .. :try_end_b} :catchall_1c

    .line 43
    :try_start_b
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->wakeLockHeld()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 44
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->releaseWakeLock()V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_14} :catch_15

    .line 47
    :cond_14
    goto :goto_16

    .line 46
    :catch_15
    move-exception v0

    .line 49
    :goto_16
    :try_start_16
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->reschedule()V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_19} :catch_1a

    .line 51
    :goto_19
    goto :goto_3e

    .line 50
    :catch_1a
    move-exception p0

    .line 52
    goto :goto_3e

    .line 42
    :catchall_1c
    move-exception v0

    .line 43
    :try_start_1d
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->wakeLockHeld()Z

    move-result v1

    if-eqz v1, :cond_26

    .line 44
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->releaseWakeLock()V
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_26} :catch_27

    .line 47
    :cond_26
    goto :goto_28

    .line 46
    :catch_27
    move-exception v1

    .line 49
    :goto_28
    :try_start_28
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->reschedule()V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_2b} :catch_2c

    .line 51
    goto :goto_2d

    .line 50
    :catch_2c
    move-exception p0

    .line 52
    :goto_2d
    throw v0

    .line 40
    :catch_2e
    move-exception v0

    .line 43
    :try_start_2f
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->wakeLockHeld()Z

    move-result v0

    if-eqz v0, :cond_38

    .line 44
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->releaseWakeLock()V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_38} :catch_39

    .line 47
    :cond_38
    goto :goto_3a

    .line 46
    :catch_39
    move-exception v0

    .line 49
    :goto_3a
    :try_start_3a
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorScanCycle$Host;->reschedule()V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_3d} :catch_1a

    goto :goto_19

    .line 53
    :goto_3e
    return-void
.end method

.method public static scanInProgress(ZJJJ)Z
    .registers 9

    .line 26
    if-eqz p0, :cond_f

    const-wide/16 v0, 0x0

    cmp-long p0, p1, v0

    if-lez p0, :cond_f

    sub-long/2addr p3, p1

    cmp-long p0, p3, p5

    if-gtz p0, :cond_f

    const/4 p0, 0x1

    goto :goto_10

    :cond_f
    const/4 p0, 0x0

    :goto_10
    return p0
.end method

.method public static waitUntilIdle(J)V
    .registers 6

    .line 79
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 80
    :goto_4
    sget-object v2, Lid/analisispasar/ai/MarketMonitorScanCycle;->SCANNING:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    cmp-long v2, v2, p0

    if-gez v2, :cond_24

    .line 82
    const-wide/16 v2, 0xc8

    :try_start_17
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1a
    .catch Ljava/lang/InterruptedException; {:try_start_17 .. :try_end_1a} :catch_1b

    .line 86
    goto :goto_4

    .line 83
    :catch_1b
    move-exception p0

    .line 84
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 85
    return-void

    .line 88
    :cond_24
    return-void
.end method
