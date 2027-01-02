.class public final Lid/analisispasar/ai/TitipMcpJarak;
.super Ljava/lang/Object;
.source "TitipMcpJarak.java"


# static fields
.field private static final LOCK:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 21
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lid/analisispasar/ai/TitipMcpJarak;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Result;Lorg/json/JSONArray;)V
    .registers 7

    .line 20
    invoke-static/range {p0 .. p6}, Lid/analisispasar/ai/TitipMcpJarak;->kirimSatuKoin(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Result;Lorg/json/JSONArray;)V

    return-void
.end method

.method private static baca(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 186
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 187
    :cond_5
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 188
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 190
    :goto_16
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_20

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_16

    .line 191
    :cond_20
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 192
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static bacaTitipan(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 5

    .line 150
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "GET"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "/titip/"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, v0}, Lid/analisispasar/ai/TitipMcpJarak;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 151
    if-eqz p0, :cond_3e

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3e

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v1, 0x7b

    if-eq p1, v1, :cond_38

    goto :goto_3e

    .line 152
    :cond_38
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_3d} :catch_3f

    return-object p1

    .line 151
    :cond_3e
    :goto_3e
    return-object v0

    .line 153
    :catch_3f
    move-exception p0

    .line 154
    return-object v0
.end method

.method static candleDariKoin(Ljava/util/List;)Lorg/json/JSONArray;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;)",
            "Lorg/json/JSONArray;"
        }
    .end annotation

    .line 51
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 52
    if-nez p0, :cond_8

    return-object v0

    .line 53
    :cond_8
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x50

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 54
    nop

    :goto_14
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_6e

    .line 55
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 56
    if-nez v2, :cond_23

    goto :goto_6b

    .line 57
    :cond_23
    iget-wide v3, v2, Lid/analisispasar/ai/SignalEngine$Candle;->open:D

    const-wide/16 v5, 0x0

    cmpl-double v3, v3, v5

    if-lez v3, :cond_6b

    iget-wide v3, v2, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    cmpl-double v3, v3, v5

    if-lez v3, :cond_6b

    iget-wide v3, v2, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    cmpl-double v3, v3, v5

    if-lez v3, :cond_6b

    iget-wide v3, v2, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    cmpl-double v3, v3, v5

    if-gtz v3, :cond_3e

    goto :goto_6b

    .line 59
    :cond_3e
    :try_start_3e
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 60
    const-string v4, "time"

    iget-wide v5, v2, Lid/analisispasar/ai/SignalEngine$Candle;->time:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 61
    const-string v4, "open"

    iget-wide v5, v2, Lid/analisispasar/ai/SignalEngine$Candle;->open:D

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 62
    const-string v4, "high"

    iget-wide v5, v2, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 63
    const-string v4, "low"

    iget-wide v5, v2, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 64
    const-string v4, "close"

    iget-wide v5, v2, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 65
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_69} :catch_6a

    .line 67
    goto :goto_6b

    .line 66
    :catch_6a
    move-exception v2

    .line 54
    :cond_6b
    :goto_6b
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 69
    :cond_6e
    return-object v0
.end method

