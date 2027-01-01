.class public final Lid/analisispasar/ai/LockedPlanEngine;
.super Ljava/lang/Object;
.source "LockedPlanEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lid/analisispasar/ai/LockedPlanEngine$Tick;,
        Lid/analisispasar/ai/LockedPlanEngine$Evaluation;,
        Lid/analisispasar/ai/LockedPlanEngine$Progress;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    return-void
.end method

.method public static activationBody(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 5

    .line 149
    const-string v0, "decimals"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 150
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Harga menyentuh Entry "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "entry"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-static {v2, v3, v0}, Lid/analisispasar/ai/LockedPlanEngine;->format(DI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 SL "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "stopLoss"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-static {v2, v3, v0}, Lid/analisispasar/ai/LockedPlanEngine;->format(DI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 TP1 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "takeProfit1"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-static {v2, v3, v0}, Lid/analisispasar/ai/LockedPlanEngine;->format(DI)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static activationTitle(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 4

    .line 145
    const-string v0, "symbol"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "key"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lid/analisispasar/ai/LockedPlanMethods;->methodOf(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "side"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "short"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    const-string p0, "SELL"

    goto :goto_23

    :cond_21
    const-string p0, "BUY"

    :goto_23
    const-string v2, "aktif"

    invoke-static {v0, v1, v2, p0}, Lid/analisispasar/ai/NotificationCopy;->statisMethodTitle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static evaluate(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Lid/analisispasar/ai/LockedPlanEngine$Evaluation;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 104
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "status"

    const-string v3, "waiting"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 105
    const-string v5, "hold"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v5, :cond_1c

    .line 106
    new-instance v1, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    invoke-direct {v1, v0, v7, v6, v7}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;Z)V

    return-object v1

    .line 108
    :cond_1c
    const-string v5, "expiresAt"

    const-wide/16 v8, 0x0

    invoke-virtual {v0, v5, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 109
    const-string v5, "lockedAt"

    invoke-virtual {v0, v5, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    .line 110
    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/LockedPlanEngine;->validityForPlan(Lorg/json/JSONObject;)J

    move-result-wide v14

    .line 111
    iget-wide v6, v1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->now:J

    cmp-long v6, v6, v10

    if-gez v6, :cond_119

    cmp-long v6, v12, v8

    if-lez v6, :cond_45

    cmp-long v6, v14, v8

    if-lez v6, :cond_45

    iget-wide v6, v1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->now:J

    add-long/2addr v12, v14

    cmp-long v6, v6, v12

    if-ltz v6, :cond_45

    goto/16 :goto_119

    .line 114
    :cond_45
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d9

    .line 115
    invoke-static/range {p0 .. p1}, Lid/analisispasar/ai/LockedPlanEngine;->triggered(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z

    move-result v3

    .line 116
    invoke-static/range {p0 .. p1}, Lid/analisispasar/ai/LockedPlanEngine;->hitStop(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z

    move-result v4

    if-eqz v4, :cond_5e

    .line 117
    new-instance v1, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    const-string v2, "invalidated"

    const/4 v4, 0x0

    invoke-direct {v1, v0, v4, v2, v4}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;Z)V

    return-object v1

    .line 119
    :cond_5e
    const/4 v4, 0x0

    invoke-static/range {p0 .. p1}, Lid/analisispasar/ai/LockedPlanEngine;->hitTarget(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z

    move-result v6

    if-eqz v6, :cond_6d

    .line 120
    new-instance v1, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    const-string v2, "tp"

    invoke-direct {v1, v0, v4, v2, v4}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;Z)V

    return-object v1

    .line 122
    :cond_6d
    if-eqz v3, :cond_d1

    .line 123
    new-instance v3, Lorg/json/JSONObject;

    invoke-virtual/range {p0 .. p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 124
    const-string v4, "active"

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 125
    const-string v2, "activatedAt"

    iget-wide v4, v1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->now:J

    invoke-virtual {v3, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 126
    const-string v2, "updatedAt"

    iget-wide v4, v1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->now:J

    invoke-virtual {v3, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 127
    invoke-static {v3, v1}, Lid/analisispasar/ai/LockedPlanEngine;->progress(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Lid/analisispasar/ai/LockedPlanEngine$Progress;

    move-result-object v2

    .line 128
    const-string v3, "activationNotified"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 129
    xor-int/lit8 v7, v0, 0x1

    iget-object v0, v2, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lid/analisispasar/ai/LockedPlanEngine;->hitStop(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z

    move-result v0

    if-eqz v0, :cond_ae

    new-instance v0, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    iget-object v4, v2, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    const/4 v5, 0x1

    const-string v6, "sl"

    iget v8, v2, Lid/analisispasar/ai/LockedPlanEngine$Progress;->notifyTp:I

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;ZI)V

    goto :goto_d0

    :cond_ae
    iget-object v0, v2, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lid/analisispasar/ai/LockedPlanEngine;->hitTarget(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z

    move-result v0

    if-eqz v0, :cond_c4

    new-instance v0, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    iget-object v4, v2, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    const/4 v5, 0x1

    const-string v6, "tp"

    iget v8, v2, Lid/analisispasar/ai/LockedPlanEngine$Progress;->notifyTp:I

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;ZI)V

    goto :goto_d0

    :cond_c4
    new-instance v0, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    iget-object v4, v2, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    const/4 v5, 0x1

    const/4 v6, 0x0

    iget v8, v2, Lid/analisispasar/ai/LockedPlanEngine$Progress;->notifyTp:I

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;ZI)V

    :goto_d0
    return-object v0

    .line 131
    :cond_d1
    new-instance v1, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v1, v0, v3, v2, v3}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;Z)V

    return-object v1

    .line 133
    :cond_d9
    invoke-static/range {p0 .. p1}, Lid/analisispasar/ai/LockedPlanEngine;->progress(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Lid/analisispasar/ai/LockedPlanEngine$Progress;

    move-result-object v0

    .line 134
    iget-object v2, v0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    invoke-static {v2, v1}, Lid/analisispasar/ai/LockedPlanEngine;->hitStop(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z

    move-result v2

    if-eqz v2, :cond_f4

    new-instance v1, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    iget-object v4, v0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    const/4 v5, 0x0

    const-string v6, "sl"

    const/4 v7, 0x0

    iget v8, v0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->notifyTp:I

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;ZI)V

    goto :goto_118

    :cond_f4
    iget-object v2, v0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    invoke-static {v2, v1}, Lid/analisispasar/ai/LockedPlanEngine;->hitTarget(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z

    move-result v1

    if-eqz v1, :cond_10b

    new-instance v1, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    iget-object v3, v0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    const/4 v4, 0x0

    const-string v5, "tp"

    const/4 v6, 0x0

    iget v7, v0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->notifyTp:I

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;ZI)V

    goto :goto_118

    :cond_10b
    new-instance v1, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    iget-object v9, v0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    iget v13, v0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->notifyTp:I

    move-object v8, v1

    invoke-direct/range {v8 .. v13}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;ZI)V

    :goto_118
    return-object v1

    .line 112
    :cond_119
    :goto_119
    new-instance v1, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    const-string v2, "expired"

    const/4 v3, 0x0

    invoke-direct {v1, v0, v3, v2, v3}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;Z)V

    return-object v1
.end method

.method public static finishTitle(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 154
    const-string v0, "symbol"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "key"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lid/analisispasar/ai/LockedPlanMethods;->methodOf(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "side"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "short"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    const-string p0, "SELL"

    goto :goto_23

    :cond_21
    const-string p0, "BUY"

    :goto_23
    invoke-static {v0, v1, p1, p0}, Lid/analisispasar/ai/NotificationCopy;->statisMethodTitle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static format(DI)Ljava/lang/String;
    .registers 6

    .line 223
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "%."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "f"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p2, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static hitLevel(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;D)Z
    .registers 8

    .line 212
    invoke-static {p2, p3}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_38

    const-wide/16 v2, 0x0

    cmpl-double v0, p2, v2

    if-nez v0, :cond_e

    goto :goto_38

    .line 215
    :cond_e
    const-string v0, "side"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "long"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_2a

    iget-wide v2, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->high:D

    cmpl-double p0, v2, p2

    if-gez p0, :cond_36

    iget-wide p0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpl-double p0, p0, p2

    if-ltz p0, :cond_37

    goto :goto_36

    :cond_2a
    iget-wide v2, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->low:D

    cmpg-double p0, v2, p2

    if-lez p0, :cond_36

    iget-wide p0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpg-double p0, p0, p2

    if-gtz p0, :cond_37

    :cond_36
    :goto_36
    move v1, v0

    :cond_37
    return v1

    .line 213
    :cond_38
    :goto_38
    return v1
.end method

.method private static hitStop(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z
    .registers 6

    .line 207
    const-string v0, "stopLoss"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v0

    .line 208
    const-string v2, "side"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "long"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p0, :cond_1d

    iget-wide p0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpg-double p0, p0, v0

    if-gez p0, :cond_24

    goto :goto_23

    :cond_1d
    iget-wide p0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpl-double p0, p0, v0

    if-lez p0, :cond_24

    :goto_23
    goto :goto_25

    :cond_24
    move v2, v3

    :goto_25
    return v2
.end method

.method private static hitTarget(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z
    .registers 4

    .line 219
    const-string v0, "tp1Hit"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_17

    const-string v0, "takeProfit1"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Lid/analisispasar/ai/LockedPlanEngine;->hitLevel(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;D)Z

    move-result p0

    if-eqz p0, :cond_15

    goto :goto_17

    :cond_15
    const/4 p0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 p0, 0x1

    :goto_18
    return p0
.end method

.method public static markNotified(Lorg/json/JSONObject;J)Lorg/json/JSONObject;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 138
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 139
    const-string p0, "activationNotified"

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 140
    const-string p0, "updatedAt"

    invoke-virtual {v0, p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 141
    return-object v0
.end method

.method private static progress(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Lid/analisispasar/ai/LockedPlanEngine$Progress;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 172
    nop

    .line 173
    const-string v0, "tp1Hit"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_1a

    const-string v1, "takeProfit1"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {p0, p1, v4, v5}, Lid/analisispasar/ai/LockedPlanEngine;->hitLevel(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;D)Z

    move-result v1

    if-eqz v1, :cond_18

    goto :goto_1a

    :cond_18
    move v1, v2

    goto :goto_1b

    :cond_1a
    :goto_1a
    move v1, v3

    .line 174
    :goto_1b
    const-string v4, "tp2Hit"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_32

    const-string v5, "takeProfit2"

    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-static {p0, p1, v5, v6}, Lid/analisispasar/ai/LockedPlanEngine;->hitLevel(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;D)Z

    move-result v5

    if-eqz v5, :cond_30

    goto :goto_32

    :cond_30
    move v5, v2

    goto :goto_33

    :cond_32
    :goto_32
    move v5, v3

    .line 175
    :goto_33
    const-string v6, "tp3Hit"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_4a

    const-string v7, "takeProfit3"

    invoke-virtual {p0, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v7

    invoke-static {p0, p1, v7, v8}, Lid/analisispasar/ai/LockedPlanEngine;->hitLevel(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;D)Z

    move-result v7

    if-eqz v7, :cond_48

    goto :goto_4a

    :cond_48
    move v7, v2

    goto :goto_4b

    :cond_4a
    :goto_4a
    move v7, v3

    .line 176
    :goto_4b
    if-eqz v7, :cond_55

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_55

    .line 177
    const/4 v3, 0x3

    goto :goto_68

    .line 178
    :cond_55
    if-eqz v5, :cond_5f

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_5f

    .line 179
    const/4 v3, 0x2

    goto :goto_68

    .line 180
    :cond_5f
    if-eqz v1, :cond_67

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_68

    .line 181
    :cond_67
    move v3, v2

    .line 183
    :cond_68
    :goto_68
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-ne v1, v8, :cond_80

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-ne v5, v8, :cond_80

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-ne v7, v8, :cond_80

    .line 184
    new-instance p1, Lid/analisispasar/ai/LockedPlanEngine$Progress;

    invoke-direct {p1, p0, v2}, Lid/analisispasar/ai/LockedPlanEngine$Progress;-><init>(Lorg/json/JSONObject;I)V

    return-object p1

    .line 186
    :cond_80
    new-instance v2, Lorg/json/JSONObject;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 187
    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 188
    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 189
    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 190
    const-string p0, "updatedAt"

    iget-wide v0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->now:J

    invoke-virtual {v2, p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 191
    new-instance p0, Lid/analisispasar/ai/LockedPlanEngine$Progress;

    invoke-direct {p0, v2, v3}, Lid/analisispasar/ai/LockedPlanEngine$Progress;-><init>(Lorg/json/JSONObject;I)V

    return-object p0
.end method

.method public static refreshNote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Rencana sebelumnya "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "expired"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    const-string p0, "kedaluwarsa"

    goto :goto_23

    :cond_16
    const-string v1, "tp"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    const-string p0, "mencapai TP"

    goto :goto_23

    :cond_21
    const-string p0, "batal"

    :goto_23
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u2014 diperbarui otomatis "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " WIB"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static tickSinceLock(Lorg/json/JSONObject;Ljava/util/List;J)Lid/analisispasar/ai/LockedPlanEngine$Tick;
    .registers 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;J)",
            "Lid/analisispasar/ai/LockedPlanEngine$Tick;"
        }
    .end annotation

    .line 60
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    if-lt v2, v3, :cond_11

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v3

    goto :goto_17

    :cond_11
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_17
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 61
    const-string v3, "priceOffset"

    const-wide/16 v4, 0x0

    invoke-virtual {v0, v3, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    .line 62
    iget-wide v5, v2, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    add-double v8, v5, v3

    .line 63
    const-string v2, "lockBarTime"

    const-wide/16 v5, 0x0

    invoke-virtual {v0, v2, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 64
    const-string v2, "lockBarHigh"

    const-wide/high16 v12, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v0, v2, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    .line 65
    const-string v2, "lockBarLow"

    invoke-virtual {v0, v2, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    .line 66
    cmp-long v0, v10, v5

    if-lez v0, :cond_aa

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_aa

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_52

    move-wide/from16 v16, v8

    goto :goto_ac

    .line 70
    :cond_52
    add-double/2addr v14, v3

    .line 71
    add-double/2addr v12, v3

    .line 72
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 73
    nop

    .line 74
    move-wide v1, v8

    move-wide v5, v1

    .line 75
    :goto_5b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a7

    .line 76
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 77
    nop

    .line 78
    move-wide/from16 v16, v8

    iget-wide v8, v7, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    add-double/2addr v8, v3

    .line 79
    nop

    .line 80
    nop

    .line 81
    move-wide/from16 v18, v12

    iget-wide v12, v7, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    add-double/2addr v12, v3

    .line 82
    nop

    .line 83
    move-wide/from16 v20, v3

    iget-wide v3, v7, Lid/analisispasar/ai/SignalEngine$Candle;->time:J

    cmp-long v3, v3, v10

    if-lez v3, :cond_86

    .line 84
    invoke-static {v1, v2, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    .line 85
    invoke-static {v5, v6, v12, v13}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    goto :goto_9c

    .line 86
    :cond_86
    iget-wide v3, v7, Lid/analisispasar/ai/SignalEngine$Candle;->time:J

    cmp-long v3, v3, v10

    if-nez v3, :cond_9c

    .line 87
    cmpl-double v3, v8, v14

    if-lez v3, :cond_94

    .line 88
    invoke-static {v1, v2, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    .line 90
    :cond_94
    cmpg-double v3, v12, v18

    if-gez v3, :cond_9c

    .line 91
    invoke-static {v5, v6, v12, v13}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    .line 94
    :cond_9c
    :goto_9c
    nop

    .line 95
    nop

    .line 96
    nop

    .line 97
    nop

    .line 98
    move-wide/from16 v8, v16

    move-wide/from16 v12, v18

    move-wide/from16 v3, v20

    goto :goto_5b

    .line 75
    :cond_a7
    move-wide/from16 v16, v8

    goto :goto_b0

    .line 66
    :cond_aa
    move-wide/from16 v16, v8

    .line 67
    :goto_ac
    nop

    .line 68
    move-wide/from16 v1, v16

    move-wide v5, v1

    .line 100
    :goto_b0
    new-instance v0, Lid/analisispasar/ai/LockedPlanEngine$Tick;

    move-wide/from16 v3, v16

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v10

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v12

    move-object v7, v0

    move-wide v8, v3

    move-wide/from16 v14, p2

    invoke-direct/range {v7 .. v15}, Lid/analisispasar/ai/LockedPlanEngine$Tick;-><init>(DDDJ)V

    return-object v0
.end method

.method private static triggered(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z
    .registers 10

    .line 195
    const-string v0, "orderKind"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 196
    const-string v1, "triggerPrice"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v1

    .line 197
    const-string v3, "BUY STOP"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_24

    .line 198
    iget-wide v6, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpl-double p0, v6, v1

    if-gez p0, :cond_22

    iget-wide p0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpl-double p0, p0, v1

    if-ltz p0, :cond_23

    :cond_22
    move v4, v5

    :cond_23
    return v4

    .line 200
    :cond_24
    const-string v3, "SELL STOP"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 201
    iget-wide v6, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpg-double p0, v6, v1

    if-lez p0, :cond_38

    iget-wide p0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpg-double p0, p0, v1

    if-gtz p0, :cond_39

    :cond_38
    move v4, v5

    :cond_39
    return v4

    .line 203
    :cond_3a
    iget-wide v0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    iget-wide v2, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    const-string v2, "entryHigh"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_5f

    iget-wide v0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    iget-wide v2, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    const-string p1, "entryLow"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide p0

    cmpl-double p0, v0, p0

    if-ltz p0, :cond_5f

    move v4, v5

    :cond_5f
    return v4
.end method

.method public static validityForPlan(Lorg/json/JSONObject;)J
    .registers 3

    .line 54
    const-string v0, "key"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lid/analisispasar/ai/LockedPlanMethods;->methodOf(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lid/analisispasar/ai/LockedPlanMethods;->lifetimeMs(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static validityMs(Ljava/lang/String;)J
    .registers 3

    .line 50
    invoke-static {p0}, Lid/analisispasar/ai/LockedPlanMethods;->fromLegacyTimeframe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lid/analisispasar/ai/LockedPlanMethods;->lifetimeMs(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method
