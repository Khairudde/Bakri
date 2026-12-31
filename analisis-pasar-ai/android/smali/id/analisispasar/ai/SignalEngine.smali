.class public final Lid/analisispasar/ai/SignalEngine;
.super Ljava/lang/Object;
.source "SignalEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lid/analisispasar/ai/SignalEngine$Result;,
        Lid/analisispasar/ai/SignalEngine$Adx;,
        Lid/analisispasar/ai/SignalEngine$Candle;
    }
.end annotation


# static fields
.field public static final MAX_EXTENSION_ATR:D = 1.5

.field public static final MIN_ADX:D = 16.0

.field public static final MIN_RR:D = 1.55


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static adx(Ljava/util/List;I)Lid/analisispasar/ai/SignalEngine$Adx;
    .locals 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;I)",
            "Lid/analisispasar/ai/SignalEngine$Adx;"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 312
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    mul-int/lit8 v3, v1, 0x2

    const/4 v4, 0x0

    if-gt v2, v3, :cond_0

    new-instance v0, Lid/analisispasar/ai/SignalEngine$Adx;

    invoke-direct {v0, v4, v4, v4}, Lid/analisispasar/ai/SignalEngine$Adx;-><init>(Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;)V

    return-object v0

    :cond_0
    const/4 v2, 0x1

    const-wide/16 v5, 0x0

    move v3, v2

    move-wide v7, v5

    move-wide v9, v7

    move-wide v11, v9

    :goto_0
    const/4 v13, 0x0

    if-gt v3, v1, :cond_1

    .line 317
    invoke-static {v0, v3}, Lid/analisispasar/ai/SignalEngine;->directional(Ljava/util/List;I)[D

    move-result-object v14

    .line 318
    aget-wide v15, v14, v13

    add-double/2addr v9, v15

    .line 319
    aget-wide v13, v14, v2

    add-double/2addr v11, v13

    .line 320
    invoke-static {v0, v3}, Lid/analisispasar/ai/SignalEngine;->trueRange(Ljava/util/List;I)D

    move-result-wide v13

    add-double/2addr v7, v13

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    cmpl-double v3, v7, v5

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    if-nez v3, :cond_2

    move-wide/from16 v16, v5

    goto :goto_1

    :cond_2
    mul-double v16, v9, v14

    div-double v16, v16, v7

    :goto_1
    if-nez v3, :cond_3

    move-wide/from16 v18, v5

    goto :goto_2

    :cond_3
    mul-double v18, v11, v14

    div-double v18, v18, v7

    :goto_2
    add-int/lit8 v3, v1, 0x1

    move/from16 v20, v2

    move-wide/from16 v21, v5

    move-wide/from16 v23, v21

    move v2, v13

    .line 327
    :goto_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_9

    .line 328
    invoke-static {v0, v3}, Lid/analisispasar/ai/SignalEngine;->directional(Ljava/util/List;I)[D

    move-result-object v4

    move-wide/from16 v25, v5

    int-to-double v5, v1

    div-double v16, v9, v5

    sub-double v9, v9, v16

    .line 329
    aget-wide v16, v4, v13

    add-double v9, v9, v16

    div-double v16, v11, v5

    sub-double v11, v11, v16

    .line 330
    aget-wide v16, v4, v20

    add-double v11, v11, v16

    div-double v16, v7, v5

    sub-double v7, v7, v16

    .line 331
    invoke-static {v0, v3}, Lid/analisispasar/ai/SignalEngine;->trueRange(Ljava/util/List;I)D

    move-result-wide v16

    add-double v7, v7, v16

    cmpl-double v4, v7, v25

    if-nez v4, :cond_4

    move-wide/from16 v16, v25

    goto :goto_4

    :cond_4
    mul-double v16, v9, v14

    div-double v16, v16, v7

    :goto_4
    if-nez v4, :cond_5

    move-wide/from16 v18, v25

    goto :goto_5

    :cond_5
    mul-double v18, v11, v14

    div-double v18, v18, v7

    :goto_5
    add-double v27, v16, v18

    cmpl-double v4, v27, v25

    if-nez v4, :cond_6

    move-wide/from16 v29, v25

    goto :goto_6

    :cond_6
    sub-double v29, v16, v18

    .line 335
    invoke-static/range {v29 .. v30}, Ljava/lang/Math;->abs(D)D

    move-result-wide v29

    mul-double v29, v29, v14

    div-double v29, v29, v27

    :goto_6
    if-ge v2, v1, :cond_7

    add-double v23, v23, v29

    add-int/lit8 v2, v2, 0x1

    if-ne v2, v1, :cond_8

    div-double v21, v23, v5

    goto :goto_7

    :cond_7
    add-int/lit8 v4, v1, -0x1

    int-to-double v13, v4

    mul-double v21, v21, v13

    add-double v21, v21, v29

    div-double v21, v21, v5

    :cond_8
    :goto_7
    add-int/lit8 v3, v3, 0x1

    move-wide/from16 v5, v25

    const/4 v13, 0x0

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    goto :goto_3

    .line 344
    :cond_9
    new-instance v0, Lid/analisispasar/ai/SignalEngine$Adx;

    if-lt v2, v1, :cond_a

    invoke-static/range {v21 .. v22}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    goto :goto_8

    :cond_a
    const/4 v4, 0x0

    :goto_8
    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-static/range {v18 .. v19}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-direct {v0, v4, v1, v2}, Lid/analisispasar/ai/SignalEngine$Adx;-><init>(Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;)V

    return-object v0
.end method

.method public static analyze(Ljava/util/List;Ljava/util/List;)Lid/analisispasar/ai/SignalEngine$Result;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;)",
            "Lid/analisispasar/ai/SignalEngine$Result;"
        }
    .end annotation

    .line 64
    const-string v0, "1H"

    const-string v1, "4H"

    invoke-static {p0, p1, v0, v1}, Lid/analisispasar/ai/SignalEngine;->analyze(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Lid/analisispasar/ai/SignalEngine$Result;

    move-result-object p0

    return-object p0
.end method

.method public static analyze(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Lid/analisispasar/ai/SignalEngine$Result;
    .locals 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lid/analisispasar/ai/SignalEngine$Result;"
        }
    .end annotation

    move-object/from16 v0, p0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_23

    .line 68
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/16 v4, 0x32

    if-ge v3, v4, :cond_0

    goto/16 :goto_e

    .line 71
    :cond_0
    invoke-static {v0}, Lid/analisispasar/ai/SignalEngine;->closes(Ljava/util/List;)[D

    move-result-object v3

    .line 72
    array-length v5, v3

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    aget-wide v7, v3, v5

    const/16 v5, 0x14

    .line 73
    invoke-static {v3, v5}, Lid/analisispasar/ai/SignalEngine;->ema([DI)[Ljava/lang/Double;

    move-result-object v5

    invoke-static {v5}, Lid/analisispasar/ai/SignalEngine;->last([Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v9

    .line 74
    invoke-static {v3, v4}, Lid/analisispasar/ai/SignalEngine;->ema([DI)[Ljava/lang/Double;

    move-result-object v4

    invoke-static {v4}, Lid/analisispasar/ai/SignalEngine;->last([Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v10

    const/16 v4, 0xe

    .line 75
    invoke-static {v3, v4}, Lid/analisispasar/ai/SignalEngine;->rsi([DI)[Ljava/lang/Double;

    move-result-object v3

    invoke-static {v3}, Lid/analisispasar/ai/SignalEngine;->last([Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v3

    .line 76
    invoke-static {v0, v4}, Lid/analisispasar/ai/SignalEngine;->atr(Ljava/util/List;I)[Ljava/lang/Double;

    move-result-object v5

    invoke-static {v5}, Lid/analisispasar/ai/SignalEngine;->last([Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v5

    .line 77
    invoke-static {v0, v4}, Lid/analisispasar/ai/SignalEngine;->adx(Ljava/util/List;I)Lid/analisispasar/ai/SignalEngine$Adx;

    move-result-object v4

    if-eqz v5, :cond_1

    .line 78
    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v11

    cmpl-double v1, v11, v1

    if-lez v1, :cond_1

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    goto :goto_0

    :cond_1
    const-wide v1, 0x3f847ae147ae147bL    # 0.01

    mul-double/2addr v1, v7

    :goto_0
    move-wide v11, v1

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eqz v9, :cond_3

    if-eqz v10, :cond_3

    .line 82
    invoke-virtual {v9}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    cmpl-double v5, v7, v13

    if-lez v5, :cond_2

    invoke-virtual {v9}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    invoke-virtual {v10}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v15

    cmpl-double v5, v13, v15

    if-lez v5, :cond_2

    move v5, v1

    goto :goto_1

    :cond_2
    move v5, v2

    .line 83
    :goto_1
    invoke-virtual {v9}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    cmpg-double v13, v7, v13

    if-gez v13, :cond_4

    invoke-virtual {v9}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    invoke-virtual {v10}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v15

    cmpg-double v13, v13, v15

    if-gez v13, :cond_4

    add-int/lit8 v5, v5, -0x2

    goto :goto_2

    :cond_3
    move v5, v2

    :cond_4
    :goto_2
    if-eqz v3, :cond_6

    .line 86
    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    const-wide v15, 0x404b800000000000L    # 55.0

    cmpl-double v13, v13, v15

    if-ltz v13, :cond_5

    add-int/lit8 v5, v5, 0x1

    .line 87
    :cond_5
    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    const-wide v15, 0x4046800000000000L    # 45.0

    cmpg-double v13, v13, v15

    if-gtz v13, :cond_6

    add-int/lit8 v5, v5, -0x1

    .line 89
    :cond_6
    iget-object v13, v4, Lid/analisispasar/ai/SignalEngine$Adx;->adx:Ljava/lang/Double;

    if-eqz v13, :cond_8

    iget-object v13, v4, Lid/analisispasar/ai/SignalEngine$Adx;->plusDi:Ljava/lang/Double;

    if-eqz v13, :cond_8

    iget-object v13, v4, Lid/analisispasar/ai/SignalEngine$Adx;->minusDi:Ljava/lang/Double;

    if-eqz v13, :cond_8

    iget-object v13, v4, Lid/analisispasar/ai/SignalEngine$Adx;->adx:Ljava/lang/Double;

    invoke-virtual {v13}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    const-wide/high16 v15, 0x4032000000000000L    # 18.0

    cmpl-double v13, v13, v15

    if-ltz v13, :cond_8

    .line 90
    iget-object v13, v4, Lid/analisispasar/ai/SignalEngine$Adx;->plusDi:Ljava/lang/Double;

    invoke-virtual {v13}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    iget-object v15, v4, Lid/analisispasar/ai/SignalEngine$Adx;->minusDi:Ljava/lang/Double;

    invoke-virtual {v15}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v15

    cmpl-double v13, v13, v15

    if-lez v13, :cond_7

    add-int/lit8 v5, v5, 0x1

    .line 91
    :cond_7
    iget-object v13, v4, Lid/analisispasar/ai/SignalEngine$Adx;->minusDi:Ljava/lang/Double;

    invoke-virtual {v13}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    iget-object v15, v4, Lid/analisispasar/ai/SignalEngine$Adx;->plusDi:Ljava/lang/Double;

    invoke-virtual {v15}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v15

    cmpl-double v13, v13, v15

    if-lez v13, :cond_8

    add-int/lit8 v5, v5, -0x1

    :cond_8
    const/4 v13, 0x3

    if-lt v5, v13, :cond_9

    .line 95
    const-string v1, "STRONG BUY"

    goto :goto_3

    :cond_9
    const/4 v1, 0x2

    if-lt v5, v1, :cond_a

    .line 96
    const-string v1, "BUY"

    goto :goto_3

    :cond_a
    const/4 v1, -0x3

    if-gt v5, v1, :cond_b

    .line 97
    const-string v1, "STRONG SELL"

    goto :goto_3

    :cond_b
    const/4 v1, -0x2

    if-gt v5, v1, :cond_c

    .line 98
    const-string v1, "SELL"

    goto :goto_3

    :cond_c
    const-string v1, "NETRAL / TUNGGU"

    .line 100
    :goto_3
    invoke-static {v1}, Lid/analisispasar/ai/SignalEngine;->side(Ljava/lang/String;)I

    move-result v5

    .line 101
    invoke-static/range {p1 .. p1}, Lid/analisispasar/ai/SignalEngine;->htfBias(Ljava/util/List;)I

    move-result v13

    goto :goto_4

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Arah "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " berlawanan dengan tren "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, p3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u2014 tunggu konfirmasi"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v8, v0}, Lid/analisispasar/ai/SignalEngine;->hold(DLjava/lang/String;)Lid/analisispasar/ai/SignalEngine$Result;

    move-result-object v0

    return-object v0

    .line 105
    :goto_4
    invoke-static {v1}, Lid/analisispasar/ai/SignalEngine;->isActionable(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_d

    iget-object v13, v4, Lid/analisispasar/ai/SignalEngine$Adx;->adx:Ljava/lang/Double;

    if-eqz v13, :cond_d

    iget-object v4, v4, Lid/analisispasar/ai/SignalEngine$Adx;->adx:Ljava/lang/Double;

    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    const-wide/high16 v15, 0x4030000000000000L    # 16.0

    cmpg-double v4, v13, v15

    if-gez v4, :cond_d

    .line 106
    const-string v0, "Pasar sideways (ADX lemah)"

    invoke-static {v7, v8, v0}, Lid/analisispasar/ai/SignalEngine;->hold(DLjava/lang/String;)Lid/analisispasar/ai/SignalEngine$Result;

    move-result-object v0

    return-object v0

    .line 108
    :cond_d
    invoke-static {v1}, Lid/analisispasar/ai/SignalEngine;->isActionable(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-static/range {v7 .. v12}, Lid/analisispasar/ai/SignalEngine;->emaTangled(DLjava/lang/Double;Ljava/lang/Double;D)Z

    move-result v4

    move-wide v10, v11

    if-eqz v4, :cond_f

    invoke-static {v3, v5}, Lid/analisispasar/ai/SignalEngine;->momentumConflicts(Ljava/lang/Double;I)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 109
    const-string v0, "Pasar sideways (EMA kusut dan momentum bertentangan)"

    invoke-static {v7, v8, v0}, Lid/analisispasar/ai/SignalEngine;->hold(DLjava/lang/String;)Lid/analisispasar/ai/SignalEngine$Result;

    move-result-object v0

    return-object v0

    :cond_e
    move-wide v10, v11

    .line 112
    :cond_f
    invoke-static {v0}, Lid/analisispasar/ai/SignalEngine;->recentLow(Ljava/util/List;)D

    move-result-wide v3

    .line 113
    invoke-static {v0}, Lid/analisispasar/ai/SignalEngine;->recentHigh(Ljava/util/List;)D

    move-result-wide v14

    .line 114
    invoke-static {v0, v7, v8}, Lid/analisispasar/ai/SignalEngine;->nextSwingHigh(Ljava/util/List;D)Ljava/lang/Double;

    move-result-object v13

    .line 115
    invoke-static {v0, v7, v8}, Lid/analisispasar/ai/SignalEngine;->nextSwingLow(Ljava/util/List;D)Ljava/lang/Double;

    move-result-object v5

    move-object v12, v1

    .line 117
    invoke-static/range {v7 .. v12}, Lid/analisispasar/ai/SignalEngine;->isOverextended(DLjava/lang/Double;DLjava/lang/String;)Z

    move-result v1

    move-object/from16 v16, v9

    if-nez v1, :cond_11

    move-wide v9, v10

    move-object v11, v12

    move-object v12, v5

    .line 118
    invoke-static/range {v7 .. v13}, Lid/analisispasar/ai/SignalEngine;->chasingNearbyBarrier(DDLjava/lang/String;Ljava/lang/Double;Ljava/lang/Double;)Z

    move-result v1

    move-object v12, v11

    move-wide v10, v9

    if-eqz v1, :cond_10

    goto :goto_5

    :cond_10
    move v6, v2

    :cond_11
    :goto_5
    if-eqz v6, :cond_12

    if-nez v16, :cond_12

    .line 120
    const-string v0, "Harga terlalu jauh dari EMA20 dan struktur pullback belum jelas \u2014 tunggu"

    invoke-static {v7, v8, v0}, Lid/analisispasar/ai/SignalEngine;->hold(DLjava/lang/String;)Lid/analisispasar/ai/SignalEngine$Result;

    move-result-object v0

    return-object v0

    .line 125
    :cond_12
    invoke-static {v12}, Lid/analisispasar/ai/SignalEngine;->side(Ljava/lang/String;)I

    move-result v1

    const-string v2, "Harga overextended; tunggu pullback"

    const-string v5, "R:R ke TP1 di bawah 1,55 \u2014 tunggu setup yang lebih layak"

    const-string v9, "Struktur entry/SL/TP belum valid \u2014 tunggu konfirmasi"

    move/from16 p1, v1

    move-object/from16 p2, v2

    const-wide v17, 0x3fd6666666666666L    # 0.35

    const-wide v19, 0x3fa999999999999aL    # 0.05

    const-wide v21, 0x3fe999999999999aL    # 0.8

    const-wide/high16 v23, 0x3fd0000000000000L    # 0.25

    const-wide v25, 0x3feccccccccccccdL    # 0.9

    const-string v13, ""

    const-wide v27, 0x3ff8cccccccccccdL    # 1.55

    if-lez p1, :cond_1a

    if-eqz v6, :cond_13

    if-eqz v16, :cond_13

    mul-double v14, v10, v19

    sub-double v14, v7, v14

    .line 126
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v19

    mul-double v16, v10, v17

    add-double v1, v19, v16

    invoke-static {v14, v15, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    move-wide/from16 v29, v10

    move-object v10, v12

    move-wide v11, v1

    move-wide/from16 v1, v29

    goto :goto_6

    :cond_13
    move-wide v1, v10

    move-object v10, v12

    move-wide v11, v7

    :goto_6
    mul-double v14, v1, v25

    sub-double v14, v11, v14

    .line 127
    invoke-static {v3, v4, v14, v15}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    mul-double v14, v1, v23

    sub-double/2addr v3, v14

    sub-double v14, v11, v3

    mul-double v1, v1, v21

    .line 128
    invoke-static {v14, v15, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    mul-double v1, v1, v27

    add-double/2addr v1, v11

    .line 130
    invoke-static {v0, v11, v12}, Lid/analisispasar/ai/SignalEngine;->nextSwingHigh(Ljava/util/List;D)Ljava/lang/Double;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 131
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v16

    cmpg-double v16, v16, v1

    if-gez v16, :cond_14

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    :cond_14
    sub-double v16, v1, v11

    move-wide/from16 p0, v1

    const-wide v0, 0x3e112e0be826d695L    # 1.0E-9

    .line 132
    invoke-static {v14, v15, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    div-double v17, v16, v0

    cmpg-double v0, v3, v11

    if-gez v0, :cond_19

    cmpl-double v0, p0, v11

    if-gtz v0, :cond_15

    goto :goto_9

    :cond_15
    cmpg-double v0, v17, v27

    if-gez v0, :cond_16

    .line 137
    invoke-static {v7, v8, v5}, Lid/analisispasar/ai/SignalEngine;->hold(DLjava/lang/String;)Lid/analisispasar/ai/SignalEngine$Result;

    move-result-object v0

    return-object v0

    :cond_16
    if-eqz v6, :cond_17

    .line 139
    const-string v1, "BUY LIMIT"

    move-wide/from16 v29, v7

    move-object v8, v10

    move-wide/from16 v9, v29

    move-object/from16 v20, v1

    goto :goto_7

    :cond_17
    move-object/from16 v20, v10

    move-wide v9, v7

    move-object/from16 v8, v20

    .line 140
    :goto_7
    new-instance v7, Lid/analisispasar/ai/SignalEngine$Result;

    if-eqz v6, :cond_18

    move-object/from16 v19, p2

    goto :goto_8

    :cond_18
    move-object/from16 v19, v13

    :goto_8
    move-wide/from16 v15, p0

    move-wide v13, v3

    invoke-direct/range {v7 .. v20}, Lid/analisispasar/ai/SignalEngine$Result;-><init>(Ljava/lang/String;DDDDDLjava/lang/String;Ljava/lang/String;)V

    return-object v7

    .line 134
    :cond_19
    :goto_9
    invoke-static {v7, v8, v9}, Lid/analisispasar/ai/SignalEngine;->hold(DLjava/lang/String;)Lid/analisispasar/ai/SignalEngine$Result;

    move-result-object v0

    return-object v0

    :cond_1a
    move-wide v1, v10

    .line 142
    invoke-static {v12}, Lid/analisispasar/ai/SignalEngine;->side(Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_22

    if-eqz v6, :cond_1b

    if-eqz v16, :cond_1b

    mul-double v3, v1, v19

    add-double/2addr v3, v7

    .line 143
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v10

    mul-double v16, v1, v17

    sub-double v10, v10, v16

    invoke-static {v3, v4, v10, v11}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    move-object v10, v12

    move-wide v11, v3

    goto :goto_a

    :cond_1b
    move-object v10, v12

    move-wide v11, v7

    :goto_a
    mul-double v3, v1, v25

    add-double/2addr v3, v11

    .line 144
    invoke-static {v14, v15, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    mul-double v14, v1, v23

    add-double/2addr v3, v14

    sub-double v14, v3, v11

    mul-double v1, v1, v21

    .line 145
    invoke-static {v14, v15, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    mul-double v1, v1, v27

    sub-double v1, v11, v1

    .line 147
    invoke-static {v0, v11, v12}, Lid/analisispasar/ai/SignalEngine;->nextSwingLow(Ljava/util/List;D)Ljava/lang/Double;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 148
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v16

    cmpl-double v16, v16, v1

    if-lez v16, :cond_1c

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    :cond_1c
    sub-double v16, v11, v1

    move-wide/from16 p0, v1

    const-wide v0, 0x3e112e0be826d695L    # 1.0E-9

    .line 149
    invoke-static {v14, v15, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    div-double v17, v16, v0

    cmpl-double v0, v3, v11

    if-lez v0, :cond_21

    cmpg-double v0, p0, v11

    if-ltz v0, :cond_1d

    goto :goto_d

    :cond_1d
    cmpg-double v0, v17, v27

    if-gez v0, :cond_1e

    .line 154
    invoke-static {v7, v8, v5}, Lid/analisispasar/ai/SignalEngine;->hold(DLjava/lang/String;)Lid/analisispasar/ai/SignalEngine$Result;

    move-result-object v0

    return-object v0

    :cond_1e
    if-eqz v6, :cond_1f

    .line 156
    const-string v1, "SELL LIMIT"

    move-wide/from16 v29, v7

    move-object v8, v10

    move-wide/from16 v9, v29

    move-object/from16 v20, v1

    goto :goto_b

    :cond_1f
    move-object/from16 v20, v10

    move-wide v9, v7

    move-object/from16 v8, v20

    .line 157
    :goto_b
    new-instance v7, Lid/analisispasar/ai/SignalEngine$Result;

    if-eqz v6, :cond_20

    move-object/from16 v19, p2

    goto :goto_c

    :cond_20
    move-object/from16 v19, v13

    :goto_c
    move-wide/from16 v15, p0

    move-wide v13, v3

    invoke-direct/range {v7 .. v20}, Lid/analisispasar/ai/SignalEngine$Result;-><init>(Ljava/lang/String;DDDDDLjava/lang/String;Ljava/lang/String;)V

    return-object v7

    .line 151
    :cond_21
    :goto_d
    invoke-static {v7, v8, v9}, Lid/analisispasar/ai/SignalEngine;->hold(DLjava/lang/String;)Lid/analisispasar/ai/SignalEngine$Result;

    move-result-object v0

    return-object v0

    .line 159
    :cond_22
    invoke-static {v7, v8, v13}, Lid/analisispasar/ai/SignalEngine;->hold(DLjava/lang/String;)Lid/analisispasar/ai/SignalEngine$Result;

    move-result-object v0

    return-object v0

    .line 69
    :cond_23
    :goto_e
    const-string v0, "Data candle belum cukup"

    invoke-static {v1, v2, v0}, Lid/analisispasar/ai/SignalEngine;->hold(DLjava/lang/String;)Lid/analisispasar/ai/SignalEngine$Result;

    move-result-object v0

    return-object v0
.end method

.method private static atr(Ljava/util/List;I)[Ljava/lang/Double;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;I)[",
            "Ljava/lang/Double;"
        }
    .end annotation

    .line 287
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/Double;

    .line 288
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-gt v1, p1, :cond_0

    goto :goto_2

    :cond_0
    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    move v4, v1

    :goto_0
    if-gt v4, p1, :cond_1

    .line 290
    invoke-static {p0, v4}, Lid/analisispasar/ai/SignalEngine;->trueRange(Ljava/util/List;I)D

    move-result-wide v5

    add-double/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    int-to-double v4, p1

    div-double/2addr v2, v4

    .line 292
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    aput-object v6, v0, p1

    add-int/lit8 v6, p1, 0x1

    .line 293
    :goto_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_2

    add-int/lit8 v7, p1, -0x1

    int-to-double v7, v7

    mul-double/2addr v2, v7

    .line 294
    invoke-static {p0, v6}, Lid/analisispasar/ai/SignalEngine;->trueRange(Ljava/util/List;I)D

    move-result-wide v7

    add-double/2addr v2, v7

    div-double/2addr v2, v4

    .line 295
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    aput-object v7, v0, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    return-object v0
.end method

.method private static chasingNearbyBarrier(DDLjava/lang/String;Ljava/lang/Double;Ljava/lang/Double;)Z
    .locals 7

    const-wide/16 v0, 0x0

    cmpg-double v0, p2, v0

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    return v1

    .line 201
    :cond_0
    invoke-static {p4}, Lid/analisispasar/ai/SignalEngine;->side(Ljava/lang/String;)I

    move-result v0

    const/4 v2, 0x1

    const-wide v3, 0x3fe999999999999aL    # 0.8

    if-lez v0, :cond_2

    if-eqz p6, :cond_1

    invoke-virtual {p6}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p4

    cmpl-double p4, p4, p0

    if-lez p4, :cond_1

    invoke-virtual {p6}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p4

    sub-double/2addr p4, p0

    mul-double/2addr p2, v3

    cmpg-double p0, p4, p2

    if-gtz p0, :cond_1

    return v2

    :cond_1
    return v1

    .line 202
    :cond_2
    invoke-static {p4}, Lid/analisispasar/ai/SignalEngine;->side(Ljava/lang/String;)I

    move-result p4

    if-gez p4, :cond_3

    if-eqz p5, :cond_3

    invoke-virtual {p5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    cmpg-double p4, v5, p0

    if-gez p4, :cond_3

    invoke-virtual {p5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p4

    sub-double/2addr p0, p4

    mul-double/2addr p2, v3

    cmpg-double p0, p0, p2

    if-gtz p0, :cond_3

    return v2

    :cond_3
    return v1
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

    .line 244
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [D

    const/4 v1, 0x0

    .line 245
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

.method private static directional(Ljava/util/List;I)[D
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;I)[D"
        }
    .end annotation

    .line 348
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v0, v0, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    add-int/lit8 v2, p1, -0x1

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v3, v3, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    sub-double/2addr v0, v3

    .line 349
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v2, v2, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide p0, p0, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    sub-double/2addr v2, p0

    cmpl-double p0, v0, v2

    const-wide/16 v4, 0x0

    if-lez p0, :cond_0

    cmpl-double p0, v0, v4

    if-lez p0, :cond_0

    move-wide p0, v0

    goto :goto_0

    :cond_0
    move-wide p0, v4

    :goto_0
    cmpl-double v0, v2, v0

    if-lez v0, :cond_1

    cmpl-double v0, v2, v4

    if-lez v0, :cond_1

    goto :goto_1

    :cond_1
    move-wide v2, v4

    :goto_1
    const/4 v0, 0x2

    .line 352
    new-array v0, v0, [D

    const/4 v1, 0x0

    aput-wide p0, v0, v1

    const/4 p0, 0x1

    aput-wide v2, v0, p0

    return-object v0
.end method

.method private static ema([DI)[Ljava/lang/Double;
    .locals 9

    .line 250
    array-length v0, p0

    new-array v0, v0, [Ljava/lang/Double;

    .line 251
    array-length v1, p0

    if-ge v1, p1, :cond_0

    goto :goto_2

    :cond_0
    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p1, :cond_1

    .line 253
    aget-wide v4, p0, v3

    add-double/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    int-to-double v3, p1

    div-double/2addr v1, v3

    add-int/lit8 v3, p1, -0x1

    .line 255
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v0, v3

    add-int/lit8 v3, p1, 0x1

    int-to-double v3, v3

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    div-double/2addr v5, v3

    .line 257
    :goto_1
    array-length v3, p0

    if-ge p1, v3, :cond_2

    .line 258
    aget-wide v3, p0, p1

    mul-double/2addr v3, v5

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v7, v5

    mul-double/2addr v1, v7

    add-double/2addr v1, v3

    .line 259
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    aput-object v3, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    return-object v0
.end method

.method private static emaTangled(DLjava/lang/Double;Ljava/lang/Double;D)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    if-nez p3, :cond_0

    goto :goto_0

    .line 183
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-virtual {p3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    sub-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    const-wide v3, 0x3fc70a3d70a3d70aL    # 0.18

    mul-double/2addr v3, p4

    cmpg-double p3, v1, v3

    if-gtz p3, :cond_1

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p2

    sub-double/2addr p0, p2

    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    const-wide p2, 0x3fdccccccccccccdL    # 0.45

    mul-double/2addr p4, p2

    cmpg-double p0, p0, p4

    if-gtz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    return v0
.end method

.method private static hold(DLjava/lang/String;)Lid/analisispasar/ai/SignalEngine$Result;
    .locals 13

    .line 172
    new-instance v0, Lid/analisispasar/ai/SignalEngine$Result;

    const-string v1, "NETRAL / TUNGGU"

    const-wide/16 v10, 0x0

    move-wide v4, p0

    move-wide v6, p0

    move-wide v8, p0

    move-wide v2, p0

    move-object v12, p2

    invoke-direct/range {v0 .. v12}, Lid/analisispasar/ai/SignalEngine$Result;-><init>(Ljava/lang/String;DDDDDLjava/lang/String;)V

    return-object v0
.end method

.method private static htfBias(Ljava/util/List;)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 233
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x32

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 234
    :cond_0
    invoke-static {p0}, Lid/analisispasar/ai/SignalEngine;->closes(Ljava/util/List;)[D

    move-result-object p0

    .line 235
    invoke-static {p0, v2}, Lid/analisispasar/ai/SignalEngine;->ema([DI)[Ljava/lang/Double;

    move-result-object v1

    invoke-static {v1}, Lid/analisispasar/ai/SignalEngine;->last([Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v1

    if-nez v1, :cond_1

    return v0

    .line 237
    :cond_1
    array-length v2, p0

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    aget-wide v4, p0, v2

    .line 238
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    cmpl-double p0, v4, v6

    if-lez p0, :cond_2

    return v3

    .line 239
    :cond_2
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    cmpg-double p0, v4, v1

    if-gez p0, :cond_3

    const/4 p0, -0x1

    return p0

    :cond_3
    :goto_0
    return v0
.end method

.method public static isActionable(Ljava/lang/String;)Z
    .locals 1

    .line 163
    const-string v0, "BUY"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "STRONG BUY"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "SELL"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "STRONG SELL"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static isOverextended(DLjava/lang/Double;DLjava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p2, :cond_3

    const-wide/16 v1, 0x0

    cmpg-double v1, p3, v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 193
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    sub-double/2addr p0, v1

    div-double/2addr p0, p3

    .line 194
    invoke-static {p5}, Lid/analisispasar/ai/SignalEngine;->side(Ljava/lang/String;)I

    move-result p2

    const/4 p3, 0x1

    if-lez p2, :cond_2

    const-wide p4, 0x3ff8000000000000L    # 1.5

    cmpl-double p0, p0, p4

    if-lez p0, :cond_1

    return p3

    :cond_1
    return v0

    .line 195
    :cond_2
    invoke-static {p5}, Lid/analisispasar/ai/SignalEngine;->side(Ljava/lang/String;)I

    move-result p2

    if-gez p2, :cond_3

    const-wide p4, -0x4008000000000000L    # -1.5

    cmpg-double p0, p0, p4

    if-gez p0, :cond_3

    return p3

    :cond_3
    :goto_0
    return v0
.end method

.method private static last([Ljava/lang/Double;)Ljava/lang/Double;
    .locals 2

    .line 362
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    .line 363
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

.method private static momentumConflicts(Ljava/lang/Double;I)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-lez p1, :cond_2

    .line 188
    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    const-wide/high16 v2, 0x4048000000000000L    # 48.0

    cmpg-double p0, p0, v2

    if-gez p0, :cond_1

    return v1

    :cond_1
    return v0

    :cond_2
    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    const-wide/high16 v2, 0x404a000000000000L    # 52.0

    cmpl-double p0, p0, v2

    if-lez p0, :cond_3

    return v1

    :cond_3
    :goto_0
    return v0
.end method

.method private static nextSwingHigh(Ljava/util/List;D)Ljava/lang/Double;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;D)",
            "Ljava/lang/Double;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x3

    move v2, v1

    .line 208
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v1

    if-ge v2, v3, :cond_5

    .line 209
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v3, v3, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    const/4 v5, 0x1

    move v6, v5

    :goto_1
    if-gt v5, v1, :cond_2

    sub-int v7, v2, v5

    .line 212
    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v7, v7, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    cmpl-double v7, v7, v3

    if-gez v7, :cond_0

    add-int v7, v2, v5

    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v7, v7, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    cmpl-double v7, v7, v3

    if-ltz v7, :cond_1

    :cond_0
    const/4 v6, 0x0

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    if-eqz v6, :cond_4

    cmpl-double v5, v3, p1

    if-lez v5, :cond_4

    if-eqz v0, :cond_3

    .line 214
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    cmpg-double v5, v3, v5

    if-gez v5, :cond_4

    :cond_3
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return-object v0
.end method

.method private static nextSwingLow(Ljava/util/List;D)Ljava/lang/Double;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;D)",
            "Ljava/lang/Double;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x3

    move v2, v1

    .line 221
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v1

    if-ge v2, v3, :cond_5

    .line 222
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v3, v3, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    const/4 v5, 0x1

    move v6, v5

    :goto_1
    if-gt v5, v1, :cond_2

    sub-int v7, v2, v5

    .line 225
    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v7, v7, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    cmpg-double v7, v7, v3

    if-lez v7, :cond_0

    add-int v7, v2, v5

    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v7, v7, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    cmpg-double v7, v7, v3

    if-gtz v7, :cond_1

    :cond_0
    const/4 v6, 0x0

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    if-eqz v6, :cond_4

    cmpg-double v5, v3, p1

    if-gez v5, :cond_4

    if-eqz v0, :cond_3

    .line 227
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    cmpl-double v5, v3, v5

    if-lez v5, :cond_4

    :cond_3
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return-object v0
.end method

.method private static recentHigh(Ljava/util/List;)D
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;)D"
        }
    .end annotation

    .line 378
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x14

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    const-wide/high16 v1, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_0

    .line 379
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v3, v3, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-wide v1
.end method

.method private static recentLow(Ljava/util/List;)D
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;)D"
        }
    .end annotation

    .line 370
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x14

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    const-wide/high16 v1, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_0

    .line 371
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v3, v3, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-wide v1
.end method

.method private static rsi([DI)[Ljava/lang/Double;
    .locals 24

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 265
    array-length v2, v0

    new-array v2, v2, [Ljava/lang/Double;

    .line 266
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

    .line 270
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

    .line 276
    :goto_2
    invoke-static/range {v17 .. v18}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    aput-object v6, v2, v1

    add-int/lit8 v6, v1, 0x1

    const/16 v17, 0x1

    .line 277
    :goto_3
    array-length v3, v0

    if-ge v6, v3, :cond_5

    .line 278
    aget-wide v18, v0, v6

    add-int/lit8 v3, v6, -0x1

    aget-wide v20, v0, v3

    move-wide/from16 v22, v13

    sub-double v13, v18, v20

    add-int/lit8 v3, v1, -0x1

    int-to-double v0, v3

    mul-double/2addr v7, v0

    .line 279
    invoke-static {v13, v14, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v18

    add-double v7, v7, v18

    div-double/2addr v7, v11

    mul-double/2addr v9, v0

    neg-double v0, v13

    .line 280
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

    .line 281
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

.method public static shouldNotify(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 1

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    .line 168
    :cond_0
    invoke-static {p1}, Lid/analisispasar/ai/SignalEngine;->isActionable(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    return v0
.end method

.method private static side(Ljava/lang/String;)I
    .locals 1

    .line 176
    const-string v0, "BUY"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "STRONG BUY"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 177
    :cond_0
    const-string v0, "SELL"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "STRONG SELL"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    const/4 p0, -0x1

    return p0

    :cond_3
    :goto_1
    const/4 p0, 0x1

    return p0
.end method

.method public static trend(ZIDD)Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZIDD)",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .line 385
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move/from16 v2, p1

    :goto_0
    if-ge v1, v2, :cond_1

    if-eqz p0, :cond_0

    int-to-double v3, v1

    goto :goto_1

    :cond_0
    neg-int v3, v1

    int-to-double v3, v3

    :goto_1
    mul-double v3, v3, p4

    add-double v3, p2, v3

    int-to-double v5, v1

    const-wide v7, 0x400999999999999aL    # 3.2

    div-double/2addr v5, v7

    .line 387
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    const-wide v7, 0x3fe999999999999aL    # 0.8

    mul-double/2addr v5, v7

    add-double v14, v3, v5

    .line 388
    new-instance v7, Lid/analisispasar/ai/SignalEngine$Candle;

    const-wide v3, 0x3fc999999999999aL    # 0.2

    sub-double v8, v14, v3

    const-wide v3, 0x3fe3333333333333L    # 0.6

    add-double v10, v14, v3

    sub-double v12, v14, v3

    invoke-direct/range {v7 .. v15}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static trueRange(Ljava/util/List;I)D
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;I)D"
        }
    .end annotation

    .line 356
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lid/analisispasar/ai/SignalEngine$Candle;

    add-int/lit8 p1, p1, -0x1

    .line 357
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide p0, p0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    .line 358
    iget-wide v1, v0, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    iget-wide v3, v0, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    sub-double/2addr v1, v3

    iget-wide v3, v0, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    sub-double/2addr v3, p0

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    iget-wide v5, v0, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    sub-double/2addr v5, p0

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    invoke-static {v3, v4, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    invoke-static {v1, v2, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    return-wide p0
.end method
