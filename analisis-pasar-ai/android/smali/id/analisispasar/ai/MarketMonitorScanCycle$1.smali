.class Lid/analisispasar/ai/MarketMonitorScanCycle$1;
.super Ljava/lang/Object;
.source "MarketMonitorScanCycle.java"

# interfaces
.implements Lid/analisispasar/ai/MarketMonitorScanCycle$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/analisispasar/ai/MarketMonitorScanCycle;->run(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field private wakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 61
    iput-object p1, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$1;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public acquireWakeLock()V
    .locals 3

    .line 66
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$1;->val$app:Landroid/content/Context;

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 68
    const-string v2, "id.analisispasar.ai:MarketMonitorScan"

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$1;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const/4 v1, 0x0

    .line 69
    invoke-virtual {v0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 70
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$1;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v1, 0x33450

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    return-void
.end method

.method public releaseWakeLock()V
    .locals 1

    .line 80
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$1;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$1;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_0
    return-void
.end method

.method public reschedule()V
    .locals 1

    .line 102
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$1;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    return-void
.end method

.method public scan()V
    .locals 3

    .line 85
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$1;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 86
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$1;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorStore;->lastScanAt(Landroid/content/Context;)J

    move-result-wide v0

    .line 88
    :try_start_0
    iget-object v2, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$1;->val$app:Landroid/content/Context;

    invoke-static {v2}, Lid/analisispasar/ai/MarketScanner;->scanOnce(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 93
    :catch_0
    :try_start_1
    iget-object v2, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$1;->val$app:Landroid/content/Context;

    invoke-static {v2, v0, v1}, Lid/analisispasar/ai/LockedPlanMonitor;->evaluateAll(Landroid/content/Context;J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 97
    :catch_1
    :cond_0
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$1;->val$app:Landroid/content/Context;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lid/analisispasar/ai/MarketMonitorStore;->setLastScanAt(Landroid/content/Context;J)V

    return-void
.end method

.method public wakeLockHeld()Z
    .locals 1

    .line 75
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$1;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
