.class public Lid/analisispasar/ai/MarketMonitorAlarmReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MarketMonitorAlarmReceiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;
    }
.end annotation


# direct methods
.method public static synthetic $r8$lambda$5wWnSYW-v4r4suaO-e-PKZOCIlI(Lid/analisispasar/ai/MarketMonitorAlarmReceiver;Landroid/content/Context;Ljava/lang/String;Landroid/content/BroadcastReceiver$PendingResult;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver;->lambda$onReceive$0(Landroid/content/Context;Ljava/lang/String;Landroid/content/BroadcastReceiver$PendingResult;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public static handleAlarm(Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_1

    .line 20
    :cond_0
    :try_start_0
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;->scheduleNext()V

    .line 21
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;->shouldCancel()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 22
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    :try_start_1
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;->shouldCancel()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;->scheduleNext()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    return-void

    .line 25
    :cond_1
    :try_start_2
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;->shouldKeep()Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_2

    .line 27
    :try_start_3
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;->startService()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 30
    :catch_0
    :try_start_4
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;->scan()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 36
    :cond_2
    :try_start_5
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;->shouldCancel()Z

    move-result v0

    if-nez v0, :cond_4

    :goto_0
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;->scheduleNext()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_6
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;->shouldCancel()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;->scheduleNext()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    .line 39
    :catch_1
    :cond_3
    throw v0

    .line 36
    :catch_2
    :try_start_7
    invoke-interface {p0}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;->shouldCancel()Z

    move-result v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    if-nez v0, :cond_4

    goto :goto_0

    :catch_3
    :cond_4
    :goto_1
    return-void
.end method

.method private synthetic lambda$onReceive$0(Landroid/content/Context;Ljava/lang/String;Landroid/content/BroadcastReceiver$PendingResult;)V
    .locals 1

    .line 50
    :try_start_0
    new-instance v0, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$1;

    invoke-direct {v0, p0, p1, p2}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$1;-><init>(Lid/analisispasar/ai/MarketMonitorAlarmReceiver;Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver;->handleAlarm(Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 91
    invoke-virtual {p3}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p3}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 92
    throw p1
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 45
    :cond_0
    invoke-virtual {p0}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object v0

    .line 46
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    if-nez p2, :cond_1

    .line 47
    const-string p2, "id.analisispasar.ai.MARKET_MONITOR_SCAN"

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    .line 48
    :goto_0
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, p2, v0}, Lid/analisispasar/ai/MarketMonitorAlarmReceiver$$ExternalSyntheticLambda0;-><init>(Lid/analisispasar/ai/MarketMonitorAlarmReceiver;Landroid/content/Context;Ljava/lang/String;Landroid/content/BroadcastReceiver$PendingResult;)V

    const-string p1, "market-monitor-alarm"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 94
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method
