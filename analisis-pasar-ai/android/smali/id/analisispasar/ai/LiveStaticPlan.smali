.class public final Lid/analisispasar/ai/LiveStaticPlan;
.super Ljava/lang/Object;
.source "LiveStaticPlan.java"


# static fields
.field private static final DRAIN_BUDGET_MS:J = 0x2932e0L

.field private static final LOCK:Ljava/lang/Object;

.field private static final QUEUE_KEY:Ljava/lang/String; = "aiPlanQueue"

.field private static cycleStartedAt:J

.field private static drainContext:Landroid/content/Context;

.field private static drainLagi:Z

.field private static draining:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 16
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    .line 17
    const-wide/16 v0, 0x0

    sput-wide v0, Lid/analisispasar/ai/LiveStaticPlan;->cycleStartedAt:J

    .line 18
    const/4 v0, 0x0

    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->draining:Z

    .line 19
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 20
    const/4 v0, 0x0

    sput-object v0, Lid/analisispasar/ai/LiveStaticPlan;->drainContext:Landroid/content/Context;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static beginCycle()V
    .registers 2

    .line 25
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lid/analisispasar/ai/LiveStaticPlan;->cycleStartedAt:J

    .line 26
    return-void
.end method

.method public static consider(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Result;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lid/analisispasar/ai/SignalEngine$Result;",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;)V"
        }
    .end annotation

    .line 36
    if-eqz p0, :cond_16

    if-eqz p1, :cond_16

    if-eqz p5, :cond_16

    invoke-virtual {p5}, Lid/analisispasar/ai/SignalEngine$Result;->actionable()Z

    move-result p6

    if-nez p6, :cond_d

    goto :goto_16

    .line 38
    :cond_d
    :try_start_d
    invoke-static/range {p0 .. p5}, Lid/analisispasar/ai/LiveStaticPlan;->enqueue(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Result;)V

    .line 39
    invoke-static {p0}, Lid/analisispasar/ai/LiveStaticPlan;->drainQueue(Landroid/content/Context;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_13} :catch_14

    .line 41
    goto :goto_15

    .line 40
    :catch_14
    move-exception p0

    .line 42
    :goto_15
    return-void

    .line 36
    :cond_16
    :goto_16
    return-void
.end method

