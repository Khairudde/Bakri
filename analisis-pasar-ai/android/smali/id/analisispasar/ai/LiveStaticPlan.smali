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
    .registers 8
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
    if-eqz p0, :cond_19

    if-eqz p1, :cond_19

    if-eqz p5, :cond_19

    invoke-virtual {p5}, Lid/analisispasar/ai/SignalEngine$Result;->actionable()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_19

    .line 38
    :cond_d
    :try_start_d
    invoke-static/range {p0 .. p6}, Lid/analisispasar/ai/TitipMcpJarak;->segera(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Result;Ljava/util/List;)V

    .line 39
    invoke-static/range {p0 .. p5}, Lid/analisispasar/ai/LiveStaticPlan;->enqueue(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Result;)V

    .line 40
    invoke-static {p0}, Lid/analisispasar/ai/LiveStaticPlan;->drainQueue(Landroid/content/Context;)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_16} :catch_17

    .line 42
    goto :goto_18

    .line 41
    :catch_17
    move-exception p0

    .line 43
    :goto_18
    return-void

    .line 36
    :cond_19
    :goto_19
    return-void
.end method

.method public static drainQueue(Landroid/content/Context;)V
    .registers 6

    .line 46
    if-nez p0, :cond_3

    return-void

    .line 48
    :cond_3
    :try_start_3
    invoke-static {p0}, Lid/analisispasar/ai/PendampingRencana;->terima(Landroid/content/Context;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_6} :catch_7

    .line 50
    goto :goto_8

    .line 49
    :catch_7
    move-exception v0

    .line 51
    :goto_8
    sget-object v0, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 52
    :try_start_b
    sput-object p0, Lid/analisispasar/ai/LiveStaticPlan;->drainContext:Landroid/content/Context;

    .line 53
    sget-boolean v1, Lid/analisispasar/ai/LiveStaticPlan;->draining:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_16

    .line 54
    sput-boolean v2, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 55
    monitor-exit v0

    return-void

    .line 57
    :cond_16
    sput-boolean v2, Lid/analisispasar/ai/LiveStaticPlan;->draining:Z

    .line 58
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_b .. :try_end_19} :catchall_bf

    .line 60
    const/4 v0, 0x0

    :try_start_1a
    sget-wide v1, Lid/analisispasar/ai/LiveStaticPlan;->cycleStartedAt:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-gtz v1, :cond_28

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sput-wide v1, Lid/analisispasar/ai/LiveStaticPlan;->cycleStartedAt:J

    .line 62
    :cond_28
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 64
    :goto_2a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lid/analisispasar/ai/LiveStaticPlan;->cycleStartedAt:J
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_30} :catch_a6
    .catchall {:try_start_1a .. :try_end_30} :catchall_8e

    sub-long/2addr v1, v3

    const-wide/32 v3, 0x2932e0

    cmp-long v1, v1, v3

    if-lez v1, :cond_4f

    .line 76
    sget-object v1, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 77
    :try_start_3b
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->draining:Z

    .line 78
    sget-boolean p0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 79
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 80
    sget-object v0, Lid/analisispasar/ai/LiveStaticPlan;->drainContext:Landroid/content/Context;

    .line 81
    monitor-exit v1
    :try_end_44
    .catchall {:try_start_3b .. :try_end_44} :catchall_4c

    .line 82
    if-eqz p0, :cond_4b

    if-eqz v0, :cond_4b

    invoke-static {v0}, Lid/analisispasar/ai/LiveStaticPlan;->drainQueue(Landroid/content/Context;)V

    .line 64
    :cond_4b
    return-void

    .line 81
    :catchall_4c
    move-exception p0

    :try_start_4d
    monitor-exit v1
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_4c

    throw p0

    .line 65
    :cond_4f
    :try_start_4f
    invoke-static {p0}, Lid/analisispasar/ai/LiveStaticPlan;->peek(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v1

    .line 66
    if-nez v1, :cond_6d

    .line 71
    sget-boolean v1, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_4f .. :try_end_57} :catch_a6
    .catchall {:try_start_4f .. :try_end_57} :catchall_8e

    if-nez v1, :cond_28

    .line 76
    sget-object v1, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 77
    :try_start_5c
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->draining:Z

    .line 78
    sget-boolean p0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 79
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 80
    sget-object v0, Lid/analisispasar/ai/LiveStaticPlan;->drainContext:Landroid/content/Context;

    .line 81
    monitor-exit v1

    .line 82
    if-eqz p0, :cond_ba

    if-eqz v0, :cond_ba

    goto :goto_b7

    .line 81
    :catchall_6a
    move-exception p0

    monitor-exit v1
    :try_end_6c
    .catchall {:try_start_5c .. :try_end_6c} :catchall_6a

    throw p0

    .line 67
    :cond_6d
    :try_start_6d
    invoke-static {p0, v1}, Lid/analisispasar/ai/LiveStaticPlan;->process(Landroid/content/Context;Lorg/json/JSONObject;)Z

    move-result v2
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_6d .. :try_end_71} :catch_a6
    .catchall {:try_start_6d .. :try_end_71} :catchall_8e

    .line 68
    if-nez v2, :cond_8a

    .line 76
    sget-object v2, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 77
    :try_start_76
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->draining:Z

    .line 78
    sget-boolean p0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 79
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 80
    sget-object v0, Lid/analisispasar/ai/LiveStaticPlan;->drainContext:Landroid/content/Context;

    .line 81
    monitor-exit v2
    :try_end_7f
    .catchall {:try_start_76 .. :try_end_7f} :catchall_87

    .line 82
    if-eqz p0, :cond_86

    if-eqz v0, :cond_86

    invoke-static {v0}, Lid/analisispasar/ai/LiveStaticPlan;->drainQueue(Landroid/content/Context;)V

    .line 68
    :cond_86
    return-void

    .line 81
    :catchall_87
    move-exception p0

    :try_start_88
    monitor-exit v2
    :try_end_89
    .catchall {:try_start_88 .. :try_end_89} :catchall_87

    throw p0

    .line 69
    :cond_8a
    :try_start_8a
    invoke-static {p0, v1}, Lid/analisispasar/ai/LiveStaticPlan;->removeHead(Landroid/content/Context;Lorg/json/JSONObject;)V
    :try_end_8d
    .catch Ljava/lang/Exception; {:try_start_8a .. :try_end_8d} :catch_a6
    .catchall {:try_start_8a .. :try_end_8d} :catchall_8e

    .line 70
    goto :goto_2a

    .line 74
    :catchall_8e
    move-exception p0

    .line 76
    sget-object v1, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 77
    :try_start_92
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->draining:Z

    .line 78
    sget-boolean v2, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 79
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 80
    sget-object v0, Lid/analisispasar/ai/LiveStaticPlan;->drainContext:Landroid/content/Context;

    .line 81
    monitor-exit v1
    :try_end_9b
    .catchall {:try_start_92 .. :try_end_9b} :catchall_a3

    .line 82
    if-eqz v2, :cond_a2

    if-eqz v0, :cond_a2

    invoke-static {v0}, Lid/analisispasar/ai/LiveStaticPlan;->drainQueue(Landroid/content/Context;)V

    .line 83
    :cond_a2
    throw p0

    .line 81
    :catchall_a3
    move-exception p0

    :try_start_a4
    monitor-exit v1
    :try_end_a5
    .catchall {:try_start_a4 .. :try_end_a5} :catchall_a3

    throw p0

    .line 72
    :catch_a6
    move-exception p0

    .line 76
    sget-object p0, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 77
    :try_start_aa
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->draining:Z

    .line 78
    sget-boolean v1, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 79
    sput-boolean v0, Lid/analisispasar/ai/LiveStaticPlan;->drainLagi:Z

    .line 80
    sget-object v0, Lid/analisispasar/ai/LiveStaticPlan;->drainContext:Landroid/content/Context;

    .line 81
    monitor-exit p0
    :try_end_b3
    .catchall {:try_start_aa .. :try_end_b3} :catchall_bc

    .line 82
    if-eqz v1, :cond_ba

    if-eqz v0, :cond_ba

    :goto_b7
    invoke-static {v0}, Lid/analisispasar/ai/LiveStaticPlan;->drainQueue(Landroid/content/Context;)V

    .line 83
    :cond_ba
    nop

    .line 84
    return-void

    .line 81
    :catchall_bc
    move-exception v0

    :try_start_bd
    monitor-exit p0
    :try_end_be
    .catchall {:try_start_bd .. :try_end_be} :catchall_bc

    throw v0

    .line 58
    :catchall_bf
    move-exception p0

    :try_start_c0
    monitor-exit v0
    :try_end_c1
    .catchall {:try_start_c0 .. :try_end_c1} :catchall_bf

    throw p0