.method private static kirimSatuKoin(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Result;Lorg/json/JSONArray;)V
    .registers 16

    .line 80
    sget-object v0, Lid/analisispasar/ai/TitipMcpJarak;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 82
    :try_start_3
    invoke-static {p0}, Lid/analisispasar/ai/McpCoinAssist;->loadSettings(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p0

    .line 83
    const-string v1, "mcpJarakJauhAktif"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_e} :catch_19e
    .catchall {:try_start_3 .. :try_end_e} :catchall_19c

    if-nez v1, :cond_12

    :try_start_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_19c

    return-void

    .line 84
    :cond_12
    :try_start_12
    const-string v1, "mcpJarakJauhId"

    const-string v3, ""

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 85
    const-string v3, "mcpJarakJauhBasis"

    const-string v4, ""

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v3, "/+$"

    const-string v4, ""

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 86
    const-string v3, "[A-Za-z0-9_-]{16,80}"

    invoke-virtual {v1, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_19a

    const-string v3, "https://"

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_44

    goto/16 :goto_19a

    .line 87
    :cond_44
    const-string v3, "id"

    const-string v4, ""

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 88
    const-string v4, "symbol"

    invoke-virtual {p1, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 89
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_68

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_64} :catch_19e
    .catchall {:try_start_12 .. :try_end_64} :catchall_19c

    if-eqz v4, :cond_68

    :try_start_66
    monitor-exit v0
    :try_end_67
    .catchall {:try_start_66 .. :try_end_67} :catchall_19c

    return-void

    .line 90
    :cond_68
    :try_start_68
    invoke-static {p0, v1}, Lid/analisispasar/ai/TitipMcpJarak;->bacaTitipan(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_6c} :catch_19e
    .catchall {:try_start_68 .. :try_end_6c} :catchall_19c

    .line 91
    if-nez v4, :cond_70

    :try_start_6e
    monitor-exit v0
    :try_end_6f
    .catchall {:try_start_6e .. :try_end_6f} :catchall_19c

    return-void

    .line 92
    :cond_70
    :try_start_70
    const-string v5, "sinyal"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 93
    if-nez v5, :cond_7d

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 94
    :cond_7d
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    .line 95
    nop

    :goto_83
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v2, v7, :cond_a3

    .line 96
    invoke-virtual {v5, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 97
    if-nez v7, :cond_90

    goto :goto_a0

    .line 98
    :cond_90
    invoke-static {v7, v3, p1}, Lid/analisispasar/ai/TitipMcpJarak;->koinSama(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_9d

    invoke-static {v7, p2}, Lid/analisispasar/ai/TitipMcpJarak;->metodeSama(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_9d

    goto :goto_a0

    .line 99
    :cond_9d
    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 95
    :goto_a0
    add-int/lit8 v2, v2, 0x1

    goto :goto_83

    .line 101
    :cond_a3
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 102
    const-string v5, "assetId"

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 103
    const-string v5, "symbol"

    invoke-virtual {v2, v5, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 104
    const-string v5, "bias"

    iget-object v7, p5, Lid/analisispasar/ai/SignalEngine$Result;->bias:Ljava/lang/String;

    invoke-virtual {v2, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 105
    const-string v5, "entry"

    iget-wide v7, p5, Lid/analisispasar/ai/SignalEngine$Result;->entry:D

    invoke-virtual {v2, v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 106
    const-string v5, "takeProfit1"

    iget-wide v7, p5, Lid/analisispasar/ai/SignalEngine$Result;->takeProfit1:D

    invoke-virtual {v2, v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 107
    const-string p5, "method"

    invoke-virtual {v2, p5, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 108
    const-string p5, "timeframe"

    invoke-static {p2}, Lid/analisispasar/ai/TitipMcpJarak;->timeframeMetode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p5, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 109
    const-string p2, "updatedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v2, p2, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 110
    const-string p2, "exchange"

    invoke-virtual {v2, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 111
    const-string p2, "marketType"

    invoke-virtual {v2, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 112
    const-string p2, "candleAssetId"

    invoke-virtual {v2, p2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 113
    const-string p2, "candleSymbol"

    invoke-virtual {v2, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 114
    invoke-virtual {p6}, Lorg/json/JSONArray;->length()I

    move-result p1

    const/16 p2, 0x23

    if-lt p1, p2, :cond_ff

    const-string p1, "candles"

    invoke-virtual {v2, p1, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 115
    :cond_ff
    invoke-virtual {v6, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 116
    const-string p1, "versi"

    const-string p2, "2.12.37"

    invoke-virtual {v4, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 117
    const-string p1, "diperbarui"

    new-instance p2, Ljava/text/SimpleDateFormat;

    const-string p5, "yyyy-MM-dd\'T\'HH:mm:ss.SSS\'Z\'"

    sget-object p6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p2, p5, p6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance p5, Ljava/util/Date;

    invoke-direct {p5}, Ljava/util/Date;-><init>()V

    invoke-virtual {p2, p5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 118
    const-string p1, "broker"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_134

    const-string p1, "broker"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_139

    :cond_134
    const-string p1, "broker"

    invoke-virtual {v4, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 119
    :cond_139
    const-string p1, "marketType"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_14d

    const-string p1, "marketType"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_152

    :cond_14d
    const-string p1, "marketType"

    invoke-virtual {v4, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 120
    :cond_152
    const-string p1, "sinyal"

    invoke-virtual {v4, p1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 121
    const-string p1, "rencana"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_169

    const-string p1, "rencana"

    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v4, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 122
    :cond_169
    const-string p1, "koin"

    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_17b

    const-string p1, "koin"

    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v4, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 123
    :cond_17b
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/titip/"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lid/analisispasar/ai/TitipMcpJarak;->post(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_199
    .catch Ljava/lang/Exception; {:try_start_70 .. :try_end_199} :catch_19e
    .catchall {:try_start_70 .. :try_end_199} :catchall_19c

    .line 125
    goto :goto_19f

    .line 86
    :cond_19a
    :goto_19a
    :try_start_19a
    monitor-exit v0

    return-void

    .line 126
    :catchall_19c
    move-exception p0

    goto :goto_1a1

    .line 124
    :catch_19e
    move-exception p0

    .line 126
    :goto_19f
    monitor-exit v0

    .line 127
    return-void

    .line 126
    :goto_1a1
    monitor-exit v0
    :try_end_1a2
    .catchall {:try_start_19a .. :try_end_1a2} :catchall_19c

    throw p0
.end method

.method private static koinSama(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 130
    const-string v0, "assetId"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 131
    const-string v2, "symbol"

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 132
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_24

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_24

    return v2

    .line 133
    :cond_24
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_31

    invoke-virtual {p2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_31

    goto :goto_32

    :cond_31
    const/4 v2, 0x0

    :goto_32
    return v2
.end method

.method private static metodeSama(Lorg/json/JSONObject;Ljava/lang/String;)Z
    .registers 4

    .line 137
    const-string v0, "method"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 138
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_20

    if-eqz p1, :cond_20

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_20

    .line 139
    :cond_1b
    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 138
    :cond_20
    :goto_20
    const/4 p0, 0x1

    return p0
.end method

.method private static post(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 159
    const-string v0, "POST"

    invoke-static {v0, p0, p1}, Lid/analisispasar/ai/TitipMcpJarak;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 160
    return-void
.end method

.method private static request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 163
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    .line 164
    const/16 v0, 0x2ee0

    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 165
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 166
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 167
    const-string p0, "Accept"

    const-string v0, "application/json"

    invoke-virtual {p1, p0, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    if-eqz p2, :cond_3c

    .line 169
    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 170
    const-string p0, "Content-Type"

    invoke-virtual {p1, p0, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 172
    array-length p2, p0

    invoke-virtual {p1, p2}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 173
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2

    .line 174
    invoke-virtual {p2, p0}, Ljava/io/OutputStream;->write([B)V

    .line 175
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 177
    :cond_3c
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p0

    .line 178
    const/16 p2, 0x190

    if-lt p0, p2, :cond_49

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2

    goto :goto_4d

    :cond_49
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    .line 179
    :goto_4d
    invoke-static {p2}, Lid/analisispasar/ai/TitipMcpJarak;->baca(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p2

    .line 180
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 181
    const/16 p1, 0xc8

    if-lt p0, p1, :cond_5d

    const/16 p1, 0x12c

    if-ge p0, p1, :cond_5d

    .line 182
    return-object p2

    .line 181
    :cond_5d
    new-instance p1, Ljava/lang/Exception;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "HTTP "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static segera(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Result;Ljava/util/List;)V
    .registers 16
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

    .line 33
    if-eqz p0, :cond_3b

    if-eqz p1, :cond_3b

    if-eqz p5, :cond_3b

    invoke-virtual {p5}, Lid/analisispasar/ai/SignalEngine$Result;->actionable()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_3b

    .line 34
    :cond_d
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 35
    nop

    .line 36
    const-string p0, ""

    if-nez p2, :cond_18

    move-object v4, p0

    goto :goto_19

    :cond_18
    move-object v4, p2

    .line 37
    :goto_19
    if-nez p3, :cond_1d

    move-object v5, p0

    goto :goto_1e

    :cond_1d
    move-object v5, p3

    .line 38
    :goto_1e
    if-nez p4, :cond_22

    move-object v6, p0

    goto :goto_23

    :cond_22
    move-object v6, p4

    .line 39
    :goto_23
    nop

    .line 40
    invoke-static {p6}, Lid/analisispasar/ai/TitipMcpJarak;->candleDariKoin(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v8

    .line 41
    new-instance p0, Ljava/lang/Thread;

    new-instance p2, Lid/analisispasar/ai/TitipMcpJarak$1;

    move-object v1, p2

    move-object v3, p1

    move-object v7, p5

    invoke-direct/range {v1 .. v8}, Lid/analisispasar/ai/TitipMcpJarak$1;-><init>(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/SignalEngine$Result;Lorg/json/JSONArray;)V

    const-string p1, "titip-mcp-koin"

    invoke-direct {p0, p2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 47
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 48
    return-void

    .line 33
    :cond_3b
    :goto_3b
    return-void
.end method

.method private static timeframeMetode(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 143
    const-string v0, "scalping"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "15m"

    return-object p0

    .line 144
    :cond_b
    const-string v0, "swing"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16

    const-string p0, "1D"

    return-object p0

    .line 145
    :cond_16
    const-string p0, "1H"

    return-object p0
.end method
