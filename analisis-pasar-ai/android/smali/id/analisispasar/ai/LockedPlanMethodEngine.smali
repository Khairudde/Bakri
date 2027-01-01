.class public final Lid/analisispasar/ai/LockedPlanMethodEngine;
.super Ljava/lang/Object;
.source "LockedPlanMethodEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static atr(Ljava/util/List;I)D
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;I)D"
        }
    .end annotation

    .line 318
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const-wide/16 v1, 0x0

    if-gt v0, p1, :cond_0

    return-wide v1

    .line 320
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, p1

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_1

    .line 321
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lid/analisispasar/ai/SignalEngine$Candle;

    add-int/lit8 v4, v0, -0x1

    .line 322
    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v4, v4, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    .line 323
    iget-wide v6, v3, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    iget-wide v8, v3, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    sub-double/2addr v6, v8

    iget-wide v8, v3, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    sub-double/2addr v8, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    iget-wide v10, v3, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    sub-double/2addr v10, v4

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    invoke-static {v8, v9, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    invoke-static {v6, v7, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    add-double/2addr v1, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    int-to-double p0, p1

    div-double/2addr v1, p0

    return-wide v1
.end method

.method private static closes(Ljava/util/List;)[D
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;)[D"
        }
    .end annotation

    .line 258
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [D

    const/4 v1, 0x0

    .line 259
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v2, v2, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static decide(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;)Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;
    .locals 35
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;)",
            "Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;"
        }
    .end annotation

    move-object/from16 v0, p1

    if-eqz v0, :cond_1d

    if-eqz p3, :cond_1d

    .line 47
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x23

    if-lt v1, v2, :cond_1d

    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v1

    const/16 v3, 0x32

    if-ge v1, v3, :cond_0

    goto/16 :goto_11

    .line 50
    :cond_0
    invoke-static/range {p3 .. p3}, Lid/analisispasar/ai/LockedPlanMethodEngine;->trendDirection(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    .line 51
    invoke-static {v0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->entryDirection(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    if-eqz p2, :cond_1

    .line 52
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v4

    if-lt v4, v2, :cond_1

    invoke-static/range {p2 .. p2}, Lid/analisispasar/ai/LockedPlanMethodEngine;->entryDirection(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, v3

    .line 53
    :goto_0
    const-string v4, "netral"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Tren "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/LockedPlanMethods;->trendTimeframe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " belum searah EMA dan struktur."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->hold(Ljava/lang/String;)Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;

    move-result-object v0

    return-object v0

    .line 54
    :cond_2
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Entry belum searah tren "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/LockedPlanMethods;->trendTimeframe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->hold(Ljava/lang/String;)Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;

    move-result-object v0

    return-object v0

    .line 55
    :cond_3
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    goto :goto_1

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v0, "Konfirmasi berlawanan dengan tren."

    invoke-static {v0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->hold(Ljava/lang/String;)Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;

    move-result-object v0

    return-object v0

    .line 57
    :cond_4
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v9, v2, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    const/16 v2, 0xe

    .line 58
    invoke-static {v0, v2}, Lid/analisispasar/ai/LockedPlanMethodEngine;->atr(Ljava/util/List;I)D

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmpl-double v2, v4, v6

    if-gtz v2, :cond_5

    const-wide v4, 0x3f847ae147ae147bL    # 0.01

    mul-double/2addr v4, v9

    .line 60
    :cond_5
    const-string v2, "long"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v8, 0x0

    .line 61
    invoke-static {v0, v8}, Lid/analisispasar/ai/LockedPlanMethodEngine;->swing(Ljava/util/List;Z)D

    move-result-wide v11

    .line 62
    invoke-static {v0, v3}, Lid/analisispasar/ai/LockedPlanMethodEngine;->swing(Ljava/util/List;Z)D

    move-result-wide v13

    const-wide/high16 v15, 0x3fd0000000000000L    # 0.25

    mul-double/2addr v15, v4

    if-eqz v1, :cond_6

    sub-double/2addr v11, v15

    goto :goto_2

    :cond_6
    add-double v11, v13, v15

    :goto_2
    const-wide v13, 0x3ff3333333333333L    # 1.2

    mul-double/2addr v13, v4

    if-eqz v1, :cond_7

    sub-double v13, v9, v13

    goto :goto_3

    :cond_7
    add-double/2addr v13, v9

    :goto_3
    if-eqz v1, :cond_8

    .line 65
    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->min(DD)D

    move-result-wide v11

    goto :goto_4

    :cond_8
    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->max(DD)D

    move-result-wide v11

    :goto_4
    move-wide/from16 v17, v11

    sub-double v11, v9, v17

    .line 66
    invoke-static {v11, v12}, Ljava/lang/Math;->abs(D)D

    move-result-wide v11

    cmpl-double v0, v11, v6

    if-gtz v0, :cond_9

    .line 67
    const-string v0, "Stop loss tidak valid."

    invoke-static {v0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->hold(Ljava/lang/String;)Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;

    move-result-object v0

    return-object v0

    :cond_9
    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/LockedPlanMethods;->minStopPct(Ljava/lang/String;)D

    move-result-wide v13

    const-wide/high16 v15, 0x4059000000000000L    # 100.0

    div-double/2addr v13, v15

    mul-double/2addr v13, v9

    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/LockedPlanMethods;->minStopAtr(Ljava/lang/String;)D

    move-result-wide v15

    mul-double/2addr v15, v4

    invoke-static/range {v13 .. v16}, Ljava/lang/Math;->max(DD)D

    move-result-wide v13

    cmpl-double v0, v11, v13

    if-gez v0, :cond_widen_done

    move-wide v11, v13

    if-eqz v1, :cond_widen_short

    sub-double v17, v9, v13

    goto :goto_widen

    :cond_widen_short
    add-double v17, v9, v13

    :goto_widen
    :cond_widen_done
    const-wide v13, 0x3ffccccccccccccdL    # 1.8

    mul-double v15, v11, v13

    if-eqz v1, :cond_a

    add-double/2addr v15, v9

    goto :goto_5

    :cond_a
    sub-double v15, v9, v15

    :goto_5
    move-wide/from16 v19, v15

    const-wide/high16 v15, 0x4004000000000000L    # 2.5

    mul-double/2addr v15, v11

    if-eqz v1, :cond_b

    add-double/2addr v15, v9

    goto :goto_6

    :cond_b
    sub-double v15, v9, v15

    :goto_6
    move-wide/from16 v21, v15

    const-wide/high16 v15, 0x400c000000000000L    # 3.5

    mul-double/2addr v11, v15

    if-eqz v1, :cond_c

    add-double/2addr v11, v9

    goto :goto_7

    :cond_c
    sub-double v11, v9, v11

    :goto_7
    move-wide/from16 v23, v11

    const-wide v11, 0x3fc3333333333333L    # 0.15

    mul-double/2addr v11, v4

    move-wide v15, v11

    sub-double v11, v9, v15

    add-double/2addr v15, v9

    add-double v25, v11, v15

    const-wide/high16 v27, 0x4000000000000000L    # 2.0

    div-double v25, v25, v27

    sub-double v27, v19, v25

    .line 75
    invoke-static/range {v27 .. v28}, Ljava/lang/Math;->abs(D)D

    move-result-wide v27

    sub-double v29, v25, v17

    invoke-static/range {v29 .. v30}, Ljava/lang/Math;->abs(D)D

    move-result-wide v29

    div-double v27, v27, v29

    const-wide v29, 0x3e45798ee2308c3aL    # 1.0E-8

    add-double v29, v27, v29

    cmpl-double v0, v29, v13

    if-gez v0, :cond_d

    .line 76
    const-string v0, "R:R ke TP1 di bawah 1,80."

    invoke-static {v0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->hold(Ljava/lang/String;)Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;

    move-result-object v0

    return-object v0

    :cond_d
    if-eqz v1, :cond_e

    cmpg-double v0, v17, v11

    if-gez v0, :cond_1b

    cmpl-double v0, v19, v15

    if-lez v0, :cond_1b

    cmpl-double v0, v21, v19

    if-lez v0, :cond_1b

    cmpl-double v0, v23, v21

    if-lez v0, :cond_1b

    goto :goto_8

    :cond_e
    cmpl-double v0, v17, v15

    if-lez v0, :cond_1b

    cmpg-double v0, v19, v11

    if-gez v0, :cond_1b

    cmpg-double v0, v21, v19

    if-gez v0, :cond_1b

    cmpg-double v0, v23, v21

    if-gez v0, :cond_1b

    :goto_8
    sub-double v13, v17, v25

    .line 81
    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v29

    div-double v29, v29, v25

    const-wide/high16 v31, 0x4059000000000000L    # 100.0

    mul-double v29, v29, v31

    sub-double v33, v23, v25

    .line 82
    invoke-static/range {v33 .. v34}, Ljava/lang/Math;->abs(D)D

    move-result-wide v33

    div-double v33, v33, v25

    mul-double v33, v33, v31

    .line 83
    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/LockedPlanMethods;->maxStopPct(Ljava/lang/String;)D

    move-result-wide v25

    const-wide v31, 0x3e112e0be826d695L    # 1.0E-9

    add-double v25, v25, v31

    cmpl-double v0, v29, v25

    if-lez v0, :cond_f

    .line 84
    const-string v0, "SL melewati batas jarak metode."

    invoke-static {v0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->hold(Ljava/lang/String;)Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;

    move-result-object v0

    return-object v0

    .line 86
    :cond_f
    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/LockedPlanMethods;->maxStopAtr(Ljava/lang/String;)D

    move-result-wide v25

    cmpl-double v0, v25, v6

    if-lez v0, :cond_10

    .line 87
    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    mul-double v4, v4, v25

    const-wide v13, 0x3d719799812dea11L    # 1.0E-12

    add-double/2addr v4, v13

    cmpl-double v0, v6, v4

    if-lez v0, :cond_10

    .line 88
    const-string v0, "SL melewati batas ATR timeframe entry."

    invoke-static {v0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->hold(Ljava/lang/String;)Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;

    move-result-object v0

    return-object v0

    .line 90
    :cond_10
    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/LockedPlanMethods;->maxTargetPct(Ljava/lang/String;)D

    move-result-wide v4

    add-double v4, v4, v31

    cmpl-double v0, v33, v4

    if-lez v0, :cond_11

    .line 91
    const-string v0, "TP3 melewati batas jarak metode."

    invoke-static {v0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->hold(Ljava/lang/String;)Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;

    move-result-object v0

    return-object v0

    :cond_11
    cmpl-double v0, v9, v11

    if-ltz v0, :cond_12

    cmpg-double v0, v9, v15

    if-gtz v0, :cond_12

    goto :goto_9

    :cond_12
    move v3, v8

    :goto_9
    if-eqz v1, :cond_15

    if-eqz v3, :cond_13

    .line 99
    const-string v0, "BUY"

    goto :goto_a

    :cond_13
    cmpg-double v0, v15, v9

    if-gez v0, :cond_14

    .line 102
    const-string v0, "BUY LIMIT"

    goto :goto_c

    .line 105
    :cond_14
    const-string v0, "BUY STOP"

    goto :goto_b

    :cond_15
    if-eqz v3, :cond_16

    .line 109
    const-string v0, "SELL"

    :goto_a
    move-object v8, v0

    move-wide v13, v15

    move-wide v15, v9

    goto :goto_d

    :cond_16
    cmpl-double v0, v11, v9

    if-lez v0, :cond_17

    .line 112
    const-string v0, "SELL LIMIT"

    :goto_b
    move-object v8, v0

    move-wide v13, v15

    move-wide v15, v11

    goto :goto_d

    .line 115
    :cond_17
    const-string v0, "SELL STOP"

    :goto_c
    move-object v8, v0

    move-wide v13, v15

    :goto_d
    const-wide v3, 0x400199999999999aL    # 2.2

    cmpl-double v0, v27, v3

    if-ltz v0, :cond_18

    .line 117
    const-string v0, "A"

    goto :goto_e

    :cond_18
    const-wide v3, 0x3ffccccccccccccdL    # 1.8

    cmpl-double v0, v27, v3

    if-ltz v0, :cond_19

    const-string v0, "B"

    goto :goto_e

    :cond_19
    const-string v0, "C"

    .line 118
    :goto_e
    new-instance v4, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;

    if-eqz v1, :cond_1a

    goto :goto_f

    :cond_1a
    const-string v2, "short"

    :goto_f
    move-object v7, v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-wide/from16 v25, v27

    move-object/from16 v27, v0

    invoke-direct/range {v4 .. v27}, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;-><init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDDDDDDDLjava/lang/String;)V

    return-object v4

    :cond_1b
    if-eqz v1, :cond_1c

    .line 80
    const-string v0, "Level BUY tidak tersusun rapi."

    goto :goto_10

    :cond_1c
    const-string v0, "Level SELL tidak tersusun rapi."

    :goto_10
    invoke-static {v0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->hold(Ljava/lang/String;)Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;

    move-result-object v0

    return-object v0

    .line 48
    :cond_1d
    :goto_11
    const-string v0, "Candle belum cukup untuk menyusun setup."

    invoke-static {v0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->hold(Ljava/lang/String;)Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;

    move-result-object v0

    return-object v0
.end method

.method private static ema([DI)[Ljava/lang/Double;
    .locals 9

    .line 264
    array-length v0, p0

    new-array v0, v0, [Ljava/lang/Double;

    if-lez p1, :cond_2

    .line 265
    array-length v1, p0

    if-ge v1, p1, :cond_0

    goto :goto_2

    :cond_0
    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p1, :cond_1

    .line 267
    aget-wide v4, p0, v3

    add-double/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    int-to-double v3, p1

    div-double/2addr v1, v3

    add-int/lit8 v3, p1, -0x1

    .line 269
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v0, v3

    add-int/lit8 v3, p1, 0x1

    int-to-double v3, v3

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    div-double/2addr v5, v3

    .line 271
    :goto_1
    array-length v3, p0

    if-ge p1, v3, :cond_2

    .line 272
    aget-wide v3, p0, p1

    mul-double/2addr v3, v5

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v7, v5

    mul-double/2addr v1, v7

    add-double/2addr v1, v3

    .line 273
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    aput-object v3, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    return-object v0
.end method

.method private static entryDirection(Ljava/util/List;)Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 243
    invoke-static {p0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->closes(Ljava/util/List;)[D

    move-result-object p0

    const/16 v0, 0xe

    .line 244
    invoke-static {p0, v0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->rsi([DI)[Ljava/lang/Double;

    move-result-object v0

    invoke-static {v0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->last([Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v0

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 246
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    const-wide v6, 0x404b800000000000L    # 55.0

    cmpl-double v4, v4, v6

    if-ltz v4, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    const-wide v6, 0x4046800000000000L    # 45.0

    cmpg-double v0, v4, v6

    if-gtz v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    const/16 v4, 0x14

    .line 247
    invoke-static {p0, v4}, Lid/analisispasar/ai/LockedPlanMethodEngine;->ema([DI)[Ljava/lang/Double;

    move-result-object v4

    invoke-static {v4}, Lid/analisispasar/ai/LockedPlanMethodEngine;->last([Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v4

    const/16 v5, 0x32

    .line 248
    invoke-static {p0, v5}, Lid/analisispasar/ai/LockedPlanMethodEngine;->ema([DI)[Ljava/lang/Double;

    move-result-object v5

    invoke-static {v5}, Lid/analisispasar/ai/LockedPlanMethodEngine;->last([Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v5

    if-eqz v4, :cond_4

    if-eqz v5, :cond_4

    .line 249
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v8

    cmpl-double v6, v6, v8

    if-lez v6, :cond_2

    move v4, v2

    goto :goto_1

    :cond_2
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    cmpg-double v4, v6, v4

    if-gez v4, :cond_3

    move v4, v1

    goto :goto_1

    :cond_3
    move v4, v3

    :goto_1
    add-int/2addr v0, v4

    .line 250
    :cond_4
    invoke-static {p0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->macdHist([D)D

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmpl-double p0, v4, v6

    if-lez p0, :cond_5

    move v1, v2

    goto :goto_2

    :cond_5
    cmpg-double p0, v4, v6

    if-gez p0, :cond_6

    goto :goto_2

    :cond_6
    move v1, v3

    :goto_2
    add-int/2addr v0, v1

    const/4 p0, 0x2

    if-lt v0, p0, :cond_7

    .line 252
    const-string p0, "long"

    return-object p0

    :cond_7
    const/4 p0, -0x2

    if-gt v0, p0, :cond_8

    .line 253
    const-string p0, "short"

    return-object p0

    .line 254
    :cond_8
    const-string p0, "netral"

    return-object p0
.end method

.method private static hold(Ljava/lang/String;)Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;
    .locals 24

    .line 204
    new-instance v0, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;

    const-wide/16 v21, 0x0

    const-string v23, "D"

    const/4 v1, 0x1

    const-string v3, "long"

    const-string v4, "BUY STOP"

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const-wide/16 v17, 0x0

    const-wide/16 v19, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v0 .. v23}, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;-><init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDDDDDDDLjava/lang/String;)V

    return-object v0
.end method

.method private static last([Ljava/lang/Double;)Ljava/lang/Double;
    .locals 2

    .line 348
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    aget-object v1, p0, v0

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static macdHist([D)D
    .locals 9

    const/16 v0, 0xc

    .line 301
    invoke-static {p0, v0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->ema([DI)[Ljava/lang/Double;

    move-result-object v0

    const/16 v1, 0x1a

    .line 302
    invoke-static {p0, v1}, Lid/analisispasar/ai/LockedPlanMethodEngine;->ema([DI)[Ljava/lang/Double;

    move-result-object v1

    .line 303
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    .line 304
    :goto_0
    array-length v5, p0

    if-ge v4, v5, :cond_1

    .line 305
    aget-object v5, v0, v4

    if-eqz v5, :cond_0

    aget-object v6, v1, v4

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    aget-object v7, v1, v4

    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    sub-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 307
    :cond_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p0

    const-wide/16 v0, 0x0

    const/16 v4, 0x9

    if-ge p0, v4, :cond_2

    return-wide v0

    .line 308
    :cond_2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p0

    new-array v5, p0, [D

    .line 309
    :goto_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-ge v3, v6, :cond_3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Double;

    invoke-virtual {v6}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    aput-wide v6, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 310
    :cond_3
    invoke-static {v5, v4}, Lid/analisispasar/ai/LockedPlanMethodEngine;->ema([DI)[Ljava/lang/Double;

    move-result-object v2

    add-int/lit8 p0, p0, -0x1

    .line 311
    aget-wide v3, v5, p0

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    .line 312
    invoke-static {v2}, Lid/analisispasar/ai/LockedPlanMethodEngine;->last([Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v2

    if-nez v2, :cond_4

    return-wide v0

    .line 314
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    sub-double/2addr v0, v2

    return-wide v0
.end method

.method private static rsi([DI)[Ljava/lang/Double;
    .locals 24

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 279
    array-length v2, v0

    new-array v2, v2, [Ljava/lang/Double;

    .line 280
    array-length v3, v0

    if-gt v3, v1, :cond_0

    goto/16 :goto_5

    :cond_0
    const-wide/16 v4, 0x0

    move-wide v7, v4

    move-wide v9, v7

    const/4 v6, 0x1

    :goto_0
    if-gt v6, v1, :cond_2

    .line 284
    aget-wide v11, v0, v6

    add-int/lit8 v13, v6, -0x1

    aget-wide v13, v0, v13

    sub-double/2addr v11, v13

    cmpl-double v13, v11, v4

    if-ltz v13, :cond_1

    add-double/2addr v7, v11

    goto :goto_1

    :cond_1
    sub-double/2addr v9, v11

    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    int-to-double v11, v1

    div-double/2addr v7, v11

    div-double/2addr v9, v11

    cmpl-double v6, v9, v4

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v15, 0x4059000000000000L    # 100.0

    if-nez v6, :cond_3

    move-wide/from16 v17, v15

    goto :goto_2

    :cond_3
    div-double v17, v7, v9

    add-double v17, v17, v13

    div-double v17, v15, v17

    sub-double v17, v15, v17

    .line 290
    :goto_2
    invoke-static/range {v17 .. v18}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    aput-object v6, v2, v1

    add-int/lit8 v6, v1, 0x1

    const/16 v17, 0x1

    .line 291
    :goto_3
    array-length v3, v0

    if-ge v6, v3, :cond_5

    .line 292
    aget-wide v18, v0, v6

    add-int/lit8 v3, v6, -0x1

    aget-wide v20, v0, v3

    move-wide/from16 v22, v13

    sub-double v13, v18, v20

    add-int/lit8 v3, v1, -0x1

    int-to-double v0, v3

    mul-double/2addr v7, v0

    .line 293
    invoke-static {v13, v14, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v18

    add-double v7, v7, v18

    div-double/2addr v7, v11

    mul-double/2addr v9, v0

    neg-double v0, v13

    .line 294
    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    add-double/2addr v9, v0

    div-double/2addr v9, v11

    cmpl-double v0, v9, v4

    if-nez v0, :cond_4

    move-wide v0, v15

    goto :goto_4

    :cond_4
    div-double v0, v7, v9

    add-double v0, v0, v22

    div-double v0, v15, v0

    sub-double v0, v15, v0

    .line 295
    :goto_4
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    aput-object v0, v2, v6

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-wide/from16 v13, v22

    goto :goto_3

    :cond_5
    :goto_5
    return-object v2
.end method

.method private static structureBias(Ljava/util/List;)Ljava/lang/String;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 223
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const-string v1, "netral"

    const/16 v2, 0x8

    if-ge v0, v2, :cond_0

    return-object v1

    .line 224
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x4

    .line 229
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v2

    const/4 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    const-wide/high16 v3, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    const-wide/high16 v5, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    move-wide v9, v3

    move-wide v7, v5

    :goto_0
    if-ge v2, v0, :cond_1

    .line 230
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v11, v11, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    .line 231
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v11, v11, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 233
    :cond_1
    :goto_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 234
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v11, v2, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    invoke-static {v5, v6, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    .line 235
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v11, v2, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    invoke-static {v3, v4, v11, v12}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    cmpl-double p0, v5, v7

    if-lez p0, :cond_3

    cmpl-double p0, v3, v9

    if-lez p0, :cond_3

    .line 237
    const-string p0, "long"

    return-object p0

    :cond_3
    cmpg-double p0, v5, v7

    if-gez p0, :cond_4

    cmpg-double p0, v3, v9

    if-gez p0, :cond_4

    .line 238
    const-string p0, "short"

    return-object p0

    :cond_4
    return-object v1
.end method

.method private static swing(Ljava/util/List;Z)D
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;Z)D"
        }
    .end annotation

    .line 330
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v0, v0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    .line 331
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    :goto_0
    const/4 v3, 0x3

    if-lt v2, v3, :cond_7

    add-int/lit8 v3, v2, -0x3

    :goto_1
    add-int/lit8 v4, v2, 0x3

    if-gt v3, v4, :cond_3

    if-ne v3, v2, :cond_0

    goto :goto_2

    .line 335
    :cond_0
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lid/analisispasar/ai/SignalEngine$Candle;

    if-eqz p1, :cond_1

    iget-wide v4, v4, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v6, v6, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    cmpl-double v4, v4, v6

    if-ltz v4, :cond_2

    goto :goto_5

    :cond_1
    iget-wide v4, v4, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v6, v6, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    cmpg-double v4, v4, v6

    if-gtz v4, :cond_2

    goto :goto_5

    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 341
    :cond_3
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lid/analisispasar/ai/SignalEngine$Candle;

    if-eqz p1, :cond_4

    iget-wide v3, v3, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    goto :goto_3

    :cond_4
    iget-wide v3, v3, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    :goto_3
    if-eqz p1, :cond_5

    cmpl-double v5, v3, v0

    if-lez v5, :cond_6

    goto :goto_4

    :cond_5
    cmpg-double v5, v3, v0

    if-gez v5, :cond_6

    :goto_4
    return-wide v3

    :cond_6
    :goto_5
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_7
    return-wide v0
.end method

.method public static toPlan(Lorg/json/JSONObject;Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Candle;)Lorg/json/JSONObject;
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v3, p5

    move-object/from16 v5, p9

    .line 122
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 123
    const-string v7, "assetId"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "auto"

    const-string v10, "exchange"

    invoke-virtual {v0, v10, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v11, "spot"

    const-string v12, "marketType"

    invoke-virtual {v0, v12, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v9, v11, v2}, Lid/analisispasar/ai/LockedPlanMethods;->planKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-wide/16 v13, 0x0

    .line 124
    const-string v9, "priceOffset"

    invoke-virtual {v0, v9, v13, v14}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v13

    .line 125
    const-string v11, "key"

    invoke-virtual {v6, v11, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 126
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 127
    const-string v7, "symbol"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 128
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 129
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v12, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 130
    const-string v7, "method"

    invoke-virtual {v6, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 131
    const-string v7, "timeframe"

    move-object/from16 v8, p3

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 132
    const-string v7, "trendTimeframe"

    invoke-static {v2}, Lid/analisispasar/ai/LockedPlanMethods;->trendTimeframe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-nez p4, :cond_0

    .line 133
    sget-object v7, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    move-object/from16 v7, p4

    :goto_0
    const-string v8, "fallbackNote"

    invoke-virtual {v6, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v7, 0x2

    .line 134
    const-string v8, "decimals"

    invoke-virtual {v0, v8, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v6, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 135
    invoke-virtual {v6, v9, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 136
    const-string v0, "lockedAt"

    invoke-virtual {v6, v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 137
    const-string v0, "updatedAt"

    invoke-virtual {v6, v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 138
    const-string v0, "activationNotified"

    const/4 v7, 0x0

    invoke-virtual {v6, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 139
    const-string v0, "activatedAt"

    sget-object v8, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v6, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 140
    const-string v0, "tp1Hit"

    invoke-virtual {v6, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 141
    const-string v0, "tp2Hit"

    invoke-virtual {v6, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 142
    const-string v0, "tp3Hit"

    invoke-virtual {v6, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 143
    const-string v0, "source"

    const-string v8, "technical"

    invoke-virtual {v6, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 144
    const-string v0, "sourceLabel"

    const-string v8, "Mesin Teknikal"

    invoke-virtual {v6, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 145
    const-string v0, "summaryLocked"

    const/4 v8, 0x1

    invoke-virtual {v6, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    if-nez p7, :cond_1

    .line 146
    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_1

    :cond_1
    invoke-static/range {p7 .. p8}, Lid/analisispasar/ai/LockedPlanEngine;->refreshNote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    const-string v8, "refreshNote"

    invoke-virtual {v6, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v5, :cond_2

    .line 148
    const-string v0, "lockBarTime"

    iget-wide v8, v5, Lid/analisispasar/ai/SignalEngine$Candle;->time:J

    invoke-virtual {v6, v0, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 149
    const-string v0, "lockBarHigh"

    iget-wide v8, v5, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    invoke-virtual {v6, v0, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 150
    const-string v0, "lockBarLow"

    iget-wide v8, v5, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    invoke-virtual {v6, v0, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 152
    :cond_2
    iget-boolean v0, v1, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->hold:Z

    const-string v5, "riskReward"

    const-string v8, "takeProfit3"

    const-string v9, "takeProfit2"

    const-string v10, "takeProfit1"

    const-string v11, "stopLoss"

    const-string v12, "triggerPrice"

    const-string v15, "entry"

    const-string v7, "entryHigh"

    move/from16 p3, v0

    const-string v0, "entryLow"

    const-string v3, "grade"

    const-string v4, "side"

    move-wide/from16 v16, v13

    const-string v13, "orderKind"

    const-string v14, "expiresAt"

    const-string v2, "holdReason"

    move-object/from16 p4, v5

    const-string v5, "status"

    if-eqz p3, :cond_3

    move-object/from16 p3, v8

    .line 153
    const-string v8, "hold"

    invoke-virtual {v6, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 154
    iget-object v5, v1, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->reason:Ljava/lang/String;

    invoke-virtual {v6, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide/32 v16, 0x1d4c0

    add-long v1, p5, v16

    .line 155
    invoke-virtual {v6, v14, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 156
    const-string v1, "BUY STOP"

    invoke-virtual {v6, v13, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 157
    const-string v1, "long"

    invoke-virtual {v6, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 158
    const-string v1, "D"

    invoke-virtual {v6, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v1, 0x0

    .line 159
    invoke-virtual {v6, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 160
    invoke-virtual {v6, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 161
    invoke-virtual {v6, v15, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 162
    invoke-virtual {v6, v12, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 163
    invoke-virtual {v6, v11, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 164
    invoke-virtual {v6, v10, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 165
    invoke-virtual {v6, v9, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-object/from16 v8, p3

    .line 166
    invoke-virtual {v6, v8, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-object/from16 v0, p4

    .line 167
    invoke-virtual {v6, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 168
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    move-object/from16 v1, p1

    .line 169
    iget-object v1, v1, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->reason:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 170
    const-string v1, "notes"

    invoke-virtual {v6, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 171
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 172
    const-string v1, "Jangan memaksa entry. Setup dicek ulang pada pemindaian berikutnya."

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 173
    const-string v1, "rules"

    invoke-virtual {v6, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v6

    :cond_3
    move-object/from16 v18, p4

    move-object/from16 p3, v8

    .line 176
    const-string v8, "waiting"

    invoke-virtual {v6, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 177
    sget-object v5, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v6, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 178
    invoke-static/range {p2 .. p2}, Lid/analisispasar/ai/LockedPlanMethods;->lifetimeMs(Ljava/lang/String;)J

    move-result-wide v19

    move-object/from16 p0, v9

    add-long v8, p5, v19

    invoke-virtual {v6, v14, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 179
    iget-object v2, v1, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->orderKind:Ljava/lang/String;

    invoke-virtual {v6, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 180
    iget-object v2, v1, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->side:Ljava/lang/String;

    invoke-virtual {v6, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 181
    iget-object v2, v1, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->grade:Ljava/lang/String;

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 182
    iget-wide v2, v1, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->entryLow:D

    add-double v2, v2, v16

    invoke-virtual {v6, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 183
    iget-wide v2, v1, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->entryHigh:D

    add-double v2, v2, v16

    invoke-virtual {v6, v7, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 184
    iget-wide v2, v1, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->entry:D

    add-double v2, v2, v16

    invoke-virtual {v6, v15, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 185
    iget-wide v2, v1, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->triggerPrice:D

    add-double v2, v2, v16

    invoke-virtual {v6, v12, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 186
    iget-wide v2, v1, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->stopLoss:D

    add-double v2, v2, v16

    invoke-virtual {v6, v11, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 187
    iget-wide v2, v1, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->takeProfit1:D

    add-double v2, v2, v16

    invoke-virtual {v6, v10, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 188
    iget-wide v2, v1, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->takeProfit2:D

    add-double v2, v2, v16

    move-object/from16 v0, p0

    invoke-virtual {v6, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 189
    iget-wide v2, v1, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->takeProfit3:D

    add-double v2, v2, v16

    move-object/from16 v8, p3

    invoke-virtual {v6, v8, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 190
    iget-wide v2, v1, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->riskReward:D

    move-object/from16 v0, v18

    invoke-virtual {v6, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 191
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 192
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Metode "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v3, p2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": level dikunci oleh mesin teknikal."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 193
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "R:R ke TP1 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v4, v1, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->riskReward:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v4, "%.2f"

    invoke-static {v3, v4, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 194
    const-string v1, "notes"

    invoke-virtual {v6, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 195
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 196
    const-string v1, "Masuk hanya setelah pemicu tercapai."

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 197
    const-string v1, "Jangan menggeser Stop Loss menjauh."

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 198
    const-string v1, "Rencana selesai di TP3, SL, atau batas waktu."

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 199
    const-string v1, "rules"

    invoke-virtual {v6, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v6
.end method

.method private static trendDirection(Ljava/util/List;)Ljava/lang/String;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 208
    invoke-static {p0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->closes(Ljava/util/List;)[D

    move-result-object v0

    .line 209
    array-length v1, v0

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    aget-wide v3, v0, v1

    const/16 v1, 0x14

    .line 210
    invoke-static {v0, v1}, Lid/analisispasar/ai/LockedPlanMethodEngine;->ema([DI)[Ljava/lang/Double;

    move-result-object v1

    invoke-static {v1}, Lid/analisispasar/ai/LockedPlanMethodEngine;->last([Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v1

    const/16 v5, 0x32

    .line 211
    invoke-static {v0, v5}, Lid/analisispasar/ai/LockedPlanMethodEngine;->ema([DI)[Ljava/lang/Double;

    move-result-object v6

    invoke-static {v6}, Lid/analisispasar/ai/LockedPlanMethodEngine;->last([Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v6

    .line 212
    array-length v7, v0

    sub-int/2addr v7, v2

    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/16 v7, 0xc8

    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v0, v5}, Lid/analisispasar/ai/LockedPlanMethodEngine;->ema([DI)[Ljava/lang/Double;

    move-result-object v0

    invoke-static {v0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->last([Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v0

    .line 213
    const-string v5, "netral"

    if-eqz v1, :cond_4

    if-eqz v6, :cond_4

    if-nez v0, :cond_0

    goto :goto_2

    .line 214
    :cond_0
    invoke-static {p0}, Lid/analisispasar/ai/LockedPlanMethodEngine;->structureBias(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    .line 215
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    invoke-virtual {v6}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    cmpl-double v7, v7, v9

    const-string v8, "short"

    const/4 v9, 0x0

    if-lez v7, :cond_1

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v10

    cmpl-double v7, v3, v10

    if-ltz v7, :cond_1

    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    move v7, v2

    goto :goto_0

    :cond_1
    move v7, v9

    .line 216
    :goto_0
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v10

    invoke-virtual {v6}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    cmpg-double v1, v10, v12

    const-string v6, "long"

    if-gez v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    cmpg-double v0, v3, v0

    if-gtz v0, :cond_2

    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_1

    :cond_2
    move v2, v9

    :goto_1
    if-eqz v7, :cond_3

    if-nez v2, :cond_3

    return-object v6

    :cond_3
    if-eqz v2, :cond_4

    if-nez v7, :cond_4

    return-object v8

    :cond_4
    :goto_2
    return-object v5
.end method
