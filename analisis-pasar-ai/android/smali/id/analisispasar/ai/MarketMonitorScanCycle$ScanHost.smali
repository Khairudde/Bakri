.class final Lid/analisispasar/ai/MarketMonitorScanCycle$ScanHost;
.super Ljava/lang/Object;
.source "MarketMonitorScanCycle.java"

# interfaces
.implements Lid/analisispasar/ai/MarketMonitorScanCycle$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/analisispasar/ai/MarketMonitorScanCycle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ScanHost"
.end annotation


# instance fields
.field private final app:Landroid/content/Context;

.field private wakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 151
    iput-object p1, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanHost;->app:Landroid/content/Context;

    .line 152
    return-void
.end method


# virtual methods
.method public acquireWakeLock()V
    .registers 4

    .line 156
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanHost;->app:Landroid/content/Context;

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 157
    if-nez v0, :cond_d

    .line 158
    return-void

    .line 160
    :cond_d
    const/4 v1, 0x1

    const-string v2, "id.analisispasar.ai:MarketMonitorScan"

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanHost;->wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 161
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 162
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanHost;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v1, 0x2932e0

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 163
    return-void
.end method

.method public releaseWakeLock()V
    .registers 2

    .line 172
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanHost;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 173
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanHost;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 175
    :cond_f
    return-void
.end method

.method public reschedule()V
    .registers 2

    .line 195
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanHost;->app:Landroid/content/Context;

    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    .line 196
    return-void
.end method

.method public scan()V
    .registers 4

    .line 179
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanHost;->app:Landroid/content/Context;

    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 180
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanHost;->app:Landroid/content/Context;

    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorStore;->lastScanAt(Landroid/content/Context;)J

    move-result-wide v0

    .line 182
    :try_start_e
    iget-object v2, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanHost;->app:Landroid/content/Context;

    invoke-static {v2}, Lid/analisispasar/ai/MarketScanner;->scanOnce(Landroid/content/Context;)V
    :try_end_13
    .catchall {:try_start_e .. :try_end_13} :catchall_14

    .line 184
    goto :goto_15

    .line 183
    :catchall_14
    move-exception v2

    .line 186
    :goto_15
    :try_start_15
    iget-object v2, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanHost;->app:Landroid/content/Context;

    invoke-static {v2, v0, v1}, Lid/analisispasar/ai/LockedPlanMonitor;->evaluateAll(Landroid/content/Context;J)V
    :try_end_1a
    .catchall {:try_start_15 .. :try_end_1a} :catchall_1b

    .line 188
    goto :goto_1c

    .line 187
    :catchall_1b
    move-exception v0

    .line 190
    :cond_1c
    :goto_1c
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanHost;->app:Landroid/content/Context;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lid/analisispasar/ai/MarketMonitorStore;->setLastScanAt(Landroid/content/Context;J)V

    .line 191
    return-void
.end method

.method public wakeLockHeld()Z
    .registers 2

    .line 167
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanHost;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method
