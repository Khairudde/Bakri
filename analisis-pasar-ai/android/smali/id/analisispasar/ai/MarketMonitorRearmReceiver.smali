.class public Lid/analisispasar/ai/MarketMonitorRearmReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MarketMonitorRearmReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method static synthetic lambda$onReceive$0(Landroid/content/Context;ZLandroid/content/BroadcastReceiver$PendingResult;)V
    .locals 0

    .line 18
    :try_start_0
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V

    .line 19
    invoke-static {p0, p1}, Lid/analisispasar/ai/MarketMonitorRearm;->revive(Landroid/content/Context;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    invoke-virtual {p2}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    return-void

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 22
    :catch_0
    :try_start_1
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->scheduleNext(Landroid/content/Context;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 26
    :goto_0
    invoke-virtual {p2}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 27
    throw p0

    .line 26
    :catch_1
    :goto_1
    invoke-virtual {p2}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    .line 11
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    .line 12
    invoke-static {p2}, Lid/analisispasar/ai/MarketMonitorRearm;->handles(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 13
    :cond_1
    invoke-virtual {p0}, Lid/analisispasar/ai/MarketMonitorRearmReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object v0

    .line 14
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 15
    invoke-static {p2}, Lid/analisispasar/ai/MarketMonitorRearm;->shouldScanImmediately(Ljava/lang/String;)Z

    move-result p2

    .line 16
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lid/analisispasar/ai/MarketMonitorRearmReceiver$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, p2, v0}, Lid/analisispasar/ai/MarketMonitorRearmReceiver$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;ZLandroid/content/BroadcastReceiver$PendingResult;)V

    const-string p1, "market-monitor-rearm"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 29
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_2
    :goto_0
    return-void
.end method
