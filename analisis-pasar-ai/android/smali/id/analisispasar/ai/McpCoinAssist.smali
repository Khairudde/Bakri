.class public final Lid/analisispasar/ai/McpCoinAssist;
.super Ljava/lang/Object;
.source "McpCoinAssist.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lid/analisispasar/ai/McpCoinAssist$Session;
    }
.end annotation


# static fields
.field private static final MAX_NOTE:I = 0x708

.field private static final TIMEOUT_MS:I = 0x1f40


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static alasanJebakan(Ljava/lang/String;Ljava/util/List;D)Ljava/lang/String;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;D)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 829
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-wide/16 v2, 0x0

    cmpl-double v4, p2, v2

    if-gtz v4, :cond_d

    const-string v0, "Harga live tidak tersedia. Sinyal dilewati."

    return-object v0

    .line 830
    :cond_d
    if-eqz v1, :cond_db

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_18

    const/4 v0, 0x0

    goto/16 :goto_dc

    .line 831
    :cond_18
    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v0, :cond_2c

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "SELL"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_2c

    move v7, v6

    goto :goto_2d

    :cond_2c
    move v7, v5

    .line 832
    :goto_2d
    if-eqz v0, :cond_3e

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v8, "BUY"

    invoke-virtual {v0, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3e

    move v5, v6

    .line 833
    :cond_3e
    if-nez v7, :cond_45

    if-nez v5, :cond_45

    const-string v0, "Sisi sinyal tidak jelas. Sinyal dilewati."

    return-object v0

    .line 834
    :cond_45
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v6

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 835
    iget-wide v8, v0, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    iget-wide v10, v0, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    sub-double/2addr v8, v10

    .line 836
    cmpl-double v6, v8, v2

    if-lez v6, :cond_9c

    .line 837
    iget-wide v10, v0, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    iget-wide v12, v0, Lid/analisispasar/ai/SignalEngine$Candle;->open:D

    iget-wide v14, v0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->max(DD)D

    move-result-wide v12

    sub-double/2addr v10, v12

    .line 838
    iget-wide v12, v0, Lid/analisispasar/ai/SignalEngine$Candle;->open:D

    iget-wide v14, v0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->min(DD)D

    move-result-wide v12

    iget-wide v14, v0, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    sub-double/2addr v12, v14

    .line 839
    const-wide v14, 0x3fe199999999999aL    # 0.55

    if-eqz v5, :cond_88

    div-double/2addr v10, v8

    cmpl-double v6, v10, v14

    if-ltz v6, :cond_88

    iget-wide v10, v0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    move/from16 p0, v5

    iget-wide v4, v0, Lid/analisispasar/ai/SignalEngine$Candle;->open:D

    cmpg-double v4, v10, v4

    if-gez v4, :cond_8a

    .line 840
    const-string v0, "Harga live menolak naik. Sinyal BUY dinilai jebakan."

    return-object v0

    .line 839
    :cond_88
    move/from16 p0, v5

    .line 842
    :cond_8a
    if-eqz v7, :cond_9e

    div-double/2addr v12, v8

    cmpl-double v4, v12, v14

    if-ltz v4, :cond_9e

    iget-wide v4, v0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    iget-wide v8, v0, Lid/analisispasar/ai/SignalEngine$Candle;->open:D

    cmpl-double v0, v4, v8

    if-lez v0, :cond_9e

    .line 843
    const-string v0, "Harga live menolak turun. Sinyal SELL dinilai jebakan."

    return-object v0

    .line 836
    :cond_9c
    move/from16 p0, v5

    .line 846
    :cond_9e
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v4, 0x2

    if-lt v0, v4, :cond_d9

    .line 847
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 848
    iget-wide v4, v0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    cmpl-double v1, v4, v2

    if-lez v1, :cond_d9

    .line 849
    iget-wide v1, v0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    sub-double v1, p2, v1

    iget-wide v3, v0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    div-double/2addr v1, v3

    .line 850
    if-eqz p0, :cond_cb

    const-wide v3, -0x40776c8b43958106L    # -0.012

    cmpg-double v0, v1, v3

    if-gtz v0, :cond_cb

    const-string v0, "Harga live sudah berbalik turun. Sinyal BUY dinilai jebakan."

    return-object v0

    .line 851
    :cond_cb
    if-eqz v7, :cond_d9

    const-wide v3, 0x3f889374bc6a7efaL    # 0.012

    cmpl-double v0, v1, v3

    if-ltz v0, :cond_d9

    const-string v0, "Harga live sudah berbalik naik. Sinyal SELL dinilai jebakan."

    return-object v0

    .line 854
    :cond_d9
    const/4 v0, 0x0

    return-object v0

    .line 830
    :cond_db
    const/4 v0, 0x0

    :goto_dc
    return-object v0
.end method

.method static analisisKoin(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 312
    invoke-static {p0, p2}, Lid/analisispasar/ai/McpCoinAssist;->dataPasarKoin(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 313
    if-eqz p1, :cond_71

    invoke-static {p1}, Lid/analisispasar/ai/AiPlanGate;->hasKey(Lorg/json/JSONObject;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_71

    .line 317
    :cond_d
    :try_start_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Anda analis pasar. Tulis analisis singkat koin dalam Bahasa Indonesia. Pakai hanya data pasar di bawah. Jangan menjanjikan akurasi atau keuntungan. Jangan memakai HTML. Sebut bias, struktur, dan risiko untuk rencana statis. Ini bukan nasihat keuangan.\nKoin: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\n"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 322
    const-string v0, "provider"

    const-string v1, "openai"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 324
    const-string v1, "gemini"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 325
    const-string v0, "geminiKey"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lid/analisispasar/ai/AiPlanGate;->callGemini(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_4f

    .line 327
    :cond_4b
    invoke-static {p1, p2}, Lid/analisispasar/ai/AiPlanGate;->callOpenAiCompatible(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 329
    :goto_4f
    if-eqz p1, :cond_6e

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5c

    goto :goto_6e

    .line 330
    :cond_5c
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 331
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v0, 0x708

    if-le p2, v0, :cond_6d

    const/4 p2, 0x0

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_6d} :catch_6f

    .line 332
    :cond_6d
    return-object p1

    .line 329
    :cond_6e
    :goto_6e
    return-object p0

    .line 333
    :catch_6f
    move-exception p1

    .line 334
    return-object p0

    .line 314
    :cond_71
    :goto_71
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " Isi kunci AI di Pengaturan agar MCP bawaan menulis analisis koin."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static analyze(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 62
    if-nez p1, :cond_7

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 63
    :cond_7
    if-eqz p2, :cond_1d

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_1d

    .line 64
    :cond_14
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lid/analisispasar/ai/McpCoinAssist;->analyzeLocal(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 63
    :cond_1d
    :goto_1d
    const-string p0, ""

    return-object p0
.end method

.method public static analyze(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 58
    const/4 v0, 0x0

    invoke-static {v0, p0, p1}, Lid/analisispasar/ai/McpCoinAssist;->analyze(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static analyzeLocal(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .registers 22

    .line 69
    move-object/from16 v7, p0

    move-object/from16 v8, p2

    const-string v0, "name"

    const-string v9, "result"

    :try_start_8
    new-instance v10, Lid/analisispasar/ai/McpCoinAssist$Session;

    const/4 v11, 0x0

    invoke-direct {v10, v11}, Lid/analisispasar/ai/McpCoinAssist$Session;-><init>(Lid/analisispasar/ai/McpCoinAssist$1;)V

    .line 70
    const/4 v4, 0x1

    const-string v5, "initialize"

    invoke-static {}, Lid/analisispasar/ai/McpCoinAssist;->initParams()Lorg/json/JSONObject;

    move-result-object v6

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v10

    invoke-static/range {v1 .. v6}, Lid/analisispasar/ai/McpCoinAssist;->localRpc(Landroid/content/Context;Lorg/json/JSONObject;Lid/analisispasar/ai/McpCoinAssist$Session;ILjava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    .line 71
    if-nez v1, :cond_25

    invoke-static {v7, v8}, Lid/analisispasar/ai/McpCoinAssist;->marketFallback(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 72
    :cond_25
    move-object/from16 v12, p1

    invoke-static {v7, v12, v10}, Lid/analisispasar/ai/McpCoinAssist;->localNotify(Landroid/content/Context;Lorg/json/JSONObject;Lid/analisispasar/ai/McpCoinAssist$Session;)V

    .line 73
    const/4 v4, 0x2

    const-string v5, "tools/list"

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v10

    invoke-static/range {v1 .. v6}, Lid/analisispasar/ai/McpCoinAssist;->localRpc(Landroid/content/Context;Lorg/json/JSONObject;Lid/analisispasar/ai/McpCoinAssist$Session;ILjava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    .line 74
    if-nez v1, :cond_3e

    goto :goto_4f

    :cond_3e
    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_45

    .line 75
    goto :goto_4f

    .line 76
    :cond_45
    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "tools"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    .line 77
    :goto_4f
    if-eqz v11, :cond_109

    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_59

    goto/16 :goto_109

    .line 78
    :cond_59
    invoke-static {v11}, Lid/analisispasar/ai/McpCoinAssist;->pickTools(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v9

    .line 79
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_68

    invoke-static {v7, v8}, Lid/analisispasar/ai/McpCoinAssist;->marketFallback(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 80
    :cond_68
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 81
    nop

    .line 82
    const/4 v1, 0x3

    move v4, v1

    const/4 v14, 0x0

    :goto_71
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v1

    const/16 v15, 0x708

    if-ge v14, v1, :cond_ea

    .line 83
    invoke-interface {v9, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    .line 84
    const-string v2, ""

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 85
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_90

    goto :goto_e7

    .line 86
    :cond_90
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 87
    invoke-virtual {v5, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 88
    const-string v2, "arguments"

    const-string v3, "inputSchema"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v1, v8}, Lid/analisispasar/ai/McpCoinAssist;->toolArgs(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v5, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 89
    add-int/lit8 v16, v4, 0x1

    const-string v17, "tools/call"

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v10

    move-object/from16 v18, v5

    move-object/from16 v5, v17

    move-object v13, v6

    move-object/from16 v6, v18

    invoke-static/range {v1 .. v6}, Lid/analisispasar/ai/McpCoinAssist;->localRpc(Landroid/content/Context;Lorg/json/JSONObject;Lid/analisispasar/ai/McpCoinAssist$Session;ILjava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    .line 90
    invoke-static {v1}, Lid/analisispasar/ai/McpCoinAssist;->toolText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    .line 91
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_c6

    goto :goto_e5

    .line 92
    :cond_c6
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_d1

    const-string v2, "\n"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    :cond_d1
    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lt v1, v15, :cond_e5

    goto :goto_ea

    .line 82
    :cond_e5
    :goto_e5
    move/from16 v4, v16

    :goto_e7
    add-int/lit8 v14, v14, 0x1

    goto :goto_71

    .line 96
    :cond_ea
    :goto_ea
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 97
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_fd

    invoke-static {v7, v8}, Lid/analisispasar/ai/McpCoinAssist;->marketFallback(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 98
    :cond_fd
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v15, :cond_108

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 99
    :cond_108
    return-object v0

    .line 77
    :cond_109
    :goto_109
    invoke-static {v7, v8}, Lid/analisispasar/ai/McpCoinAssist;->marketFallback(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_10d
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_10d} :catch_10e

    return-object v0

    .line 100
    :catch_10e
    move-exception v0

    .line 101
    invoke-static {v7, v8}, Lid/analisispasar/ai/McpCoinAssist;->marketFallback(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static analyzeRemote(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .registers 21

    .line 106
    move-object/from16 v0, p0

    const-string v1, "name"

    const-string v2, "result"

    const-string v3, "mcpServerUrl"

    const-string v4, ""

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 107
    const-string v5, "mcpToken"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 109
    :try_start_1c
    new-instance v11, Lid/analisispasar/ai/McpCoinAssist$Session;

    const/4 v12, 0x0

    invoke-direct {v11, v12}, Lid/analisispasar/ai/McpCoinAssist$Session;-><init>(Lid/analisispasar/ai/McpCoinAssist$1;)V

    .line 110
    const/4 v8, 0x1

    const-string v9, "initialize"

    invoke-static {}, Lid/analisispasar/ai/McpCoinAssist;->initParams()Lorg/json/JSONObject;

    move-result-object v10

    move-object v5, v3

    move-object v6, v0

    move-object v7, v11

    invoke-static/range {v5 .. v10}, Lid/analisispasar/ai/McpCoinAssist;->rpc(Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/McpCoinAssist$Session;ILjava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v5

    .line 111
    if-nez v5, :cond_35

    const-string v0, "MCP tidak merespons."

    return-object v0

    .line 112
    :cond_35
    invoke-static {v3, v0, v11}, Lid/analisispasar/ai/McpCoinAssist;->notifyInitialized(Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/McpCoinAssist$Session;)V

    .line 113
    const/4 v8, 0x2

    const-string v9, "tools/list"

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    move-object v5, v3

    move-object v6, v0

    move-object v7, v11

    invoke-static/range {v5 .. v10}, Lid/analisispasar/ai/McpCoinAssist;->rpc(Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/McpCoinAssist$Session;ILjava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v5

    .line 114
    if-nez v5, :cond_4a

    goto :goto_5b

    :cond_4a
    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_51

    .line 115
    goto :goto_5b

    .line 116
    :cond_51
    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v5, "tools"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v12

    .line 117
    :goto_5b
    if-eqz v12, :cond_10f

    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_65

    goto/16 :goto_10f

    .line 118
    :cond_65
    invoke-static {v12}, Lid/analisispasar/ai/McpCoinAssist;->pickTools(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v2

    .line 119
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_72

    const-string v0, "MCP terhubung, tetapi tidak ada alat yang cocok untuk koin."

    return-object v0

    .line 120
    :cond_72
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 121
    nop

    .line 122
    const/4 v5, 0x3

    move v8, v5

    const/4 v14, 0x0

    :goto_7b
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    const/16 v15, 0x708

    if-ge v14, v5, :cond_f2

    .line 123
    invoke-interface {v2, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    .line 124
    invoke-virtual {v5, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 125
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_98

    goto :goto_ef

    .line 126
    :cond_98
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    .line 127
    invoke-virtual {v9, v1, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 128
    const-string v6, "arguments"

    const-string v7, "inputSchema"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    move-object/from16 v7, p1

    invoke-static {v5, v7}, Lid/analisispasar/ai/McpCoinAssist;->toolArgs(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v9, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 129
    add-int/lit8 v16, v8, 0x1

    const-string v17, "tools/call"

    move-object v5, v3

    move-object v6, v0

    move-object v7, v11

    move-object/from16 v18, v9

    move-object/from16 v9, v17

    move-object v13, v10

    move-object/from16 v10, v18

    invoke-static/range {v5 .. v10}, Lid/analisispasar/ai/McpCoinAssist;->rpc(Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/McpCoinAssist$Session;ILjava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v5

    .line 130
    invoke-static {v5}, Lid/analisispasar/ai/McpCoinAssist;->toolText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v5

    .line 131
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_ce

    goto :goto_ed

    .line 132
    :cond_ce
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_d9

    const-string v6, "\n"

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    :cond_d9
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ": "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lt v5, v15, :cond_ed

    goto :goto_f2

    .line 122
    :cond_ed
    :goto_ed
    move/from16 v8, v16

    :goto_ef
    add-int/lit8 v14, v14, 0x1

    goto :goto_7b

    .line 136
    :cond_f2
    :goto_f2
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 137
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_103

    const-string v0, "MCP tidak mengembalikan analisis koin."

    return-object v0

    .line 138
    :cond_103
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v15, :cond_10e

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 139
    :cond_10e
    return-object v0

    .line 117
    :cond_10f
    :goto_10f
    const-string v0, "MCP terhubung, tetapi tidak ada alat analisis."
    :try_end_111
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_111} :catch_112

    return-object v0

    .line 140
    :catch_112
    move-exception v0

    .line 141
    const-string v0, "MCP gagal dihubungi."

    return-object v0
.end method

.method static assetMatches(Lorg/json/JSONObject;Ljava/lang/String;)Z
    .registers 11

    .line 376
    const/4 v0, 0x0

    if-eqz p0, :cond_60

    if-nez p1, :cond_6

    goto :goto_60

    .line 377
    :cond_6
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 378
    const-string v1, "/"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "-"

    invoke-virtual {v3, v4, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 379
    const-string v5, "yahoo"

    const-string v6, "binanceSymbol"

    const-string v7, "symbol"

    const-string v8, "id"

    filled-new-array {v7, v8, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    .line 380
    move v6, v0

    :goto_2b
    const/4 v7, 0x4

    if-ge v6, v7, :cond_5f

    .line 381
    aget-object v7, v5, v6

    invoke-virtual {p0, v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 382
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_45

    goto :goto_5a

    .line 383
    :cond_45
    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5d

    invoke-virtual {v7, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v4, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5a

    goto :goto_5d

    .line 380
    :cond_5a
    :goto_5a
    add-int/lit8 v6, v6, 0x1

    goto :goto_2b

    .line 383
    :cond_5d
    :goto_5d
    const/4 p0, 0x1

    return p0

    .line 385
    :cond_5f
    return v0

    .line 376
    :cond_60
    :goto_60
    return v0
.end method

.method static atr(Ljava/util/List;D)D
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;D)D"
        }
    .end annotation

    .line 942
    move-object v0, p0

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_65

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_c

    goto :goto_65

    .line 943
    :cond_c
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0xe

    const/4 v6, 0x1

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 944
    nop

    .line 945
    nop

    .line 946
    const/4 v6, 0x0

    move-wide v7, v3

    :goto_1b
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v9

    if-ge v5, v9, :cond_58

    .line 947
    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 948
    add-int/lit8 v10, v5, -0x1

    invoke-interface {p0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 949
    iget-wide v11, v9, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    iget-wide v13, v9, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    sub-double/2addr v11, v13

    iget-wide v13, v9, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    iget-wide v1, v10, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    sub-double/2addr v13, v1

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    iget-wide v13, v9, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    iget-wide v9, v10, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    sub-double/2addr v13, v9

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    invoke-static {v1, v2, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    invoke-static {v11, v12, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    .line 950
    cmpl-double v9, v1, v3

    if-lez v9, :cond_55

    .line 951
    add-double/2addr v7, v1

    .line 952
    add-int/lit8 v6, v6, 0x1

    .line 946
    :cond_55
    add-int/lit8 v5, v5, 0x1

    goto :goto_1b

    .line 955
    :cond_58
    if-nez v6, :cond_62

    const-wide v0, 0x3f847ae147ae147bL    # 0.01

    mul-double v0, v0, p1

    return-wide v0

    .line 956
    :cond_62
    int-to-double v0, v6

    div-double/2addr v7, v0

    return-wide v7

    .line 942
    :cond_65
    :goto_65
    cmpl-double v0, p1, v3

    if-lez v0, :cond_70

    const-wide v0, 0x3f847ae147ae147bL    # 0.01

    mul-double v3, p1, v0

    :cond_70
    return-wide v3
.end method

.method public static attach(Landroid/content/Context;Lorg/json/JSONObject;)V
    .registers 6

    .line 29
    const-string v0, ""

    const-string v1, "mcpNote"

    if-nez p1, :cond_7

    return-void

    .line 31
    :cond_7
    :try_start_7
    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 32
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_16

    return-void

    .line 33
    :cond_16
    invoke-static {p0}, Lid/analisispasar/ai/McpCoinAssist;->loadSettings(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v2

    .line 34
    invoke-static {p0}, Lid/analisispasar/ai/McpLocalServer;->diminta(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_21

    return-void

    .line 35
    :cond_21
    invoke-static {p0}, Lid/analisispasar/ai/McpLocalServer;->start(Landroid/content/Context;)Lorg/json/JSONObject;

    .line 36
    const-string v3, "symbol"

    invoke-virtual {p1, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v2, v0}, Lid/analisispasar/ai/McpCoinAssist;->analyze(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 37
    if-eqz p0, :cond_41

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_41

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_41} :catch_42

    .line 39
    :cond_41
    goto :goto_43

    .line 38
    :catch_42
    move-exception p0

    .line 40
    :goto_43
    return-void
.end method

.method static candleBerjalan(Ljava/util/List;D)Ljava/util/List;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;D)",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;"
        }
    .end annotation

    .line 395
    if-eqz p0, :cond_3f

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3f

    const-wide/16 v0, 0x0

    cmpl-double v0, p1, v0

    if-gtz v0, :cond_f

    goto :goto_3f

    .line 396
    :cond_f
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 397
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 398
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    new-instance v11, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v3, v0, Lid/analisispasar/ai/SignalEngine$Candle;->open:D

    iget-wide v5, v0, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    .line 400
    invoke-static {v5, v6, p1, p2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    iget-wide v7, v0, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    .line 401
    invoke-static {v7, v8, p1, p2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    move-object v2, v11

    move-wide v9, p1

    invoke-direct/range {v2 .. v10}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    .line 398
    invoke-interface {v1, p0, v11}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 403
    return-object v1

    .line 395
    :cond_3f
    :goto_3f
    return-object p0
.end method

.method static daftarKoinBroker(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 763
    :try_start_0
    const-string v0, ""

    invoke-static {p0, v0}, Lid/analisispasar/ai/McpCoinAssist;->scanBroker(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 764
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    return-object p0

    .line 765
    :catch_b
    move-exception p0

    .line 766
    const-string p0, "{\"broker\":\"\",\"koin\":[]}"

    return-object p0
.end method

.method static dataPasarKoin(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 301
    if-eqz p1, :cond_41

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_41

    .line 303
    :cond_d
    :try_start_d
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lid/analisispasar/ai/McpCoinAssist;->findAsset(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 304
    invoke-static {p0, v0}, Lid/analisispasar/ai/McpCoinAssist;->loadMarketCandles(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/util/List;

    move-result-object p0

    .line 305
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lid/analisispasar/ai/McpCoinAssist;->summarizeMarket(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object p0
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_21} :catch_22

    return-object p0

    .line 306
    :catch_22
    move-exception p0

    .line 307
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Data pasar "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " belum tersedia."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 301
    :cond_41
    :goto_41
    const-string p0, "Simbol koin kosong."

    return-object p0
.end method

.method static fetchBinanceHour(Ljava/lang/String;)Ljava/util/List;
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

    .line 428
    new-instance v0, Ljava/net/URL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://data-api.binance.vision/api/v3/klines?symbol="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "&interval=1h&limit=48"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 430
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 431
    const/16 v0, 0x1f40

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 432
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 433
    const-string v0, "GET"

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 434
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 435
    invoke-static {v0}, Lid/analisispasar/ai/McpCoinAssist;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    .line 436
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 437
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 438
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 439
    const/4 v1, 0x0

    :goto_47
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_71

    .line 440
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v2

    .line 441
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

    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 439
    add-int/lit8 v1, v1, 0x1

    goto :goto_47

    .line 443
    :cond_71
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_78

    .line 444
    return-object v0

    .line 443
    :cond_78
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "candle kosong"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static findAsset(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 345
    const-string v0, ""

    if-nez p1, :cond_6

    move-object p1, v0

    goto :goto_a

    :cond_6
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 346
    :goto_a
    if-eqz p0, :cond_36

    .line 348
    :try_start_c
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->loadConfig(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p0

    .line 349
    if-nez p0, :cond_14

    const/4 p0, 0x0

    goto :goto_1a

    :cond_14
    const-string v1, "assets"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 350
    :goto_1a
    if-eqz p0, :cond_34

    .line 351
    const/4 v1, 0x0

    :goto_1d
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 352
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 353
    if-nez v2, :cond_2a

    goto :goto_31

    .line 354
    :cond_2a
    invoke-static {v2, p1}, Lid/analisispasar/ai/McpCoinAssist;->assetMatches(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v3
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_2e} :catch_35

    if-eqz v3, :cond_31

    return-object v2

    .line 351
    :cond_31
    :goto_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 358
    :cond_34
    goto :goto_36

    .line 357
    :catch_35
    move-exception p0

    .line 360
    :cond_36
    :goto_36
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 361
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 362
    const-string v2, "/USD"

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 363
    const-string v2, "USDT"

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 364
    const-string v3, "/"

    invoke-virtual {v1, v3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 365
    const-string v3, "-USD"

    invoke-virtual {v1, v3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 366
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "-usd"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "id"

    invoke-virtual {p0, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 367
    const-string v1, "symbol"

    invoke-virtual {p0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 368
    const-string p1, "category"

    const-string v1, "crypto"

    invoke-virtual {p0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 369
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "yahoo"

    invoke-virtual {p0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 370
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "binanceSymbol"

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 371
    const-string p1, "decimals"

    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 372
    return-object p0
.end method

.method public static handleLocal(Landroid/content/Context;Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 178
    const/4 v0, 0x0

    if-nez p2, :cond_4

    return-object v0

    .line 179
    :cond_4
    const-string v1, "method"

    const-string v2, ""

    invoke-virtual {p2, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 180
    const-string v3, "id"

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_19

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_1b

    :cond_19
    sget-object v4, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    .line 181
    :goto_1b
    const-string v5, "initialize"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "name"

    const-string v7, "tools"

    if-eqz v5, :cond_6a

    .line 182
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 183
    const-string p1, "protocolVersion"

    const-string p2, "2024-11-05"

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 184
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p1, v7, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "capabilities"

    invoke-virtual {p0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 185
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 186
    const-string p2, "Analisis Pasar AI MCP"

    invoke-virtual {p1, v6, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 187
    const-string p2, "version"

    const-string v0, "2.12.33"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 188
    const-string p2, "serverInfo"

    invoke-virtual {p0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 189
    const-string p1, "instructions"

    invoke-static {}, Lid/analisispasar/ai/McpCoinAssist;->instruksiMcpRencanaStatis()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 190
    invoke-static {v4, p0}, Lid/analisispasar/ai/McpCoinAssist;->rpcResult(Ljava/lang/Object;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 192
    :cond_6a
    const-string v5, "notifications/initialized"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_78

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0

    .line 193
    :cond_78
    const-string v5, "tools/list"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_91

    .line 194
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 195
    invoke-static {}, Lid/analisispasar/ai/McpCoinAssist;->localTools()Lorg/json/JSONArray;

    move-result-object p1

    invoke-virtual {p0, v7, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 196
    invoke-static {v4, p0}, Lid/analisispasar/ai/McpCoinAssist;->rpcResult(Ljava/lang/Object;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 198
    :cond_91
    const-string v5, "tools/call"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_120

    .line 199
    const-string v1, "params"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 200
    if-nez p2, :cond_a2

    goto :goto_aa

    :cond_a2
    invoke-virtual {p2, v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 201
    :goto_aa
    if-nez p2, :cond_ad

    goto :goto_b3

    :cond_ad
    const-string v0, "arguments"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 202
    :goto_b3
    invoke-static {v0}, Lid/analisispasar/ai/McpCoinAssist;->symbolFromArgs(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p2

    .line 204
    const-string v1, "data_pasar_koin"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c4

    invoke-static {p0, p2}, Lid/analisispasar/ai/McpCoinAssist;->dataPasarKoin(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_fa

    .line 205
    :cond_c4
    const-string v1, "analisis_koin"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d1

    invoke-static {p0, p1, p2}, Lid/analisispasar/ai/McpCoinAssist;->analisisKoin(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_fa

    .line 206
    :cond_d1
    const-string v1, "daftar_koin_broker"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_de

    invoke-static {p0}, Lid/analisispasar/ai/McpCoinAssist;->daftarKoinBroker(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    goto :goto_fa

    .line 207
    :cond_de
    const-string v1, "harga_live"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_eb

    invoke-static {p0, p2}, Lid/analisispasar/ai/McpCoinAssist;->hargaLive(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_fa

    .line 208
    :cond_eb
    const-string p2, "nilai_sinyal"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_f8

    invoke-static {p0, p1, v0}, Lid/analisispasar/ai/McpCoinAssist;->nilaiSinyalTeks(Landroid/content/Context;Lorg/json/JSONObject;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    goto :goto_fa

    .line 209
    :cond_f8
    const-string p0, "Alat MCP tidak dikenal."

    .line 210
    :goto_fa
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 211
    const-string p2, "type"

    const-string v0, "text"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 212
    invoke-virtual {p1, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 213
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 214
    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 215
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 216
    const-string p2, "content"

    invoke-virtual {p1, p2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 217
    invoke-static {v4, p1}, Lid/analisispasar/ai/McpCoinAssist;->rpcResult(Ljava/lang/Object;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 219
    :cond_120
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 220
    const-string p1, "code"

    const/16 p2, -0x7f59

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 221
    const-string p1, "message"

    const-string p2, "Metode tidak dikenal"

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 222
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 223
    const-string p2, "jsonrpc"

    const-string v0, "2.0"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 224
    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 225
    const-string p2, "error"

    invoke-virtual {p1, p2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 226
    return-object p1
.end method

.method static hargaDariCandle(Ljava/util/List;)D
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;)D"
        }
    .end annotation

    .line 960
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_1d

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_1d

    .line 961
    :cond_b
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 962
    if-nez p0, :cond_1a

    goto :goto_1c

    :cond_1a
    iget-wide v0, p0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    :goto_1c
    return-wide v0

    .line 960
    :cond_1d
    :goto_1d
    return-wide v0
.end method

.method static hargaLive(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 772
    const-string v0, " belum tersedia."

    const-string v1, "Harga live "

    :try_start_4
    const-string v2, ""

    invoke-static {p1, v2}, Lid/analisispasar/ai/McpCoinAssist;->namaKoin(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 773
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_13

    const-string p0, "Nama koin kosong."

    return-object p0

    .line 774
    :cond_13
    invoke-static {p0, v2}, Lid/analisispasar/ai/McpCoinAssist;->scanBroker(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 775
    const-string v4, "kripto"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_1d} :catch_9d

    const-string v5, "broker"

    if-eqz v4, :cond_4b

    :try_start_21
    const-string v4, "adaDiBroker"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4b

    .line 776
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " tidak ada di daftar broker "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "."

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 778
    :cond_4b
    invoke-static {p0, v2}, Lid/analisispasar/ai/McpCoinAssist;->findAsset(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {p0, v4}, Lid/analisispasar/ai/McpCoinAssist;->loadMarketCandles(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/util/List;

    move-result-object p0

    .line 779
    invoke-static {p0}, Lid/analisispasar/ai/McpCoinAssist;->hargaDariCandle(Ljava/util/List;)D

    move-result-wide v6

    .line 780
    const-wide/16 v8, 0x0

    cmpl-double p0, v6, v8

    if-gtz p0, :cond_73

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 781
    :cond_73
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " di broker "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ": "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_9c
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_9c} :catch_9d

    return-object p0

    .line 782
    :catch_9d
    move-exception p0

    .line 783
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static hasSymbolArg(Lorg/json/JSONObject;)Z
    .registers 3

    .line 502
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 503
    :cond_4
    const-string v1, "properties"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 504
    if-nez p0, :cond_d

    return v0

    .line 505
    :cond_d
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p0

    .line 506
    :cond_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    .line 507
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lid/analisispasar/ai/McpCoinAssist;->symbolKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    const/4 p0, 0x1

    return p0

    .line 509
    :cond_25
    return v0
.end method

.method private static initParams()Lorg/json/JSONObject;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 466
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 467
    const-string v1, "protocolVersion"

    const-string v2, "2024-11-05"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 468
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "capabilities"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 469
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 470
    const-string v2, "name"

    const-string v3, "Analisis Pasar AI"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 471
    const-string v2, "version"

    const-string v3, "2.12.33"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 472
    const-string v2, "clientInfo"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 473
    return-object v0
.end method

.method static instruksiMcpRencanaStatis()Ljava/lang/String;
    .registers 1

    .line 902
    const-string v0, "AI yang terhubung lewat MCP wajib ikut membuat sinyal statis. AI tidak boleh mengarang sinyal statis. Sinyal hanya dari candle, harga, dan data yang benar-benar ada. Jika data kurang atau tidak cocok, jangan buat rencana. Nilai candle berjalan metode scalping, intraday, atau swing. Tolak jebakan. Jika peluang asli, susun entry, SL, TP1, TP2, TP3, dan R:R dari struktur candle metode itu. Jangan menyalin level live. SL dan TP mengikuti struktur candle metode dan tidak menempel ke entry. R:R ke TP1 minimal 1,80. Alasan ditulis untuk Detail rencana."

    return-object v0
.end method

.method static joinNotes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 146
    const-string v0, ""

    if-nez p0, :cond_6

    move-object p0, v0

    goto :goto_a

    :cond_6
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 147
    :goto_a
    if-nez p1, :cond_d

    goto :goto_11

    :cond_d
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 148
    :goto_11
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_18

    return-object v0

    .line 149
    :cond_18
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1f

    return-object p0

    .line 150
    :cond_1f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\nMCP luar: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 151
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x708

    if-le p1, v0, :cond_43

    const/4 p1, 0x0

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 152
    :cond_43
    return-object p0
.end method

.method static loadMarketCandles(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/json/JSONObject;",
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

    .line 407
    const-string v0, "1h"

    invoke-static {p0, p1, v0}, Lid/analisispasar/ai/McpCoinAssist;->loadMarketCandles(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static loadMarketCandles(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;
    .registers 5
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

    .line 411
    if-eqz p0, :cond_19

    if-eqz p1, :cond_19

    .line 413
    if-nez p2, :cond_b

    :try_start_6
    const-string p2, "1h"

    goto :goto_b

    .line 415
    :catch_9
    move-exception p0

    goto :goto_19

    .line 413
    :cond_b
    :goto_b
    invoke-static {p0, p1, p2}, Lid/analisispasar/ai/MarketScanner;->loadCandles(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 414
    if-eqz p0, :cond_18

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p2
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_15} :catch_9

    if-nez p2, :cond_18

    return-object p0

    .line 416
    :cond_18
    nop

    .line 418
    :cond_19
    :goto_19
    const-string p0, ""

    if-nez p1, :cond_1f

    move-object p2, p0

    goto :goto_29

    :cond_1f
    const-string p2, "binanceSymbol"

    invoke-virtual {p1, p2, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 419
    :goto_29
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_56

    if-eqz p1, :cond_56

    .line 420
    const-string v0, "yahoo"

    invoke-virtual {p1, v0, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 421
    const-string v0, "-USD"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_56

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "USDT"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 423
    :cond_56
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_61

    .line 424
    invoke-static {p2}, Lid/analisispasar/ai/McpCoinAssist;->fetchBinanceHour(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 423
    :cond_61
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "simbol pasar kosong"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static loadSettings(Landroid/content/Context;)Lorg/json/JSONObject;
    .registers 3

    .line 44
    :try_start_0
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "aiSettings"

    const-string v1, "{}"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 45
    if-eqz p0, :cond_1f

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_1f

    .line 46
    :cond_19
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 45
    :cond_1f
    :goto_1f
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_24} :catch_25

    return-object p0

    .line 47
    :catch_25
    move-exception p0

    .line 48
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method private static localNotify(Landroid/content/Context;Lorg/json/JSONObject;Lid/analisispasar/ai/McpCoinAssist$Session;)V
    .registers 6

    .line 168
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 169
    const-string v1, "jsonrpc"

    const-string v2, "2.0"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 170
    const-string v1, "method"

    const-string v2, "notifications/initialized"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 171
    invoke-static {p0, p1, v0}, Lid/analisispasar/ai/McpCoinAssist;->handleLocal(Landroid/content/Context;Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_16} :catch_17

    .line 173
    goto :goto_18

    .line 172
    :catch_17
    move-exception p0

    .line 174
    :goto_18
    if-eqz p2, :cond_2a

    iget-object p0, p2, Lid/analisispasar/ai/McpCoinAssist$Session;->id:Ljava/lang/String;

    if-eqz p0, :cond_26

    iget-object p0, p2, Lid/analisispasar/ai/McpCoinAssist$Session;->id:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2a

    :cond_26
    const-string p0, "bawaan"

    iput-object p0, p2, Lid/analisispasar/ai/McpCoinAssist$Session;->id:Ljava/lang/String;

    .line 175
    :cond_2a
    return-void
.end method

.method private static localRpc(Landroid/content/Context;Lorg/json/JSONObject;Lid/analisispasar/ai/McpCoinAssist$Session;ILjava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 158
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 159
    const-string v0, "jsonrpc"

    const-string v1, "2.0"

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 160
    const-string v0, "id"

    invoke-virtual {p2, v0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 161
    const-string p3, "method"

    invoke-virtual {p2, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 162
    if-nez p5, :cond_1d

    new-instance p5, Lorg/json/JSONObject;

    invoke-direct {p5}, Lorg/json/JSONObject;-><init>()V

    :cond_1d
    const-string p3, "params"

    invoke-virtual {p2, p3, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 163
    invoke-static {p0, p1, p2}, Lid/analisispasar/ai/McpCoinAssist;->handleLocal(Landroid/content/Context;Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static localTools()Lorg/json/JSONArray;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 238
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 239
    const-string v1, "data_pasar_koin"

    const-string v2, "Ambil data pasar koin dari aplikasi: harga dan candle."

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lid/analisispasar/ai/McpCoinAssist;->toolDef(Ljava/lang/String;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 243
    const-string v1, "analisis_koin"

    const-string v2, "Analisis pasar koin memakai data pasar aplikasi dan AI di Pengaturan."

    invoke-static {v1, v2, v3}, Lid/analisispasar/ai/McpCoinAssist;->toolDef(Ljava/lang/String;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 247
    const-string v1, "Daftar koin broker yang sedang dipilih. Tiap broker punya daftar sendiri."

    const/4 v2, 0x0

    const-string v4, "daftar_koin_broker"

    invoke-static {v4, v1, v2}, Lid/analisispasar/ai/McpCoinAssist;->toolDef(Ljava/lang/String;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 251
    const-string v1, "harga_live"

    const-string v2, "Cek harga live satu koin dari broker yang sedang dipilih."

    invoke-static {v1, v2, v3}, Lid/analisispasar/ai/McpCoinAssist;->toolDef(Ljava/lang/String;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 255
    invoke-static {}, Lid/analisispasar/ai/McpCoinAssist;->toolDefSinyal()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 256
    return-object v0
.end method

.method static marketFallback(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 339
    invoke-static {p0, p1}, Lid/analisispasar/ai/McpCoinAssist;->dataPasarKoin(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 340
    if-eqz p0, :cond_16

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_11

    goto :goto_16

    .line 341
    :cond_11
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 340
    :cond_16
    :goto_16
    const-string p0, ""

    return-object p0
.end method

.method public static mcpTerhubung(Landroid/content/Context;Lorg/json/JSONObject;)Z
    .registers 5

    .line 638
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_13

    :try_start_4
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "mcpBawaanAktif"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_e} :catch_11

    if-eqz p0, :cond_13

    return v0

    .line 639
    :catch_11
    move-exception p0

    goto :goto_14

    .line 640
    :cond_13
    nop

    .line 641
    :goto_14
    if-eqz p1, :cond_1f

    const-string p0, "mcpJarakJauhAktif"

    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1f

    goto :goto_20

    :cond_1f
    move v0, v1

    :goto_20
    return v0
.end method

.method public static namaKoin(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 966
    const-string v0, ""

    if-nez p0, :cond_6

    move-object p0, v0

    goto :goto_a

    :cond_6
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 967
    :goto_a
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_11

    return-object p0

    .line 968
    :cond_11
    if-nez p1, :cond_15

    move-object p0, v0

    goto :goto_19

    :cond_15
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 969
    :goto_19
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_20

    return-object v0

    .line 970
    :cond_20
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "-USD"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "USD"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "-"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 971
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3f

    return-object p0

    .line 972
    :cond_3f
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/USD"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static nilaiSinyal(Landroid/content/Context;Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 11

    .line 645
    const-string v0, "marketType"

    const-string v1, "exchange"

    const-string v2, "livePrice"

    const-string v3, "method"

    const-string v4, "symbol"

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 647
    if-eqz p2, :cond_56

    .line 648
    :try_start_11
    invoke-virtual {p2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "assetId"

    invoke-virtual {p2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lid/analisispasar/ai/McpCoinAssist;->namaKoin(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 649
    const-string v4, "bias"

    const-string v6, "liveBias"

    const-string v7, "side"

    invoke-virtual {p2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 650
    const-string v4, "intraday"

    invoke-virtual {p2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 651
    const-wide/16 v3, 0x0

    invoke-virtual {p2, v2, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    invoke-virtual {v5, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 652
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 653
    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_53} :catch_54

    goto :goto_56

    .line 655
    :catch_54
    move-exception p2

    goto :goto_57

    .line 656
    :cond_56
    :goto_56
    nop

    .line 657
    :goto_57
    invoke-static {p0, v5}, Lid/analisispasar/ai/McpCoinAssist;->nilaiSinyalObj(Landroid/content/Context;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    .line 658
    if-eqz p1, :cond_81

    const-string p2, "mcpJarakJauhAktif"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_81

    .line 659
    invoke-static {p1, v5}, Lid/analisispasar/ai/McpCoinAssist;->nilaiSinyalJarak(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    .line 660
    if-eqz p0, :cond_75

    const-string p1, "jebakan"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_75

    return-object p0

    .line 661
    :cond_75
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string p1, "AI MCP jarak jauh belum ikut menilai sinyal. Rencana statis tidak dibuat."

    invoke-static {p0, p1}, Lid/analisispasar/ai/McpCoinAssist;->vonisTahan(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 663
    :cond_81
    return-object p0
.end method

.method static nilaiSinyalJarak(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 11

    .line 672
    const-string v0, ""

    if-nez p0, :cond_6

    move-object p0, v0

    goto :goto_10

    :cond_6
    const-string v1, "mcpJarakJauhUrl"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 673
    :goto_10
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v7, 0x0

    if-eqz v1, :cond_18

    return-object v7

    .line 675
    :cond_18
    :try_start_18
    new-instance v8, Lid/analisispasar/ai/McpCoinAssist$Session;

    invoke-direct {v8, v7}, Lid/analisispasar/ai/McpCoinAssist$Session;-><init>(Lid/analisispasar/ai/McpCoinAssist$1;)V

    .line 676
    const-string v2, ""

    const/4 v4, 0x1

    const-string v5, "initialize"

    invoke-static {}, Lid/analisispasar/ai/McpCoinAssist;->initParams()Lorg/json/JSONObject;

    move-result-object v6

    move-object v1, p0

    move-object v3, v8

    invoke-static/range {v1 .. v6}, Lid/analisispasar/ai/McpCoinAssist;->rpc(Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/McpCoinAssist$Session;ILjava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    .line 677
    if-nez v1, :cond_2f

    return-object v7

    .line 678
    :cond_2f
    invoke-static {p0, v0, v8}, Lid/analisispasar/ai/McpCoinAssist;->notifyInitialized(Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/McpCoinAssist$Session;)V

    .line 679
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 680
    const-string v0, "name"

    const-string v1, "nilai_sinyal"

    invoke-virtual {v6, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 681
    const-string v0, "arguments"

    if-nez p1, :cond_47

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :cond_47
    invoke-virtual {v6, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 682
    const-string v2, ""

    const/4 v4, 0x3

    const-string v5, "tools/call"

    move-object v1, p0

    move-object v3, v8

    invoke-static/range {v1 .. v6}, Lid/analisispasar/ai/McpCoinAssist;->rpc(Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/McpCoinAssist$Session;ILjava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    .line 683
    invoke-static {p0}, Lid/analisispasar/ai/McpCoinAssist;->toolText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    .line 684
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_81

    const/16 p1, 0x7b

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_68

    goto :goto_81

    .line 685
    :cond_68
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    .line 686
    const/16 v0, 0x7d

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 687
    if-gt v0, p1, :cond_75

    return-object v7

    .line 688
    :cond_75
    new-instance v1, Lorg/json/JSONObject;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_80} :catch_82

    return-object v1

    .line 684
    :cond_81
    :goto_81
    return-object v7

    .line 689
    :catch_82
    move-exception p0

    .line 690
    return-object v7
.end method

.method static nilaiSinyalObj(Landroid/content/Context;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 24

    .line 695
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "riskReward"

    const-string v3, "takeProfit3"

    const-string v4, "takeProfit2"

    const-string v5, "takeProfit1"

    const-string v6, "stopLoss"

    const-string v7, "entry"

    const-string v8, "orderKind"

    const-string v9, "side"

    const-string v10, "marketType"

    const-string v11, "broker"

    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 697
    const-string v13, "symbol"

    const-string v14, ""

    if-nez v1, :cond_25

    move-object v15, v14

    goto :goto_29

    :cond_25
    :try_start_25
    invoke-virtual {v1, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    :goto_29
    if-nez v1, :cond_2f

    move-object/from16 v16, v2

    move-object v2, v14

    goto :goto_37

    :cond_2f
    move-object/from16 v16, v2

    const-string v2, "assetId"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_37
    invoke-static {v15, v2}, Lid/analisispasar/ai/McpCoinAssist;->namaKoin(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 698
    if-nez v1, :cond_40

    move-object/from16 v17, v3

    goto :goto_4e

    :cond_40
    const-string v15, "bias"

    move-object/from16 v17, v3

    const-string v3, "liveBias"

    invoke-virtual {v1, v3, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v15, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_4e} :catch_1ac

    .line 699
    :goto_4e
    const-string v3, "intraday"

    if-nez v1, :cond_53

    :goto_52
    goto :goto_5a

    :cond_53
    :try_start_53
    const-string v15, "method"

    invoke-virtual {v1, v15, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_52

    .line 700
    :goto_5a
    move-object v15, v4

    move-object/from16 v18, v5

    if-nez v1, :cond_64

    move-object/from16 v19, v6

    const-wide/16 v5, 0x0

    goto :goto_70

    :cond_64
    const-string v4, "livePrice"

    move-object/from16 v19, v6

    const-wide/16 v5, 0x0

    invoke-virtual {v1, v4, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v20

    move-wide/from16 v5, v20

    .line 701
    :goto_70
    invoke-static {v0, v2}, Lid/analisispasar/ai/McpCoinAssist;->scanBroker(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 702
    invoke-virtual {v12, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 703
    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v11, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 704
    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v10, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 705
    const-string v4, "jumlahKoin"

    const-string v10, "jumlah"

    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v12, v4, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 706
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_9d

    .line 707
    const-string v0, "Nama koin kosong. Sinyal dilewati."

    invoke-static {v12, v0}, Lid/analisispasar/ai/McpCoinAssist;->vonisTahan(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 709
    :cond_9d
    const-string v4, "kripto"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b4

    const-string v4, "adaDiBroker"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_b4

    .line 710
    const-string v0, "Koin tidak ada di daftar broker yang dipilih."

    invoke-static {v12, v0}, Lid/analisispasar/ai/McpCoinAssist;->vonisTahan(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 712
    :cond_b4
    invoke-static {v0, v2}, Lid/analisispasar/ai/McpCoinAssist;->findAsset(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 713
    invoke-static {v3}, Lid/analisispasar/ai/McpCoinAssist;->timeframeMetode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 714
    invoke-static {v0, v1, v2}, Lid/analisispasar/ai/McpCoinAssist;->loadMarketCandles(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 715
    const-wide/16 v10, 0x0

    cmpl-double v1, v5, v10

    if-lez v1, :cond_c7

    goto :goto_cb

    :cond_c7
    invoke-static {v0}, Lid/analisispasar/ai/McpCoinAssist;->hargaDariCandle(Ljava/util/List;)D

    move-result-wide v5

    .line 716
    :goto_cb
    invoke-static {v0, v5, v6}, Lid/analisispasar/ai/McpCoinAssist;->candleBerjalan(Ljava/util/List;D)Ljava/util/List;

    move-result-object v0

    .line 717
    const-string v1, "hargaLive"

    invoke-virtual {v12, v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 718
    const-string v1, "timeframe"

    invoke-virtual {v12, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 719
    const-wide/16 v10, 0x0

    cmpl-double v1, v5, v10

    if-lez v1, :cond_1a5

    if-eqz v0, :cond_1a5

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e9

    goto/16 :goto_1a5

    .line 722
    :cond_e9
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v4, 0x14

    if-ge v1, v4, :cond_f8

    .line 723
    const-string v0, "Candle metode belum cukup. Rencana statis tidak dibuat."

    invoke-static {v12, v0}, Lid/analisispasar/ai/McpCoinAssist;->vonisTahan(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 725
    :cond_f8
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 726
    const-string v4, "candleOpen"

    iget-wide v10, v1, Lid/analisispasar/ai/SignalEngine$Candle;->open:D

    invoke-virtual {v12, v4, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 727
    const-string v4, "candleHigh"

    iget-wide v10, v1, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    invoke-virtual {v12, v4, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 728
    const-string v4, "candleLow"

    iget-wide v10, v1, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    invoke-virtual {v12, v4, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 729
    const-string v4, "candleClose"

    iget-wide v10, v1, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    invoke-virtual {v12, v4, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 730
    invoke-static {v14, v0, v5, v6}, Lid/analisispasar/ai/McpCoinAssist;->alasanJebakan(Ljava/lang/String;Ljava/util/List;D)Ljava/lang/String;

    move-result-object v1

    .line 731
    if-eqz v1, :cond_12b

    invoke-static {v12, v1}, Lid/analisispasar/ai/McpCoinAssist;->vonisTahan(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 732
    :cond_12b
    invoke-static {v14, v0, v5, v6, v3}, Lid/analisispasar/ai/McpCoinAssist;->susunStrategi(Ljava/lang/String;Ljava/util/List;DLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 733
    if-nez v0, :cond_138

    const-string v0, "Strategi statis gagal disusun dari harga live."

    invoke-static {v12, v0}, Lid/analisispasar/ai/McpCoinAssist;->vonisTahan(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 734
    :cond_138
    const-string v1, "jebakan"

    const/4 v3, 0x0

    invoke-virtual {v12, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 735
    const-string v1, "keputusan"

    const-string v3, "rilis"

    invoke-virtual {v12, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 736
    const-string v1, "alasan"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Candle "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " yang sedang berjalan dicek. Rencana statis disusun dari struktur candle, bukan salinan level live."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 737
    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v12, v9, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 738
    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v12, v8, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 739
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v1

    invoke-virtual {v12, v7, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 740
    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-virtual {v12, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 741
    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-virtual {v12, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 742
    move-object v1, v15

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-virtual {v12, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 743
    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-virtual {v12, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 744
    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-virtual {v12, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 745
    return-object v12

    .line 720
    :cond_1a5
    :goto_1a5
    const-string v0, "Harga live tidak tersedia. Sinyal dilewati."

    invoke-static {v12, v0}, Lid/analisispasar/ai/McpCoinAssist;->vonisTahan(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_1ab
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_1ab} :catch_1ac

    return-object v0

    .line 746
    :catch_1ac
    move-exception v0

    .line 747
    const-string v0, "MCP gagal mengecek harga live."

    invoke-static {v12, v0}, Lid/analisispasar/ai/McpCoinAssist;->vonisTahan(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method static nilaiSinyalTeks(Landroid/content/Context;Lorg/json/JSONObject;Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 3

    .line 667
    if-nez p2, :cond_7

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    :cond_7
    invoke-static {p0, p1, p2}, Lid/analisispasar/ai/McpCoinAssist;->nilaiSinyal(Landroid/content/Context;Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    .line 668
    if-nez p0, :cond_10

    const-string p0, "{\"jebakan\":true,\"keputusan\":\"tunggu\",\"alasan\":\"MCP gagal menilai sinyal.\"}"

    goto :goto_14

    :cond_10
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_14
    return-object p0
.end method

.method public static noteOf(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 3

    .line 53
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 54
    :cond_5
    const-string v1, "mcpNote"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static notifyInitialized(Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/McpCoinAssist$Session;)V
    .registers 6

    .line 557
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 558
    const-string v1, "jsonrpc"

    const-string v2, "2.0"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 559
    const-string v1, "method"

    const-string v2, "notifications/initialized"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 560
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, p2, v0}, Lid/analisispasar/ai/McpCoinAssist;->post(Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/McpCoinAssist$Session;Ljava/lang/String;)Ljava/lang/String;
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1a} :catch_1b

    .line 562
    goto :goto_1c

    .line 561
    :catch_1b
    move-exception p0

    .line 563
    :goto_1c
    return-void
.end method

.method private static parseRpc(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 6

    .line 577
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 578
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 579
    const-string v1, "{"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_18

    .line 581
    :try_start_10
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_15} :catch_16

    return-object v1

    .line 582
    :catch_16
    move-exception p0

    .line 583
    return-object v0

    .line 586
    :cond_18
    nop

    .line 587
    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 588
    const/4 v2, 0x0

    :goto_20
    array-length v3, p0

    if-ge v2, v3, :cond_4d

    .line 589
    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 590
    const-string v4, "data:"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_32

    goto :goto_4a

    .line 591
    :cond_32
    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 592
    invoke-virtual {v3, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_42

    goto :goto_4a

    .line 594
    :cond_42
    :try_start_42
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_47} :catch_49

    .line 596
    move-object v0, v4

    goto :goto_4a

    .line 595
    :catch_49
    move-exception v3

    .line 588
    :goto_4a
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    .line 598
    :cond_4d
    return-object v0
.end method

.method private static pickTools(Lorg/json/JSONArray;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 477
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 478
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 479
    const/4 v2, 0x0

    move v3, v2

    :goto_c
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_c2

    .line 480
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 481
    if-nez v4, :cond_1a

    goto/16 :goto_be

    .line 482
    :cond_1a
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "name"

    const-string v7, ""

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "description"

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 483
    const-string v6, "analy"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a8

    const-string v6, "coin"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a8

    const-string v6, "crypto"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a8

    .line 484
    const-string v6, "market"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a8

    const-string v6, "quote"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a8

    const-string v6, "price"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a8

    .line 485
    const-string v6, "news"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a8

    const-string v6, "ticker"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a8

    const-string v6, "symbol"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a8

    .line 486
    const-string v6, "chart"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a8

    const-string v6, "koin"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a8

    const-string v6, "pasar"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_a6

    goto :goto_a8

    :cond_a6
    move v5, v2

    goto :goto_a9

    :cond_a8
    :goto_a8
    const/4 v5, 0x1

    .line 487
    :goto_a9
    if-eqz v5, :cond_af

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_be

    .line 488
    :cond_af
    const-string v5, "inputSchema"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {v5}, Lid/analisispasar/ai/McpCoinAssist;->hasSymbolArg(Lorg/json/JSONObject;)Z

    move-result v5

    if-eqz v5, :cond_be

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 479
    :cond_be
    :goto_be
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_c

    .line 490
    :cond_c2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_c9

    move-object v0, v1

    .line 491
    :cond_c9
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v3, 0x3

    if-eqz v1, :cond_e9

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-gt v1, v3, :cond_e9

    .line 492
    move v1, v2

    :goto_d7
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_e9

    .line 493
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 494
    if-eqz v4, :cond_e6

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 492
    :cond_e6
    add-int/lit8 v1, v1, 0x1

    goto :goto_d7

    .line 497
    :cond_e9
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    if-le p0, v3, :cond_f4

    invoke-interface {v0, v2, v3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 498
    :cond_f4
    return-object v0
.end method

.method private static post(Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/McpCoinAssist$Session;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 602
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 603
    const/16 v0, 0x1f40

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 604
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 605
    const-string v0, "POST"

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 606
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 607
    const-string v0, "Content-Type"

    const-string v1, "application/json"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 608
    const-string v0, "Accept"

    const-string v1, "application/json, text/event-stream"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 609
    if-eqz p1, :cond_4a

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bearer "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Authorization"

    invoke-virtual {p0, v0, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 610
    :cond_4a
    iget-object p1, p2, Lid/analisispasar/ai/McpCoinAssist$Session;->id:Ljava/lang/String;

    const-string v0, "Mcp-Session-Id"

    if-eqz p1, :cond_5d

    iget-object p1, p2, Lid/analisispasar/ai/McpCoinAssist$Session;->id:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_5d

    iget-object p1, p2, Lid/analisispasar/ai/McpCoinAssist$Session;->id:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 611
    :cond_5d
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p3, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 612
    array-length p3, p1

    invoke-virtual {p0, p3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 613
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3

    .line 614
    invoke-virtual {p3, p1}, Ljava/io/OutputStream;->write([B)V

    .line 615
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V

    .line 616
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    .line 617
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 618
    if-eqz p3, :cond_8b

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8b

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lid/analisispasar/ai/McpCoinAssist$Session;->id:Ljava/lang/String;

    .line 619
    :cond_8b
    const/16 p2, 0x190

    if-lt p1, p2, :cond_94

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2

    goto :goto_98

    :cond_94
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    .line 620
    :goto_98
    invoke-static {p2}, Lid/analisispasar/ai/McpCoinAssist;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p2

    .line 621
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 622
    const/16 p0, 0xc8

    if-lt p1, p0, :cond_a8

    const/16 p0, 0x12c

    if-ge p1, p0, :cond_a8

    .line 623
    return-object p2

    .line 622
    :cond_a8
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "HTTP "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 627
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 628
    :cond_5
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 629
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 631
    :goto_e
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-ltz v2, :cond_19

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_e

    .line 632
    :cond_19
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 633
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p0
.end method

.method private static rpc(Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/McpCoinAssist$Session;ILjava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 567
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 568
    const-string v1, "jsonrpc"

    const-string v2, "2.0"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 569
    const-string v1, "id"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 570
    const-string p3, "method"

    invoke-virtual {v0, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 571
    if-nez p5, :cond_1d

    new-instance p5, Lorg/json/JSONObject;

    invoke-direct {p5}, Lorg/json/JSONObject;-><init>()V

    :cond_1d
    const-string p3, "params"

    invoke-virtual {v0, p3, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 572
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p1, p2, p3}, Lid/analisispasar/ai/McpCoinAssist;->post(Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/McpCoinAssist$Session;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 573
    invoke-static {p0}, Lid/analisispasar/ai/McpCoinAssist;->parseRpc(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static rpcResult(Ljava/lang/Object;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 230
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 231
    const-string v1, "jsonrpc"

    const-string v2, "2.0"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 232
    const-string v1, "id"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 233
    const-string p0, "result"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 234
    return-object v0
.end method

.method static scanBroker(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 788
    move-object/from16 v0, p0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 789
    if-nez v0, :cond_f

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    goto :goto_13

    :cond_f
    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/MarketMonitorStore;->loadConfig(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v2

    .line 790
    :goto_13
    if-nez v2, :cond_1a

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 791
    :cond_1a
    invoke-static {v2}, Lid/analisispasar/ai/CryptoExchangeRouter;->readPreferred(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    .line 792
    invoke-static {v2}, Lid/analisispasar/ai/CryptoMarketTypeRouter;->readMarketType(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v4

    .line 793
    const-string v5, "broker"

    invoke-virtual {v1, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 794
    const-string v3, "marketType"

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 795
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 796
    const-string v4, "assets"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 797
    nop

    .line 798
    const-string v4, ""

    if-nez p1, :cond_3e

    move-object v5, v4

    goto :goto_42

    :cond_3e
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 799
    :goto_42
    const-string v6, "-USD"

    const-string v7, "crypto"

    const-string v8, "yahoo"

    const-string v9, "category"

    const/4 v11, 0x1

    if-eqz v2, :cond_a1

    .line 800
    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_4f
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v12, v14, :cond_a2

    .line 801
    invoke-virtual {v2, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 802
    if-nez v14, :cond_5c

    goto :goto_9e

    .line 803
    :cond_5c
    invoke-virtual {v14, v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 804
    invoke-virtual {v14, v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 805
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_73

    invoke-virtual {v10, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_71

    goto :goto_73

    :cond_71
    const/4 v10, 0x0

    goto :goto_74

    :cond_73
    :goto_73
    move v10, v11

    .line 806
    :goto_74
    if-nez v10, :cond_77

    goto :goto_9e

    .line 807
    :cond_77
    const-string v10, "symbol"

    invoke-virtual {v14, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v15, "id"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v10, v15}, Lid/analisispasar/ai/McpCoinAssist;->namaKoin(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 808
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_8e

    goto :goto_9e

    .line 809
    :cond_8e
    invoke-virtual {v3, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 810
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_9e

    invoke-static {v14, v5}, Lid/analisispasar/ai/McpCoinAssist;->assetMatches(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_9e

    move v13, v11

    .line 800
    :cond_9e
    :goto_9e
    add-int/lit8 v12, v12, 0x1

    goto :goto_4f

    .line 799
    :cond_a1
    const/4 v13, 0x0

    .line 813
    :cond_a2
    nop

    .line 814
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_d7

    .line 815
    invoke-static {v0, v5}, Lid/analisispasar/ai/McpCoinAssist;->findAsset(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 816
    invoke-virtual {v0, v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 817
    invoke-virtual {v0, v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 818
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d2

    invoke-virtual {v0, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d2

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "USD"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d0

    goto :goto_d2

    :cond_d0
    const/4 v0, 0x0

    goto :goto_d3

    :cond_d2
    :goto_d2
    move v0, v11

    .line 819
    :goto_d3
    if-nez v0, :cond_d8

    move v13, v11

    goto :goto_d8

    .line 814
    :cond_d7
    move v0, v11

    .line 821
    :cond_d8
    :goto_d8
    const-string v2, "koin"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 822
    const-string v2, "jumlah"

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 823
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_f7

    if-nez v13, :cond_f7

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_f5

    goto :goto_f7

    :cond_f5
    const/4 v10, 0x0

    goto :goto_f8

    :cond_f7
    :goto_f7
    move v10, v11

    :goto_f8
    const-string v2, "adaDiBroker"

    invoke-virtual {v1, v2, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 824
    const-string v2, "kripto"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 825
    return-object v1
.end method

.method static summarizeMarket(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 448
    const-string v0, "Data pasar "

    if-eqz p1, :cond_db

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto/16 :goto_db

    .line 449
    :cond_c
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 450
    const/4 v2, 0x0

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 451
    iget-wide v4, v3, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    const-wide/16 v6, 0x0

    cmpl-double v4, v4, v6

    if-nez v4, :cond_28

    goto :goto_33

    :cond_28
    iget-wide v4, v1, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    iget-wide v6, v3, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    sub-double/2addr v4, v6

    iget-wide v6, v3, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    div-double/2addr v4, v6

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    mul-double/2addr v6, v4

    .line 452
    :goto_33
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 453
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x8

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 454
    nop

    :goto_43
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_85

    .line 455
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 456
    if-nez v4, :cond_52

    goto :goto_82

    .line 457
    :cond_52
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_5d

    const-string v5, " | "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 458
    :cond_5d
    iget-wide v8, v4, Lid/analisispasar/ai/SignalEngine$Candle;->open:D

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v8, 0x2f

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-wide v9, v4, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-wide v9, v4, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-wide v8, v4, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 454
    :goto_82
    add-int/lit8 v2, v2, 0x1

    goto :goto_43

    .line 460
    :cond_85
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ": harga "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-wide v0, v1, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", perubahan "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 461
    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.2f"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "% dari "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " candle 1H. Candle terakhir (open/high/low/close): "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 460
    return-object p0

    .line 448
    :cond_db
    :goto_db
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " belum tersedia."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static susunStrategi(Ljava/lang/String;Ljava/util/List;DLjava/lang/String;)Lorg/json/JSONObject;
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;D",
            "Ljava/lang/String;",
            ")",
            "Lorg/json/JSONObject;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 858
    move-object/from16 v0, p0

    move-wide/from16 v1, p2

    move-object/from16 v3, p4

    if-eqz v0, :cond_18

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "SELL"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    .line 859
    :goto_19
    invoke-static/range {p1 .. p3}, Lid/analisispasar/ai/McpCoinAssist;->atr(Ljava/util/List;D)D

    move-result-wide v4

    .line 860
    const-wide/16 v12, 0x0

    cmpl-double v6, v4, v12

    const/4 v14, 0x0

    if-lez v6, :cond_1b3

    cmpl-double v6, v1, v12

    if-gtz v6, :cond_2a

    goto/16 :goto_1b3

    .line 861
    :cond_2a
    const-wide v6, 0x3fc3333333333333L    # 0.15

    mul-double/2addr v6, v4

    if-eqz v0, :cond_34

    add-double/2addr v6, v1

    goto :goto_36

    :cond_34
    sub-double v6, v1, v6

    :goto_36
    move-wide v10, v6

    .line 862
    const-string v6, "scalping"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v8, "swing"

    if-eqz v7, :cond_47

    const-wide v15, 0x3f926e978d4fdf3bL    # 0.018

    goto :goto_58

    :cond_47
    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_53

    const-wide v15, 0x3fb999999999999aL    # 0.1

    goto :goto_58

    :cond_53
    const-wide v15, 0x3fa70a3d70a3d70aL    # 0.045

    .line 863
    :goto_58
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_64

    const-wide v17, 0x3faeb851eb851eb8L    # 0.06

    goto :goto_75

    :cond_64
    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_70

    const-wide v17, 0x3fd47ae147ae147bL    # 0.32

    goto :goto_75

    :cond_70
    const-wide v17, 0x3fc1eb851eb851ecL    # 0.14

    .line 864
    :goto_75
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_81

    const-wide v6, 0x3ff3333333333333L    # 1.2

    goto :goto_8c

    :cond_81
    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8a

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    goto :goto_8c

    :cond_8a
    const-wide/high16 v6, 0x3ff8000000000000L    # 1.5

    .line 865
    :goto_8c
    move-object/from16 v9, p1

    invoke-static {v9, v1, v2, v0}, Lid/analisispasar/ai/McpCoinAssist;->swingStruktur(Ljava/util/List;DZ)D

    move-result-wide v1

    .line 866
    cmpl-double v8, v1, v12

    if-lez v8, :cond_9d

    sub-double v1, v10, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    goto :goto_9e

    :cond_9d
    move-wide v1, v12

    .line 867
    :goto_9e
    mul-double/2addr v4, v6

    invoke-static {v4, v5, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    .line 868
    mul-double/2addr v15, v10

    cmpl-double v4, v1, v15

    if-lez v4, :cond_a9

    return-object v14

    .line 869
    :cond_a9
    if-eqz v0, :cond_ad

    add-double/2addr v1, v10

    goto :goto_af

    :cond_ad
    sub-double v1, v10, v1

    .line 870
    :goto_af
    sub-double v4, v10, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v15

    .line 871
    cmpl-double v4, v10, v12

    if-lez v4, :cond_1b2

    cmpl-double v4, v1, v12

    if-lez v4, :cond_1b2

    cmpl-double v4, v15, v12

    if-gtz v4, :cond_c3

    goto/16 :goto_1b2

    .line 872
    :cond_c3
    const-wide v19, 0x3ffccccccccccccdL    # 1.8

    move-object/from16 v4, p1

    move-wide v5, v10

    move-wide v7, v15

    move v9, v0

    move-wide/from16 p2, v10

    move-wide/from16 v10, v19

    invoke-static/range {v4 .. v11}, Lid/analisispasar/ai/McpCoinAssist;->targetStruktur(Ljava/util/List;DDZD)D

    move-result-wide v10

    .line 873
    const-wide/high16 v19, 0x4004000000000000L    # 2.5

    move-wide/from16 v5, p2

    move-wide v12, v10

    move-wide/from16 v10, v19

    invoke-static/range {v4 .. v11}, Lid/analisispasar/ai/McpCoinAssist;->targetStruktur(Ljava/util/List;DDZD)D

    move-result-wide v19

    .line 874
    const-wide/high16 v10, 0x400c000000000000L    # 3.5

    invoke-static/range {v4 .. v11}, Lid/analisispasar/ai/McpCoinAssist;->targetStruktur(Ljava/util/List;DDZD)D

    move-result-wide v4

    .line 875
    const-wide/high16 v6, 0x400c000000000000L    # 3.5

    const-wide/high16 v8, 0x4004000000000000L    # 2.5

    if-eqz v0, :cond_102

    .line 876
    cmpg-double v10, v19, v12

    if-ltz v10, :cond_f6

    mul-double/2addr v8, v15

    move-wide/from16 v10, p2

    sub-double v19, v10, v8

    goto :goto_f8

    :cond_f6
    move-wide/from16 v10, p2

    .line 877
    :goto_f8
    cmpg-double v8, v4, v19

    if-ltz v8, :cond_ff

    mul-double/2addr v6, v15

    sub-double v4, v10, v6

    :cond_ff
    move-wide/from16 v6, v19

    goto :goto_114

    .line 879
    :cond_102
    move-wide/from16 v10, p2

    cmpl-double v21, v19, v12

    if-gtz v21, :cond_10b

    mul-double/2addr v8, v15

    add-double v19, v10, v8

    .line 880
    :cond_10b
    cmpl-double v8, v4, v19

    if-gtz v8, :cond_112

    mul-double/2addr v6, v15

    add-double v4, v10, v6

    :cond_112
    move-wide/from16 v6, v19

    .line 882
    :goto_114
    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    if-eqz v0, :cond_11c

    sub-double v8, v8, v17

    mul-double/2addr v8, v10

    goto :goto_120

    :cond_11c
    add-double v17, v17, v8

    mul-double v8, v10, v17

    .line 883
    :goto_120
    if-eqz v0, :cond_127

    cmpg-double v17, v4, v8

    if-gez v17, :cond_12c

    goto :goto_12b

    :cond_127
    cmpl-double v17, v4, v8

    if-lez v17, :cond_12c

    :goto_12b
    move-wide v4, v8

    .line 884
    :cond_12c
    if-eqz v0, :cond_138

    cmpg-double v8, v4, v6

    if-gez v8, :cond_1b1

    cmpg-double v8, v6, v12

    if-ltz v8, :cond_142

    goto/16 :goto_1b1

    :cond_138
    cmpl-double v8, v4, v6

    if-lez v8, :cond_1b1

    cmpl-double v8, v6, v12

    if-gtz v8, :cond_142

    goto/16 :goto_1b1

    .line 885
    :cond_142
    const-wide/16 v8, 0x0

    cmpl-double v17, v12, v8

    if-lez v17, :cond_1b0

    cmpl-double v17, v6, v8

    if-lez v17, :cond_1b0

    cmpl-double v8, v4, v8

    if-gtz v8, :cond_151

    goto :goto_1b0

    .line 886
    :cond_151
    sub-double v8, v12, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    div-double/2addr v8, v15

    .line 887
    const-wide v15, 0x3e45798ee2308c3aL    # 1.0E-8

    add-double/2addr v15, v8

    const-wide v17, 0x3ffccccccccccccdL    # 1.8

    cmpg-double v15, v15, v17

    if-gez v15, :cond_168

    return-object v14

    .line 888
    :cond_168
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    .line 889
    if-eqz v0, :cond_172

    const-string v15, "short"

    goto :goto_174

    :cond_172
    const-string v15, "long"

    :goto_174
    const-string v3, "side"

    invoke-virtual {v14, v3, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 890
    if-eqz v0, :cond_17e

    const-string v0, "SELL LIMIT"

    goto :goto_180

    :cond_17e
    const-string v0, "BUY LIMIT"

    :goto_180
    const-string v3, "orderKind"

    invoke-virtual {v14, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 891
    const-string v0, "entry"

    invoke-virtual {v14, v0, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 892
    const-string v0, "stopLoss"

    invoke-virtual {v14, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 893
    const-string v0, "takeProfit1"

    invoke-virtual {v14, v0, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 894
    const-string v0, "takeProfit2"

    invoke-virtual {v14, v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 895
    const-string v0, "takeProfit3"

    invoke-virtual {v14, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 896
    const-string v0, "riskReward"

    invoke-virtual {v14, v0, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 897
    if-nez p4, :cond_1a8

    const-string v0, "intraday"

    goto :goto_1aa

    :cond_1a8
    move-object/from16 v0, p4

    :goto_1aa
    const-string v1, "method"

    invoke-virtual {v14, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 898
    return-object v14

    .line 885
    :cond_1b0
    :goto_1b0
    return-object v14

    .line 884
    :cond_1b1
    :goto_1b1
    return-object v14

    .line 871
    :cond_1b2
    :goto_1b2
    return-object v14

    .line 860
    :cond_1b3
    :goto_1b3
    return-object v14
.end method

.method static swingStruktur(Ljava/util/List;DZ)D
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;DZ)D"
        }
    .end annotation

    .line 906
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_87

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x8

    if-lt v2, v3, :cond_87

    cmpl-double v2, p1, v0

    if-gtz v2, :cond_12

    goto/16 :goto_87

    .line 907
    :cond_12
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    :goto_18
    const/4 v3, 0x3

    if-lt v2, v3, :cond_86

    .line 908
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 909
    if-nez v3, :cond_24

    goto :goto_83

    .line 910
    :cond_24
    nop

    .line 911
    add-int/lit8 v4, v2, -0x3

    :goto_27
    add-int/lit8 v5, v2, 0x3

    if-gt v4, v5, :cond_5b

    .line 912
    if-eq v4, v2, :cond_58

    if-ltz v4, :cond_58

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_58

    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_3c

    goto :goto_58

    .line 913
    :cond_3c
    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lid/analisispasar/ai/SignalEngine$Candle;

    if-eqz p3, :cond_4d

    iget-wide v5, v5, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    iget-wide v7, v3, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    cmpl-double v5, v5, v7

    if-ltz v5, :cond_58

    goto :goto_55

    :cond_4d
    iget-wide v5, v5, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    iget-wide v7, v3, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    cmpg-double v5, v5, v7

    if-gtz v5, :cond_58

    .line 914
    :goto_55
    nop

    .line 915
    const/4 v4, 0x0

    goto :goto_5c

    .line 911
    :cond_58
    :goto_58
    add-int/lit8 v4, v4, 0x1

    goto :goto_27

    :cond_5b
    const/4 v4, 0x1

    .line 918
    :goto_5c
    if-nez v4, :cond_5f

    goto :goto_83

    .line 919
    :cond_5f
    iget-wide v4, v3, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    iget-wide v6, v3, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    sub-double/2addr v4, v6

    .line 920
    const-wide v6, 0x3fc3333333333333L    # 0.15

    if-eqz p3, :cond_76

    iget-wide v8, v3, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    cmpl-double v8, v8, p1

    if-lez v8, :cond_76

    iget-wide p0, v3, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    mul-double/2addr v4, v6

    add-double/2addr p0, v4

    return-wide p0

    .line 921
    :cond_76
    if-nez p3, :cond_83

    iget-wide v8, v3, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    cmpg-double v8, v8, p1

    if-gez v8, :cond_83

    iget-wide p0, v3, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    mul-double/2addr v4, v6

    sub-double/2addr p0, v4

    return-wide p0

    .line 907
    :cond_83
    :goto_83
    add-int/lit8 v2, v2, -0x1

    goto :goto_18

    .line 923
    :cond_86
    return-wide v0

    .line 906
    :cond_87
    :goto_87
    return-wide v0
.end method

.method static symbolFromArgs(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 12

    .line 291
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 292
    :cond_5
    const-string v1, "symbol"

    const-string v2, "coin"

    const-string v3, "asset"

    const-string v4, "pair"

    const-string v5, "ticker"

    const-string v6, "query"

    const-string v7, "q"

    const-string v8, "instrument"

    const-string v9, "market"

    const-string v10, "koin"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v1

    .line 293
    const/4 v2, 0x0

    :goto_1e
    const/16 v3, 0xa

    if-ge v2, v3, :cond_36

    .line 294
    aget-object v3, v1, v2

    invoke-virtual {p0, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 295
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_33

    return-object v3

    .line 293
    :cond_33
    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    .line 297
    :cond_36
    return-object v0
.end method

.method private static symbolKey(Ljava/lang/String;)Z
    .registers 2

    .line 531
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_f

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 532
    :goto_f
    const-string v0, "symbol"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_62

    const-string v0, "coin"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_62

    const-string v0, "asset"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_62

    const-string v0, "pair"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_62

    .line 533
    const-string v0, "ticker"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_62

    const-string v0, "query"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_62

    const-string v0, "q"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_62

    const-string v0, "instrument"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_62

    .line 534
    const-string v0, "market"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_62

    const-string v0, "koin"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_60

    goto :goto_62

    :cond_60
    const/4 p0, 0x0

    goto :goto_63

    :cond_62
    :goto_62
    const/4 p0, 0x1

    .line 532
    :goto_63
    return p0
.end method

.method static targetStruktur(Ljava/util/List;DDZD)D
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lid/analisispasar/ai/SignalEngine$Candle;",
            ">;DDZD)D"
        }
    .end annotation

    .line 927
    move-object v0, p0

    mul-double v1, p3, p6

    if-eqz p5, :cond_8

    sub-double v1, p1, v1

    goto :goto_9

    :cond_8
    add-double/2addr v1, p1

    .line 928
    :goto_9
    if-eqz v0, :cond_68

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_68

    const-wide/16 v3, 0x0

    cmpl-double v5, p3, v3

    if-gtz v5, :cond_18

    goto :goto_68

    .line 929
    :cond_18
    nop

    .line 930
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x18

    const/4 v6, 0x0

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    move-wide v6, v3

    :goto_25
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v8

    if-ge v5, v8, :cond_62

    .line 931
    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 932
    if-nez v8, :cond_34

    goto :goto_5f

    .line 933
    :cond_34
    if-eqz p5, :cond_39

    iget-wide v8, v8, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    goto :goto_3b

    :cond_39
    iget-wide v8, v8, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    .line 934
    :goto_3b
    if-eqz p5, :cond_40

    sub-double v10, p1, v8

    goto :goto_42

    :cond_40
    sub-double v10, v8, p1

    .line 935
    :goto_42
    const-wide v12, 0x3d719799812dea11L    # 1.0E-12

    add-double/2addr v10, v12

    mul-double v12, p3, p6

    cmpg-double v10, v10, v12

    if-gez v10, :cond_4f

    goto :goto_5f

    .line 936
    :cond_4f
    cmpl-double v10, v6, v3

    if-eqz v10, :cond_5e

    if-eqz p5, :cond_5a

    cmpl-double v10, v8, v6

    if-lez v10, :cond_5f

    goto :goto_5e

    :cond_5a
    cmpg-double v10, v8, v6

    if-gez v10, :cond_5f

    :cond_5e
    :goto_5e
    move-wide v6, v8

    .line 930
    :cond_5f
    :goto_5f
    add-int/lit8 v5, v5, 0x1

    goto :goto_25

    .line 938
    :cond_62
    cmpl-double v0, v6, v3

    if-lez v0, :cond_67

    move-wide v1, v6

    :cond_67
    return-wide v1

    .line 928
    :cond_68
    :goto_68
    return-wide v1
.end method

.method static timeframeMetode(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 389
    const-string v0, "scalping"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "5m"

    return-object p0

    .line 390
    :cond_b
    const-string v0, "swing"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16

    const-string p0, "4h"

    return-object p0

    .line 391
    :cond_16
    const-string p0, "1h"

    return-object p0
.end method

.method private static toolArgs(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 513
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 514
    if-nez p0, :cond_9

    const/4 v1, 0x0

    goto :goto_f

    :cond_9
    const-string v1, "properties"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 515
    :goto_f
    if-eqz v1, :cond_2b

    .line 516
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 517
    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    .line 518
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 519
    invoke-static {v2}, Lid/analisispasar/ai/McpCoinAssist;->symbolKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-virtual {v0, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 520
    :cond_2a
    goto :goto_15

    .line 522
    :cond_2b
    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-nez v1, :cond_4a

    if-eqz p0, :cond_4a

    .line 523
    const-string v1, "required"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 524
    if-eqz p0, :cond_4a

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4a

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 526
    :cond_4a
    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result p0

    if-nez p0, :cond_55

    const-string p0, "symbol"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 527
    :cond_55
    return-object v0
.end method

.method private static toolDef(Ljava/lang/String;Ljava/lang/String;Z)Lorg/json/JSONObject;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 277
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 278
    const-string v1, "name"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 279
    const-string p0, "description"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 280
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 281
    const-string p1, "object"

    const-string v1, "type"

    invoke-virtual {p0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 282
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 283
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "string"

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "symbol"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 284
    const-string v1, "properties"

    invoke-virtual {p0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 285
    if-eqz p2, :cond_45

    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object p1

    const-string p2, "required"

    invoke-virtual {p0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 286
    :cond_45
    const-string p1, "inputSchema"

    invoke-virtual {v0, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 287
    return-object v0
.end method

.method private static toolDefSinyal()Lorg/json/JSONObject;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 260
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 261
    const-string v1, "name"

    const-string v2, "nilai_sinyal"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 262
    const-string v1, "description"

    const-string v2, "Wajib ikut membuat sinyal statis. Jangan mengarang sinyal. Pakai hanya candle, harga, dan data yang benar-benar ada. Jika data kurang atau tidak cocok, jangan buat rencana. Scan koin broker, cek harga live dan candle berjalan, tolak jebakan, dan jika peluang asli susun entry, SL, dan TP dari struktur candle metode. R:R ke TP1 minimal 1,80. Jangan menyalin level live."

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 263
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 264
    const-string v2, "object"

    const-string v3, "type"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 265
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 266
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "string"

    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v6, "symbol"

    invoke-virtual {v2, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 267
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v7, "bias"

    invoke-virtual {v2, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 268
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "method"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 269
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "number"

    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "livePrice"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 270
    const-string v3, "properties"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 271
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v2

    const-string v3, "required"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 272
    const-string v2, "inputSchema"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 273
    return-object v0
.end method

.method private static toolText(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 6

    .line 538
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 539
    :cond_5
    const-string v1, "result"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 540
    if-nez p0, :cond_e

    return-object v0

    .line 541
    :cond_e
    const-string v1, "content"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 542
    if-nez v1, :cond_1b

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 543
    :cond_1b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 544
    const/4 v2, 0x0

    :goto_21
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_50

    .line 545
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 546
    if-nez v3, :cond_2e

    goto :goto_4d

    .line 547
    :cond_2e
    const-string v4, "text"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 548
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3f

    goto :goto_4d

    .line 549
    :cond_3f
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_4a

    const-string v4, " "

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 550
    :cond_4a
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 544
    :goto_4d
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    .line 552
    :cond_50
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static vonisTahan(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 4

    .line 753
    :try_start_0
    const-string v0, "jebakan"

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 754
    const-string v0, "keputusan"

    const-string v1, "tunggu"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 755
    const-string v0, "alasan"

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_12} :catch_13

    .line 757
    goto :goto_14

    .line 756
    :catch_13
    move-exception p1

    .line 758
    :goto_14
    return-object p0
.end method
