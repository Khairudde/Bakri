.class public final Lid/analisispasar/ai/MarketMonitorAlarms;
.super Ljava/lang/Object;
.source "MarketMonitorAlarms.java"


# static fields
.field public static final ACTION_RESTART:Ljava/lang/String; = "id.analisispasar.ai.MARKET_MONITOR_RESTART"

.field public static final ACTION_SCAN:Ljava/lang/String; = "id.analisispasar.ai.MARKET_MONITOR_SCAN"

.field public static final ACTION_WATCHDOG:Ljava/lang/String; = "id.analisispasar.ai.MARKET_MONITOR_WATCHDOG"

.field private static final REQUEST_CODE:I = 0x96b

.field private static final RESTART_REQUEST_CODE:I = 0x96c

.field public static final RUNNING_STALE_MS:J = 0x3a980L

.field public static final SCAN_DEADLINE_MS:J = 0x2bf20L

.field public static final SCAN_INTERVAL_MS:J = 0x1d4c0L

.field public static final TASK_RESTART_DELAY_MS:J = 0x1f40L

.field public static final WAKE_LOCK_TAG:Ljava/lang/String; = "id.analisispasar.ai:MarketMonitorScan"

.field public static final WAKE_LOCK_TIMEOUT_MS:J = 0x33450L

.field public static final WATCHDOG_INTERVAL_MS:J = 0xdbba0L

.field private static final WATCHDOG_REQUEST_CODE:I = 0x96d


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static alarmMode(IZ)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x17

    if-ge p0, v0, :cond_0

    .line 33
    const-string p0, "wakeup"

    return-object p0

    .line 34
    :cond_0
    invoke-static {p0, p1}, Lid/analisispasar/ai/MarketMonitorAlarms;->shouldUseExactAlarm(IZ)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "exact_while_idle"

    return-object p0

    :cond_1
    const-string p0, "while_idle"

    return-object p0
.end method

