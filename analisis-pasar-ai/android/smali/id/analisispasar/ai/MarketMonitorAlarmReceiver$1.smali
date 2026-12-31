.class Lid/analisispasar/ai/MarketMonitorAlarmReceiver$1;
.super Ljava/lang/Object;
.source "MarketMonitorAlarmReceiver.java"

# interfaces
.implements Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/analisispasar/ai/MarketMonitorAlarmReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$action:Ljava/lang/String;

.field final synthetic val$app:Landroid/content/Context;


# direct methods
.method constructor <init>(Lid/analisispasar/ai/MarketMonitorAlarmReceiver;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 50
    iput-object p2, p0, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$1;->val$app:Landroid/content/Context;

    iput-object p3, p0, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$1;->val$action:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 1

    .line 68
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$1;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorAlarms;->cancel(Landroid/content/Context;)V

    return-void
.end method

.method public scan()V
    .locals 5

    .line 78
    const-string v0, "id.analisispasar.ai.MARKET_MONITOR_WATCHDOG"

    iget-object v1, p0, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$1;->val$action:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$1;->val$app:Landroid/content/Context;

    .line 80
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result v0

    iget-object v1, p0, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$1;->val$app:Landroid/content/Context;

    .line 81
    invoke-static {v1}, Lid/analisispasar/ai/MarketMonitorStore;->lastScanAt(Landroid/content/Context;)J

    move-result-wide v1

    .line 82
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 79
    invoke-static {v0, v1, v2, v3, v4}, Lid/analisispasar/ai/MarketMonitorRearm;->watchdogShouldScan(ZJJ)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$1;->val$app:Landroid/content/Context;

    .line 83
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorStore;->lastScanAt(Landroid/content/Context;)J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lid/analisispasar/ai/LockedPlanCatchUp;->needsCatchUp(JJ)Z

    move-result v0

    if-nez v0, :cond_0

    .line 84
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$1;->val$app:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lid/analisispasar/ai/MarketMonitorRearm;->revive(Landroid/content/Context;Z)V

    return-void

    .line 87
    :cond_0
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$1;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorScanCycle;->run(Landroid/content/Context;)V

    return-void
.end method

.method public scheduleNext()V
    .locals 1

    .line 53
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$1;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    return-void
.end method

.method public shouldCancel()Z
    .locals 1

    .line 58
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$1;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldCancelAlarms(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public shouldKeep()Z
    .locals 1

    .line 63
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$1;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public startService()V
    .locals 1

    .line 73
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$1;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorService;->start(Landroid/content/Context;)Z

    return-void
.end method
