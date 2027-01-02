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

.field public static final SCAN_DEADLINE_MS:J = 0x2932e0L

.field public static final SCAN_INTERVAL_MS:J = 0x1d4c0L

.field public static final TASK_RESTART_DELAY_MS:J = 0x1f40L

.field public static final WAKE_LOCK_TAG:Ljava/lang/String; = "id.analisispasar.ai:MarketMonitorScan"

.field public static final WAKE_LOCK_TIMEOUT_MS:J = 0x2932e0L

.field public static final WATCHDOG_INTERVAL_MS:J = 0xdbba0L

.field private static final WATCHDOG_REQUEST_CODE:I = 0x96d


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    return-void
.end method

.method public static alarmMode(IZ)Ljava/lang/String;
    .registers 3

    .line 39
    const/16 v0, 0x17

    if-ge p0, v0, :cond_7

    .line 40
    const-string p0, "wakeup"

    return-object p0

    .line 42
    :cond_7
    invoke-static {p0, p1}, Lid/analisispasar/ai/MarketMonitorAlarms;->shouldUseExactAlarm(IZ)Z

    move-result p0

    if-eqz p0, :cond_10

    const-string p0, "exact_while_idle"

    goto :goto_12

    :cond_10
    const-string p0, "while_idle"

    :goto_12
    return-object p0
.end method

.method private static arm(Landroid/content/Context;Landroid/app/PendingIntent;JJ)V
    .registers 12

    .line 124
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Landroid/app/AlarmManager;

    .line 125
    if-nez v0, :cond_c

    .line 126
    return-void

    .line 128
    :cond_c
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt p0, v1, :cond_1b

    .line 130
    :try_start_12
    invoke-virtual {v0}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result p0
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_16} :catch_17

    .line 133
    goto :goto_1c

    .line 131
    :catch_17
    move-exception p0

    .line 132
    nop

    .line 133
    const/4 p0, 0x0

    goto :goto_1c

    .line 135
    :cond_1b
    const/4 p0, 0x1

    .line 137
    :goto_1c
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v1, p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->alarmMode(IZ)Ljava/lang/String;

    move-result-object p0

    .line 139
    :try_start_22
    const-string v1, "exact_while_idle"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_2f

    .line 140
    invoke-virtual {v0, v2, p2, p3, p1}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    goto :goto_3e

    .line 141
    :cond_2f
    const-string v1, "while_idle"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3b

    .line 142
    invoke-virtual {v0, v2, p2, p3, p1}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    goto :goto_3e

    .line 144
    :cond_3b
    invoke-virtual {v0, v2, p2, p3, p1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_3e} :catch_3f

    .line 148
    :goto_3e
    goto :goto_46

    .line 146
    :catch_3f
    move-exception p0

    .line 147
    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-static/range {v0 .. v5}, Lid/analisispasar/ai/MarketMonitorAlarms;->fallbackArm(Landroid/app/AlarmManager;Landroid/app/PendingIntent;JJ)V

    .line 149
    :goto_46
    return-void
.end method

