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

    .line 824
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-wide/16 v2, 0x0

    cmpl-double v4, p2, v2

    if-gtz v4, :cond_d

    const-string v0, "Harga live tidak tersedia. Sinyal dilewati."

    return-object v0

    .line 825
    :cond_d
    if-eqz v1, :cond_db

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_18

    const/4 v0, 0x0

    goto/16 :goto_dc

    .line 826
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

    .line 827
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

    .line 828
    :cond_3e
    if-nez v7, :cond_45

    if-nez v5, :cond_45

    const-string v0, "Sisi sinyal tidak jelas. Sinyal dilewati."

    return-object v0

    .line 829
    :cond_45
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v6

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 830
    iget-wide v8, v0, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    iget-wide v10, v0, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    sub-double/2addr v8, v10

    .line 831
    cmpl-double v6, v8, v2

    if-lez v6, :cond_9c

    .line 832
    iget-wide v10, v0, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    iget-wide v12, v0, Lid/analisispasar/ai/SignalEngine$Candle;->open:D

    iget-wide v14, v0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->max(DD)D

    move-result-wide v12

    sub-double/2addr v10, v12

    .line 833
    iget-wide v12, v0, Lid/analisispasar/ai/SignalEngine$Candle;->open:D

    iget-wide v14, v0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->min(DD)D

    move-result-wide v12

    iget-wide v14, v0, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    sub-double/2addr v12, v14

    .line 834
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

    .line 835
    const-string v0, "Harga live menolak naik. Sinyal BUY dinilai jebakan."

    return-object v0

    .line 834
    :cond_88
    move/from16 p0, v5

    .line 837
    :cond_8a
    if-eqz v7, :cond_9e

    div-double/2addr v12, v8

    cmpl-double v4, v12, v14

    if-ltz v4, :cond_9e

    iget-wide v4, v0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    iget-wide v8, v0, Lid/analisispasar/ai/SignalEngine$Candle;->open:D

    cmpl-double v0, v4, v8

    if-lez v0, :cond_9e

    .line 838
    const-string v0, "Harga live menolak turun. Sinyal SELL dinilai jebakan."

    return-object v0

    .line 831
    :cond_9c
    move/from16 p0, v5

    .line 841
    :cond_9e
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v4, 0x2

    if-lt v0, v4, :cond_d9

    .line 842
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 843
    iget-wide v4, v0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    cmpl-double v1, v4, v2

    if-lez v1, :cond_d9

    .line 844
    iget-wide v1, v0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    sub-double v1, p2, v1

    iget-wide v3, v0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    div-double/2addr v1, v3

    .line 845
    if-eqz p0, :cond_cb

    const-wide v3, -0x40776c8b43958106L    # -0.012

    cmpg-double v0, v1, v3

    if-gtz v0, :cond_cb

    const-string v0, "Harga live sudah berbalik turun. Sinyal BUY dinilai jebakan."

    return-object v0

    .line 846
    :cond_cb
    if-eqz v7, :cond_d9

    const-wide v3, 0x3f889374bc6a7efaL    # 0.012

    cmpl-double v0, v1, v3

    if-ltz v0, :cond_d9

    const-string v0, "Harga live sudah berbalik naik. Sinyal SELL dinilai jebakan."

    return-object v0

    .line 849
    :cond_d9
    const/4 v0, 0x0

    return-object v0

    .line 825
    :cond_db
    const/4 v0, 0x0

    :goto_dc
    return-object v0
.end method

