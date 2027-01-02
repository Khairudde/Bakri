.class public final Lid/analisispasar/ai/MarketScanner;
.super Ljava/lang/Object;
.source "MarketScanner.java"


# static fields
.field static final LIVE_METHODS:[[Ljava/lang/String;

.field public static final SIGNAL_CHANNEL:Ljava/lang/String; = "market_signals_v3"


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 87
    const-string v0, "scalping"

    const-string v1, "15m"

    const-string v2, "1h"

    const-string v3, "SCALPING"

    const-string v4, "15m"

    const-string v5, "1H"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "intraday"

    const-string v2, "1h"

    const-string v3, "4h"

    const-string v4, "INTRADAY"

    const-string v5, "1H"

    const-string v6, "4H"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "swing"

    const-string v3, "1d"

    const-string v4, "1w"

    const-string v5, "SWING"

    const-string v6, "1D"

    const-string v7, "1W"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lid/analisispasar/ai/MarketScanner;->LIVE_METHODS:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    return-void
.end method

.method private static ensureSignalChannel(Landroid/content/Context;)V
    .registers 6

    .line 655
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_4b

    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    if-eqz p0, :cond_4b

    .line 656
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "market_signals_v3"

    const-string v2, "Sinyal Trading"

    const/4 v3, 0x4

    invoke-direct {v0, v1, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 657
    const-string v1, "Perubahan sinyal BUY/SELL di layar kunci"

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 658
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 659
    new-array v2, v3, [J

    fill-array-data v2, :array_4c

    invoke-virtual {v0, v2}, Landroid/app/NotificationChannel;->setVibrationPattern([J)V

    .line 660
    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 661
    const/4 v1, 0x2

    invoke-static {v1}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object v1

    new-instance v2, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v2}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v4, 0x5

    invoke-virtual {v2, v4}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 662
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 664
    :cond_4b
    return-void

    :array_4c
    .array-data 8
        0x0
        0xfa
        0x96
        0xfa
    .end array-data
.end method

.method private static evaluateAsset(Landroid/content/Context;Lorg/json/JSONObject;)V
    .registers 32
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 94
    move-object/from16 v12, p0

    move-object/from16 v13, p1

    const-string v0, "id"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 95
    const-string v0, "symbol"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 96
    const-string v0, "category"

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 97
    const-string v1, "yahoo"

    invoke-virtual {v13, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 98
    const-string v1, "binanceSymbol"

    invoke-virtual {v13, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 99
    const-string v1, "crypto"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v16, 0x0

    const/16 v17, 0x1

    if-nez v0, :cond_3a

    const-string v0, "-USD"

    invoke-virtual {v11, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_37

    goto :goto_3a

    :cond_37
    move/from16 v18, v16

    goto :goto_3c

    :cond_3a
    :goto_3a
    move/from16 v18, v17

    .line 100
    :goto_3c
    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/MarketMonitorStore;->loadConfig(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    .line 101
    if-eqz v18, :cond_47

    invoke-static {v0}, Lid/analisispasar/ai/CryptoExchangeRouter;->readPreferred(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    goto :goto_49

    :cond_47
    const-string v1, "macro"

    :goto_49
    move-object v10, v1

    .line 102
    if-eqz v18, :cond_51

    invoke-static {v0}, Lid/analisispasar/ai/CryptoMarketTypeRouter;->readMarketType(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    goto :goto_53

    :cond_51
    const-string v0, "spot"

    :goto_53
    move-object v8, v0

    .line 103
    move/from16 v7, v16

    :goto_56
    sget-object v0, Lid/analisispasar/ai/MarketScanner;->LIVE_METHODS:[[Ljava/lang/String;

    array-length v1, v0

    if-ge v7, v1, :cond_1aa

    .line 104
    aget-object v1, v0, v7

    aget-object v6, v1, v16

    .line 105
    aget-object v2, v1, v17

    .line 106
    const/4 v5, 0x2

    aget-object v1, v1, v5

    .line 107
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v4, v0, v7

    const/16 v19, 0x3

    aget-object v4, v4, v19

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v4, v0, v7

    const/16 v19, 0x4

    aget-object v4, v4, v19

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    .line 108
    aget-object v0, v0, v7

    aget-object v3, v0, v19

    .line 109
    const/4 v4, 0x5

    aget-object v4, v0, v4

    .line 113
    if-eqz v18, :cond_aa

    if-eqz v9, :cond_aa

    :try_start_92
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_aa

    .line 114
    invoke-static {v13, v9, v2, v10, v8}, Lid/analisispasar/ai/MarketScanner;->fetchCryptoCandles(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2
    :try_end_9c
    .catch Ljava/lang/Exception; {:try_start_92 .. :try_end_9c} :catch_185

    .line 116
    :try_start_9c
    invoke-static {v13, v9, v1, v10, v8}, Lid/analisispasar/ai/MarketScanner;->fetchCryptoCandles(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0
    :try_end_a0
    .catch Ljava/lang/Exception; {:try_start_9c .. :try_end_a0} :catch_a6

    .line 119
    move-object/from16 v29, v2

    move-object v2, v0

    move-object/from16 v0, v29

    goto :goto_ba

    .line 117
    :catch_a6
    move-exception v0

    .line 118
    nop

    .line 119
    move-object v0, v2

    goto :goto_ba

    .line 121
    :cond_aa
    :try_start_aa
    invoke-static {v11, v3}, Lid/analisispasar/ai/MarketScanner;->fetchYahooInterval(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2
    :try_end_ae
    .catch Ljava/lang/Exception; {:try_start_aa .. :try_end_ae} :catch_185

    .line 123
    :try_start_ae
    invoke-static {v11, v4}, Lid/analisispasar/ai/MarketScanner;->fetchYahooInterval(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0
    :try_end_b2
    .catch Ljava/lang/Exception; {:try_start_ae .. :try_end_b2} :catch_b8

    .line 126
    move-object/from16 v29, v2

    move-object v2, v0

    move-object/from16 v0, v29

    goto :goto_ba

    .line 124
    :catch_b8
    move-exception v0

    .line 125
    move-object v0, v2

    .line 128
    :goto_ba
    :try_start_ba
    invoke-static {v0, v2, v3, v4}, Lid/analisispasar/ai/SignalEngine;->analyze(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Lid/analisispasar/ai/SignalEngine$Result;

    move-result-object v4

    .line 129
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "::"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 130
    invoke-static {v12, v3}, Lid/analisispasar/ai/MarketMonitorStore;->lastBias(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 131
    invoke-static {v12, v3}, Lid/analisispasar/ai/MarketMonitorStore;->hydrated(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    .line 132
    iget-object v5, v4, Lid/analisispasar/ai/SignalEngine$Result;->bias:Ljava/lang/String;

    invoke-static {v12, v3, v5}, Lid/analisispasar/ai/MarketMonitorStore;->saveBias(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_e2
    .catch Ljava/lang/Exception; {:try_start_ba .. :try_end_e2} :catch_185

    .line 133
    move/from16 v22, v7

    move-object/from16 v21, v8

    :try_start_e6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 134
    iget-object v5, v4, Lid/analisispasar/ai/SignalEngine$Result;->bias:Ljava/lang/String;

    invoke-static {v1, v5, v2}, Lid/analisispasar/ai/SignalEngine;->shouldNotify(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_160

    invoke-static {v12, v3, v7, v8}, Lid/analisispasar/ai/MarketMonitorStore;->canNotify(Landroid/content/Context;Ljava/lang/String;J)Z

    move-result v1

    if-eqz v1, :cond_160

    .line 135
    const-string v5, "-"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "signal:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v4, Lid/analisispasar/ai/SignalEngine$Result;->bias:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v23
    :try_end_119
    .catch Ljava/lang/Exception; {:try_start_e6 .. :try_end_119} :catch_183

    move-object v1, v14

    move-object v2, v10

    move-object/from16 v24, v9

    move-object v9, v3

    move-object/from16 v3, v21

    move-object/from16 v25, v4

    move-object/from16 v4, v20

    move-object/from16 v26, v11

    const/4 v11, 0x2

    move-object/from16 v19, v6

    move-object/from16 v6, v23

    :try_start_12b
    invoke-static/range {v1 .. v6}, Lid/analisispasar/ai/AlertDedupe;->key(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 136
    invoke-static {v12, v6, v7, v8}, Lid/analisispasar/ai/AlertDedupe;->claim(Landroid/content/Context;Ljava/lang/String;J)Z

    move-result v1

    if-eqz v1, :cond_155

    .line 137
    invoke-static {v12, v9, v7, v8}, Lid/analisispasar/ai/MarketMonitorStore;->markNotified(Landroid/content/Context;Ljava/lang/String;J)V

    .line 138
    const-string v1, "decimals"

    invoke-virtual {v13, v1, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5
    :try_end_13e
    .catch Ljava/lang/Exception; {:try_start_12b .. :try_end_13e} :catch_15a

    move-object/from16 v1, p0

    move-object v2, v14

    move-object v3, v15

    move-object/from16 v4, v25

    move-wide/from16 v27, v7

    move-object v7, v10

    move-object/from16 v8, v21

    move-object/from16 v23, v24

    move-object/from16 v24, v10

    move-wide/from16 v9, v27

    move-object/from16 v11, v20

    :try_start_151
    invoke-static/range {v1 .. v11}, Lid/analisispasar/ai/MarketScanner;->notifySignal(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Result;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    goto :goto_16a

    .line 136
    :cond_155
    move-object/from16 v23, v24

    move-object/from16 v24, v10

    goto :goto_16a

    .line 144
    :catch_15a
    move-exception v0

    move-object/from16 v23, v24

    move-object/from16 v24, v10

    goto :goto_190

    .line 134
    :cond_160
    move-object/from16 v25, v4

    move-object/from16 v19, v6

    move-object/from16 v23, v9

    move-object/from16 v24, v10

    move-object/from16 v26, v11

    .line 141
    :goto_16a
    invoke-virtual/range {v25 .. v25}, Lid/analisispasar/ai/SignalEngine$Result;->actionable()Z

    move-result v1

    if-eqz v1, :cond_180

    .line 142
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, v19

    move-object/from16 v4, v24

    move-object/from16 v5, v21

    move-object/from16 v6, v25

    move-object v7, v0

    invoke-static/range {v1 .. v7}, Lid/analisispasar/ai/LiveStaticPlan;->consider(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Result;Ljava/util/List;)V
    :try_end_180
    .catch Ljava/lang/Exception; {:try_start_151 .. :try_end_180} :catch_181

    .line 145
    :cond_180
    goto :goto_190

    .line 144
    :catch_181
    move-exception v0

    goto :goto_190

    :catch_183
    move-exception v0

    goto :goto_18a

    :catch_185
    move-exception v0

    move/from16 v22, v7

    move-object/from16 v21, v8

    :goto_18a
    move-object/from16 v23, v9

    move-object/from16 v24, v10

    move-object/from16 v26, v11

    .line 147
    :goto_190
    const-wide/16 v0, 0x78

    :try_start_192
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_195
    .catch Ljava/lang/InterruptedException; {:try_start_192 .. :try_end_195} :catch_196

    .line 150
    goto :goto_19e

    .line 148
    :catch_196
    move-exception v0

    .line 149
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 103
    :goto_19e
    add-int/lit8 v7, v22, 0x1

    move-object/from16 v8, v21

    move-object/from16 v9, v23

    move-object/from16 v10, v24

    move-object/from16 v11, v26

    goto/16 :goto_56

    .line 152
    :cond_1aa
    return-void
.end method

.method private static fetchBinance(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 392
    new-instance v0, Lorg/json/JSONArray;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://data-api.binance.vision/api/v3/klines?symbol="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "&interval="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "&limit=200"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lid/analisispasar/ai/MarketScanner;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 393
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 394
    const/4 p1, 0x0

    :goto_32
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge p1, v1, :cond_5c

    .line 395
    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v1

    .line 396
    new-instance v11, Lid/analisispasar/ai/SignalEngine$Candle;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v3

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v5

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v7

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v9

    move-object v2, v11

    invoke-direct/range {v2 .. v10}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    invoke-virtual {p0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 394
    add-int/lit8 p1, p1, 0x1

    goto :goto_32

    .line 398
    :cond_5c
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v0, 0x32

    if-lt p1, v0, :cond_65

    .line 399
    return-object p0

    .line 401
    :cond_65
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Candle Binance Vision terlalu sedikit"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static fetchBitget(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 441
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://api.bitget.com/api/v2/spot/market/candles?symbol="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "&granularity="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "1m"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    const-string p1, "1min"

    goto :goto_5a

    :cond_22
    const-string v1, "5m"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    const-string p1, "5min"

    goto :goto_5a

    :cond_2d
    const-string v1, "15m"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_38

    const-string p1, "15min"

    goto :goto_5a

    :cond_38
    const-string v1, "4h"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    move-object p1, v1

    goto :goto_5a

    :cond_42
    const-string v1, "1d"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    const-string p1, "1day"

    goto :goto_5a

    :cond_4d
    const-string v1, "1w"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_58

    const-string p1, "1week"

    goto :goto_5a

    :cond_58
    const-string p1, "1h"

    :goto_5a
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "&limit=200"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lid/analisispasar/ai/MarketScanner;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "data"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 442
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 443
    const/4 v0, 0x0

    :goto_7b
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_a5

    .line 444
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v1

    .line 445
    new-instance v11, Lid/analisispasar/ai/SignalEngine$Candle;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v3

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v5

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v7

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v9

    move-object v2, v11

    invoke-direct/range {v2 .. v10}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    invoke-virtual {p1, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 443
    add-int/lit8 v0, v0, 0x1

    goto :goto_7b

    .line 447
    :cond_a5
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/16 v0, 0x32

    if-lt p0, v0, :cond_ae

    .line 448
    return-object p1

    .line 450
    :cond_ae
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Candle Bitget terlalu sedikit"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static fetchBybit(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 405
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://api.bybit.com/v5/market/kline?category=spot&symbol="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "&interval="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "1m"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    const-string p1, "1"

    goto :goto_5b

    :cond_22
    const-string v1, "5m"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    const-string p1, "5"

    goto :goto_5b

    :cond_2d
    const-string v1, "15m"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_38

    const-string p1, "15"

    goto :goto_5b

    :cond_38
    const-string v1, "4h"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_43

    const-string p1, "240"

    goto :goto_5b

    :cond_43
    const-string v1, "1d"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4e

    const-string p1, "D"

    goto :goto_5b

    :cond_4e
    const-string v1, "1w"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_59

    const-string p1, "W"

    goto :goto_5b

    :cond_59
    const-string p1, "60"

    :goto_5b
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "&limit=200"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lid/analisispasar/ai/MarketScanner;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "result"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "list"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 406
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 407
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_87
    if-ltz v0, :cond_ac

    .line 408
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v2

    .line 409
    new-instance v12, Lid/analisispasar/ai/SignalEngine$Candle;

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v4

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v6

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v8

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v10

    move-object v3, v12

    invoke-direct/range {v3 .. v11}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    invoke-virtual {p1, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 407
    add-int/lit8 v0, v0, -0x1

    goto :goto_87

    .line 411
    :cond_ac
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/16 v0, 0x32

    if-lt p0, v0, :cond_b5

    .line 412
    return-object p1

    .line 414
    :cond_b5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Candle Bybit terlalu sedikit"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static fetchCoinbase(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 484
    move-object/from16 v0, p1

    new-instance v1, Lorg/json/JSONArray;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://api.exchange.coinbase.com/products/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v3, p0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "-USD/candles?granularity="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "1m"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    const/16 v3, 0x3c

    goto :goto_4a

    :cond_26
    const-string v3, "5m"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_31

    const/16 v3, 0x12c

    goto :goto_4a

    :cond_31
    const-string v3, "15m"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3c

    const/16 v3, 0x384

    goto :goto_4a

    :cond_3c
    const-string v3, "1d"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_48

    const v3, 0x15180

    goto :goto_4a

    :cond_48
    const/16 v3, 0xe10

    :goto_4a
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lid/analisispasar/ai/MarketScanner;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 485
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 486
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 487
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    .line 489
    :goto_69
    nop

    .line 490
    const/4 v6, 0x4

    const/4 v7, 0x0

    if-gez v4, :cond_10e

    .line 491
    nop

    .line 498
    const-string v1, "4h"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x32

    if-nez v0, :cond_88

    .line 499
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v0, v1, :cond_80

    .line 500
    return-object v3

    .line 502
    :cond_80
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Candle Coinbase terlalu sedikit"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 504
    :cond_88
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 505
    move v4, v7

    .line 506
    :goto_8e
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_ff

    .line 507
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [J

    aget-wide v8, v5, v7

    const-wide/16 v10, 0x3840

    div-long/2addr v8, v10

    .line 508
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 509
    iget-wide v12, v5, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    .line 510
    iget-wide v14, v5, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    .line 511
    nop

    .line 512
    iget-wide v10, v5, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    .line 513
    nop

    .line 514
    move-wide/from16 v17, v10

    move v10, v7

    move-wide/from16 v22, v12

    move-wide v11, v14

    move-wide/from16 v13, v22

    :goto_b5
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v15

    if-ge v4, v15, :cond_ed

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [J

    aget-wide v19, v15, v7

    const-wide/16 v15, 0x3840

    div-long v19, v19, v15

    cmp-long v19, v19, v8

    if-nez v19, :cond_ed

    .line 515
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v15, v17

    check-cast v15, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 516
    move-wide/from16 v20, v8

    iget-wide v7, v15, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v13

    .line 517
    iget-wide v7, v15, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    invoke-static {v11, v12, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v11

    .line 518
    add-int/lit8 v10, v10, 0x1

    .line 519
    add-int/lit8 v4, v4, 0x1

    .line 520
    iget-wide v7, v15, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    .line 514
    move-wide/from16 v17, v7

    move-wide/from16 v8, v20

    const/4 v7, 0x0

    goto :goto_b5

    .line 522
    :cond_ed
    if-ne v10, v6, :cond_fc

    .line 523
    new-instance v7, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v8, v5, Lid/analisispasar/ai/SignalEngine$Candle;->open:D

    move-object v10, v7

    move-wide v15, v11

    move-wide v11, v8

    invoke-direct/range {v10 .. v18}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 525
    :cond_fc
    nop

    .line 526
    const/4 v7, 0x0

    goto :goto_8e

    .line 527
    :cond_ff
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v2, v1, :cond_106

    .line 528
    return-object v0

    .line 530
    :cond_106
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Candle Coinbase 4H terlalu sedikit"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 493
    :cond_10e
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v7

    .line 494
    new-array v8, v5, [J

    const/4 v9, 0x0

    invoke-virtual {v7, v9}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v10

    aput-wide v10, v8, v9

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 495
    new-instance v8, Lid/analisispasar/ai/SignalEngine$Candle;

    const/4 v9, 0x3

    invoke-virtual {v7, v9}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v13

    const/4 v9, 0x2

    invoke-virtual {v7, v9}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v15

    invoke-virtual {v7, v5}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v17

    invoke-virtual {v7, v6}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v19

    move-object v12, v8

    invoke-direct/range {v12 .. v20}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 496
    add-int/lit8 v4, v4, -0x1

    .line 497
    goto/16 :goto_69
.end method

.method private static fetchCryptoCandles(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 218
    const-string v0, "15m"

    const-string v1, "5m"

    const-string v2, "1m"

    const-string v3, "1d"

    .line 219
    nop

    .line 220
    nop

    .line 221
    const-string v4, "futures"

    invoke-virtual {v4, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    const/16 v4, 0x32

    const/4 v5, 0x0

    if-eqz p4, :cond_3b

    .line 222
    invoke-static {p3}, Lid/analisispasar/ai/CryptoMarketTypeRouter;->futuresCandleSources(Ljava/lang/String;)Ljava/util/List;

    move-result-object p4

    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    move-object v6, v5

    move-object v7, v6

    .line 223
    :cond_1f
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3c

    .line 225
    :try_start_25
    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {p1, p2, v8}, Lid/analisispasar/ai/MarketScanner;->fetchFuturesCandles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v6
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_2f} :catch_30

    .line 228
    goto :goto_32

    .line 226
    :catch_30
    move-exception v7

    .line 227
    nop

    .line 229
    :goto_32
    if-eqz v6, :cond_1f

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v8

    if-lt v8, v4, :cond_1f

    .line 230
    return-object v6

    .line 221
    :cond_3b
    move-object v7, v5

    .line 234
    :cond_3c
    invoke-static {p3}, Lid/analisispasar/ai/CryptoExchangeRouter;->candleSources(Ljava/lang/String;)Ljava/util/List;

    move-result-object p4

    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    .line 235
    :cond_44
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_60

    .line 237
    :try_start_4a
    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {p0, p1, p2, v6}, Lid/analisispasar/ai/MarketScanner;->fetchExchangeCandles(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v5
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_54} :catch_55

    .line 240
    goto :goto_57

    .line 238
    :catch_55
    move-exception v6

    .line 239
    move-object v7, v6

    .line 241
    :goto_57
    if-eqz v5, :cond_44

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    if-lt v6, v4, :cond_44

    .line 242
    return-object v5

    .line 245
    :cond_60
    if-eqz p3, :cond_75

    const-string p1, "auto"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_75

    .line 246
    if-eqz v7, :cond_6d

    .line 247
    throw v7

    .line 249
    :cond_6d
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Candle broker terpilih tidak tersedia"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 252
    :cond_75
    :try_start_75
    const-string p1, "yahoo"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 253
    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_88

    .line 254
    const-string p1, "7d"

    invoke-static {p0, v2, p1}, Lid/analisispasar/ai/MarketScanner;->fetchYahoo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 256
    :cond_88
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_95

    .line 257
    const-string p1, "60d"

    invoke-static {p0, v1, p1}, Lid/analisispasar/ai/MarketScanner;->fetchYahoo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 259
    :cond_95
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a2

    .line 260
    const-string p1, "10d"

    invoke-static {p0, v0, p1}, Lid/analisispasar/ai/MarketScanner;->fetchYahoo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 262
    :cond_a2
    const-string p1, "4h"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_a8
    .catch Ljava/lang/Exception; {:try_start_75 .. :try_end_a8} :catch_e9

    const-string p3, "60m"

    if-eqz p1, :cond_b7

    .line 263
    :try_start_ac
    const-string p1, "6mo"

    invoke-static {p0, p3, p1}, Lid/analisispasar/ai/MarketScanner;->fetchYahoo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lid/analisispasar/ai/MarketScanner;->resample4h(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 265
    :cond_b7
    const-string p1, "1w"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c8

    .line 266
    const-string p1, "1wk"

    const-string p2, "5y"

    invoke-static {p0, p1, p2}, Lid/analisispasar/ai/MarketScanner;->fetchYahoo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 268
    :cond_c8
    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_cc
    .catch Ljava/lang/Exception; {:try_start_ac .. :try_end_cc} :catch_e9

    const-string p4, "1y"

    if-eqz p1, :cond_d5

    .line 269
    :try_start_d0
    invoke-static {p0, v3, p4}, Lid/analisispasar/ai/MarketScanner;->fetchYahoo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 271
    :cond_d5
    const-string p1, "1h"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e4

    const-string p1, "3mo"

    invoke-static {p0, p3, p1}, Lid/analisispasar/ai/MarketScanner;->fetchYahoo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    goto :goto_e8

    :cond_e4
    invoke-static {p0, v3, p4}, Lid/analisispasar/ai/MarketScanner;->fetchYahoo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0
    :try_end_e8
    .catch Ljava/lang/Exception; {:try_start_d0 .. :try_end_e8} :catch_e9

    :goto_e8
    return-object p0

    .line 272
    :catch_e9
    move-exception p0

    .line 273
    if-eqz v7, :cond_ed

    .line 274
    throw v7

    .line 276
    :cond_ed
    throw p0
.end method

.method private static fetchExchangeCandles(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 281
    const-string p0, "USDT"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_14

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x4

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_15

    :cond_14
    move-object p0, p1

    .line 282
    :goto_15
    const-string v0, "binance"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 283
    invoke-static {p1, p2}, Lid/analisispasar/ai/MarketScanner;->fetchBinance(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 285
    :cond_22
    const-string v0, "bybit"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 286
    invoke-static {p1, p2}, Lid/analisispasar/ai/MarketScanner;->fetchBybit(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 288
    :cond_2f
    const-string v0, "okx"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 289
    invoke-static {p0, p2}, Lid/analisispasar/ai/MarketScanner;->fetchOkx(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 291
    :cond_3c
    const-string v0, "bitget"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    .line 292
    invoke-static {p1, p2}, Lid/analisispasar/ai/MarketScanner;->fetchBitget(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 294
    :cond_49
    const-string p1, "gateio"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_56

    .line 295
    invoke-static {p0, p2}, Lid/analisispasar/ai/MarketScanner;->fetchGate(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 297
    :cond_56
    const-string p1, "coinbase"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_63

    .line 298
    invoke-static {p0, p2}, Lid/analisispasar/ai/MarketScanner;->fetchCoinbase(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 300
    :cond_63
    const-string p1, "kraken"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_70

    .line 301
    invoke-static {p0, p2}, Lid/analisispasar/ai/MarketScanner;->fetchKraken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 303
    :cond_70
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Sumber candle tidak dikenal"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static fetchFuturesCandles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 307
    invoke-static {p2, p0, p1}, Lid/analisispasar/ai/CryptoMarketTypeRouter;->futuresCandleUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 308
    const-string p1, "binance"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_17

    .line 309
    invoke-static {p0}, Lid/analisispasar/ai/MarketScanner;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "Candle Binance Futures terlalu sedikit"

    invoke-static {p0, p1}, Lid/analisispasar/ai/MarketScanner;->parseBinanceStyleKlines(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 311
    :cond_17
    const-string p1, "bybit"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2a

    .line 312
    invoke-static {p0}, Lid/analisispasar/ai/MarketScanner;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "Candle Bybit Futures terlalu sedikit"

    invoke-static {p0, p1}, Lid/analisispasar/ai/MarketScanner;->parseBybitStyleKlines(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 314
    :cond_2a
    const-string p1, "okx"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3d

    .line 315
    invoke-static {p0}, Lid/analisispasar/ai/MarketScanner;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "Candle OKX Futures terlalu sedikit"

    invoke-static {p0, p1}, Lid/analisispasar/ai/MarketScanner;->parseOkxStyleKlines(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 317
    :cond_3d
    const-string p1, "bitget"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_50

    .line 318
    invoke-static {p0}, Lid/analisispasar/ai/MarketScanner;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "Candle Bitget Futures terlalu sedikit"

    invoke-static {p0, p1}, Lid/analisispasar/ai/MarketScanner;->parseBitgetStyleKlines(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 320
    :cond_50
    const-string p1, "gateio"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_61

    .line 321
    invoke-static {p0}, Lid/analisispasar/ai/MarketScanner;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lid/analisispasar/ai/MarketScanner;->parseGateFuturesKlines(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 323
    :cond_61
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Sumber candle futures tidak dikenal"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static fetchGate(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 454
    nop

    .line 455
    const-string v0, "1m"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b

    .line 456
    nop

    .line 457
    const-string v0, "5m"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b

    .line 458
    nop

    .line 459
    const-string v0, "15m"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b

    .line 460
    nop

    .line 461
    const-string v0, "4h"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b

    .line 462
    nop

    .line 463
    const-string v0, "1d"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b

    .line 464
    const-string v0, "1w"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_38

    const-string p1, "7d"

    goto :goto_3a

    :cond_38
    const-string p1, "1h"

    :goto_3a
    move-object v0, p1

    .line 470
    :cond_3b
    new-instance p1, Lorg/json/JSONArray;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://api.gateio.ws/api/v4/spot/candlesticks?currency_pair="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "_USDT&interval="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "&limit=200"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lid/analisispasar/ai/MarketScanner;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 471
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 472
    const/4 v0, 0x0

    :goto_6d
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_97

    .line 473
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v1

    .line 474
    new-instance v11, Lid/analisispasar/ai/SignalEngine$Candle;

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v3

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v5

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v7

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v9

    move-object v2, v11

    invoke-direct/range {v2 .. v10}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    invoke-virtual {p0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 472
    add-int/lit8 v0, v0, 0x1

    goto :goto_6d

    .line 476
    :cond_97
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v0, 0x32

    if-lt p1, v0, :cond_a0

    .line 477
    return-object p0

    .line 479
    :cond_a0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Candle Gate terlalu sedikit"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static fetchKraken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 535
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://api.kraken.com/0/public/OHLC?pair="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "BTC"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    const-string p0, "XBTUSD"

    goto :goto_36

    :cond_18
    const-string v2, "DOGE"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23

    const-string p0, "XDGUSD"

    goto :goto_36

    :cond_23
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "USD"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_36
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "&interval="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "1m"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_4b

    move p1, v2

    goto :goto_78

    :cond_4b
    const-string v1, "5m"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_55

    const/4 p1, 0x5

    goto :goto_78

    :cond_55
    const-string v1, "15m"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_60

    const/16 p1, 0xf

    goto :goto_78

    :cond_60
    const-string v1, "4h"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6b

    const/16 p1, 0xf0

    goto :goto_78

    :cond_6b
    const-string v1, "1d"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_76

    const/16 p1, 0x5a0

    goto :goto_78

    :cond_76
    const/16 p1, 0x3c

    :goto_78
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lid/analisispasar/ai/MarketScanner;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "result"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 536
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p1

    .line 538
    :goto_91
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_9a

    .line 539
    nop

    .line 540
    const/4 p0, 0x0

    goto :goto_ad

    .line 542
    :cond_9a
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 543
    const-string v1, "last"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f7

    .line 544
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 545
    nop

    .line 548
    :goto_ad
    if-eqz p0, :cond_ef

    .line 551
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 552
    const/4 v0, 0x0

    :goto_b5
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_de

    .line 553
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v1

    .line 554
    new-instance v12, Lid/analisispasar/ai/SignalEngine$Candle;

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v4

    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v6

    const/4 v3, 0x3

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v8

    const/4 v3, 0x4

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v10

    move-object v3, v12

    invoke-direct/range {v3 .. v11}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    invoke-virtual {p1, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 552
    add-int/lit8 v0, v0, 0x1

    goto :goto_b5

    .line 556
    :cond_de
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/16 v0, 0x32

    if-lt p0, v0, :cond_e7

    .line 557
    return-object p1

    .line 559
    :cond_e7
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Candle Kraken terlalu sedikit"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 549
    :cond_ef
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Candle Kraken kosong"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 547
    :cond_f7
    goto :goto_91
.end method

.method private static fetchOkx(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 418
    nop

    .line 419
    const-string v0, "1m"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_40

    .line 420
    nop

    .line 421
    const-string v0, "5m"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_40

    .line 422
    nop

    .line 423
    const-string v0, "15m"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_40

    .line 424
    const-string v0, "4h"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    const-string p1, "4H"

    :goto_25
    move-object v0, p1

    goto :goto_40

    :cond_27
    const-string v0, "1d"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    const-string p1, "1D"

    goto :goto_25

    :cond_32
    const-string v0, "1w"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3d

    const-string p1, "1W"

    goto :goto_25

    :cond_3d
    const-string p1, "1H"

    goto :goto_25

    .line 428
    :cond_40
    :goto_40
    new-instance p1, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://www.okx.com/api/v5/market/candles?instId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "-USDT&bar="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "&limit=200"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lid/analisispasar/ai/MarketScanner;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "data"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 429
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 430
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_7d
    if-ltz v0, :cond_a2

    .line 431
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v2

    .line 432
    new-instance v12, Lid/analisispasar/ai/SignalEngine$Candle;

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v4

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v6

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v8

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v10

    move-object v3, v12

    invoke-direct/range {v3 .. v11}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    invoke-virtual {p1, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 430
    add-int/lit8 v0, v0, -0x1

    goto :goto_7d

    .line 434
    :cond_a2
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/16 v0, 0x32

    if-lt p0, v0, :cond_ab

    .line 435
    return-object p1

    .line 437
    :cond_ab
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Candle OKX terlalu sedikit"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static fetchYahoo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 563
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://query1.finance.yahoo.com/v8/finance/chart/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "?interval="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "&range="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "&includePrePost=false"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lid/analisispasar/ai/MarketScanner;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "chart"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "result"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 564
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    const-string p2, "indicators"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p2, "quote"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    .line 565
    const-string p2, "open"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    .line 566
    const-string v0, "high"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 567
    const-string v1, "low"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 568
    const-string v2, "close"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 569
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 570
    nop

    :goto_75
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge p1, v3, :cond_af

    .line 571
    invoke-virtual {p2, p1}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v3

    if-nez v3, :cond_ac

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v3

    if-nez v3, :cond_ac

    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v3

    if-nez v3, :cond_ac

    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v3

    if-nez v3, :cond_ac

    .line 572
    new-instance v3, Lid/analisispasar/ai/SignalEngine$Candle;

    invoke-virtual {p2, p1}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v5

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v7

    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v9

    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v11

    move-object v4, v3

    invoke-direct/range {v4 .. v12}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 570
    :cond_ac
    add-int/lit8 p1, p1, 0x1

    goto :goto_75

    .line 575
    :cond_af
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/16 p1, 0x32

    if-lt p0, p1, :cond_b8

    .line 576
    return-object v2

    .line 578
    :cond_b8
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Candle Yahoo terlalu sedikit"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static fetchYahooInterval(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 172
    const-string v0, "15m"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_87

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    goto/16 :goto_87

    .line 175
    :cond_10
    const-string v0, "1H"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "60m"

    if-nez v0, :cond_80

    const-string v0, "1h"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    goto :goto_80

    .line 178
    :cond_23
    const-string v0, "4H"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_75

    const-string v0, "4h"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    goto :goto_75

    .line 181
    :cond_34
    const-string v0, "1W"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6c

    const-string v0, "1w"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    goto :goto_6c

    .line 184
    :cond_45
    const-string v0, "5m"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_54

    .line 185
    const-string p1, "60d"

    invoke-static {p0, v0, p1}, Lid/analisispasar/ai/MarketScanner;->fetchYahoo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 187
    :cond_54
    const-string v0, "1m"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_63

    .line 188
    const-string p1, "7d"

    invoke-static {p0, v0, p1}, Lid/analisispasar/ai/MarketScanner;->fetchYahoo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 190
    :cond_63
    const-string p1, "1d"

    const-string v0, "1y"

    invoke-static {p0, p1, v0}, Lid/analisispasar/ai/MarketScanner;->fetchYahoo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 182
    :cond_6c
    :goto_6c
    const-string p1, "1wk"

    const-string v0, "5y"

    invoke-static {p0, p1, v0}, Lid/analisispasar/ai/MarketScanner;->fetchYahoo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 179
    :cond_75
    :goto_75
    const-string p1, "6mo"

    invoke-static {p0, v1, p1}, Lid/analisispasar/ai/MarketScanner;->fetchYahoo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lid/analisispasar/ai/MarketScanner;->resample4h(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 176
    :cond_80
    :goto_80
    const-string p1, "3mo"

    invoke-static {p0, v1, p1}, Lid/analisispasar/ai/MarketScanner;->fetchYahoo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 173
    :cond_87
    :goto_87
    const-string p1, "10d"

    invoke-static {p0, v0, p1}, Lid/analisispasar/ai/MarketScanner;->fetchYahoo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static format(DI)Ljava/lang/String;
    .registers 6

    .line 667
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

.method private static httpGet(Ljava/lang/String;)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 582
    const/4 v0, 0x3

    new-array v1, v0, [J

    fill-array-data v1, :array_36

    .line 583
    nop

    .line 584
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v0, :cond_2a

    .line 585
    aget-wide v4, v1, v3

    .line 586
    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-lez v2, :cond_20

    .line 588
    :try_start_13
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_16
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_16} :catch_17

    .line 592
    goto :goto_20

    .line 589
    :catch_17
    move-exception p0

    .line 590
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 591
    throw p0

    .line 595
    :cond_20
    :goto_20
    :try_start_20
    invoke-static {p0}, Lid/analisispasar/ai/MarketScanner;->httpGetOnce(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_24} :catch_25

    return-object p0

    .line 596
    :catch_25
    move-exception v2

    .line 597
    nop

    .line 584
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 600
    :cond_2a
    if-nez v2, :cond_34

    .line 601
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "HTTP gagal"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 603
    :cond_34
    throw v2

    nop

    :array_36
    .array-data 8
        0x0
        0x190
        0x4b0
    .end array-data
.end method

.method private static httpGetOnce(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 607
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 608
    const/16 v0, 0x2ee0

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 609
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 610
    const-string v0, "Accept"

    const-string v1, "application/json"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 611
    const-string v0, "User-Agent"

    const-string v1, "Mozilla/5.0 AnalisisPasarAI/2.12.2"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 612
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 613
    const/16 v1, 0xc8

    if-lt v0, v1, :cond_5c

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_5c

    .line 617
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 619
    :try_start_32
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 622
    :goto_42
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    .line 623
    if-nez v2, :cond_53

    .line 624
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 625
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 626
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 628
    :cond_53
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_56
    .catchall {:try_start_32 .. :try_end_56} :catchall_57

    .line 629
    goto :goto_42

    .line 632
    :catchall_57
    move-exception v0

    .line 633
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 634
    throw v0

    .line 614
    :cond_5c
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 615
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static loadCandles(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 155
    const-string v0, "category"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 156
    const-string v1, "yahoo"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 157
    const-string v2, "binanceSymbol"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 158
    const-string v3, "crypto"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    const-string v0, "-USD"

    invoke-virtual {v1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_23

    goto :goto_25

    :cond_23
    const/4 v0, 0x0

    goto :goto_26

    :cond_25
    :goto_25
    const/4 v0, 0x1

    .line 159
    :goto_26
    if-eqz v0, :cond_42

    if-eqz v2, :cond_42

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_42

    .line 160
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->loadConfig(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p0

    .line 161
    nop

    .line 165
    invoke-static {p0}, Lid/analisispasar/ai/CryptoExchangeRouter;->readPreferred(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    .line 166
    invoke-static {p0}, Lid/analisispasar/ai/CryptoMarketTypeRouter;->readMarketType(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    .line 161
    invoke-static {p1, v2, p2, v0, p0}, Lid/analisispasar/ai/MarketScanner;->fetchCryptoCandles(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 168
    :cond_42
    invoke-static {v1, p2}, Lid/analisispasar/ai/MarketScanner;->fetchYahooInterval(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static notifySignal(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Result;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    .registers 24

    .line 639
    move-object v0, p0

    move-object/from16 v1, p3

    move/from16 v2, p4

    invoke-static {p0}, Lid/analisispasar/ai/MarketScanner;->ensureSignalChannel(Landroid/content/Context;)V

    .line 640
    new-instance v3, Landroid/content/Intent;

    const-class v4, Lid/analisispasar/ai/MainActivity;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 641
    const/high16 v4, 0x24000000

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 642
    iget-object v10, v1, Lid/analisispasar/ai/SignalEngine$Result;->bias:Ljava/lang/String;

    move-object v5, p1

    move-object v6, p2

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p10

    move-wide/from16 v11, p8

    invoke-static/range {v5 .. v12}, Lid/analisispasar/ai/NotificationTarget;->liveExtras(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/util/Map;

    move-result-object v4

    invoke-static {v3, v4}, Lid/analisispasar/ai/NotificationTarget;->apply(Landroid/content/Intent;Ljava/util/Map;)V

    .line 643
    invoke-static/range {p5 .. p5}, Lid/analisispasar/ai/AlertDedupe;->notificationId(Ljava/lang/String;)I

    move-result v4

    .line 644
    const/high16 v5, 0xc000000

    invoke-static {p0, v4, v3, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 645
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v6, v1, Lid/analisispasar/ai/SignalEngine$Result;->price:D

    invoke-static {v6, v7, v2}, Lid/analisispasar/ai/MarketScanner;->format(DI)Ljava/lang/String;

    move-result-object v6

    iget-wide v7, v1, Lid/analisispasar/ai/SignalEngine$Result;->entry:D

    invoke-static {v7, v8, v2}, Lid/analisispasar/ai/MarketScanner;->format(DI)Ljava/lang/String;

    move-result-object v7

    iget-wide v8, v1, Lid/analisispasar/ai/SignalEngine$Result;->stopLoss:D

    invoke-static {v8, v9, v2}, Lid/analisispasar/ai/MarketScanner;->format(DI)Ljava/lang/String;

    move-result-object v8

    iget-wide v9, v1, Lid/analisispasar/ai/SignalEngine$Result;->takeProfit1:D

    invoke-static {v9, v10, v2}, Lid/analisispasar/ai/MarketScanner;->format(DI)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v6, v7, v8, v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v6, "Harga %s \u00b7 Entry %s \u00b7 SL %s \u00b7 TP1 %s"

    invoke-static {v5, v6, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 646
    new-instance v5, Landroidx/core/app/NotificationCompat$Builder;

    const-string v6, "market_signals_v3"

    invoke-direct {v5, p0, v6}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v6, 0x1080079

    invoke-virtual {v5, v6}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v5

    iget-object v1, v1, Lid/analisispasar/ai/SignalEngine$Result;->bias:Ljava/lang/String;

    move-object v6, p2

    move-object/from16 v7, p10

    invoke-static {p2, v7, v1}, Lid/analisispasar/ai/NotificationCopy;->liveTitle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    new-instance v5, Landroidx/core/app/NotificationCompat$BigTextStyle;

    invoke-direct {v5}, Landroidx/core/app/NotificationCompat$BigTextStyle;-><init>()V

    invoke-virtual {v5, v2}, Landroidx/core/app/NotificationCompat$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$BigTextStyle;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setStyle(Landroidx/core/app/NotificationCompat$Style;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    const-string v5, "alarm"

    invoke-virtual {v1, v5}, Landroidx/core/app/NotificationCompat$Builder;->setCategory(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setVisibility(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    const/4 v5, -0x1

    invoke-virtual {v1, v5}, Landroidx/core/app/NotificationCompat$Builder;->setDefaults(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 647
    const-string v2, "notification"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 648
    if-eqz v0, :cond_ae

    .line 649
    invoke-virtual {v1}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 651
    :cond_ae
    return-void
.end method

.method private static parseBinanceStyleKlines(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 327
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 328
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 329
    const/4 v1, 0x0

    :goto_b
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_35

    .line 330
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v2

    .line 331
    new-instance v12, Lid/analisispasar/ai/SignalEngine$Candle;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v4

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v6

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v8

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v10

    move-object v3, v12

    invoke-direct/range {v3 .. v11}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    invoke-virtual {p0, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 329
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 333
    :cond_35
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x32

    if-lt v0, v1, :cond_3e

    .line 334
    return-object p0

    .line 336
    :cond_3e
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static parseBitgetStyleKlines(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 366
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "data"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 367
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 368
    const/4 v1, 0x0

    :goto_11
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_3b

    .line 369
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v2

    .line 370
    new-instance v12, Lid/analisispasar/ai/SignalEngine$Candle;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v4

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v6

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v8

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v10

    move-object v3, v12

    invoke-direct/range {v3 .. v11}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 368
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 372
    :cond_3b
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/16 v1, 0x32

    if-lt p0, v1, :cond_44

    .line 373
    return-object v0

    .line 375
    :cond_44
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static parseBybitStyleKlines(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 340
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "result"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "list"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 341
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 342
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_1c
    if-ltz v1, :cond_41

    .line 343
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v3

    .line 344
    new-instance v13, Lid/analisispasar/ai/SignalEngine$Candle;

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v5

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v7

    const/4 v4, 0x3

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v9

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v11

    move-object v4, v13

    invoke-direct/range {v4 .. v12}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 342
    add-int/lit8 v1, v1, -0x1

    goto :goto_1c

    .line 346
    :cond_41
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/16 v1, 0x32

    if-lt p0, v1, :cond_4a

    .line 347
    return-object v0

    .line 349
    :cond_4a
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static parseGateFuturesKlines(Ljava/lang/String;)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 379
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 380
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 381
    const/4 v1, 0x0

    :goto_b
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_39

    .line 382
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 383
    new-instance v12, Lid/analisispasar/ai/SignalEngine$Candle;

    const-string v3, "o"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v4

    const-string v3, "h"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v6

    const-string v3, "l"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v8

    const-string v3, "c"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v10

    move-object v3, v12

    invoke-direct/range {v3 .. v11}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    invoke-virtual {p0, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 381
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 385
    :cond_39
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x32

    if-lt v0, v1, :cond_42

    .line 386
    return-object p0

    .line 388
    :cond_42
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Candle Gate Futures terlalu sedikit"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static parseOkxStyleKlines(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 353
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "data"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 354
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 355
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_16
    if-ltz v1, :cond_3b

    .line 356
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v3

    .line 357
    new-instance v13, Lid/analisispasar/ai/SignalEngine$Candle;

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v5

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v7

    const/4 v4, 0x3

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v9

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v11

    move-object v4, v13

    invoke-direct/range {v4 .. v12}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 355
    add-int/lit8 v1, v1, -0x1

    goto :goto_16

    .line 359
    :cond_3b
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/16 v1, 0x32

    if-lt p0, v1, :cond_44

    .line 360
    return-object v0

    .line 362
    :cond_44
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static resample4h(Ljava/util/List;)Ljava/util/List;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;)",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .line 194
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 195
    const/4 v1, 0x0

    move v2, v1

    .line 196
    :goto_7
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_4d

    .line 197
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 198
    iget-wide v4, v3, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    .line 199
    iget-wide v6, v3, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    .line 200
    iget-wide v8, v3, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    .line 201
    move-wide v11, v8

    move-wide v9, v6

    move-wide v7, v4

    move v4, v1

    .line 202
    :goto_1d
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x4

    if-ge v2, v5, :cond_3f

    if-ge v4, v6, :cond_3f

    .line 203
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 204
    iget-wide v11, v5, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    .line 205
    iget-wide v11, v5, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    .line 206
    iget-wide v11, v5, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    .line 207
    add-int/lit8 v4, v4, 0x1

    .line 208
    add-int/lit8 v2, v2, 0x1

    .line 209
    goto :goto_1d

    .line 210
    :cond_3f
    if-ne v4, v6, :cond_4c

    .line 211
    new-instance v13, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v5, v3, Lid/analisispasar/ai/SignalEngine$Candle;->open:D

    move-object v4, v13

    invoke-direct/range {v4 .. v12}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 213
    :cond_4c
    goto :goto_7

    .line 214
    :cond_4d
    return-object v0
.end method

.method public static scanOnce(Landroid/content/Context;)V
    .registers 5

    .line 34
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->loadConfig(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    .line 35
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->shouldKeepMonitoring(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_5f

    const-string v1, "signalChanges"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_14

    goto :goto_5f

    .line 39
    :cond_14
    invoke-static {}, Lid/analisispasar/ai/LiveStaticPlan;->beginCycle()V

    .line 40
    invoke-static {p0}, Lid/analisispasar/ai/LiveStaticPlan;->drainQueue(Landroid/content/Context;)V

    .line 41
    invoke-static {v0}, Lid/analisispasar/ai/MarketScanner;->scopedAssets(Lorg/json/JSONObject;)Ljava/util/List;

    move-result-object v0

    .line 42
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 43
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lid/analisispasar/ai/MarketMonitorStore;->setLastScanAt(Landroid/content/Context;J)V

    .line 44
    return-void

    .line 46
    :cond_2c
    const/4 v1, 0x0

    :goto_2d
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_54

    .line 48
    :try_start_33
    invoke-static {}, Lid/analisispasar/ai/MarketMonitorScanCycle;->touchWakeLock()V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_36} :catch_37

    .line 50
    goto :goto_38

    .line 49
    :catch_37
    move-exception v2

    .line 52
    :goto_38
    :try_start_38
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    invoke-static {p0, v2}, Lid/analisispasar/ai/MarketScanner;->evaluateAsset(Landroid/content/Context;Lorg/json/JSONObject;)V
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_41} :catch_42

    .line 54
    goto :goto_43

    .line 53
    :catch_42
    move-exception v2

    .line 56
    :goto_43
    const-wide/16 v2, 0xfa

    :try_start_45
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_48
    .catch Ljava/lang/InterruptedException; {:try_start_45 .. :try_end_48} :catch_49

    .line 59
    goto :goto_51

    .line 57
    :catch_49
    move-exception v2

    .line 58
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 46
    :goto_51
    add-int/lit8 v1, v1, 0x1

    goto :goto_2d

    .line 61
    :cond_54
    invoke-static {p0}, Lid/analisispasar/ai/LiveStaticPlan;->drainQueue(Landroid/content/Context;)V

    .line 62
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lid/analisispasar/ai/MarketMonitorStore;->setLastScanAt(Landroid/content/Context;J)V

    .line 63
    return-void

    .line 36
    :cond_5f
    :goto_5f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lid/analisispasar/ai/MarketMonitorStore;->setLastScanAt(Landroid/content/Context;J)V

    .line 37
    return-void
.end method

.method private static scopedAssets(Lorg/json/JSONObject;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 67
    const-string v1, "assets"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 68
    if-eqz v1, :cond_59

    .line 69
    const-string v2, "scope"

    const-string v3, "all"

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 70
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 71
    const-string v4, "watchlist"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 72
    const/4 v5, 0x0

    if-eqz p0, :cond_34

    .line 73
    move v6, v5

    :goto_24
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_34

    .line 74
    invoke-virtual {p0, v6}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 73
    add-int/lit8 v6, v6, 0x1

    goto :goto_24

    .line 77
    :cond_34
    nop

    :goto_35
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p0

    if-ge v5, p0, :cond_59

    .line 78
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    .line 79
    if-eqz p0, :cond_56

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_53

    const-string v6, "id"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_56

    .line 80
    :cond_53
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 77
    :cond_56
    add-int/lit8 v5, v5, 0x1

    goto :goto_35

    .line 84
    :cond_59
    return-object v0
.end method
