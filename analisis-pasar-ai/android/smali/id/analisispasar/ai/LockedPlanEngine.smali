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
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static activationBody(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 4

    .line 123
    const-string v0, "decimals"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 124
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Harga menyentuh Entry "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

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

    .line 125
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

    .line 126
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
    .locals 3

    .line 113
    const-string v0, "side"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "short"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "SELL"

    goto :goto_0

    :cond_0
    const-string v0, "BUY"

    .line 114
    :goto_0
    const-string v1, "symbol"

    .line 115
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "key"

    .line 116
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lid/analisispasar/ai/LockedPlanMethods;->methodOf(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "aktif"

    .line 114
    invoke-static {v1, p0, v2, v0}, Lid/analisispasar/ai/NotificationCopy;->statisMethodTitle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static evaluate(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Lid/analisispasar/ai/LockedPlanEngine$Evaluation;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 79
    const-string v0, "status"

    const-string v1, "waiting"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 80
    const-string v3, "hold"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    new-instance p1, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    invoke-direct {p1, p0, v5, v4, v5}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;Z)V

    return-object p1

    .line 81
    :cond_0
    const-string v3, "expiresAt"

    const-wide/16 v6, 0x0

    invoke-virtual {p0, v3, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 82
    iget-wide v8, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->now:J

    cmp-long v3, v8, v6

    if-ltz v3, :cond_1

    new-instance p1, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    const-string v0, "expired"

    invoke-direct {p1, p0, v5, v0, v5}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;Z)V

    return-object p1

    .line 83
    :cond_1
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 84
    invoke-static {p0, p1}, Lid/analisispasar/ai/LockedPlanEngine;->triggered(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z

    move-result v1

    .line 85
    invoke-static {p0, p1}, Lid/analisispasar/ai/LockedPlanEngine;->hitStop(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance p1, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    const-string v0, "invalidated"

    invoke-direct {p1, p0, v5, v0, v5}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;Z)V

    return-object p1

    :cond_2
    if-eqz v1, :cond_5

    .line 87
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 88
    const-string v2, "active"

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 89
    const-string v0, "activatedAt"

    iget-wide v2, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->now:J

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 90
    const-string v0, "updatedAt"

    iget-wide v2, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->now:J

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 91
    invoke-static {v1, p1}, Lid/analisispasar/ai/LockedPlanEngine;->progress(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Lid/analisispasar/ai/LockedPlanEngine$Progress;

    move-result-object v0

    .line 92
    const-string v1, "activationNotified"

    invoke-virtual {p0, v1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    xor-int/lit8 v5, p0, 0x1

    .line 93
    iget-object p0, v0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    invoke-static {p0, p1}, Lid/analisispasar/ai/LockedPlanEngine;->hitStop(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z

    move-result p0

    if-eqz p0, :cond_3

    new-instance v1, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    iget-object v2, v0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    const-string v4, "sl"

    iget v6, v0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->notifyTp:I

    const/4 v3, 0x1

    invoke-direct/range {v1 .. v6}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;ZI)V

    return-object v1

    .line 94
    :cond_3
    iget-object p0, v0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    invoke-static {p0, p1}, Lid/analisispasar/ai/LockedPlanEngine;->hitTarget(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z

    move-result p0

    if-eqz p0, :cond_4

    new-instance v1, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    iget-object v2, v0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    const-string v4, "tp"

    iget v6, v0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->notifyTp:I

    const/4 v3, 0x1

    invoke-direct/range {v1 .. v6}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;ZI)V

    return-object v1

    .line 95
    :cond_4
    new-instance v1, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    iget-object v2, v0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    const/4 v4, 0x0

    iget v6, v0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->notifyTp:I

    const/4 v3, 0x1

    invoke-direct/range {v1 .. v6}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;ZI)V

    return-object v1

    .line 97
    :cond_5
    new-instance p1, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    invoke-direct {p1, p0, v5, v4, v5}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;Z)V

    return-object p1

    .line 99
    :cond_6
    invoke-static {p0, p1}, Lid/analisispasar/ai/LockedPlanEngine;->progress(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Lid/analisispasar/ai/LockedPlanEngine$Progress;

    move-result-object p0

    .line 100
    iget-object v0, p0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    invoke-static {v0, p1}, Lid/analisispasar/ai/LockedPlanEngine;->hitStop(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z

    move-result v0

    if-eqz v0, :cond_7

    new-instance v1, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    iget-object v2, p0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    const/4 v5, 0x0

    iget v6, p0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->notifyTp:I

    const/4 v3, 0x0

    const-string v4, "sl"

    invoke-direct/range {v1 .. v6}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;ZI)V

    return-object v1

    .line 101
    :cond_7
    iget-object v0, p0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    invoke-static {v0, p1}, Lid/analisispasar/ai/LockedPlanEngine;->hitTarget(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z

    move-result p1

    if-eqz p1, :cond_8

    new-instance v0, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    iget-object v1, p0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    const/4 v4, 0x0

    iget v5, p0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->notifyTp:I

    const/4 v2, 0x0

    const-string v3, "tp"

    invoke-direct/range {v0 .. v5}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;ZI)V

    return-object v0

    .line 102
    :cond_8
    new-instance v1, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;

    iget-object v2, p0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    const/4 v5, 0x0

    iget v6, p0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->notifyTp:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v6}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;ZI)V

    return-object v1
.end method

.method public static finishTitle(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 130
    const-string v0, "symbol"

    .line 131
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "key"

    .line 132
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lid/analisispasar/ai/LockedPlanMethods;->methodOf(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 134
    const-string v2, "side"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "short"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "SELL"

    goto :goto_0

    :cond_0
    const-string p0, "BUY"

    .line 130
    :goto_0
    invoke-static {v0, v1, p1, p0}, Lid/analisispasar/ai/NotificationCopy;->statisMethodTitle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static format(DI)Ljava/lang/String;
    .locals 3

    .line 199
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "%."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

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
    .locals 4

    .line 188
    invoke-static {p2, p3}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    const-wide/16 v2, 0x0

    cmpl-double v0, p2, v2

    if-nez v0, :cond_0

    goto :goto_2

    .line 189
    :cond_0
    const-string v0, "side"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "long"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_3

    iget-wide v2, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpl-double p0, v2, p2

    if-gez p0, :cond_2

    iget-wide p0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpl-double p0, p0, p2

    if-ltz p0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    return v0

    .line 190
    :cond_3
    iget-wide v2, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpg-double p0, v2, p2

    if-lez p0, :cond_5

    iget-wide p0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpg-double p0, p0, p2

    if-gtz p0, :cond_4

    goto :goto_1

    :cond_4
    return v1

    :cond_5
    :goto_1
    return v0

    :cond_6
    :goto_2
    return v1
.end method

.method private static hitStop(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z
    .locals 6

    .line 182
    const-string v0, "stopLoss"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v0

    .line 183
    const-string v2, "side"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "long"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p0, :cond_2

    iget-wide v4, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpg-double p0, v4, v0

    if-lez p0, :cond_1

    iget-wide p0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpg-double p0, p0, v0

    if-gtz p0, :cond_0

    goto :goto_0

    :cond_0
    return v2

    :cond_1
    :goto_0
    return v3

    .line 184
    :cond_2
    iget-wide v4, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpl-double p0, v4, v0

    if-gez p0, :cond_4

    iget-wide p0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpl-double p0, p0, v0

    if-ltz p0, :cond_3

    goto :goto_1

    :cond_3
    return v2

    :cond_4
    :goto_1
    return v3
.end method

.method private static hitTarget(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z
    .locals 2

    .line 194
    const-string v0, "takeProfit3"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 195
    :cond_0
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Lid/analisispasar/ai/LockedPlanEngine;->hitLevel(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;D)Z

    move-result p0

    return p0
.end method

.method public static markNotified(Lorg/json/JSONObject;J)Lorg/json/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 106
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 107
    const-string p0, "activationNotified"

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 108
    const-string p0, "updatedAt"

    invoke-virtual {v0, p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    return-object v0
.end method

.method private static progress(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Lid/analisispasar/ai/LockedPlanEngine$Progress;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 153
    const-string v0, "tp1Hit"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    const-string v1, "takeProfit1"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {p0, p1, v4, v5}, Lid/analisispasar/ai/LockedPlanEngine;->hitLevel(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;D)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v2

    .line 154
    :goto_1
    const-string v4, "tp2Hit"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "takeProfit2"

    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-static {p0, p1, v5, v6}, Lid/analisispasar/ai/LockedPlanEngine;->hitLevel(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;D)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_2

    :cond_2
    move v5, v3

    goto :goto_3

    :cond_3
    :goto_2
    move v5, v2

    .line 155
    :goto_3
    const-string v6, "tp3Hit"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_5

    const-string v7, "takeProfit3"

    invoke-virtual {p0, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v7

    invoke-static {p0, p1, v7, v8}, Lid/analisispasar/ai/LockedPlanEngine;->hitLevel(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;D)Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_4

    :cond_4
    move v7, v3

    goto :goto_5

    :cond_5
    :goto_4
    move v7, v2

    :goto_5
    if-eqz v7, :cond_6

    .line 157
    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_6

    const/4 v2, 0x3

    goto :goto_6

    :cond_6
    if-eqz v5, :cond_7

    .line 158
    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_7

    const/4 v2, 0x2

    goto :goto_6

    :cond_7
    if-eqz v1, :cond_8

    .line 159
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_8

    goto :goto_6

    :cond_8
    move v2, v3

    .line 160
    :goto_6
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-ne v1, v8, :cond_9

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-ne v5, v8, :cond_9

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-ne v7, v8, :cond_9

    .line 161
    new-instance p1, Lid/analisispasar/ai/LockedPlanEngine$Progress;

    invoke-direct {p1, p0, v3}, Lid/analisispasar/ai/LockedPlanEngine$Progress;-><init>(Lorg/json/JSONObject;I)V

    return-object p1

    .line 163
    :cond_9
    new-instance v3, Lorg/json/JSONObject;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 164
    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 165
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 166
    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 167
    const-string p0, "updatedAt"

    iget-wide v0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->now:J

    invoke-virtual {v3, p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 168
    new-instance p0, Lid/analisispasar/ai/LockedPlanEngine$Progress;

    invoke-direct {p0, v3, v2}, Lid/analisispasar/ai/LockedPlanEngine$Progress;-><init>(Lorg/json/JSONObject;I)V

    return-object p0
.end method

.method public static refreshNote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 139
    const-string v0, "expired"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "kedaluwarsa"

    goto :goto_0

    :cond_0
    const-string v0, "tp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "mencapai TP"

    goto :goto_0

    :cond_1
    const-string p0, "batal"

    .line 140
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Rencana sebelumnya "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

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
    .locals 22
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

    move-object/from16 v0, p0

    .line 52
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    move-object/from16 v2, p1

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 53
    const-string v3, "priceOffset"

    const-wide/16 v4, 0x0

    invoke-virtual {v0, v3, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    .line 54
    iget-wide v5, v1, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    add-double v8, v5, v3

    .line 57
    const-string v1, "lockBarTime"

    const-wide/16 v5, 0x0

    invoke-virtual {v0, v1, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 58
    const-string v1, "lockBarHigh"

    const-wide/high16 v12, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v0, v1, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v14

    .line 59
    const-string v1, "lockBarLow"

    invoke-virtual {v0, v1, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    cmp-long v5, v10, v5

    if-lez v5, :cond_3

    .line 60
    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_3

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    if-nez v5, :cond_3

    add-double/2addr v14, v3

    add-double/2addr v0, v3

    .line 63
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-wide v5, v8

    move-wide v12, v5

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lid/analisispasar/ai/SignalEngine$Candle;

    move-wide/from16 v16, v0

    .line 64
    iget-wide v0, v7, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    add-double/2addr v0, v3

    move-object/from16 p0, v2

    move-wide/from16 v18, v3

    .line 65
    iget-wide v2, v7, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    add-double v2, v2, v18

    move-wide/from16 v20, v10

    .line 66
    iget-wide v10, v7, Lid/analisispasar/ai/SignalEngine$Candle;->time:J

    cmp-long v4, v10, v20

    if-lez v4, :cond_0

    .line 67
    invoke-static {v5, v6, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    .line 68
    invoke-static {v12, v13, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v12

    goto :goto_1

    .line 69
    :cond_0
    iget-wide v10, v7, Lid/analisispasar/ai/SignalEngine$Candle;->time:J

    cmp-long v4, v10, v20

    if-nez v4, :cond_2

    cmpl-double v4, v0, v14

    if-lez v4, :cond_1

    .line 70
    invoke-static {v5, v6, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    :cond_1
    cmpg-double v0, v2, v16

    if-gez v0, :cond_2

    .line 71
    invoke-static {v12, v13, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v12

    :cond_2
    :goto_1
    move-object/from16 v2, p0

    move-wide/from16 v0, v16

    move-wide/from16 v3, v18

    move-wide/from16 v10, v20

    goto :goto_0

    :cond_3
    move-wide v5, v8

    move-wide v12, v5

    .line 75
    :cond_4
    new-instance v7, Lid/analisispasar/ai/LockedPlanEngine$Tick;

    invoke-static {v5, v6, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v10

    invoke-static {v12, v13, v8, v9}, Ljava/lang/Math;->min(DD)D

    move-result-wide v12

    move-wide/from16 v14, p2

    invoke-direct/range {v7 .. v15}, Lid/analisispasar/ai/LockedPlanEngine$Tick;-><init>(DDDJ)V

    return-object v7
.end method

.method private static triggered(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z
    .locals 8

    .line 172
    const-string v0, "orderKind"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 173
    const-string v1, "triggerPrice"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v1

    .line 174
    const-string v3, "BUY STOP"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_2

    iget-wide v6, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpl-double p0, v6, v1

    if-gez p0, :cond_1

    iget-wide p0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpl-double p0, p0, v1

    if-ltz p0, :cond_0

    goto :goto_0

    :cond_0
    return v4

    :cond_1
    :goto_0
    return v5

    .line 175
    :cond_2
    const-string v3, "SELL STOP"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-wide v6, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpg-double p0, v6, v1

    if-lez p0, :cond_4

    iget-wide p0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    cmpg-double p0, p0, v1

    if-gtz p0, :cond_3

    goto :goto_1

    :cond_3
    return v4

    :cond_4
    :goto_1
    return v5

    .line 176
    :cond_5
    iget-wide v0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    iget-wide v2, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    .line 177
    iget-wide v2, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    iget-wide v6, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    .line 178
    const-string p1, "entryHigh"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v6

    cmpg-double p1, v0, v6

    if-gtz p1, :cond_6

    const-string p1, "entryLow"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide p0

    cmpl-double p0, v2, p0

    if-ltz p0, :cond_6

    return v5

    :cond_6
    return v4
.end method

.method public static validityForPlan(Lorg/json/JSONObject;)J
    .locals 2

    .line 48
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
    .locals 2

    .line 44
    invoke-static {p0}, Lid/analisispasar/ai/LockedPlanMethods;->fromLegacyTimeframe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lid/analisispasar/ai/LockedPlanMethods;->lifetimeMs(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method