.method static analisisKoin(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 311
    invoke-static {p0, p2}, Lid/analisispasar/ai/McpCoinAssist;->dataPasarKoin(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 312
    if-eqz p1, :cond_71

    invoke-static {p1}, Lid/analisispasar/ai/AiPlanGate;->hasKey(Lorg/json/JSONObject;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_71

    .line 316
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

    .line 321
    const-string v0, "provider"

    const-string v1, "openai"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 323
    const-string v1, "gemini"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 324
    const-string v0, "geminiKey"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lid/analisispasar/ai/AiPlanGate;->callGemini(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_4f

    .line 326
    :cond_4b
    invoke-static {p1, p2}, Lid/analisispasar/ai/AiPlanGate;->callOpenAiCompatible(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 328
    :goto_4f
    if-eqz p1, :cond_6e

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5c

    goto :goto_6e

    .line 329
    :cond_5c
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 330
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v0, 0x708

    if-le p2, v0, :cond_6d

    const/4 p2, 0x0

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_6d} :catch_6f

    .line 331
    :cond_6d
    return-object p1

    .line 328
    :cond_6e
    :goto_6e
    return-object p0

    .line 332
    :catch_6f
    move-exception p1

    .line 333
    return-object p0

    .line 313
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

    .line 375
    const/4 v0, 0x0

    if-eqz p0, :cond_60

    if-nez p1, :cond_6

    goto :goto_60

    .line 376
    :cond_6
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 377
    const-string v1, "/"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "-"

    invoke-virtual {v3, v4, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 378
    const-string v5, "yahoo"

    const-string v6, "binanceSymbol"

    const-string v7, "symbol"

    const-string v8, "id"

    filled-new-array {v7, v8, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    .line 379
    move v6, v0

    :goto_2b
    const/4 v7, 0x4

    if-ge v6, v7, :cond_5f

    .line 380
    aget-object v7, v5, v6

    invoke-virtual {p0, v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 381
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_45

    goto :goto_5a

    .line 382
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

    .line 379
    :cond_5a
    :goto_5a
    add-int/lit8 v6, v6, 0x1

    goto :goto_2b

    .line 382
    :cond_5d
    :goto_5d
    const/4 p0, 0x1

    return p0

    .line 384
    :cond_5f
    return v0

    .line 375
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

    .line 886
    move-object v0, p0

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_65

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_c

    goto :goto_65

    .line 887
    :cond_c
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0xe

    const/4 v6, 0x1

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 888
    nop

    .line 889
    nop

    .line 890
    const/4 v6, 0x0

    move-wide v7, v3

    :goto_1b
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v9

    if-ge v5, v9, :cond_58

    .line 891
    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 892
    add-int/lit8 v10, v5, -0x1

    invoke-interface {p0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 893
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

    .line 894
    cmpl-double v9, v1, v3

    if-lez v9, :cond_55

    .line 895
    add-double/2addr v7, v1

    .line 896
    add-int/lit8 v6, v6, 0x1

    .line 890
    :cond_55
    add-int/lit8 v5, v5, 0x1

    goto :goto_1b

    .line 899
    :cond_58
    if-nez v6, :cond_62

    const-wide v0, 0x3f847ae147ae147bL    # 0.01

    mul-double v0, v0, p1

    return-wide v0

    .line 900
    :cond_62
    int-to-double v0, v6

    div-double/2addr v7, v0

    return-wide v7

    .line 886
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

    .line 394
    if-eqz p0, :cond_3f

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3f

    const-wide/16 v0, 0x0

    cmpl-double v0, p1, v0

    if-gtz v0, :cond_f

    goto :goto_3f

    .line 395
    :cond_f
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 396
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 397
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    new-instance v11, Lid/analisispasar/ai/SignalEngine$Candle;

    iget-wide v3, v0, Lid/analisispasar/ai/SignalEngine$Candle;->open:D

    iget-wide v5, v0, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    .line 399
    invoke-static {v5, v6, p1, p2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    iget-wide v7, v0, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    .line 400
    invoke-static {v7, v8, p1, p2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    move-object v2, v11

    move-wide v9, p1

    invoke-direct/range {v2 .. v10}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDD)V

    .line 397
    invoke-interface {v1, p0, v11}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 402
    return-object v1

    .line 394
    :cond_3f
    :goto_3f
    return-object p0
.end method

.method static daftarKoinBroker(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 758
    :try_start_0
    const-string v0, ""

    invoke-static {p0, v0}, Lid/analisispasar/ai/McpCoinAssist;->scanBroker(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 759
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    return-object p0

    .line 760
    :catch_b
    move-exception p0

    .line 761
    const-string p0, "{\"broker\":\"\",\"koin\":[]}"

    return-object p0
.end method

.method static dataPasarKoin(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 300
    if-eqz p1, :cond_41

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_41

    .line 302
    :cond_d
    :try_start_d
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lid/analisispasar/ai/McpCoinAssist;->findAsset(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 303
    invoke-static {p0, v0}, Lid/analisispasar/ai/McpCoinAssist;->loadMarketCandles(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/util/List;

    move-result-object p0

    .line 304
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lid/analisispasar/ai/McpCoinAssist;->summarizeMarket(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object p0
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_21} :catch_22

    return-object p0

    .line 305
    :catch_22
    move-exception p0

    .line 306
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

    .line 300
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

    .line 427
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

    .line 429
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 430
    const/16 v0, 0x1f40

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 431
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 432
    const-string v0, "GET"

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 433
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 434
    invoke-static {v0}, Lid/analisispasar/ai/McpCoinAssist;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    .line 435
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 436
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 437
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 438
    const/4 v1, 0x0

    :goto_47
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_71

    .line 439
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v2

    .line 440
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

    .line 438
    add-int/lit8 v1, v1, 0x1

    goto :goto_47

    .line 442
    :cond_71
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_78

    .line 443
    return-object v0

    .line 442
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

    .line 344
    const-string v0, ""

    if-nez p1, :cond_6

    move-object p1, v0

    goto :goto_a

    :cond_6
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 345
    :goto_a
    if-eqz p0, :cond_36

    .line 347
    :try_start_c
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->loadConfig(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p0

    .line 348
    if-nez p0, :cond_14

    const/4 p0, 0x0

    goto :goto_1a

    :cond_14
    const-string v1, "assets"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 349
    :goto_1a
    if-eqz p0, :cond_34

    .line 350
    const/4 v1, 0x0

    :goto_1d
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 351
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 352
    if-nez v2, :cond_2a

    goto :goto_31

    .line 353
    :cond_2a
    invoke-static {v2, p1}, Lid/analisispasar/ai/McpCoinAssist;->assetMatches(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v3
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_2e} :catch_35

    if-eqz v3, :cond_31

    return-object v2

    .line 350
    :cond_31
    :goto_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 357
    :cond_34
    goto :goto_36

    .line 356
    :catch_35
    move-exception p0

    .line 359
    :cond_36
    :goto_36
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 360
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 361
    const-string v2, "/USD"

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 362
    const-string v2, "USDT"

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 363
    const-string v3, "/"

    invoke-virtual {v1, v3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 364
    const-string v3, "-USD"

    invoke-virtual {v1, v3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 365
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

    .line 366
    const-string v1, "symbol"

    invoke-virtual {p0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 367
    const-string p1, "category"

    const-string v1, "crypto"

    invoke-virtual {p0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 368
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

    .line 369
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

    .line 370
    const-string p1, "decimals"

    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 371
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

    if-eqz v5, :cond_61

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

    const-string v0, "2.12.29"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 188
    const-string p2, "serverInfo"

    invoke-virtual {p0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 189
    invoke-static {v4, p0}, Lid/analisispasar/ai/McpCoinAssist;->rpcResult(Ljava/lang/Object;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 191
    :cond_61
    const-string v5, "notifications/initialized"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6f

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0

    .line 192
    :cond_6f
    const-string v5, "tools/list"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_88

    .line 193
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 194
    invoke-static {}, Lid/analisispasar/ai/McpCoinAssist;->localTools()Lorg/json/JSONArray;

    move-result-object p1

    invoke-virtual {p0, v7, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 195
    invoke-static {v4, p0}, Lid/analisispasar/ai/McpCoinAssist;->rpcResult(Ljava/lang/Object;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 197
    :cond_88
    const-string v5, "tools/call"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_117

    .line 198
    const-string v1, "params"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 199
    if-nez p2, :cond_99

    goto :goto_a1

    :cond_99
    invoke-virtual {p2, v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 200
    :goto_a1
    if-nez p2, :cond_a4

    goto :goto_aa

    :cond_a4
    const-string v0, "arguments"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 201
    :goto_aa
    invoke-static {v0}, Lid/analisispasar/ai/McpCoinAssist;->symbolFromArgs(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p2

    .line 203
    const-string v1, "data_pasar_koin"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_bb

    invoke-static {p0, p2}, Lid/analisispasar/ai/McpCoinAssist;->dataPasarKoin(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_f1

    .line 204
    :cond_bb
    const-string v1, "analisis_koin"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c8

    invoke-static {p0, p1, p2}, Lid/analisispasar/ai/McpCoinAssist;->analisisKoin(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_f1

    .line 205
    :cond_c8
    const-string v1, "daftar_koin_broker"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d5

    invoke-static {p0}, Lid/analisispasar/ai/McpCoinAssist;->daftarKoinBroker(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    goto :goto_f1

    .line 206
    :cond_d5
    const-string v1, "harga_live"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e2

    invoke-static {p0, p2}, Lid/analisispasar/ai/McpCoinAssist;->hargaLive(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_f1

    .line 207
    :cond_e2
    const-string p2, "nilai_sinyal"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_ef

    invoke-static {p0, p1, v0}, Lid/analisispasar/ai/McpCoinAssist;->nilaiSinyalTeks(Landroid/content/Context;Lorg/json/JSONObject;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    goto :goto_f1

    .line 208
    :cond_ef
    const-string p0, "Alat MCP tidak dikenal."

    .line 209
    :goto_f1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 210
    const-string p2, "type"

    const-string v0, "text"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 211
    invoke-virtual {p1, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 212
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 213
    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 214
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 215
    const-string p2, "content"

    invoke-virtual {p1, p2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 216
    invoke-static {v4, p1}, Lid/analisispasar/ai/McpCoinAssist;->rpcResult(Ljava/lang/Object;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 218
    :cond_117
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 219
    const-string p1, "code"

    const/16 p2, -0x7f59

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 220
    const-string p1, "message"

    const-string p2, "Metode tidak dikenal"

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 221
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 222
    const-string p2, "jsonrpc"

    const-string v0, "2.0"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 223
    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 224
    const-string p2, "error"

    invoke-virtual {p1, p2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 225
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

    .line 904
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_1d

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_1d

    .line 905
    :cond_b
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 906
    if-nez p0, :cond_1a

    goto :goto_1c

    :cond_1a
    iget-wide v0, p0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    :goto_1c
    return-wide v0

    .line 904
    :cond_1d
    :goto_1d
    return-wide v0
.end method

.method static hargaLive(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 767
    const-string v0, " belum tersedia."

    const-string v1, "Harga live "

    :try_start_4
    const-string v2, ""

    invoke-static {p1, v2}, Lid/analisispasar/ai/McpCoinAssist;->namaKoin(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 768
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_13

    const-string p0, "Nama koin kosong."

    return-object p0

    .line 769
    :cond_13
    invoke-static {p0, v2}, Lid/analisispasar/ai/McpCoinAssist;->scanBroker(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 770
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

    .line 771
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

    .line 773
    :cond_4b
    invoke-static {p0, v2}, Lid/analisispasar/ai/McpCoinAssist;->findAsset(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {p0, v4}, Lid/analisispasar/ai/McpCoinAssist;->loadMarketCandles(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/util/List;

    move-result-object p0

    .line 774
    invoke-static {p0}, Lid/analisispasar/ai/McpCoinAssist;->hargaDariCandle(Ljava/util/List;)D

    move-result-wide v6

    .line 775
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

    .line 776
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

    .line 777
    :catch_9d
    move-exception p0

    .line 778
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

    .line 501
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 502
    :cond_4
    const-string v1, "properties"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 503
    if-nez p0, :cond_d

    return v0

    .line 504
    :cond_d
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p0

    .line 505
    :cond_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    .line 506
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lid/analisispasar/ai/McpCoinAssist;->symbolKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    const/4 p0, 0x1

    return p0

    .line 508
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

    .line 465
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 466
    const-string v1, "protocolVersion"

    const-string v2, "2024-11-05"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 467
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "capabilities"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 468
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 469
    const-string v2, "name"

    const-string v3, "Analisis Pasar AI"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 470
    const-string v2, "version"

    const-string v3, "2.12.29"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 471
    const-string v2, "clientInfo"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 472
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

    .line 406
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

    .line 410
    if-eqz p0, :cond_19

    if-eqz p1, :cond_19

    .line 412
    if-nez p2, :cond_b

    :try_start_6
    const-string p2, "1h"

    goto :goto_b

    .line 414
    :catch_9
    move-exception p0

    goto :goto_19

    .line 412
    :cond_b
    :goto_b
    invoke-static {p0, p1, p2}, Lid/analisispasar/ai/MarketScanner;->loadCandles(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 413
    if-eqz p0, :cond_18

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p2
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_15} :catch_9

    if-nez p2, :cond_18

    return-object p0

    .line 415
    :cond_18
    nop

    .line 417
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

    .line 418
    :goto_29
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_56

    if-eqz p1, :cond_56

    .line 419
    const-string v0, "yahoo"

    invoke-virtual {p1, v0, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 420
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

    .line 422
    :cond_56
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_61

    .line 423
    invoke-static {p2}, Lid/analisispasar/ai/McpCoinAssist;->fetchBinanceHour(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 422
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

    .line 237
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 238
    const-string v1, "data_pasar_koin"

    const-string v2, "Ambil data pasar koin dari aplikasi: harga dan candle."

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lid/analisispasar/ai/McpCoinAssist;->toolDef(Ljava/lang/String;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 242
    const-string v1, "analisis_koin"

    const-string v2, "Analisis pasar koin memakai data pasar aplikasi dan AI di Pengaturan."

    invoke-static {v1, v2, v3}, Lid/analisispasar/ai/McpCoinAssist;->toolDef(Ljava/lang/String;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 246
    const-string v1, "Daftar koin broker yang sedang dipilih. Tiap broker punya daftar sendiri."

    const/4 v2, 0x0

    const-string v4, "daftar_koin_broker"

    invoke-static {v4, v1, v2}, Lid/analisispasar/ai/McpCoinAssist;->toolDef(Ljava/lang/String;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 250
    const-string v1, "harga_live"

    const-string v2, "Cek harga live satu koin dari broker yang sedang dipilih."

    invoke-static {v1, v2, v3}, Lid/analisispasar/ai/McpCoinAssist;->toolDef(Ljava/lang/String;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 254
    invoke-static {}, Lid/analisispasar/ai/McpCoinAssist;->toolDefSinyal()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 255
    return-object v0
.end method

.method static marketFallback(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 338
    invoke-static {p0, p1}, Lid/analisispasar/ai/McpCoinAssist;->dataPasarKoin(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 339
    if-eqz p0, :cond_16

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_11

    goto :goto_16

    .line 340
    :cond_11
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 339
    :cond_16
    :goto_16
    const-string p0, ""

    return-object p0
.end method

.method public static mcpTerhubung(Landroid/content/Context;Lorg/json/JSONObject;)Z
    .registers 5

    .line 637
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

    .line 638
    :catch_11
    move-exception p0

    goto :goto_14

    .line 639
    :cond_13
    nop

    .line 640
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

    .line 910
    const-string v0, ""

    if-nez p0, :cond_6

    move-object p0, v0

    goto :goto_a

    :cond_6
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 911
    :goto_a
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_11

    return-object p0

    .line 912
    :cond_11
    if-nez p1, :cond_15

    move-object p0, v0

    goto :goto_19

    :cond_15
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 913
    :goto_19
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_20

    return-object v0

    .line 914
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

    .line 915
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3f

    return-object p0

    .line 916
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

    .line 644
    const-string v0, "marketType"

    const-string v1, "exchange"

    const-string v2, "livePrice"

    const-string v3, "method"

    const-string v4, "symbol"

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 646
    if-eqz p2, :cond_56

    .line 647
    :try_start_11
    invoke-virtual {p2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "assetId"

    invoke-virtual {p2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lid/analisispasar/ai/McpCoinAssist;->namaKoin(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 648
    const-string v4, "bias"

    const-string v6, "liveBias"

    const-string v7, "side"

    invoke-virtual {p2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 649
    const-string v4, "intraday"

    invoke-virtual {p2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 650
    const-wide/16 v3, 0x0

    invoke-virtual {p2, v2, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    invoke-virtual {v5, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 651
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 652
    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_53} :catch_54

    goto :goto_56

    .line 654
    :catch_54
    move-exception p2

    goto :goto_57

    .line 655
    :cond_56
    :goto_56
    nop

    .line 656
    :goto_57
    invoke-static {p0, v5}, Lid/analisispasar/ai/McpCoinAssist;->nilaiSinyalObj(Landroid/content/Context;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    .line 657
    if-eqz p1, :cond_75

    const-string p2, "mcpJarakJauhAktif"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_75

    .line 658
    invoke-static {p1, v5}, Lid/analisispasar/ai/McpCoinAssist;->nilaiSinyalJarak(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    .line 659
    if-eqz p1, :cond_75

    const-string p2, "jebakan"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_75

    return-object p1

    .line 661
    :cond_75
    return-object p0
.end method

.method static nilaiSinyalJarak(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 11

    .line 670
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

    .line 671
    :goto_10
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v7, 0x0

    if-eqz v1, :cond_18

    return-object v7

    .line 673
    :cond_18
    :try_start_18
    new-instance v8, Lid/analisispasar/ai/McpCoinAssist$Session;

    invoke-direct {v8, v7}, Lid/analisispasar/ai/McpCoinAssist$Session;-><init>(Lid/analisispasar/ai/McpCoinAssist$1;)V

    .line 674
    const-string v2, ""

    const/4 v4, 0x1

    const-string v5, "initialize"

    invoke-static {}, Lid/analisispasar/ai/McpCoinAssist;->initParams()Lorg/json/JSONObject;

    move-result-object v6

    move-object v1, p0

    move-object v3, v8

    invoke-static/range {v1 .. v6}, Lid/analisispasar/ai/McpCoinAssist;->rpc(Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/McpCoinAssist$Session;ILjava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    .line 675
    if-nez v1, :cond_2f

    return-object v7

    .line 676
    :cond_2f
    invoke-static {p0, v0, v8}, Lid/analisispasar/ai/McpCoinAssist;->notifyInitialized(Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/McpCoinAssist$Session;)V

    .line 677
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 678
    const-string v0, "name"

    const-string v1, "nilai_sinyal"

    invoke-virtual {v6, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 679
    const-string v0, "arguments"

    if-nez p1, :cond_47

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :cond_47
    invoke-virtual {v6, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 680
    const-string v2, ""

    const/4 v4, 0x3

    const-string v5, "tools/call"

    move-object v1, p0

    move-object v3, v8

    invoke-static/range {v1 .. v6}, Lid/analisispasar/ai/McpCoinAssist;->rpc(Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/McpCoinAssist$Session;ILjava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    .line 681
    invoke-static {p0}, Lid/analisispasar/ai/McpCoinAssist;->toolText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    .line 682
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_81

    const/16 p1, 0x7b

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_68

    goto :goto_81

    .line 683
    :cond_68
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    .line 684
    const/16 v0, 0x7d

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 685
    if-gt v0, p1, :cond_75

    return-object v7

    .line 686
    :cond_75
    new-instance v1, Lorg/json/JSONObject;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_80} :catch_82

    return-object v1

    .line 682
    :cond_81
    :goto_81
    return-object v7

    .line 687
    :catch_82
    move-exception p0

    .line 688
    return-object v7
.end method

.method static nilaiSinyalObj(Landroid/content/Context;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 24

    .line 693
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

    .line 695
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

    .line 696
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
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_4e} :catch_19d

    .line 697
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

    .line 698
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

    .line 699
    :goto_70
    invoke-static {v0, v2}, Lid/analisispasar/ai/McpCoinAssist;->scanBroker(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 700
    invoke-virtual {v12, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 701
    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v11, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 702
    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v10, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 703
    const-string v4, "jumlahKoin"

    const-string v10, "jumlah"

    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v12, v4, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 704
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_9d

    .line 705
    const-string v0, "Nama koin kosong. Sinyal dilewati."

    invoke-static {v12, v0}, Lid/analisispasar/ai/McpCoinAssist;->vonisTahan(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 707
    :cond_9d
    const-string v4, "kripto"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b4

    const-string v4, "adaDiBroker"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_b4

    .line 708
    const-string v0, "Koin tidak ada di daftar broker yang dipilih."

    invoke-static {v12, v0}, Lid/analisispasar/ai/McpCoinAssist;->vonisTahan(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 710
    :cond_b4
    invoke-static {v0, v2}, Lid/analisispasar/ai/McpCoinAssist;->findAsset(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 711
    invoke-static {v3}, Lid/analisispasar/ai/McpCoinAssist;->timeframeMetode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 712
    invoke-static {v0, v1, v2}, Lid/analisispasar/ai/McpCoinAssist;->loadMarketCandles(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 713
    const-wide/16 v10, 0x0

    cmpl-double v1, v5, v10

    if-lez v1, :cond_c7

    goto :goto_cb

    :cond_c7
    invoke-static {v0}, Lid/analisispasar/ai/McpCoinAssist;->hargaDariCandle(Ljava/util/List;)D

    move-result-wide v5

    .line 714
    :goto_cb
    invoke-static {v0, v5, v6}, Lid/analisispasar/ai/McpCoinAssist;->candleBerjalan(Ljava/util/List;D)Ljava/util/List;

    move-result-object v0

    .line 715
    const-string v1, "hargaLive"

    invoke-virtual {v12, v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 716
    const-string v1, "timeframe"

    invoke-virtual {v12, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 717
    const-wide/16 v10, 0x0

    cmpl-double v1, v5, v10

    if-lez v1, :cond_196

    if-eqz v0, :cond_196

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e9

    goto/16 :goto_196

    .line 720
    :cond_e9
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 721
    const-string v4, "candleOpen"

    iget-wide v10, v1, Lid/analisispasar/ai/SignalEngine$Candle;->open:D

    invoke-virtual {v12, v4, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 722
    const-string v4, "candleHigh"

    iget-wide v10, v1, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    invoke-virtual {v12, v4, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 723
    const-string v4, "candleLow"

    iget-wide v10, v1, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    invoke-virtual {v12, v4, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 724
    const-string v4, "candleClose"

    iget-wide v10, v1, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    invoke-virtual {v12, v4, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 725
    invoke-static {v14, v0, v5, v6}, Lid/analisispasar/ai/McpCoinAssist;->alasanJebakan(Ljava/lang/String;Ljava/util/List;D)Ljava/lang/String;

    move-result-object v1

    .line 726
    if-eqz v1, :cond_11c

    invoke-static {v12, v1}, Lid/analisispasar/ai/McpCoinAssist;->vonisTahan(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 727
    :cond_11c
    invoke-static {v14, v0, v5, v6, v3}, Lid/analisispasar/ai/McpCoinAssist;->susunStrategi(Ljava/lang/String;Ljava/util/List;DLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 728
    if-nez v0, :cond_129

    const-string v0, "Strategi statis gagal disusun dari harga live."

    invoke-static {v12, v0}, Lid/analisispasar/ai/McpCoinAssist;->vonisTahan(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 729
    :cond_129
    const-string v1, "jebakan"

    const/4 v3, 0x0

    invoke-virtual {v12, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 730
    const-string v1, "keputusan"

    const-string v3, "rilis"

    invoke-virtual {v12, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 731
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

    .line 732
    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v12, v9, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 733
    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v12, v8, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 734
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v1

    invoke-virtual {v12, v7, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 735
    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-virtual {v12, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 736
    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-virtual {v12, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 737
    move-object v1, v15

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-virtual {v12, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 738
    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-virtual {v12, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 739
    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-virtual {v12, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 740
    return-object v12

    .line 718
    :cond_196
    :goto_196
    const-string v0, "Harga live tidak tersedia. Sinyal dilewati."

    invoke-static {v12, v0}, Lid/analisispasar/ai/McpCoinAssist;->vonisTahan(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_19c
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_19c} :catch_19d

    return-object v0

    .line 741
    :catch_19d
    move-exception v0

    .line 742
    const-string v0, "MCP gagal mengecek harga live."

    invoke-static {v12, v0}, Lid/analisispasar/ai/McpCoinAssist;->vonisTahan(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method static nilaiSinyalTeks(Landroid/content/Context;Lorg/json/JSONObject;Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 3

    .line 665
    if-nez p2, :cond_7

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    :cond_7
    invoke-static {p0, p1, p2}, Lid/analisispasar/ai/McpCoinAssist;->nilaiSinyal(Landroid/content/Context;Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    .line 666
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

    .line 556
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 557
    const-string v1, "jsonrpc"

    const-string v2, "2.0"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 558
    const-string v1, "method"

    const-string v2, "notifications/initialized"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 559
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, p2, v0}, Lid/analisispasar/ai/McpCoinAssist;->post(Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/McpCoinAssist$Session;Ljava/lang/String;)Ljava/lang/String;
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1a} :catch_1b

    .line 561
    goto :goto_1c

    .line 560
    :catch_1b
    move-exception p0

    .line 562
    :goto_1c
    return-void
.end method

.method private static parseRpc(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 6

    .line 576
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 577
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 578
    const-string v1, "{"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_18

    .line 580
    :try_start_10
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_15} :catch_16

    return-object v1

    .line 581
    :catch_16
    move-exception p0

    .line 582
    return-object v0

    .line 585
    :cond_18
    nop

    .line 586
    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 587
    const/4 v2, 0x0

    :goto_20
    array-length v3, p0

    if-ge v2, v3, :cond_4d

    .line 588
    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 589
    const-string v4, "data:"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_32

    goto :goto_4a

    .line 590
    :cond_32
    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 591
    invoke-virtual {v3, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_42

    goto :goto_4a

    .line 593
    :cond_42
    :try_start_42
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_47} :catch_49

    .line 595
    move-object v0, v4

    goto :goto_4a

    .line 594
    :catch_49
    move-exception v3

    .line 587
    :goto_4a
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    .line 597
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

    .line 476
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 477
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 478
    const/4 v2, 0x0

    move v3, v2

    :goto_c
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_c2

    .line 479
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 480
    if-nez v4, :cond_1a

    goto/16 :goto_be

    .line 481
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

    .line 482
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

    .line 483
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

    .line 484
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

    .line 485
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

    .line 486
    :goto_a9
    if-eqz v5, :cond_af

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_be

    .line 487
    :cond_af
    const-string v5, "inputSchema"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {v5}, Lid/analisispasar/ai/McpCoinAssist;->hasSymbolArg(Lorg/json/JSONObject;)Z

    move-result v5

    if-eqz v5, :cond_be

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 478
    :cond_be
    :goto_be
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_c

    .line 489
    :cond_c2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_c9

    move-object v0, v1

    .line 490
    :cond_c9
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v3, 0x3

    if-eqz v1, :cond_e9

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-gt v1, v3, :cond_e9

    .line 491
    move v1, v2

    :goto_d7
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_e9

    .line 492
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 493
    if-eqz v4, :cond_e6

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 491
    :cond_e6
    add-int/lit8 v1, v1, 0x1

    goto :goto_d7

    .line 496
    :cond_e9
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    if-le p0, v3, :cond_f4

    invoke-interface {v0, v2, v3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 497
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

    .line 601
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 602
    const/16 v0, 0x1f40

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 603
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 604
    const-string v0, "POST"

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 605
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 606
    const-string v0, "Content-Type"

    const-string v1, "application/json"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 607
    const-string v0, "Accept"

    const-string v1, "application/json, text/event-stream"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 608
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

    .line 609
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

    .line 610
    :cond_5d
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p3, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 611
    array-length p3, p1

    invoke-virtual {p0, p3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 612
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3

    .line 613
    invoke-virtual {p3, p1}, Ljava/io/OutputStream;->write([B)V

    .line 614
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V

    .line 615
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    .line 616
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 617
    if-eqz p3, :cond_8b

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8b

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lid/analisispasar/ai/McpCoinAssist$Session;->id:Ljava/lang/String;

    .line 618
    :cond_8b
    const/16 p2, 0x190

    if-lt p1, p2, :cond_94

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p2

    goto :goto_98

    :cond_94
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    .line 619
    :goto_98
    invoke-static {p2}, Lid/analisispasar/ai/McpCoinAssist;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p2

    .line 620
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 621
    const/16 p0, 0xc8

    if-lt p1, p0, :cond_a8

    const/16 p0, 0x12c

    if-ge p1, p0, :cond_a8

    .line 622
    return-object p2

    .line 621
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

    .line 626
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 627
    :cond_5
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 628
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 630
    :goto_e
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-ltz v2, :cond_19

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_e

    .line 631
    :cond_19
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 632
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

    .line 566
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 567
    const-string v1, "jsonrpc"

    const-string v2, "2.0"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 568
    const-string v1, "id"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 569
    const-string p3, "method"

    invoke-virtual {v0, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 570
    if-nez p5, :cond_1d

    new-instance p5, Lorg/json/JSONObject;

    invoke-direct {p5}, Lorg/json/JSONObject;-><init>()V

    :cond_1d
    const-string p3, "params"

    invoke-virtual {v0, p3, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 571
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p1, p2, p3}, Lid/analisispasar/ai/McpCoinAssist;->post(Ljava/lang/String;Ljava/lang/String;Lid/analisispasar/ai/McpCoinAssist$Session;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 572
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

    .line 229
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 230
    const-string v1, "jsonrpc"

    const-string v2, "2.0"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 231
    const-string v1, "id"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 232
    const-string p0, "result"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 233
    return-object v0
.end method

.method static scanBroker(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 783
    move-object/from16 v0, p0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 784
    if-nez v0, :cond_f

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    goto :goto_13

    :cond_f
    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/MarketMonitorStore;->loadConfig(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v2

    .line 785
    :goto_13
    if-nez v2, :cond_1a

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 786
    :cond_1a
    invoke-static {v2}, Lid/analisispasar/ai/CryptoExchangeRouter;->readPreferred(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    .line 787
    invoke-static {v2}, Lid/analisispasar/ai/CryptoMarketTypeRouter;->readMarketType(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v4

    .line 788
    const-string v5, "broker"

    invoke-virtual {v1, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 789
    const-string v3, "marketType"

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 790
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 791
    const-string v4, "assets"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 792
    nop

    .line 793
    const-string v4, ""

    if-nez p1, :cond_3e

    move-object v5, v4

    goto :goto_42

    :cond_3e
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 794
    :goto_42
    const-string v6, "-USD"

    const-string v7, "crypto"

    const-string v8, "yahoo"

    const-string v9, "category"

    const/4 v11, 0x1

    if-eqz v2, :cond_a1

    .line 795
    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_4f
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v12, v14, :cond_a2

    .line 796
    invoke-virtual {v2, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 797
    if-nez v14, :cond_5c

    goto :goto_9e

    .line 798
    :cond_5c
    invoke-virtual {v14, v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 799
    invoke-virtual {v14, v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 800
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

    .line 801
    :goto_74
    if-nez v10, :cond_77

    goto :goto_9e

    .line 802
    :cond_77
    const-string v10, "symbol"

    invoke-virtual {v14, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v15, "id"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v10, v15}, Lid/analisispasar/ai/McpCoinAssist;->namaKoin(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 803
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_8e

    goto :goto_9e

    .line 804
    :cond_8e
    invoke-virtual {v3, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 805
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_9e

    invoke-static {v14, v5}, Lid/analisispasar/ai/McpCoinAssist;->assetMatches(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_9e

    move v13, v11

    .line 795
    :cond_9e
    :goto_9e
    add-int/lit8 v12, v12, 0x1

    goto :goto_4f

    .line 794
    :cond_a1
    const/4 v13, 0x0

    .line 808
    :cond_a2
    nop

    .line 809
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_d7

    .line 810
    invoke-static {v0, v5}, Lid/analisispasar/ai/McpCoinAssist;->findAsset(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 811
    invoke-virtual {v0, v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 812
    invoke-virtual {v0, v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 813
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

    .line 814
    :goto_d3
    if-nez v0, :cond_d8

    move v13, v11

    goto :goto_d8

    .line 809
    :cond_d7
    move v0, v11

    .line 816
    :cond_d8
    :goto_d8
    const-string v2, "koin"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 817
    const-string v2, "jumlah"

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 818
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

    .line 819
    const-string v2, "kripto"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 820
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

    .line 447
    const-string v0, "Data pasar "

    if-eqz p1, :cond_db

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto/16 :goto_db

    .line 448
    :cond_c
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 449
    const/4 v2, 0x0

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 450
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

    .line 451
    :goto_33
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 452
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x8

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 453
    nop

    :goto_43
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_85

    .line 454
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lid/analisispasar/ai/SignalEngine$Candle;

    .line 455
    if-nez v4, :cond_52

    goto :goto_82

    .line 456
    :cond_52
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_5d

    const-string v5, " | "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 457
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

    .line 453
    :goto_82
    add-int/lit8 v2, v2, 0x1

    goto :goto_43

    .line 459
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

    .line 460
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

    .line 459
    return-object p0

    .line 447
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
    .registers 25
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

    .line 853
    move-object/from16 v0, p0

    move-object/from16 v1, p4

    if-eqz v0, :cond_16

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "SELL"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    .line 854
    :goto_17
    invoke-static/range {p1 .. p3}, Lid/analisispasar/ai/McpCoinAssist;->atr(Ljava/util/List;D)D

    move-result-wide v2

    .line 855
    const-wide/16 v4, 0x0

    cmpl-double v6, v2, v4

    const/4 v7, 0x0

    if-lez v6, :cond_16a

    cmpl-double v6, p2, v4

    if-gtz v6, :cond_28

    goto/16 :goto_16a

    .line 856
    :cond_28
    const-wide v8, 0x3fc3333333333333L    # 0.15

    mul-double/2addr v8, v2

    if-eqz v0, :cond_33

    add-double v8, p2, v8

    goto :goto_35

    :cond_33
    sub-double v8, p2, v8

    .line 857
    :goto_35
    const-string v6, "scalping"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-wide v11, 0x3f926e978d4fdf3bL    # 0.018

    const-string v13, "swing"

    if-eqz v10, :cond_46

    move-wide v14, v11

    goto :goto_57

    :cond_46
    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_52

    const-wide v14, 0x3fb999999999999aL    # 0.1

    goto :goto_57

    :cond_52
    const-wide v14, 0x3fa70a3d70a3d70aL    # 0.045

    .line 858
    :goto_57
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_63

    const-wide v16, 0x3faeb851eb851eb8L    # 0.06

    goto :goto_74

    :cond_63
    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6f

    const-wide v16, 0x3fd47ae147ae147bL    # 0.32

    goto :goto_74

    :cond_6f
    const-wide v16, 0x3fc1eb851eb851ecL    # 0.14

    .line 859
    :goto_74
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_80

    const-wide v11, 0x3f70624dd2f1a9fcL    # 0.004

    goto :goto_8c

    :cond_80
    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_87

    goto :goto_8c

    :cond_87
    const-wide v11, 0x3f826e978d4fdf3bL    # 0.009

    .line 860
    :goto_8c
    const-wide v18, 0x3ff3333333333333L    # 1.2

    mul-double v4, v2, v18

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    mul-double/2addr v11, v8

    invoke-static {v2, v3, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    .line 861
    mul-double/2addr v14, v8

    cmpl-double v4, v2, v14

    if-lez v4, :cond_a2

    return-object v7

    .line 862
    :cond_a2
    if-eqz v0, :cond_a6

    add-double/2addr v2, v8

    goto :goto_a8

    :cond_a6
    sub-double v2, v8, v2

    .line 863
    :goto_a8
    sub-double v4, v8, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    .line 864
    const-wide/16 v10, 0x0

    cmpl-double v6, v8, v10

    if-lez v6, :cond_169

    cmpl-double v6, v2, v10

    if-lez v6, :cond_169

    cmpl-double v6, v4, v10

    if-gtz v6, :cond_be

    goto/16 :goto_169

    .line 865
    :cond_be
    const-wide v10, 0x3ffccccccccccccdL    # 1.8

    mul-double v12, v4, v10

    if-eqz v0, :cond_ca

    sub-double v12, v8, v12

    goto :goto_cb

    :cond_ca
    add-double/2addr v12, v8

    .line 866
    :goto_cb
    const-wide/high16 v14, 0x4004000000000000L    # 2.5

    mul-double/2addr v14, v4

    if-eqz v0, :cond_d3

    sub-double v14, v8, v14

    goto :goto_d4

    :cond_d3
    add-double/2addr v14, v8

    .line 867
    :goto_d4
    const-wide/high16 v18, 0x400c000000000000L    # 3.5

    mul-double v4, v4, v18

    if-eqz v0, :cond_dd

    sub-double v4, v8, v4

    goto :goto_de

    :cond_dd
    add-double/2addr v4, v8

    .line 868
    :goto_de
    const-wide/high16 v18, 0x3ff0000000000000L    # 1.0

    if-eqz v0, :cond_e7

    sub-double v18, v18, v16

    mul-double v18, v18, v8

    goto :goto_eb

    :cond_e7
    add-double v16, v16, v18

    mul-double v18, v8, v16

    .line 869
    :goto_eb
    if-eqz v0, :cond_f2

    cmpg-double v6, v4, v18

    if-gez v6, :cond_f8

    goto :goto_f6

    :cond_f2
    cmpl-double v6, v4, v18

    if-lez v6, :cond_f8

    :goto_f6
    move-wide/from16 v4, v18

    .line 870
    :cond_f8
    if-eqz v0, :cond_103

    cmpg-double v6, v4, v14

    if-gez v6, :cond_168

    cmpg-double v6, v14, v12

    if-ltz v6, :cond_10c

    goto :goto_168

    :cond_103
    cmpl-double v6, v4, v14

    if-lez v6, :cond_168

    cmpl-double v6, v14, v12

    if-gtz v6, :cond_10c

    goto :goto_168

    .line 871
    :cond_10c
    const-wide/16 v16, 0x0

    cmpl-double v6, v12, v16

    if-lez v6, :cond_167

    cmpl-double v6, v14, v16

    if-lez v6, :cond_167

    cmpl-double v6, v4, v16

    if-gtz v6, :cond_11b

    goto :goto_167

    .line 872
    :cond_11b
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 873
    if-eqz v0, :cond_125

    const-string v7, "short"

    goto :goto_127

    :cond_125
    const-string v7, "long"

    :goto_127
    const-string v10, "side"

    invoke-virtual {v6, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 874
    if-eqz v0, :cond_131

    const-string v0, "SELL LIMIT"

    goto :goto_133

    :cond_131
    const-string v0, "BUY LIMIT"

    :goto_133
    const-string v7, "orderKind"

    invoke-virtual {v6, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 875
    const-string v0, "entry"

    invoke-virtual {v6, v0, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 876
    const-string v0, "stopLoss"

    invoke-virtual {v6, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 877
    const-string v0, "takeProfit1"

    invoke-virtual {v6, v0, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 878
    const-string v0, "takeProfit2"

    invoke-virtual {v6, v0, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 879
    const-string v0, "takeProfit3"

    invoke-virtual {v6, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 880
    const-string v0, "riskReward"

    const-wide v2, 0x3ffccccccccccccdL    # 1.8

    invoke-virtual {v6, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 881
    if-nez v1, :cond_160

    const-string v0, "intraday"

    goto :goto_161

    :cond_160
    move-object v0, v1

    :goto_161
    const-string v1, "method"

    invoke-virtual {v6, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 882
    return-object v6

    .line 871
    :cond_167
    :goto_167
    return-object v7

    .line 870
    :cond_168
    :goto_168
    return-object v7

    .line 864
    :cond_169
    :goto_169
    return-object v7

    .line 855
    :cond_16a
    :goto_16a
    return-object v7
.end method

.method static symbolFromArgs(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 12

    .line 290
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 291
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

    .line 292
    const/4 v2, 0x0

    :goto_1e
    const/16 v3, 0xa

    if-ge v2, v3, :cond_36

    .line 293
    aget-object v3, v1, v2

    invoke-virtual {p0, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 294
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_33

    return-object v3

    .line 292
    :cond_33
    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    .line 296
    :cond_36
    return-object v0
.end method

.method private static symbolKey(Ljava/lang/String;)Z
    .registers 2

    .line 530
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_f

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 531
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

    .line 532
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

    .line 533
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

    .line 531
    :goto_63
    return p0
.end method

.method static timeframeMetode(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 388
    const-string v0, "scalping"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "5m"

    return-object p0

    .line 389
    :cond_b
    const-string v0, "swing"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16

    const-string p0, "4h"

    return-object p0

    .line 390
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

    .line 512
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 513
    if-nez p0, :cond_9

    const/4 v1, 0x0

    goto :goto_f

    :cond_9
    const-string v1, "properties"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 514
    :goto_f
    if-eqz v1, :cond_2b

    .line 515
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 516
    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    .line 517
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 518
    invoke-static {v2}, Lid/analisispasar/ai/McpCoinAssist;->symbolKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-virtual {v0, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 519
    :cond_2a
    goto :goto_15

    .line 521
    :cond_2b
    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-nez v1, :cond_4a

    if-eqz p0, :cond_4a

    .line 522
    const-string v1, "required"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 523
    if-eqz p0, :cond_4a

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4a

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 525
    :cond_4a
    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result p0

    if-nez p0, :cond_55

    const-string p0, "symbol"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 526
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

    .line 276
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 277
    const-string v1, "name"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 278
    const-string p0, "description"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 279
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 280
    const-string p1, "object"

    const-string v1, "type"

    invoke-virtual {p0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 281
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 282
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "string"

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "symbol"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 283
    const-string v1, "properties"

    invoke-virtual {p0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 284
    if-eqz p2, :cond_45

    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object p1

    const-string p2, "required"

    invoke-virtual {p0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 285
    :cond_45
    const-string p1, "inputSchema"

    invoke-virtual {v0, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 286
    return-object v0
.end method

.method private static toolDefSinyal()Lorg/json/JSONObject;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 259
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 260
    const-string v1, "name"

    const-string v2, "nilai_sinyal"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 261
    const-string v1, "description"

    const-string v2, "Scan koin broker, cek harga live, dan putuskan sinyal jebakan atau peluang asli."

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 262
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 263
    const-string v2, "object"

    const-string v3, "type"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 264
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 265
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "string"

    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v6, "symbol"

    invoke-virtual {v2, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 266
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v7, "bias"

    invoke-virtual {v2, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 267
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "method"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 268
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "number"

    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "livePrice"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 269
    const-string v3, "properties"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 270
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v2

    const-string v3, "required"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 271
    const-string v2, "inputSchema"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 272
    return-object v0
.end method

.method private static toolText(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 6

    .line 537
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 538
    :cond_5
    const-string v1, "result"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 539
    if-nez p0, :cond_e

    return-object v0

    .line 540
    :cond_e
    const-string v1, "content"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 541
    if-nez v1, :cond_1b

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 542
    :cond_1b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 543
    const/4 v2, 0x0

    :goto_21
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_50

    .line 544
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 545
    if-nez v3, :cond_2e

    goto :goto_4d

    .line 546
    :cond_2e
    const-string v4, "text"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 547
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3f

    goto :goto_4d

    .line 548
    :cond_3f
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_4a

    const-string v4, " "

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 549
    :cond_4a
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 543
    :goto_4d
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    .line 551
    :cond_50
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static vonisTahan(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 4

    .line 748
    :try_start_0
    const-string v0, "jebakan"

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 749
    const-string v0, "keputusan"

    const-string v1, "tunggu"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 750
    const-string v0, "alasan"

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_12} :catch_13

    .line 752
    goto :goto_14

    .line 751
    :catch_13
    move-exception p1

    .line 753
    :goto_14
    return-object p0
.end method
