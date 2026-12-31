.class Lid/analisispasar/ai/MarketMonitorTicker$1;
.super Ljava/lang/Object;
.source "MarketMonitorTicker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/analisispasar/ai/MarketMonitorTicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 19
    # getter for: Lid/analisispasar/ai/MarketMonitorTicker;->app:Landroid/content/Context;
    invoke-static {}, Lid/analisispasar/ai/MarketMonitorTicker;->access$000()Landroid/content/Context;

    move-result-object v0

    .line 20
    # getter for: Lid/analisispasar/ai/MarketMonitorTicker;->started:Z
    invoke-static {}, Lid/analisispasar/ai/MarketMonitorTicker;->access$100()Z

    move-result v1

    if-eqz v1, :cond_30

    if-nez v0, :cond_d

    goto :goto_30

    .line 24
    :cond_d
    :try_start_d
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_17

    .line 25
    invoke-static {}, Lid/analisispasar/ai/MarketMonitorTicker;->stop()V

    .line 26
    return-void

    .line 28
    :cond_17
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    .line 29
    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorScanCycle;->run(Landroid/content/Context;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_1d} :catch_1e

    .line 31
    goto :goto_1f

    .line 30
    :catch_1e
    move-exception v0

    .line 32
    :goto_1f
    # getter for: Lid/analisispasar/ai/MarketMonitorTicker;->started:Z
    invoke-static {}, Lid/analisispasar/ai/MarketMonitorTicker;->access$100()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 33
    # getter for: Lid/analisispasar/ai/MarketMonitorTicker;->HANDLER:Landroid/os/Handler;
    invoke-static {}, Lid/analisispasar/ai/MarketMonitorTicker;->access$200()Landroid/os/Handler;

    move-result-object v0

    const-wide/32 v1, 0x1d4c0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 35
    :cond_2f
    return-void

    .line 21
    :cond_30
    :goto_30
    return-void
.end method
