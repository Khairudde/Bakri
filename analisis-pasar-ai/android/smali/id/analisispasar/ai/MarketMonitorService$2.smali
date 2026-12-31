.class Lid/analisispasar/ai/MarketMonitorService$2;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "MarketMonitorService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/analisispasar/ai/MarketMonitorService;->registerNetworkCallback()V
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

    .line 294
    iput-object p1, p0, Lid/analisispasar/ai/MarketMonitorService$2;->this$0:Lid/analisispasar/ai/MarketMonitorService;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .locals 1

    .line 297
    iget-object p1, p0, Lid/analisispasar/ai/MarketMonitorService$2;->this$0:Lid/analisispasar/ai/MarketMonitorService;

    invoke-virtual {p1}, Lid/analisispasar/ai/MarketMonitorService;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lid/analisispasar/ai/MarketMonitorRearm;->revive(Landroid/content/Context;Z)V

    return-void
.end method