.method public static drainQueue(Landroid/content/Context;)V
    .registers 6

    .line 45
    if-nez p0, :cond_3

    return-void

    .line 46
    :cond_3
    sget-object v0, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 47
    :try_start_6
    sput-object p0, Lid/analisispasar/ai/LiveStaticPlan;->drainContext:Landroid/content/Context;

    .line 48
    sget-boolean v1, Lid/analisispasar/ai/LiveStaticPlan;->draining:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_11

    .line 49
    sput-boolean v2, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 50
    monitor-exit v0

    return-void

    .line 52
    :cond_11
    sput-boolean v2, Lid/analisispasar/ai/LiveStaticPlan;->draining:Z

    .line 53
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_6 .. :try_end_14} :catchall_ba

    .line 55
    const/4 v0, 0x0

    :try_start_15
    sget-wide v1, Lid/analisispasar/ai/LiveStaticPlan;->cycleStartedAt:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-gtz v1, :cond_23

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sput-wide v1, Lid/analisispasar/ai/LiveStaticPlan;->cycleStartedAt:J

    .line 57
    :cond_23
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 59
    :goto_25
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lid/analisispasar/ai/LiveStaticPlan;->cycleStartedAt:J
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_2b} :catch_a1
    .catchall {:try_start_15 .. :try_end_2b} :catchall_89

    sub-long/2addr v1, v3

    const-wide/32 v3, 0x2932e0

    cmp-long v1, v1, v3

    if-lez v1, :cond_4a

    .line 71
    sget-object v1, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 72
    :try_start_36
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->draining:Z

    .line 73
    sget-boolean p0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 74
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 75
    sget-object v0, Lid/analisispasar/ai/LiveStaticPlan;->drainContext:Landroid/content/Context;

    .line 76
    monitor-exit v1
    :try_end_3f
    .catchall {:try_start_36 .. :try_end_3f} :catchall_47

    .line 77
    if-eqz p0, :cond_46

    if-eqz v0, :cond_46

    invoke-static {v0}, Lid/analisispasar/ai/LiveStaticPlan;->drainQueue(Landroid/content/Context;)V

    .line 59
    :cond_46
    return-void

    .line 76
    :catchall_47
    move-exception p0

    :try_start_48
    monitor-exit v1
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_47

    throw p0

    .line 60
    :cond_4a
    :try_start_4a
    invoke-static {p0}, Lid/analisispasar/ai/LiveStaticPlan;->peek(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v1

    .line 61
    if-nez v1, :cond_68

    .line 66
    sget-boolean v1, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_52} :catch_a1
    .catchall {:try_start_4a .. :try_end_52} :catchall_89

    if-nez v1, :cond_23

    .line 71
    sget-object v1, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 72
    :try_start_57
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->draining:Z

    .line 73
    sget-boolean p0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 74
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 75
    sget-object v0, Lid/analisispasar/ai/LiveStaticPlan;->drainContext:Landroid/content/Context;

    .line 76
    monitor-exit v1

    .line 77
    if-eqz p0, :cond_b5

    if-eqz v0, :cond_b5

    goto :goto_b2

    .line 76
    :catchall_65
    move-exception p0

    monitor-exit v1
    :try_end_67
    .catchall {:try_start_57 .. :try_end_67} :catchall_65

    throw p0

    .line 62
    :cond_68
    :try_start_68
    invoke-static {p0, v1}, Lid/analisispasar/ai/LiveStaticPlan;->process(Landroid/content/Context;Lorg/json/JSONObject;)Z

    move-result v2
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_6c} :catch_a1
    .catchall {:try_start_68 .. :try_end_6c} :catchall_89

    .line 63
    if-nez v2, :cond_85

    .line 71
    sget-object v2, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 72
    :try_start_71
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->draining:Z

    .line 73
    sget-boolean p0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 74
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 75
    sget-object v0, Lid/analisispasar/ai/LiveStaticPlan;->drainContext:Landroid/content/Context;

    .line 76
    monitor-exit v2
    :try_end_7a
    .catchall {:try_start_71 .. :try_end_7a} :catchall_82

    .line 77
    if-eqz p0, :cond_81

    if-eqz v0, :cond_81

    invoke-static {v0}, Lid/analisispasar/ai/LiveStaticPlan;->drainQueue(Landroid/content/Context;)V

    .line 63
    :cond_81
    return-void

    .line 76
    :catchall_82
    move-exception p0

    :try_start_83
    monitor-exit v2
    :try_end_84
    .catchall {:try_start_83 .. :try_end_84} :catchall_82

    throw p0

    .line 64
    :cond_85
    :try_start_85
    invoke-static {p0, v1}, Lid/analisispasar/ai/LiveStaticPlan;->removeHead(Landroid/content/Context;Lorg/json/JSONObject;)V
    :try_end_88
    .catch Ljava/lang/Exception; {:try_start_85 .. :try_end_88} :catch_a1
    .catchall {:try_start_85 .. :try_end_88} :catchall_89

    .line 65
    goto :goto_25

    .line 69
    :catchall_89
    move-exception p0

    .line 71
    sget-object v1, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 72
    :try_start_8d
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->draining:Z

    .line 73
    sget-boolean v2, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 74
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 75
    sget-object v0, Lid/analisispasar/ai/LiveStaticPlan;->drainContext:Landroid/content/Context;

    .line 76
    monitor-exit v1
    :try_end_96
    .catchall {:try_start_8d .. :try_end_96} :catchall_9e

    .line 77
    if-eqz v2, :cond_9d

    if-eqz v0, :cond_9d

    invoke-static {v0}, Lid/analisispasar/ai/LiveStaticPlan;->drainQueue(Landroid/content/Context;)V

    .line 78
    :cond_9d
    throw p0

    .line 76
    :catchall_9e
    move-exception p0

    :try_start_9f
    monitor-exit v1
    :try_end_a0
    .catchall {:try_start_9f .. :try_end_a0} :catchall_9e

    throw p0

    .line 67
    :catch_a1
    move-exception p0

    .line 71
    sget-object p0, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 72
    :try_start_a5
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->draining:Z

    .line 73
    sget-boolean v1, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 74
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 75
    sget-object v0, Lid/analisispasar/ai/LiveStaticPlan;->drainContext:Landroid/content/Context;

    .line 76
    monitor-exit p0
    :try_end_ae
    .catchall {:try_start_a5 .. :try_end_ae} :catchall_b7

    .line 77
    if-eqz v1, :cond_b5

    if-eqz v0, :cond_b5

    :goto_b2
    invoke-static {v0}, Lid/analisispasar/ai/LiveStaticPlan;->drainQueue(Landroid/content/Context;)V

    .line 78
    :cond_b5
    nop

    .line 79
    return-void

    .line 76
    :catchall_b7
    move-exception v0

    :try_start_b8
    monitor-exit p0
    :try_end_b9
    .catchall {:try_start_b8 .. :try_end_b9} :catchall_b7

    throw v0

    .line 53
    :catchall_ba
    move-exception p0

    :try_start_bb
    monitor-exit v0
    :try_end_bc
    .catchall {:try_start_bb .. :try_end_bc} :catchall_ba

    throw p0
