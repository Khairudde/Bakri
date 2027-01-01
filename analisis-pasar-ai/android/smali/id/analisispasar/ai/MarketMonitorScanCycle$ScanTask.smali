.class final Lid/analisispasar/ai/MarketMonitorScanCycle$ScanTask;
.super Ljava/lang/Object;
.source "MarketMonitorScanCycle.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/analisispasar/ai/MarketMonitorScanCycle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ScanTask"
.end annotation


# instance fields
.field private final app:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    iput-object p1, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanTask;->app:Landroid/content/Context;

    .line 125
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 130
    :try_start_0
    new-instance v0, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanHost;

    iget-object v1, p0, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanTask;->app:Landroid/content/Context;

    invoke-direct {v0, v1}, Lid/analisispasar/ai/MarketMonitorScanCycle$ScanHost;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorScanCycle;->run(Lid/analisispasar/ai/MarketMonitorScanCycle$Host;)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_f

    .line 132
    invoke-static {}, Lid/analisispasar/ai/MarketMonitorScanCycle;->finishScan()V

    .line 133
    nop

    .line 134
    return-void

    .line 132
    :catchall_f
    move-exception v0

    invoke-static {}, Lid/analisispasar/ai/MarketMonitorScanCycle;->finishScan()V

    .line 133
    throw v0
.end method
