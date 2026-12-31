.class public final Lid/analisispasar/ai/LockedPlanCatchUp;
.super Ljava/lang/Object;
.source "LockedPlanCatchUp.java"


# static fields
.field public static final GAP_MS:J = 0x493e0L

.field public static final LATE_MS:J = 0x927c0L

.field public static final MAX_LIMIT:I = 0x3e8

.field public static final MAX_WINDOW_MS:J = 0x36ee800L

.field public static final NORMAL_LIMIT:I = 0xc8


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static candleLimit(JJLjava/lang/String;)I
    .locals 6

    .line 24
    invoke-static {p0, p1, p2, p3}, Lid/analisispasar/ai/LockedPlanCatchUp;->needsCatchUp(JJ)Z

    move-result v0

    const/16 v1, 0xc8

    if-nez v0, :cond_0

    return v1

    .line 25
    :cond_0
    const-string v0, "1m"

    invoke-virtual {v0, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_1

    const-wide/32 v2, 0xea60

    goto :goto_0

    :cond_1
    const-wide/32 v2, 0x493e0

    :goto_0
    const-wide/16 v4, 0x0

    sub-long/2addr p2, p0

    .line 26
    invoke-static {v4, v5, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    const-wide/32 p2, 0x36ee800

    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    .line 27
    div-long/2addr p0, v2

    long-to-int p0, p0

    add-int/lit8 p0, p0, 0xf

    const/16 p1, 0x3e8

    .line 28
    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static candleTimeMs(J)J
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_0

    return-wide v0

    :cond_0
    const-wide v0, 0x2540be400L

    cmp-long v0, p0, v0

    if-lez v0, :cond_1

    return-wide p0

    :cond_1
    const-wide/16 v0, 0x3e8

    mul-long/2addr p0, v0

    return-wide p0
.end method

.method private static eventMatches(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;Ljava/lang/String;)Z
    .locals 2

    .line 76
    const-string v0, "activation"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lid/analisispasar/ai/LockedPlanCatchUp;->triggered(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z

    move-result p0

    return p0

    .line 77
    :cond_0
    const-string v0, "sl"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0, p1}, Lid/analisispasar/ai/LockedPlanCatchUp;->hitStop(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z

    move-result p0

    return p0

    .line 78
    :cond_1
    const-string v0, "tp1"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p2, "takeProfit1"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Lid/analisispasar/ai/LockedPlanCatchUp;->hitLevel(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;D)Z

    move-result p0

    return p0

    .line 79
    :cond_2
    const-string v0, "tp2"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p2, "takeProfit2"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Lid/analisispasar/ai/LockedPlanCatchUp;->hitLevel(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;D)Z

    move-result p0

    return p0

    .line 80
    :cond_3
    const-string v0, "tp3"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "tp"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    goto :goto_0

    :cond_4
    const/4 p0, 0x0

    return p0

    :cond_5
    :goto_0
    const-string p2, "takeProfit3"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Lid/analisispasar/ai/LockedPlanCatchUp;->hitLevel(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;D)Z

    move-result p0

    return p0
.end method

.method public static firstEventTimeMs(Lorg/json/JSONObject;Ljava/util/List;Ljava/lang/String;)J
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;",
            "Ljava/lang/String;",
            ")J"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-wide/16 v2, 0x0

    if-eqz v0, :cond_6

    if-eqz v1, :cond_6

    .line 37
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 38
    :cond_0
    const-string v4, "lockBarTime"

    invoke-virtual {v0, v4, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 39
    const-string v6, "priceOffset"

    const-wide/16 v7, 0x0

    invoke-virtual {v0, v6, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    .line 40
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_1
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lid/analisispasar/ai/SignalEngine$Candle;

    if-nez v9, :cond_2

    goto :goto_0

    :cond_2
    cmp-long v10, v4, v2

    if-lez v10, :cond_3

    .line 42
    iget-wide v10, v9, Lid/analisispasar/ai/SignalEngine$Candle;->time:J

    cmp-long v10, v10, v4

    if-gez v10, :cond_3

    goto :goto_0

    .line 43
    :cond_3
    iget-wide v10, v9, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    add-double v13, v10, v6

    .line 44
    iget-wide v10, v9, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    add-double v15, v10, v6

    .line 45
    iget-wide v10, v9, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    add-double v17, v10, v6

    .line 46
    new-instance v12, Lid/analisispasar/ai/LockedPlanEngine$Tick;

    iget-wide v9, v9, Lid/analisispasar/ai/SignalEngine$Candle;->time:J

    invoke-static {v9, v10}, Lid/analisispasar/ai/LockedPlanCatchUp;->candleTimeMs(J)J

    move-result-wide v19

    invoke-direct/range {v12 .. v20}, Lid/analisispasar/ai/LockedPlanEngine$Tick;-><init>(DDDJ)V

    move-object/from16 v9, p2

    .line 47
    invoke-static {v0, v12, v9}, Lid/analisispasar/ai/LockedPlanCatchUp;->eventMatches(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_1

    iget-wide v0, v12, Lid/analisispasar/ai/LockedPlanEngine$Tick;->now:J

    return-wide v0

    .line 49
    :cond_4
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lid/analisispasar/ai/SignalEngine$Candle;

    if-nez v0, :cond_5

    return-wide v2

    .line 50
    :cond_5
    iget-wide v0, v0, Lid/analisispasar/ai/SignalEngine$Candle;->time:J

    invoke-static {v0, v1}, Lid/analisispasar/ai/LockedPlanCatchUp;->candleTimeMs(J)J

    move-result-wide v0

    return-wide v0

    :cond_6
    :goto_1
    return-wide v2
.end method

.method private static hitLevel(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;D)Z
    .locals 4

    .line 101
    invoke-static {p2, p3}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    const-wide/16 v2, 0x0

    cmpl-double v0, p2, v2

    if-nez v0, :cond_0

    goto :goto_2

    .line 102
    :cond_0
    const-string v0, "side"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "long"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_3

    iget-wide v2, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->high:D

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

    .line 103
    :cond_3
    iget-wide v2, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->low:D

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

    .line 95
    const-string v0, "stopLoss"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v0

    .line 96
    const-string v2, "side"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "long"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p0, :cond_2

    iget-wide v4, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->low:D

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

    .line 97
    :cond_2
    iget-wide v4, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->high:D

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

.method public static isLate(JJ)Z
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-lez v0, :cond_0

    sub-long/2addr p2, p0

    const-wide/32 p0, 0x927c0

    cmp-long p0, p2, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static lateSuffix(JJ)Ljava/lang/String;
    .locals 0

    .line 58
    invoke-static {p0, p1, p2, p3}, Lid/analisispasar/ai/LockedPlanCatchUp;->isLate(JJ)Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 59
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, " (terdeteksi "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2, p3}, Lid/analisispasar/ai/LockedPlanCatchUp;->wibClock(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static needsCatchUp(JJ)Z
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-lez v0, :cond_0

    sub-long/2addr p2, p0

    const-wide/32 p0, 0x493e0

    cmp-long p0, p2, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static triggered(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanEngine$Tick;)Z
    .locals 8

    .line 85
    const-string v0, "orderKind"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 86
    const-string v1, "triggerPrice"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v1

    .line 87
    const-string v3, "BUY STOP"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_2

    iget-wide v6, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->high:D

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

    .line 88
    :cond_2
    const-string v3, "SELL STOP"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-wide v6, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->low:D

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

    .line 89
    :cond_5
    iget-wide v0, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->low:D

    iget-wide v2, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    .line 90
    iget-wide v2, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->high:D

    iget-wide v6, p1, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    .line 91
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

.method public static wibClock(J)Ljava/lang/String;
    .locals 3

    .line 70
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH.mm"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 71
    const-string v1, "Asia/Jakarta"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 72
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static withLateLabel(Ljava/lang/String;JJ)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    .line 63
    const-string p0, ""

    .line 64
    :cond_0
    invoke-static {p1, p2, p3, p4}, Lid/analisispasar/ai/LockedPlanCatchUp;->lateSuffix(JJ)Ljava/lang/String;

    move-result-object p1

    .line 65
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    const-string p2, "(terdeteksi "

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    .line 66
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_2
    :goto_0
    return-object p0
.end method
