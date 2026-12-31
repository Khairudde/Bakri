.class Lid/analisispasar/ai/MarketMonitorService$1;
.super Ljava/lang/Object;
.source "MarketMonitorService.java"

# interfaces
.implements Lid/analisispasar/ai/MarketMonitorService$TaskRemovedHost;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/analisispasar/ai/MarketMonitorService;->onTaskRemoved(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/analisispasar/ai/MarketMonitorService;


# direct methods
.method constructor <init>(Lid/analisispasar/ai/MarketMonitorService;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 138
    iput-object p1, p0, Lid/analisispasar/ai/MarketMonitorService$1;->this$0:Lid/analisispasar/ai/MarketMonitorService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ensureBackup()V
    .locals 1

    .line 146
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorService$1;->this$0:Lid/analisispasar/ai/MarketMonitorService;

    invoke-static {v0}, Lid/analisispasar/ai/BootReceiver;->scheduleBackup(Landroid/content/Context;)V

    .line 147
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorService$1;->this$0:Lid/analisispasar/ai/MarketMonitorService;

    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleWatchdog(Landroid/content/Context;)V

    return-void
.end method

.method public scheduleNextScan()V
    .locals 1

    .line 152
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorService$1;->this$0:Lid/analisispasar/ai/MarketMonitorService;

    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    return-void
.end method

.method public scheduleRestart(J)V
    .locals 1

    .line 141
    iget-object v0, p0, Lid/analisispasar/ai/MarketMonitorService$1;->this$0:Lid/analisispasar/ai/MarketMonitorService;

    invoke-static {v0, p1, p2}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleRestart(Landroid/content/Context;J)V

    return-void
.end method
