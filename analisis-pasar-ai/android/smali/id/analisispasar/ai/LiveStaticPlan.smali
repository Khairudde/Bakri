.class public final Lid/analisispasar/ai/LiveStaticPlan;
.super Ljava/lang/Object;
.source "LiveStaticPlan.java"


# static fields
.field private static budget:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 12
    const/4 v0, 0x3

    sput v0, Lid/analisispasar/ai/LiveStaticPlan;->budget:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static consider(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Result;Ljava/util/List;)V
    .registers 27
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

    .line 28
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v3, p2

    move-object/from16 v2, p3

    move-object/from16 v4, p4

    move-object/from16 v11, p5

    move-object/from16 v5, p6

    const-string v6, "15m"

    const-string v7, "decimals"

    const-string v8, "symbol"

    const-string v9, "hold"

    if-eqz v0, :cond_14a

    if-eqz v1, :cond_14a

    if-eqz v11, :cond_14a

    invoke-virtual/range {p5 .. p5}, Lid/analisispasar/ai/SignalEngine$Result;->actionable()Z

    move-result v10

    if-nez v10, :cond_24

    goto/16 :goto_14a

    .line 29
    :cond_24
    sget v10, Lid/analisispasar/ai/LiveStaticPlan;->budget:I

    if-gtz v10, :cond_29

    return-void

    .line 31
    :cond_29
    :try_start_29
    const-string v10, "id"

    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 32
    invoke-static {v10, v2, v4, v3}, Lid/analisispasar/ai/LockedPlanMethods;->planKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 33
    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/MarketMonitorStore;->loadLockedPlans(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v13

    .line 34
    invoke-virtual {v13, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    .line 35
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    .line 36
    if-eqz v14, :cond_6d

    .line 37
    move-object/from16 v17, v12

    const-string v12, "status"

    move-object/from16 v18, v13

    const-string v13, ""

    invoke-virtual {v14, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 38
    const-string v13, "expiresAt"

    move-object/from16 v19, v6

    const-wide/16 v5, 0x0

    invoke-virtual {v14, v13, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 39
    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_62

    cmp-long v13, v5, v15

    if-lez v13, :cond_62

    return-void

    .line 40
    :cond_62
    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_73

    cmp-long v5, v5, v15

    if-lez v5, :cond_73

    return-void

    .line 36
    :cond_6d
    move-object/from16 v19, v6

    move-object/from16 v17, v12

    move-object/from16 v18, v13

    .line 42
    :cond_73
    sget v5, Lid/analisispasar/ai/LiveStaticPlan;->budget:I

    add-int/lit8 v5, v5, -0x1

    sput v5, Lid/analisispasar/ai/LiveStaticPlan;->budget:I

    .line 43
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 44
    const-string v6, "assetId"

    invoke-virtual {v5, v6, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 45
    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 46
    const-string v6, "exchange"

    invoke-virtual {v5, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 47
    const-string v2, "marketType"

    invoke-virtual {v5, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 48
    const/4 v2, 0x2

    invoke-virtual {v1, v7, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v5, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 49
    const-string v2, "priceOffset"

    const/4 v4, 0x0

    invoke-virtual {v5, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 51
    invoke-static/range {p2 .. p2}, Lid/analisispasar/ai/LockedPlanMethods;->entryTimeframe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 52
    move-object/from16 v4, p6

    invoke-static {v0, v1, v2, v4}, Lid/analisispasar/ai/LiveStaticPlan;->fetch(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    .line 53
    nop

    .line 54
    const-string v7, "scalping"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_cd

    if-eqz v6, :cond_c0

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    const/16 v9, 0x23

    if-ge v7, v9, :cond_cd

    .line 55
    :cond_c0
    move-object/from16 v2, v19

    invoke-static {v0, v1, v2, v4}, Lid/analisispasar/ai/LiveStaticPlan;->fetch(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    .line 56
    nop

    .line 57
    const-string v4, "Data M5 tidak tersedia; entry memakai M15."

    move-object v12, v6

    move-object v6, v4

    move-object v4, v2

    goto :goto_d0

    .line 59
    :cond_cd
    move-object v4, v2

    move-object v12, v6

    move-object v6, v8

    :goto_d0
    invoke-static/range {p2 .. p2}, Lid/analisispasar/ai/LockedPlanMethods;->confirmTimeframe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2, v12}, Lid/analisispasar/ai/LiveStaticPlan;->fetch(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 60
    invoke-static/range {p2 .. p2}, Lid/analisispasar/ai/LockedPlanMethods;->trendTimeframe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v1, v7, v12}, Lid/analisispasar/ai/LiveStaticPlan;->fetch(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 61
    invoke-static {v3, v12, v2, v1}, Lid/analisispasar/ai/LockedPlanMethodEngine;->decide(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;)Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;

    move-result-object v2

    .line 62
    if-eqz v12, :cond_fa

    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_fa

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v12, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lid/analisispasar/ai/SignalEngine$Candle;

    move-object v10, v1

    goto :goto_fb

    :cond_fa
    move-object v10, v8

    .line 63
    :goto_fb
    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v1, v5

    move-object/from16 v3, p2

    move-object v5, v6

    move-wide v6, v15

    invoke-static/range {v1 .. v10}, Lid/analisispasar/ai/LockedPlanMethodEngine;->toPlan(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Candle;)Lorg/json/JSONObject;

    move-result-object v1

    .line 64
    const-string v2, "livePrice"

    iget-wide v3, v11, Lid/analisispasar/ai/SignalEngine$Result;->price:D

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 65
    const-string v2, "liveBias"

    iget-object v3, v11, Lid/analisispasar/ai/SignalEngine$Result;->bias:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 66
    const-string v2, "liveStop"

    iget-wide v3, v11, Lid/analisispasar/ai/SignalEngine$Result;->stopLoss:D

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 67
    const-string v2, "liveTakeProfit1"

    iget-wide v3, v11, Lid/analisispasar/ai/SignalEngine$Result;->takeProfit1:D

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 68
    const-string v2, "liveEntry"

    iget-wide v3, v11, Lid/analisispasar/ai/SignalEngine$Result;->entry:D

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 70
    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/AiPlanGate;->bind(Landroid/content/Context;)V
    :try_end_12c
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_12c} :catch_148

    .line 73
    :try_start_12c
    invoke-static {v1, v12}, Lid/analisispasar/ai/AiPlanGate;->reviewSignal(Lorg/json/JSONObject;Ljava/util/List;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_130
    .catchall {:try_start_12c .. :try_end_130} :catchall_142

    .line 75
    :try_start_130
    invoke-static {}, Lid/analisispasar/ai/AiPlanGate;->unbind()V

    .line 76
    nop

    .line 77
    if-nez v1, :cond_137

    return-void

    .line 78
    :cond_137
    move-object/from16 v2, v17

    move-object/from16 v3, v18

    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 79
    invoke-static {v0, v3}, Lid/analisispasar/ai/MarketMonitorStore;->saveLockedPlans(Landroid/content/Context;Lorg/json/JSONObject;)Z

    .line 81
    goto :goto_149

    .line 75
    :catchall_142
    move-exception v0

    move-object v1, v0

    invoke-static {}, Lid/analisispasar/ai/AiPlanGate;->unbind()V

    .line 76
    throw v1
    :try_end_148
    .catch Ljava/lang/Exception; {:try_start_130 .. :try_end_148} :catch_148

    .line 80
    :catch_148
    move-exception v0

    .line 82
    :goto_149
    return-void

    .line 28
    :cond_14a
    :goto_14a
    return-void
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

    .line 90
    :try_start_0
    invoke-static {p0, p1, p2}, Lid/analisispasar/ai/MarketScanner;->loadCandles(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 91
    if-eqz p0, :cond_e

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_f

    const/4 p2, 0x2

    if-lt p1, p2, :cond_e

    return-object p0

    .line 93
    :cond_e
    goto :goto_10

    .line 92
    :catch_f
    move-exception p0

    .line 94
    :goto_10
    return-object p3
.end method

.method public static resetBudget()V
    .registers 1

    .line 17
    const/4 v0, 0x3

    sput v0, Lid/analisispasar/ai/LiveStaticPlan;->budget:I

    .line 18
    return-void
.end method