.end method

.method private static enqueue(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Result;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 88
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 89
    invoke-static {v0, p3, p4, p2}, Lid/analisispasar/ai/LockedPlanMethods;->planKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 90
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 91
    const-string v2, "key"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 92
    const-string v2, "asset"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 93
    const-string p1, "method"

    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 94
    const-string p1, "exchange"

    invoke-virtual {v1, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 95
    const-string p1, "marketType"

    invoke-virtual {v1, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 96
    const-string p1, "livePrice"

    iget-wide p2, p5, Lid/analisispasar/ai/SignalEngine$Result;->price:D

    invoke-virtual {v1, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 97
    const-string p1, "liveBias"

    iget-object p2, p5, Lid/analisispasar/ai/SignalEngine$Result;->bias:Ljava/lang/String;

    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 98
    const-string p1, "liveStop"

    iget-wide p2, p5, Lid/analisispasar/ai/SignalEngine$Result;->stopLoss:D

    invoke-virtual {v1, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 99
    const-string p1, "liveTakeProfit1"

    iget-wide p2, p5, Lid/analisispasar/ai/SignalEngine$Result;->takeProfit1:D

    invoke-virtual {v1, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 100
    const-string p1, "liveEntry"

    iget-wide p2, p5, Lid/analisispasar/ai/SignalEngine$Result;->entry:D

    invoke-virtual {v1, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 101
    const-string p1, "queuedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    invoke-virtual {v1, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 102
    sget-object p1, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter p1

    .line 103
    :try_start_57
    invoke-static {p0}, Lid/analisispasar/ai/LiveStaticPlan;->loadQueue(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object p2

    .line 104
    new-instance p3, Lorg/json/JSONArray;

    invoke-direct {p3}, Lorg/json/JSONArray;-><init>()V

    .line 105
    const/4 p4, 0x0

    :goto_61
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result p5

    if-ge p4, p5, :cond_81

    .line 106
    invoke-virtual {p2, p4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p5

    .line 107
    if-nez p5, :cond_6e

    goto :goto_7e

    .line 108
    :cond_6e
    const-string v2, "key"

    invoke-virtual {p5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7b

    goto :goto_7e

    .line 109
    :cond_7b
    invoke-virtual {p3, p5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 105
    :goto_7e
    add-int/lit8 p4, p4, 0x1

    goto :goto_61

    .line 111
    :cond_81
    invoke-virtual {p3, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 112
    invoke-static {p0, p3}, Lid/analisispasar/ai/LiveStaticPlan;->saveQueue(Landroid/content/Context;Lorg/json/JSONArray;)V

    .line 113
    monitor-exit p1

    .line 114
    return-void

    .line 113
    :catchall_89
    move-exception p0

    monitor-exit p1
    :try_end_8b
    .catchall {:try_start_57 .. :try_end_8b} :catchall_89

    throw p0
.end method

.method private static fetch(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;)",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .line 229
    :try_start_0
    invoke-static {p0, p1, p2}, Lid/analisispasar/ai/MarketScanner;->loadCandles(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 230
    if-eqz p0, :cond_e

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_f

    const/4 p2, 0x2

    if-lt p1, p2, :cond_e

    return-object p0

    .line 232
    :cond_e
    goto :goto_10

    .line 231
    :catch_f
    move-exception p0

    .line 233
    :goto_10
    return-object p3
.end method

.method private static loadQueue(Landroid/content/Context;)Lorg/json/JSONArray;
    .registers 3

    .line 211
    :try_start_0
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "aiPlanQueue"

    const-string v1, "[]"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 212
    if-eqz p0, :cond_1f

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_1f

    .line 213
    :cond_19
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 212
    :cond_1f
    :goto_1f
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_24} :catch_25

    return-object p0

    .line 214
    :catch_25
    move-exception p0

    .line 215
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0
.end method

.method private static peek(Landroid/content/Context;)Lorg/json/JSONObject;
    .registers 3

    .line 117
    sget-object v0, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 118
    :try_start_3
    invoke-static {p0}, Lid/analisispasar/ai/LiveStaticPlan;->loadQueue(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object p0

    .line 119
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_f

    const/4 p0, 0x0

    goto :goto_14

    :cond_f
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    :goto_14
    monitor-exit v0

    return-object p0

    .line 120
    :catchall_16
    move-exception p0

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p0
.end method

.method private static process(Landroid/content/Context;Lorg/json/JSONObject;)Z
    .registers 35

    .line 148
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "liveEntry"

    const-string v3, "liveTakeProfit1"

    const-string v4, "liveStop"

    const-string v5, "liveBias"

    const-string v6, "livePrice"

    const-string v7, "15m"

    const-string v8, "decimals"

    const-string v9, "hold"

    const-string v10, "symbol"

    const-string v11, "marketType"

    const-string v12, "exchange"

    :try_start_1a
    const-string v14, "asset"

    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    .line 149
    const/4 v15, 0x1

    if-nez v14, :cond_24

    return v15

    .line 150
    :cond_24
    const-string v13, "method"

    invoke-virtual {v1, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 151
    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 152
    move-object/from16 v26, v2

    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 153
    move-object/from16 v27, v3

    const-string v3, "id"

    invoke-virtual {v14, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 154
    move-object/from16 v28, v4

    const-string v4, "key"

    move-object/from16 v29, v5

    invoke-static {v3, v15, v2, v13}, Lid/analisispasar/ai/LockedPlanMethods;->planKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 155
    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/MarketMonitorStore;->loadLockedPlans(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v5

    .line 156
    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 157
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v21

    .line 158
    if-eqz v1, :cond_88

    .line 159
    move-object/from16 v30, v4

    const-string v4, "status"

    move-object/from16 v31, v5

    const-string v5, ""

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 160
    const-string v5, "expiresAt"

    move-object/from16 v32, v6

    move-object/from16 v16, v7

    const-wide/16 v6, 0x0

    invoke-virtual {v1, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 161
    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7c

    cmp-long v1, v5, v21

    if-lez v1, :cond_7c

    const/4 v0, 0x1

    return v0

    .line 162
    :cond_7c
    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_90

    cmp-long v1, v5, v21

    if-lez v1, :cond_90

    const/4 v0, 0x1

    return v0

    .line 158
    :cond_88
    move-object/from16 v30, v4

    move-object/from16 v31, v5

    move-object/from16 v32, v6

    move-object/from16 v16, v7

    .line 165
    :cond_90
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 166
    const-string v4, "assetId"

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 167
    invoke-virtual {v14, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v3}, Lid/analisispasar/ai/McpCoinAssist;->namaKoin(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v10, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 168
    invoke-virtual {v1, v12, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 169
    invoke-virtual {v1, v11, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 170
    const/4 v2, 0x2

    invoke-virtual {v14, v8, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 171
    const-string v2, "priceOffset"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 173
    invoke-static {v13}, Lid/analisispasar/ai/LockedPlanMethods;->entryTimeframe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 174
    nop

    .line 175
    const/4 v3, 0x0

    invoke-static {v0, v14, v2, v3}, Lid/analisispasar/ai/LiveStaticPlan;->fetch(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    .line 176
    nop

    .line 177
    const-string v5, "scalping"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e4

    if-eqz v4, :cond_d6

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    const/16 v6, 0x23

    if-ge v5, v6, :cond_e4

    .line 178
    :cond_d6
    move-object/from16 v2, v16

    invoke-static {v0, v14, v2, v3}, Lid/analisispasar/ai/LiveStaticPlan;->fetch(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    .line 179
    nop

    .line 180
    const-string v5, "Data M5 tidak tersedia; entry memakai M15."

    move-object/from16 v19, v2

    move-object/from16 v20, v5

    goto :goto_e8

    .line 182
    :cond_e4
    move-object/from16 v19, v2

    move-object/from16 v20, v3

    :goto_e8
    invoke-static {v13}, Lid/analisispasar/ai/LockedPlanMethods;->confirmTimeframe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v14, v2, v4}, Lid/analisispasar/ai/LiveStaticPlan;->fetch(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 183
    invoke-static {v13}, Lid/analisispasar/ai/LockedPlanMethods;->trendTimeframe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v14, v5, v4}, Lid/analisispasar/ai/LiveStaticPlan;->fetch(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    .line 184
    invoke-static {v13, v4, v2, v5}, Lid/analisispasar/ai/LockedPlanMethodEngine;->decide(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;)Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;

    move-result-object v17

    .line 185
    if-eqz v4, :cond_113

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_113

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lid/analisispasar/ai/SignalEngine$Candle;

    move-object/from16 v25, v2

    goto :goto_115

    :cond_113
    move-object/from16 v25, v3

    .line 186
    :goto_115
    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v16, v1

    move-object/from16 v18, v13

    invoke-static/range {v16 .. v25}, Lid/analisispasar/ai/LockedPlanMethodEngine;->toPlan(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Candle;)Lorg/json/JSONObject;

    move-result-object v1

    .line 187
    move-object/from16 v2, p1

    move-object/from16 v3, v32

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-virtual {v1, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 188
    move-object/from16 v3, v29

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 189
    move-object/from16 v3, v28

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-virtual {v1, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 190
    move-object/from16 v3, v27

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-virtual {v1, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 191
    move-object/from16 v3, v26

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-virtual {v1, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 193
    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/AiPlanGate;->bind(Landroid/content/Context;)V
    :try_end_153
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_153} :catch_171

    .line 196
    :try_start_153
    invoke-static {v1, v4}, Lid/analisispasar/ai/AiPlanGate;->reviewSignal(Lorg/json/JSONObject;Ljava/util/List;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_157
    .catchall {:try_start_153 .. :try_end_157} :catchall_16b

    .line 198
    :try_start_157
    invoke-static {}, Lid/analisispasar/ai/AiPlanGate;->unbind()V

    .line 199
    nop

    .line 200
    if-nez v1, :cond_15f

    const/4 v1, 0x0

    return v1

    .line 201
    :cond_15f
    move-object/from16 v2, v30

    move-object/from16 v3, v31

    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 202
    invoke-static {v0, v3}, Lid/analisispasar/ai/MarketMonitorStore;->saveLockedPlans(Landroid/content/Context;Lorg/json/JSONObject;)Z

    .line 203
    const/4 v0, 0x1

    return v0

    .line 198
    :catchall_16b
    move-exception v0

    move-object v1, v0

    invoke-static {}, Lid/analisispasar/ai/AiPlanGate;->unbind()V

    .line 199
    throw v1
    :try_end_171
    .catch Ljava/lang/Exception; {:try_start_157 .. :try_end_171} :catch_171

    .line 204
    :catch_171
    move-exception v0

    .line 205
    const/4 v1, 0x0

    return v1
.end method

.method private static removeHead(Landroid/content/Context;Lorg/json/JSONObject;)V
    .registers 14

    .line 124
    if-nez p1, :cond_3

    return-void

    .line 125
    :cond_3
    const-string v0, "key"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 126
    const-string v1, "queuedAt"

    const-wide/16 v2, 0x0

    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 127
    sget-object p1, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter p1

    .line 128
    :try_start_14
    invoke-static {p0}, Lid/analisispasar/ai/LiveStaticPlan;->loadQueue(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v1

    .line 129
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    .line 130
    nop

    .line 131
    const/4 v7, 0x0

    move v8, v7

    :goto_20
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v7, v9, :cond_4e

    .line 132
    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 133
    if-nez v9, :cond_2d

    goto :goto_4b

    .line 134
    :cond_2d
    if-nez v8, :cond_48

    const-string v10, "key"

    .line 135
    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_48

    const-string v10, "queuedAt"

    .line 136
    invoke-virtual {v9, v10, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    cmp-long v10, v4, v10

    if-nez v10, :cond_48

    .line 137
    nop

    .line 138
    const/4 v8, 0x1

    goto :goto_4b

    .line 140
    :cond_48
    invoke-virtual {v6, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 131
    :goto_4b
    add-int/lit8 v7, v7, 0x1

    goto :goto_20

    .line 142
    :cond_4e
    invoke-static {p0, v6}, Lid/analisispasar/ai/LiveStaticPlan;->saveQueue(Landroid/content/Context;Lorg/json/JSONArray;)V

    .line 143
    monitor-exit p1

    .line 144
    return-void

    .line 143
    :catchall_53
    move-exception p0

    monitor-exit p1
    :try_end_55
    .catchall {:try_start_14 .. :try_end_55} :catchall_53

    throw p0
.end method

.method private static saveQueue(Landroid/content/Context;Lorg/json/JSONArray;)V
    .registers 3

    .line 220
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-nez p1, :cond_d

    const-string p1, "[]"

    goto :goto_11

    :cond_d
    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_11
    const-string v0, "aiPlanQueue"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 221
    return-void
.end method