.end method

.method private static enqueue(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Result;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 93
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 94
    invoke-static {v0, p3, p4, p2}, Lid/analisispasar/ai/LockedPlanMethods;->planKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 95
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 96
    const-string v2, "key"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 97
    const-string v2, "asset"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 98
    const-string p1, "method"

    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 99
    const-string p1, "exchange"

    invoke-virtual {v1, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 100
    const-string p1, "marketType"

    invoke-virtual {v1, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 101
    const-string p1, "livePrice"

    iget-wide p2, p5, Lid/analisispasar/ai/SignalEngine$Result;->price:D

    invoke-virtual {v1, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 102
    const-string p1, "liveBias"

    iget-object p2, p5, Lid/analisispasar/ai/SignalEngine$Result;->bias:Ljava/lang/String;

    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 103
    const-string p1, "liveStop"

    iget-wide p2, p5, Lid/analisispasar/ai/SignalEngine$Result;->stopLoss:D

    invoke-virtual {v1, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 104
    const-string p1, "liveTakeProfit1"

    iget-wide p2, p5, Lid/analisispasar/ai/SignalEngine$Result;->takeProfit1:D

    invoke-virtual {v1, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 105
    const-string p1, "liveEntry"

    iget-wide p2, p5, Lid/analisispasar/ai/SignalEngine$Result;->entry:D

    invoke-virtual {v1, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 106
    const-string p1, "queuedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    invoke-virtual {v1, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 107
    sget-object p1, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter p1

    .line 108
    :try_start_57
    invoke-static {p0}, Lid/analisispasar/ai/LiveStaticPlan;->loadQueue(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object p2

    .line 109
    new-instance p3, Lorg/json/JSONArray;

    invoke-direct {p3}, Lorg/json/JSONArray;-><init>()V

    .line 110
    const/4 p4, 0x0

    :goto_61
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result p5

    if-ge p4, p5, :cond_81

    .line 111
    invoke-virtual {p2, p4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p5

    .line 112
    if-nez p5, :cond_6e

    goto :goto_7e

    .line 113
    :cond_6e
    const-string v2, "key"

    invoke-virtual {p5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7b

    goto :goto_7e

    .line 114
    :cond_7b
    invoke-virtual {p3, p5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 110
    :goto_7e
    add-int/lit8 p4, p4, 0x1

    goto :goto_61

    .line 116
    :cond_81
    invoke-virtual {p3, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 117
    invoke-static {p0, p3}, Lid/analisispasar/ai/LiveStaticPlan;->saveQueue(Landroid/content/Context;Lorg/json/JSONArray;)V

    .line 118
    monitor-exit p1

    .line 119
    return-void

    .line 118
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

    .line 234
    :try_start_0
    invoke-static {p0, p1, p2}, Lid/analisispasar/ai/MarketScanner;->loadCandles(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 235
    if-eqz p0, :cond_e

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_f

    const/4 p2, 0x2

    if-lt p1, p2, :cond_e

    return-object p0

    .line 237
    :cond_e
    goto :goto_10

    .line 236
    :catch_f
    move-exception p0

    .line 238
    :goto_10
    return-object p3
.end method

.method private static loadQueue(Landroid/content/Context;)Lorg/json/JSONArray;
    .registers 3

    .line 216
    :try_start_0
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "aiPlanQueue"

    const-string v1, "[]"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 217
    if-eqz p0, :cond_1f

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_1f

    .line 218
    :cond_19
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 217
    :cond_1f
    :goto_1f
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_24} :catch_25

    return-object p0

    .line 219
    :catch_25
    move-exception p0

    .line 220
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0
.end method

.method private static peek(Landroid/content/Context;)Lorg/json/JSONObject;
    .registers 3

    .line 122
    sget-object v0, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 123
    :try_start_3
    invoke-static {p0}, Lid/analisispasar/ai/LiveStaticPlan;->loadQueue(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object p0

    .line 124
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

    .line 125
    :catchall_16
    move-exception p0

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p0
.end method

.method private static process(Landroid/content/Context;Lorg/json/JSONObject;)Z
    .registers 35

    .line 153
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

    .line 154
    const/4 v15, 0x1

    if-nez v14, :cond_24

    return v15

    .line 155
    :cond_24
    const-string v13, "method"

    invoke-virtual {v1, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 156
    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 157
    move-object/from16 v26, v2

    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 158
    move-object/from16 v27, v3

    const-string v3, "id"

    invoke-virtual {v14, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 159
    move-object/from16 v28, v4

    const-string v4, "key"

    move-object/from16 v29, v5

    invoke-static {v3, v15, v2, v13}, Lid/analisispasar/ai/LockedPlanMethods;->planKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 160
    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/MarketMonitorStore;->loadLockedPlans(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v5

    .line 161
    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 162
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v21

    .line 163
    if-eqz v1, :cond_88

    .line 164
    move-object/from16 v30, v4

    const-string v4, "status"

    move-object/from16 v31, v5

    const-string v5, ""

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 165
    const-string v5, "expiresAt"

    move-object/from16 v32, v6

    move-object/from16 v16, v7

    const-wide/16 v6, 0x0

    invoke-virtual {v1, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 166
    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7c

    cmp-long v1, v5, v21

    if-lez v1, :cond_7c

    const/4 v0, 0x1

    return v0

    .line 167
    :cond_7c
    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_90

    cmp-long v1, v5, v21

    if-lez v1, :cond_90

    const/4 v0, 0x1

    return v0

    .line 163
    :cond_88
    move-object/from16 v30, v4

    move-object/from16 v31, v5

    move-object/from16 v32, v6

    move-object/from16 v16, v7

    .line 170
    :cond_90
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 171
    const-string v4, "assetId"

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 172
    invoke-virtual {v14, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v3}, Lid/analisispasar/ai/McpCoinAssist;->namaKoin(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v10, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 173
    invoke-virtual {v1, v12, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 174
    invoke-virtual {v1, v11, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 175
    const/4 v2, 0x2

    invoke-virtual {v14, v8, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 176
    const-string v2, "priceOffset"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 178
    invoke-static {v13}, Lid/analisispasar/ai/LockedPlanMethods;->entryTimeframe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 179
    nop

    .line 180
    const/4 v3, 0x0

    invoke-static {v0, v14, v2, v3}, Lid/analisispasar/ai/LiveStaticPlan;->fetch(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    .line 181
    nop

    .line 182
    const-string v5, "scalping"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e4

    if-eqz v4, :cond_d6

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    const/16 v6, 0x23

    if-ge v5, v6, :cond_e4

    .line 183
    :cond_d6
    move-object/from16 v2, v16

    invoke-static {v0, v14, v2, v3}, Lid/analisispasar/ai/LiveStaticPlan;->fetch(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    .line 184
    nop

    .line 185
    const-string v5, "Data M5 tidak tersedia; entry memakai M15."

    move-object/from16 v19, v2

    move-object/from16 v20, v5

    goto :goto_e8

    .line 187
    :cond_e4
    move-object/from16 v19, v2

    move-object/from16 v20, v3

    :goto_e8
    invoke-static {v13}, Lid/analisispasar/ai/LockedPlanMethods;->confirmTimeframe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v14, v2, v4}, Lid/analisispasar/ai/LiveStaticPlan;->fetch(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 188
    invoke-static {v13}, Lid/analisispasar/ai/LockedPlanMethods;->trendTimeframe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v14, v5, v4}, Lid/analisispasar/ai/LiveStaticPlan;->fetch(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    .line 189
    invoke-static {v13, v4, v2, v5}, Lid/analisispasar/ai/LockedPlanMethodEngine;->decide(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;)Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;

    move-result-object v17

    .line 190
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

    .line 191
    :goto_115
    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v16, v1

    move-object/from16 v18, v13

    invoke-static/range {v16 .. v25}, Lid/analisispasar/ai/LockedPlanMethodEngine;->toPlan(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Candle;)Lorg/json/JSONObject;

    move-result-object v1

    .line 192
    move-object/from16 v2, p1

    move-object/from16 v3, v32

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-virtual {v1, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 193
    move-object/from16 v3, v29

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 194
    move-object/from16 v3, v28

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-virtual {v1, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 195
    move-object/from16 v3, v27

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-virtual {v1, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 196
    move-object/from16 v3, v26

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-virtual {v1, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 198
    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/AiPlanGate;->bind(Landroid/content/Context;)V
    :try_end_153
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_153} :catch_171

    .line 201
    :try_start_153
    invoke-static {v1, v4}, Lid/analisispasar/ai/AiPlanGate;->reviewSignal(Lorg/json/JSONObject;Ljava/util/List;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_157
    .catchall {:try_start_153 .. :try_end_157} :catchall_16b

    .line 203
    :try_start_157
    invoke-static {}, Lid/analisispasar/ai/AiPlanGate;->unbind()V

    .line 204
    nop

    .line 205
    if-nez v1, :cond_15f

    const/4 v1, 0x0

    return v1

    .line 206
    :cond_15f
    move-object/from16 v2, v30

    move-object/from16 v3, v31

    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 207
    invoke-static {v0, v3}, Lid/analisispasar/ai/MarketMonitorStore;->saveLockedPlans(Landroid/content/Context;Lorg/json/JSONObject;)Z

    .line 208
    const/4 v0, 0x1

    return v0

    .line 203
    :catchall_16b
    move-exception v0

    move-object v1, v0

    invoke-static {}, Lid/analisispasar/ai/AiPlanGate;->unbind()V

    .line 204
    throw v1
    :try_end_171
    .catch Ljava/lang/Exception; {:try_start_157 .. :try_end_171} :catch_171

    .line 209
    :catch_171
    move-exception v0

    .line 210
    const/4 v1, 0x0

    return v1
.end method

.method private static removeHead(Landroid/content/Context;Lorg/json/JSONObject;)V
    .registers 14

    .line 129
    if-nez p1, :cond_3

    return-void

    .line 130
    :cond_3
    const-string v0, "key"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 131
    const-string v1, "queuedAt"

    const-wide/16 v2, 0x0

    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 132
    sget-object p1, Lid/analisispasar/ai/LiveStaticPlan;->LOCK:Ljava/lang/Object;

    monitor-enter p1

    .line 133
    :try_start_14
    invoke-static {p0}, Lid/analisispasar/ai/LiveStaticPlan;->loadQueue(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v1

    .line 134
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    .line 135
    nop

    .line 136
    const/4 v7, 0x0

    move v8, v7

    :goto_20
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v7, v9, :cond_4e

    .line 137
    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 138
    if-nez v9, :cond_2d

    goto :goto_4b

    .line 139
    :cond_2d
    if-nez v8, :cond_48

    const-string v10, "key"

    .line 140
    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_48

    const-string v10, "queuedAt"

    .line 141
    invoke-virtual {v9, v10, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    cmp-long v10, v4, v10

    if-nez v10, :cond_48

    .line 142
    nop

    .line 143
    const/4 v8, 0x1

    goto :goto_4b

    .line 145
    :cond_48
    invoke-virtual {v6, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 136
    :goto_4b
    add-int/lit8 v7, v7, 0x1

    goto :goto_20

    .line 147
    :cond_4e
    invoke-static {p0, v6}, Lid/analisispasar/ai/LiveStaticPlan;->saveQueue(Landroid/content/Context;Lorg/json/JSONArray;)V

    .line 148
    monitor-exit p1

    .line 149
    return-void

    .line 148
    :catchall_53
    move-exception p0

    monitor-exit p1
    :try_end_55
    .catchall {:try_start_14 .. :try_end_55} :catchall_53

    throw p0
.end method

.method private static saveQueue(Landroid/content/Context;Lorg/json/JSONArray;)V
    .registers 3

    .line 225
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

    .line 226
    return-void
.end method