.method private static arm(Landroid/content/Context;Landroid/app/PendingIntent;JJ)V
    .locals 6

    .line 126
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Landroid/app/AlarmManager;

    if-nez v0, :cond_0

    goto :goto_1

    .line 129
    :cond_0
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt p0, v1, :cond_1

    .line 131
    :try_start_0
    invoke-virtual {v0}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    .line 136
    :goto_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v1, p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->alarmMode(IZ)Ljava/lang/String;

    move-result-object p0

    .line 138
    :try_start_1
    const-string v1, "exact_while_idle"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_2

    .line 139
    invoke-virtual {v0, v2, p2, p3, p1}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    goto :goto_1

    .line 142
    :cond_2
    const-string v1, "while_idle"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 143
    invoke-virtual {v0, v2, p2, p3, p1}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    goto :goto_1

    .line 146
    :cond_3
    invoke-virtual {v0, v2, p2, p3, p1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    .line 148
    invoke-static/range {v0 .. v5}, Lid/analisispasar/ai/MarketMonitorAlarms;->fallbackArm(Landroid/app/AlarmManager;Landroid/app/PendingIntent;JJ)V

    :goto_1
    return-void
.end method

.method private static broadcast(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;
    .locals 2

    .line 114
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lid/analisispasar/ai/MarketMonitorAlarmReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 115
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 116
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p1, 0xc000000

    .line 117
    invoke-static {p0, p2, v0, p1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method public static cancel(Landroid/content/Context;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    .line 82
    :cond_0
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    if-nez v0, :cond_1

    goto :goto_0

    .line 85
    :cond_1
    :try_start_0
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->pendingIntent(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 86
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->restartIntent(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 87
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->watchdogIntent(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method private static cancelWatchdog(Landroid/content/Context;)V
    .locals 1

    .line 105
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    if-nez v0, :cond_0

    goto :goto_0

    .line 108
    :cond_0
    :try_start_0
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->watchdogIntent(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method private static fallbackArm(Landroid/app/AlarmManager;Landroid/app/PendingIntent;JJ)V
    .locals 4

    .line 155
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    invoke-static {v2, v3, p4, p5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p4

    add-long/2addr v0, p4

    .line 156
    new-instance p4, Landroid/app/AlarmManager$AlarmClockInfo;

    invoke-direct {p4, v0, v1, p1}, Landroid/app/AlarmManager$AlarmClockInfo;-><init>(JLandroid/app/PendingIntent;)V

    invoke-virtual {p0, p4, p1}, Landroid/app/AlarmManager;->setAlarmClock(Landroid/app/AlarmManager$AlarmClockInfo;Landroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/4 p4, 0x2

    .line 163
    :try_start_1
    invoke-virtual {p0, p4, p2, p3, p1}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method

.method public static nextTriggerElapsed(J)J
    .locals 2

    const-wide/32 v0, 0x1d4c0

    add-long/2addr p0, v0

    return-wide p0
.end method

.method static pendingIntent(Landroid/content/Context;)Landroid/app/PendingIntent;
    .locals 2

    .line 93
    const-string v0, "id.analisispasar.ai.MARKET_MONITOR_SCAN"

    const/16 v1, 0x96b

    invoke-static {p0, v0, v1}, Lid/analisispasar/ai/MarketMonitorAlarms;->broadcast(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method static restartIntent(Landroid/content/Context;)Landroid/app/PendingIntent;
    .locals 2

    .line 97
    const-string v0, "id.analisispasar.ai.MARKET_MONITOR_RESTART"

    const/16 v1, 0x96c

    invoke-static {p0, v0, v1}, Lid/analisispasar/ai/MarketMonitorAlarms;->broadcast(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method public static scheduleNext(Landroid/content/Context;)V
    .locals 7

    if-nez p0, :cond_0

    goto :goto_0

    .line 43
    :cond_0
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->migrateIfNeeded(Landroid/content/Context;)V

    .line 44
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldCancelAlarms(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 45
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->cancel(Landroid/content/Context;)V

    return-void

    .line 48
    :cond_1
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    :goto_0
    return-void

    .line 49
    :cond_2
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->pendingIntent(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lid/analisispasar/ai/MarketMonitorAlarms;->nextTriggerElapsed(J)J

    move-result-wide v3

    const-wide/32 v5, 0x1d4c0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lid/analisispasar/ai/MarketMonitorAlarms;->arm(Landroid/content/Context;Landroid/app/PendingIntent;JJ)V

    return-void
.end method

.method public static scheduleRestart(Landroid/content/Context;J)V
    .locals 7

    if-nez p0, :cond_0

    goto :goto_0

    .line 54
    :cond_0
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldCancelAlarms(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 55
    :cond_1
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    :goto_0
    return-void

    .line 56
    :cond_2
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->restartIntent(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v3, 0x3e8

    invoke-static {v3, v4, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    add-long/2addr v3, v0

    move-object v1, p0

    move-wide v5, p1

    invoke-static/range {v1 .. v6}, Lid/analisispasar/ai/MarketMonitorAlarms;->arm(Landroid/content/Context;Landroid/app/PendingIntent;JJ)V

    return-void
.end method

.method public static scheduleWatchdog(Landroid/content/Context;)V
    .locals 8

    if-nez p0, :cond_0

    goto :goto_0

    .line 61
    :cond_0
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldCancelAlarms(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 62
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->cancelWatchdog(Landroid/content/Context;)V

    return-void

    .line 65
    :cond_1
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 66
    :cond_2
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/app/AlarmManager;

    if-nez v1, :cond_3

    goto :goto_0

    .line 71
    :cond_3
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/32 v4, 0xdbba0

    add-long v3, v2, v4

    .line 73
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->watchdogIntent(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object v7

    const/4 v2, 0x2

    const-wide/32 v5, 0xdbba0

    .line 69
    invoke-virtual/range {v1 .. v7}, Landroid/app/AlarmManager;->setInexactRepeating(IJJLandroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method public static shouldUseExactAlarm(IZ)Z
    .locals 1

    const/16 v0, 0x1f

    if-lt p0, v0, :cond_0

    return p1

    :cond_0
    const/16 p1, 0x17

    if-lt p0, p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static watchdogIntent(Landroid/content/Context;)Landroid/app/PendingIntent;
    .locals 2

    .line 101
    const-string v0, "id.analisispasar.ai.MARKET_MONITOR_WATCHDOG"

    const/16 v1, 0x96d

    invoke-static {p0, v0, v1}, Lid/analisispasar/ai/MarketMonitorAlarms;->broadcast(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method