.method private static broadcast(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;
    .registers 5

    .line 116
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lid/analisispasar/ai/MarketMonitorAlarmReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 117
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 118
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 119
    const/high16 p1, 0xc000000

    invoke-static {p0, p2, v0, p1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method public static cancel(Landroid/content/Context;)V
    .registers 3

    .line 81
    if-eqz p0, :cond_25

    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    if-nez v0, :cond_d

    goto :goto_25

    .line 85
    :cond_d
    :try_start_d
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
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_22} :catch_23

    .line 89
    goto :goto_24

    .line 88
    :catch_23
    move-exception p0

    .line 90
    :goto_24
    return-void

    .line 82
    :cond_25
    :goto_25
    return-void
.end method

.method private static cancelWatchdog(Landroid/content/Context;)V
    .registers 2

    .line 105
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 106
    if-nez v0, :cond_b

    .line 107
    return-void

    .line 110
    :cond_b
    :try_start_b
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->watchdogIntent(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_12} :catch_13

    .line 112
    goto :goto_14

    .line 111
    :catch_13
    move-exception p0

    .line 113
    :goto_14
    return-void
.end method

.method private static fallbackArm(Landroid/app/AlarmManager;Landroid/app/PendingIntent;JJ)V
    .registers 11

    .line 153
    :try_start_0
    new-instance v0, Landroid/app/AlarmManager$AlarmClockInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    invoke-static {v3, v4, p4, p5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p4

    add-long/2addr v1, p4

    invoke-direct {v0, v1, v2, p1}, Landroid/app/AlarmManager$AlarmClockInfo;-><init>(JLandroid/app/PendingIntent;)V

    invoke-virtual {p0, v0, p1}, Landroid/app/AlarmManager;->setAlarmClock(Landroid/app/AlarmManager$AlarmClockInfo;Landroid/app/PendingIntent;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_13} :catch_14

    .line 159
    goto :goto_1b

    .line 154
    :catch_14
    move-exception p4

    .line 156
    const/4 p4, 0x2

    :try_start_16
    invoke-virtual {p0, p4, p2, p3, p1}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_19} :catch_1a

    .line 158
    goto :goto_1b

    .line 157
    :catch_1a
    move-exception p0

    .line 160
    :goto_1b
    return-void
.end method

.method public static nextTriggerElapsed(J)J
    .registers 4

    .line 28
    const-wide/32 v0, 0x1d4c0

    add-long/2addr p0, v0

    return-wide p0
.end method

.method static pendingIntent(Landroid/content/Context;)Landroid/app/PendingIntent;
    .registers 3

    .line 93
    const-string v0, "id.analisispasar.ai.MARKET_MONITOR_SCAN"

    const/16 v1, 0x96b

    invoke-static {p0, v0, v1}, Lid/analisispasar/ai/MarketMonitorAlarms;->broadcast(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method static restartIntent(Landroid/content/Context;)Landroid/app/PendingIntent;
    .registers 3

    .line 97
    const-string v0, "id.analisispasar.ai.MARKET_MONITOR_RESTART"

    const/16 v1, 0x96c

    invoke-static {p0, v0, v1}, Lid/analisispasar/ai/MarketMonitorAlarms;->broadcast(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method public static scheduleNext(Landroid/content/Context;)V
    .registers 8

    .line 46
    if-nez p0, :cond_3

    .line 47
    return-void

    .line 49
    :cond_3
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->migrateIfNeeded(Landroid/content/Context;)V

    .line 50
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldCancelAlarms(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 51
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->cancel(Landroid/content/Context;)V

    goto :goto_29

    .line 52
    :cond_10
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 53
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->pendingIntent(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lid/analisispasar/ai/MarketMonitorAlarms;->nextTriggerElapsed(J)J

    move-result-wide v3

    const-wide/32 v5, 0x1d4c0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lid/analisispasar/ai/MarketMonitorAlarms;->arm(Landroid/content/Context;Landroid/app/PendingIntent;JJ)V

    .line 55
    :cond_29
    :goto_29
    return-void
.end method

.method public static scheduleRestart(Landroid/content/Context;J)V
    .registers 10

    .line 58
    if-eqz p0, :cond_24

    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldCancelAlarms(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_24

    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_24

    .line 61
    :cond_f
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->restartIntent(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object v2

    const-wide/16 v0, 0x3e8

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    add-long/2addr v3, v0

    move-object v1, p0

    move-wide v5, p1

    invoke-static/range {v1 .. v6}, Lid/analisispasar/ai/MarketMonitorAlarms;->arm(Landroid/content/Context;Landroid/app/PendingIntent;JJ)V

    .line 62
    return-void

    .line 59
    :cond_24
    :goto_24
    return-void
.end method

.method public static scheduleWatchdog(Landroid/content/Context;)V
    .registers 9

    .line 66
    if-nez p0, :cond_3

    .line 67
    return-void

    .line 69
    :cond_3
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldCancelAlarms(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 70
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->cancelWatchdog(Landroid/content/Context;)V

    goto :goto_30

    .line 71
    :cond_d
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_30

    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/app/AlarmManager;

    if-eqz v1, :cond_30

    .line 73
    const/4 v2, 0x2

    :try_start_1f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    const-wide/32 v5, 0xdbba0

    add-long/2addr v3, v5

    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorAlarms;->watchdogIntent(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object v7

    invoke-virtual/range {v1 .. v7}, Landroid/app/AlarmManager;->setInexactRepeating(IJJLandroid/app/PendingIntent;)V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_2e} :catch_2f

    .line 75
    goto :goto_30

    .line 74
    :catch_2f
    move-exception p0

    .line 77
    :cond_30
    :goto_30
    return-void
.end method

.method public static shouldUseExactAlarm(IZ)Z
    .registers 3

    .line 32
    const/16 v0, 0x1f

    if-lt p0, v0, :cond_5

    goto :goto_c

    :cond_5
    const/16 p1, 0x17

    if-lt p0, p1, :cond_b

    const/4 p1, 0x1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    return p1
.end method

.method static watchdogIntent(Landroid/content/Context;)Landroid/app/PendingIntent;
    .registers 3

    .line 101
    const-string v0, "id.analisispasar.ai.MARKET_MONITOR_WATCHDOG"

    const/16 v1, 0x96d

    invoke-static {p0, v0, v1}, Lid/analisispasar/ai/MarketMonitorAlarms;->broadcast(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method
