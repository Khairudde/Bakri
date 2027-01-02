.class public final Lid/analisispasar/ai/PendampingRencana;
.super Ljava/lang/Object;
.source "PendampingRencana.java"


# static fields
.field private static final LOCK:Ljava/lang/Object;

.field static final PREFS_KEY:Ljava/lang/String; = "rencanaPendamping"

.field private static terakhirAmbil:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 20
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lid/analisispasar/ai/PendampingRencana;->LOCK:Ljava/lang/Object;

    .line 21
    const-wide/16 v0, 0x0

    sput-wide v0, Lid/analisispasar/ai/PendampingRencana;->terakhirAmbil:J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ambilJarak(Landroid/content/Context;)Lorg/json/JSONObject;
    .registers 6

    .line 240
    const-string v0, ""

    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0}, Lid/analisispasar/ai/McpCoinAssist;->loadSettings(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p0

    .line 241
    const-string v2, "mcpJarakJauhAktif"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_11

    return-object v1

    .line 242
    :cond_11
    const-string v2, "mcpJarakJauhId"

    invoke-virtual {p0, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 243
    const-string v4, "mcpJarakJauhBasis"

    invoke-virtual {p0, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v4, "/+$"

    invoke-virtual {p0, v4, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 244
    const-string v0, "[A-Za-z0-9_-]{16,80}"

    invoke-virtual {v2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_77

    const-string v0, "https://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3c

    goto :goto_77

    .line 245
    :cond_3c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/titip-pendamping/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lid/analisispasar/ai/PendampingRencana;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 246
    if-eqz p0, :cond_76

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_76

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x7b

    if-eq v0, v2, :cond_70

    goto :goto_76

    .line 247
    :cond_70
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_75
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_75} :catch_78

    return-object v0

    .line 246
    :cond_76
    :goto_76
    return-object v1

    .line 244
    :cond_77
    :goto_77
    return-object v1

    .line 248
    :catch_78
    move-exception p0

    .line 249
    return-object v1
.end method

.method private static angka(Lorg/json/JSONObject;Ljava/lang/String;)D
    .registers 4

    .line 283
    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide p0

    return-wide p0
.end method

.method private static asetTerdaftar(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 8

    .line 288
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->loadConfig(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object p0

    .line 289
    if-nez p0, :cond_9

    move-object p0, v0

    goto :goto_f

    :cond_9
    const-string v1, "assets"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_f} :catch_56

    .line 290
    :goto_f
    if-nez p0, :cond_12

    return-object v0

    .line 291
    :cond_12
    const-string v1, ""

    if-nez p1, :cond_18

    move-object p1, v1

    goto :goto_1c

    :cond_18
    :try_start_18
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 292
    :goto_1c
    if-nez p2, :cond_20

    move-object p2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 293
    :goto_24
    const/4 v2, 0x0

    :goto_25
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_55

    .line 294
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 295
    if-nez v3, :cond_32

    goto :goto_52

    .line 296
    :cond_32
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_45

    const-string v4, "id"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_45

    return-object v3

    .line 297
    :cond_45
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_52

    invoke-static {v3, p1}, Lid/analisispasar/ai/McpCoinAssist;->assetMatches(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v4
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_4f} :catch_56

    if-eqz v4, :cond_52

    return-object v3

    .line 293
    :cond_52
    :goto_52
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    .line 300
    :cond_55
    goto :goto_57

    .line 299
    :catch_56
    move-exception p0

    .line 301
    :goto_57
    return-object v0
.end method

.method private static baca(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 268
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 269
    :cond_5
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 270
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 272
    :goto_e
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-ltz v2, :cond_19

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_e

    .line 273
    :cond_19
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 274
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p0
.end method

.method public static bacaLokal(Landroid/content/Context;)Lorg/json/JSONObject;
    .registers 4

    .line 35
    const-string v0, "rencana"

    :try_start_2
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "rencanaPendamping"

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 36
    if-eqz p0, :cond_21

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1b

    goto :goto_21

    .line 37
    :cond_1b
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v1

    .line 36
    :cond_21
    :goto_21
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2f} :catch_30

    return-object p0

    .line 38
    :catch_30
    move-exception p0

    .line 40
    :try_start_31
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_3f} :catch_40

    return-object p0

    .line 41
    :catch_40
    move-exception p0

    .line 42
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method private static get(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 254
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 255
    const/16 v0, 0x2ee0

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 256
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 257
    const-string v0, "GET"

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 258
    const-string v0, "Accept"

    const-string v1, "application/json"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 260
    const/16 v1, 0x190

    if-lt v0, v1, :cond_2c

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v1

    goto :goto_30

    :cond_2c
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 261
    :goto_30
    invoke-static {v1}, Lid/analisispasar/ai/PendampingRencana;->baca(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    .line 262
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 263
    const/16 p0, 0xc8

    if-lt v0, p0, :cond_41

    const/16 p0, 0x12c

    if-lt v0, p0, :cond_40

    goto :goto_41

    .line 264
    :cond_40
    return-object v1

    .line 263
    :cond_41
    :goto_41
    const-string p0, ""

    return-object p0
.end method

.method private static kunciYangLayak(Landroid/content/Context;Lorg/json/JSONArray;)V
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 143
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_13e

    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_e

    goto/16 :goto_13e

    .line 144
    :cond_e
    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/MarketMonitorStore;->loadLockedPlans(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v2

    .line 145
    nop

    .line 146
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    .line 147
    const/4 v3, 0x0

    const/4 v14, 0x0

    :goto_19
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v14, v4, :cond_138

    .line 148
    invoke-virtual {v1, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {v4}, Lid/analisispasar/ai/PendampingRencana;->sahkan(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v4

    .line 149
    if-nez v4, :cond_2d

    move/from16 v16, v14

    goto/16 :goto_132

    .line 150
    :cond_2d
    const-string v5, "symbol"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "assetId"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v5, v6}, Lid/analisispasar/ai/PendampingRencana;->asetTerdaftar(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 151
    if-nez v5, :cond_43

    move/from16 v16, v14

    goto/16 :goto_132

    .line 152
    :cond_43
    const-string v6, "id"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 153
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_59

    move/from16 v16, v14

    goto/16 :goto_132

    .line 154
    :cond_59
    const-string v8, "method"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 155
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "::"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Lid/analisispasar/ai/MarketMonitorStore;->lastBias(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 156
    const-string v10, "side"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lid/analisispasar/ai/PendampingRencana;->sinyalCocok(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_8a

    move/from16 v16, v14

    goto/16 :goto_132

    .line 157
    :cond_8a
    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/MarketMonitorStore;->loadConfig(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v9

    .line 158
    const-string v10, "category"

    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v15, "crypto"

    invoke-virtual {v15, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_ad

    const-string v10, "yahoo"

    invoke-virtual {v5, v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v13, "-USD"

    invoke-virtual {v10, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_ab

    goto :goto_ad

    :cond_ab
    const/4 v10, 0x0

    goto :goto_ae

    :cond_ad
    :goto_ad
    const/4 v10, 0x1

    .line 159
    :goto_ae
    const-string v13, "auto"

    if-eqz v10, :cond_c3

    const-string v15, "cryptoExchange"

    invoke-virtual {v9, v15, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v15, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    goto :goto_c5

    :cond_c3
    const-string v1, "macro"

    .line 160
    :goto_c5
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_cc

    move-object v1, v13

    .line 161
    :cond_cc
    const-string v13, "spot"

    if-eqz v10, :cond_e3

    const-string v10, "marketType"

    invoke-virtual {v9, v10, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    const-string v10, "futures"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_e3

    goto :goto_e4

    :cond_e3
    move-object v10, v13

    .line 162
    :goto_e4
    invoke-static {v6, v1, v10, v8}, Lid/analisispasar/ai/LockedPlanMethods;->planKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 163
    invoke-virtual {v2, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    .line 164
    if-eqz v8, :cond_117

    .line 165
    const-string v9, "status"

    invoke-virtual {v8, v9, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 166
    const-string v9, "expiresAt"

    move/from16 v16, v14

    const-wide/16 v14, 0x0

    invoke-virtual {v8, v9, v14, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    .line 167
    const-string v9, "hold"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_119

    cmp-long v7, v14, v11

    if-lez v7, :cond_119

    const-string v7, "entry"

    const-wide/16 v14, 0x0

    invoke-virtual {v8, v7, v14, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    cmpl-double v7, v7, v14

    if-lez v7, :cond_119

    goto :goto_132

    .line 164
    :cond_117
    move/from16 v16, v14

    .line 169
    :cond_119
    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v1

    move-object v7, v10

    move-object v8, v13

    move-wide v9, v11

    invoke-static/range {v3 .. v10}, Lid/analisispasar/ai/PendampingRencana;->rencanaTerkunci(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    .line 170
    invoke-virtual {v2, v13, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 171
    nop

    .line 172
    invoke-static/range {p0 .. p0}, Lid/analisispasar/ai/AiPlanGate;->notificationsEnabled(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_131

    invoke-static {v0, v1}, Lid/analisispasar/ai/AiPlanGate;->notifyReleased(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 147
    :cond_131
    const/4 v3, 0x1

    :goto_132
    add-int/lit8 v14, v16, 0x1

    move-object/from16 v1, p1

    goto/16 :goto_19

    .line 174
    :cond_138
    if-eqz v3, :cond_13d

    invoke-static {v0, v2}, Lid/analisispasar/ai/MarketMonitorStore;->saveLockedPlans(Landroid/content/Context;Lorg/json/JSONObject;)Z

    .line 175
    :cond_13d
    return-void

    .line 143
    :cond_13e
    :goto_13e
    return-void
.end method

.method static rapikan(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 71
    if-nez p0, :cond_7

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 72
    :cond_7
    const-string v0, "rencana"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 73
    if-nez v1, :cond_15

    const-string v1, "rencanaStatis"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 74
    :cond_15
    if-nez v1, :cond_28

    const-string v2, "symbol"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_28

    .line 75
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v1, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v1

    .line 77
    :cond_28
    if-nez v1, :cond_2f

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 78
    :cond_2f
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 79
    nop

    .line 80
    const/4 v3, 0x0

    move v4, v3

    :goto_37
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v3, v5, :cond_58

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/16 v6, 0x28

    if-ge v5, v6, :cond_58

    .line 81
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {v5}, Lid/analisispasar/ai/PendampingRencana;->sahkan(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v5

    .line 82
    if-nez v5, :cond_52

    add-int/lit8 v4, v4, 0x1

    goto :goto_55

    .line 83
    :cond_52
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 80
    :goto_55
    add-int/lit8 v3, v3, 0x1

    goto :goto_37

    .line 85
    :cond_58
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 86
    const-string v3, "versi"

    const/4 v5, 0x1

    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 87
    const-string v3, "sumber"

    const-string v5, "ai-pendamping-pasar"

    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 88
    const-string v3, ""

    const-string v5, "diperbarui"

    invoke-virtual {p0, v5, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v5, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 89
    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 90
    const-string p0, "ditolak"

    invoke-virtual {v1, p0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 91
    return-object v1
.end method

.method private static rencanaTerkunci(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lorg/json/JSONObject;
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 185
    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v3, p6

    const-string v5, "method"

    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 186
    const-string v7, "symbol"

    if-eqz v1, :cond_1a

    .line 187
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v2}, Lid/analisispasar/ai/McpCoinAssist;->namaKoin(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_22

    .line 188
    :cond_1a
    invoke-virtual {p0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v2}, Lid/analisispasar/ai/McpCoinAssist;->namaKoin(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 189
    :goto_22
    const-string v9, "entry"

    invoke-virtual {p0, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v10

    .line 190
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 191
    const-string v13, "key"

    move-object/from16 v14, p5

    invoke-virtual {v12, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 192
    const-string v13, "assetId"

    invoke-virtual {v12, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 193
    invoke-virtual {v12, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 194
    const-string v2, "exchange"

    move-object/from16 v7, p3

    invoke-virtual {v12, v2, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 195
    const-string v2, "marketType"

    move-object/from16 v7, p4

    invoke-virtual {v12, v2, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 196
    invoke-virtual {v12, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 197
    const-string v2, "timeframe"

    invoke-static {v6}, Lid/analisispasar/ai/LockedPlanMethods;->entryTimeframe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 198
    const-string v2, "trendTimeframe"

    invoke-static {v6}, Lid/analisispasar/ai/LockedPlanMethods;->trendTimeframe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 199
    const-string v2, "side"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 200
    const-string v5, "short"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_77

    const-string v2, "SELL STOP"

    goto :goto_79

    :cond_77
    const-string v2, "BUY STOP"

    :goto_79
    const-string v5, "orderKind"

    invoke-virtual {v12, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 201
    const-string v2, "B"

    const-string v5, "grade"

    invoke-virtual {p0, v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 202
    invoke-virtual {v12, v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 203
    const-string v2, "entryLow"

    invoke-virtual {v12, v2, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 204
    const-string v2, "entryHigh"

    invoke-virtual {v12, v2, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 205
    const-string v2, "triggerPrice"

    invoke-virtual {v12, v2, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 206
    const-string v2, "stopLoss"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v7

    invoke-virtual {v12, v2, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 207
    const-string v2, "takeProfit1"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v7

    invoke-virtual {v12, v2, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 208
    const-string v2, "takeProfit2"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v7

    invoke-virtual {v12, v2, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 209
    const-string v2, "takeProfit3"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v7

    invoke-virtual {v12, v2, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 210
    const-string v2, "riskReward"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v7

    invoke-virtual {v12, v2, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 211
    const/4 v2, 0x2

    const-string v5, "decimals"

    if-nez v1, :cond_ce

    goto :goto_d2

    :cond_ce
    invoke-virtual {v1, v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    :goto_d2
    invoke-virtual {v12, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 212
    const-string v1, "priceOffset"

    const/4 v2, 0x0

    invoke-virtual {v12, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 213
    const-string v1, "lockedAt"

    invoke-virtual {v12, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 214
    invoke-static {v6}, Lid/analisispasar/ai/LockedPlanMethods;->lifetimeMs(Ljava/lang/String;)J

    move-result-wide v1

    add-long/2addr v1, v3

    const-string v5, "expiresAt"

    invoke-virtual {v12, v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 215
    const-string v1, "updatedAt"

    invoke-virtual {v12, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 216
    const-string v1, "status"

    const-string v2, "waiting"

    invoke-virtual {v12, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 217
    const-string v1, "source"

    const-string v2, "ai"

    invoke-virtual {v12, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 218
    const-string v1, "sourceLabel"

    const-string v2, "AI Pendamping"

    invoke-virtual {v12, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 219
    const-string v1, "summaryLocked"

    const/4 v2, 0x1

    invoke-virtual {v12, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 220
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 221
    const-string v2, "alasan"

    const-string v3, "Rencana dari AI Pendamping."

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 222
    const-string v0, "R:R ke TP1 minimal 1,80. Level tidak dikarang."

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 223
    const-string v0, "notes"

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 224
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 225
    const-string v1, "Masuk hanya setelah harga menyentuh entry terkunci."

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 226
    const-string v1, "R:R ke TP1 minimal 1,80."

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 227
    const-string v1, "rules"

    invoke-virtual {v12, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 228
    return-object v12
.end method

.method static sahkan(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 44

    .line 95
    move-object/from16 v0, p0

    const-string v1, "grade"

    const-string v2, "marketType"

    const-string v3, "exchange"

    const-string v4, "alasan"

    const-string v5, "side"

    const-string v6, "entry"

    const-string v7, "method"

    const-string v8, "symbol"

    const-string v9, "status"

    const-string v10, "takeProfit3"

    const-string v11, "takeProfit2"

    const-string v12, "takeProfit1"

    const-string v13, "stopLoss"

    const-string v14, "assetId"

    const-string v15, "layak"

    move-object/from16 v16, v1

    const-string v1, ""

    const/16 v17, 0x0

    if-nez v0, :cond_29

    return-object v17

    .line 97
    :cond_29
    :try_start_29
    invoke-virtual {v0, v9, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v19, v2

    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v18, v3

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 98
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_58

    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_58

    const-string v3, "active"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_58

    const-string v3, "waiting"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_58

    .line 99
    return-object v17

    .line 101
    :cond_58
    invoke-virtual {v0, v14, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v8, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 102
    const-string v3, "metode"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v7, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v20, v4

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 103
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_81

    return-object v17

    .line 104
    :cond_81
    const-string v4, "scalping"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9a

    const-string v4, "intraday"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9a

    const-string v4, "swing"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9a

    return-object v17

    .line 105
    :cond_9a
    move-object/from16 v21, v3

    invoke-static {v0, v6}, Lid/analisispasar/ai/PendampingRencana;->angka(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v3

    .line 106
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v22

    if-eqz v22, :cond_b4

    invoke-static {v0, v13}, Lid/analisispasar/ai/PendampingRencana;->angka(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v22

    move-object/from16 v25, v7

    move-object/from16 v40, v9

    move-object v9, v6

    move-wide/from16 v6, v22

    move-object/from16 v22, v40

    goto :goto_c1

    :cond_b4
    move-object/from16 v22, v9

    const-string v9, "sl"

    invoke-static {v0, v9}, Lid/analisispasar/ai/PendampingRencana;->angka(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v23

    move-object v9, v6

    move-object/from16 v25, v7

    move-wide/from16 v6, v23

    .line 107
    :goto_c1
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v23

    if-eqz v23, :cond_d7

    invoke-static {v0, v12}, Lid/analisispasar/ai/PendampingRencana;->angka(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v23

    move-object/from16 v40, v15

    move-object v15, v12

    move-wide/from16 v41, v23

    move-object/from16 v24, v13

    move-object/from16 v23, v40

    move-wide/from16 v12, v41

    goto :goto_e4

    :cond_d7
    move-object/from16 v23, v15

    const-string v15, "tp1"

    invoke-static {v0, v15}, Lid/analisispasar/ai/PendampingRencana;->angka(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v26

    move-object v15, v12

    move-object/from16 v24, v13

    move-wide/from16 v12, v26

    .line 108
    :goto_e4
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v26

    if-eqz v26, :cond_f7

    invoke-static {v0, v11}, Lid/analisispasar/ai/PendampingRencana;->angka(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v26

    move-object/from16 v29, v14

    move-wide/from16 v40, v26

    move-object/from16 v26, v15

    move-wide/from16 v14, v40

    goto :goto_103

    :cond_f7
    move-object/from16 v26, v15

    const-string v15, "tp2"

    invoke-static {v0, v15}, Lid/analisispasar/ai/PendampingRencana;->angka(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v27

    move-object/from16 v29, v14

    move-wide/from16 v14, v27

    .line 109
    :goto_103
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v27

    if-eqz v27, :cond_116

    invoke-static {v0, v10}, Lid/analisispasar/ai/PendampingRencana;->angka(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v27

    move-wide/from16 v40, v27

    move-object/from16 v27, v10

    move-object/from16 v28, v11

    move-wide/from16 v10, v40

    goto :goto_122

    :cond_116
    move-object/from16 v27, v10

    const-string v10, "tp3"

    invoke-static {v0, v10}, Lid/analisispasar/ai/PendampingRencana;->angka(Lorg/json/JSONObject;Ljava/lang/String;)D

    move-result-wide v30

    move-object/from16 v28, v11

    move-wide/from16 v10, v30

    .line 110
    :goto_122
    const-wide/16 v30, 0x0

    cmpl-double v32, v3, v30

    if-lez v32, :cond_273

    cmpl-double v32, v6, v30

    if-lez v32, :cond_273

    cmpl-double v32, v12, v30

    if-lez v32, :cond_273

    cmpl-double v32, v14, v30

    if-lez v32, :cond_273

    cmpl-double v30, v10, v30

    if-gtz v30, :cond_13a

    goto/16 :goto_273

    .line 111
    :cond_13a
    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v30

    move-object/from16 v31, v9

    invoke-virtual/range {v30 .. v30}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    move-object/from16 v30, v5

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v9, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 112
    const-string v9, "orderKind"

    invoke-virtual {v0, v9, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v9, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 113
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v9
    :try_end_160
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_160} :catch_274

    move-object/from16 v32, v5

    const-string v5, "short"

    move-object/from16 v33, v1

    const-string v1, "long"

    if-eqz v9, :cond_182

    :try_start_16a
    const-string v9, "SELL"

    invoke-virtual {v0, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_174

    move-object v0, v5

    goto :goto_180

    :cond_174
    const-string v9, "BUY"

    invoke-virtual {v0, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17e

    move-object v0, v1

    goto :goto_180

    :cond_17e
    move-object/from16 v0, v33

    :goto_180
    move-object/from16 v32, v0

    .line 114
    :cond_182
    invoke-virtual/range {v32 .. v32}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_198

    cmpg-double v0, v6, v3

    if-gez v0, :cond_18f

    move-object/from16 v32, v1

    goto :goto_198

    :cond_18f
    cmpl-double v0, v6, v3

    if-lez v0, :cond_196

    move-object/from16 v32, v5

    goto :goto_198

    :cond_196
    move-object/from16 v32, v33

    :cond_198
    :goto_198
    move-object/from16 v0, v32

    .line 115
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1a7

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1a7

    return-object v17

    .line 116
    :cond_1a7
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1be

    cmpg-double v1, v6, v3

    if-gez v1, :cond_1bd

    cmpl-double v1, v12, v3

    if-lez v1, :cond_1bd

    cmpl-double v1, v14, v12

    if-lez v1, :cond_1bd

    cmpl-double v1, v10, v14

    if-gtz v1, :cond_1be

    :cond_1bd
    return-object v17

    .line 117
    :cond_1be
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d5

    cmpl-double v1, v6, v3

    if-lez v1, :cond_1d4

    cmpg-double v1, v12, v3

    if-gez v1, :cond_1d4

    cmpg-double v1, v14, v12

    if-gez v1, :cond_1d4

    cmpg-double v1, v10, v14

    if-ltz v1, :cond_1d5

    :cond_1d4
    return-object v17

    .line 118
    :cond_1d5
    sub-double v34, v12, v3

    invoke-static/range {v34 .. v35}, Ljava/lang/Math;->abs(D)D

    move-result-wide v34

    sub-double v36, v3, v6

    invoke-static/range {v36 .. v37}, Ljava/lang/Math;->abs(D)D

    move-result-wide v36

    move-wide/from16 v38, v10

    div-double v9, v34, v36

    .line 119
    const-wide v34, 0x3e45798ee2308c3aL    # 1.0E-8

    add-double v34, v9, v34

    const-wide v36, 0x3ffccccccccccccdL    # 1.8

    cmpg-double v1, v34, v36

    if-gez v1, :cond_1f6

    return-object v17

    .line 120
    :cond_1f6
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 121
    invoke-virtual {v1, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 122
    move-object/from16 v2, p0

    move-object/from16 v8, v29

    move-object/from16 v5, v33

    invoke-virtual {v2, v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v8, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 123
    move-object/from16 v8, v21

    move-object/from16 v11, v25

    invoke-virtual {v1, v11, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 124
    move-object/from16 v8, v30

    invoke-virtual {v1, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 125
    move-object/from16 v0, v31

    invoke-virtual {v1, v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 126
    move-object/from16 v0, v24

    invoke-virtual {v1, v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 127
    move-object/from16 v0, v26

    invoke-virtual {v1, v0, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 128
    move-object/from16 v0, v28

    invoke-virtual {v1, v0, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 129
    move-object/from16 v0, v27

    move-wide/from16 v3, v38

    invoke-virtual {v1, v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 130
    const-string v0, "riskReward"

    invoke-virtual {v1, v0, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 131
    move-object/from16 v3, v22

    move-object/from16 v0, v23

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 132
    const-string v0, "Rencana dari AI Pendamping."

    move-object/from16 v3, v20

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 133
    move-object/from16 v0, v18

    invoke-virtual {v2, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 134
    move-object/from16 v0, v19

    invoke-virtual {v2, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 135
    const-string v0, "B"

    move-object/from16 v3, v16

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_272
    .catch Ljava/lang/Exception; {:try_start_16a .. :try_end_272} :catch_274

    .line 136
    return-object v1

    .line 110
    :cond_273
    :goto_273
    return-object v17

    .line 137
    :catch_274
    move-exception v0

    .line 138
    return-object v17
.end method

.method public static simpanLokal(Landroid/content/Context;Lorg/json/JSONObject;)V
    .registers 3

    .line 26
    if-eqz p0, :cond_1d

    if-nez p1, :cond_5

    goto :goto_1d

    .line 28
    :cond_5
    :try_start_5
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "rencanaPendamping"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_1a} :catch_1b

    .line 30
    goto :goto_1c

    .line 29
    :catch_1b
    move-exception p0

    .line 31
    :goto_1c
    return-void

    .line 26
    :cond_1d
    :goto_1d
    return-void
.end method

.method private static sinyalCocok(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 232
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_f

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 233
    :goto_f
    const-string v0, "long"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2c

    const-string p1, "BUY"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2b

    const-string p1, "STRONG BUY"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2a

    goto :goto_2b

    :cond_2a
    move v1, v2

    :cond_2b
    :goto_2b
    return v1

    .line 234
    :cond_2c
    const-string v0, "short"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_47

    const-string p1, "SELL"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_46

    const-string p1, "STRONG SELL"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_45

    goto :goto_46

    :cond_45
    move v1, v2

    :cond_46
    :goto_46
    return v1

    .line 235
    :cond_47
    return v2
.end method

.method private static tambah(Lorg/json/JSONArray;Lorg/json/JSONArray;)V
    .registers 4

    .line 278
    if-eqz p0, :cond_17

    if-nez p1, :cond_5

    goto :goto_17

    .line 279
    :cond_5
    const/4 v0, 0x0

    :goto_6
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_16

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 280
    :cond_16
    return-void

    .line 278
    :cond_17
    :goto_17
    return-void
.end method

.method public static terima(Landroid/content/Context;)V
    .registers 8

    .line 48
    if-nez p0, :cond_3

    return-void

    .line 50
    :cond_3
    :try_start_3
    invoke-static {p0}, Lid/analisispasar/ai/McpCoinAssist;->loadSettings(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    .line 51
    const-string v1, "luar"

    const-string v2, "analisaRencana"

    const-string v3, "dalam"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_15} :catch_59

    if-nez v0, :cond_18

    return-void

    .line 54
    :cond_18
    nop

    .line 55
    sget-object v0, Lid/analisispasar/ai/PendampingRencana;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 56
    :try_start_1c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 57
    sget-wide v3, Lid/analisispasar/ai/PendampingRencana;->terakhirAmbil:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x3a98

    cmp-long v3, v3, v5

    if-gez v3, :cond_2c

    monitor-exit v0

    return-void

    .line 58
    :cond_2c
    sput-wide v1, Lid/analisispasar/ai/PendampingRencana;->terakhirAmbil:J

    .line 59
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_1c .. :try_end_2f} :catchall_56

    .line 61
    :try_start_2f
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 62
    invoke-static {p0}, Lid/analisispasar/ai/PendampingRencana;->bacaLokal(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "rencana"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-static {v0, v1}, Lid/analisispasar/ai/PendampingRencana;->tambah(Lorg/json/JSONArray;Lorg/json/JSONArray;)V

    .line 63
    invoke-static {p0}, Lid/analisispasar/ai/PendampingRencana;->ambilJarak(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v1

    .line 64
    if-eqz v1, :cond_50

    const-string v2, "rencana"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-static {v0, v1}, Lid/analisispasar/ai/PendampingRencana;->tambah(Lorg/json/JSONArray;Lorg/json/JSONArray;)V

    .line 65
    :cond_50
    invoke-static {p0, v0}, Lid/analisispasar/ai/PendampingRencana;->kunciYangLayak(Landroid/content/Context;Lorg/json/JSONArray;)V
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_53} :catch_54

    .line 67
    goto :goto_55

    .line 66
    :catch_54
    move-exception p0

    .line 68
    :goto_55
    return-void

    .line 59
    :catchall_56
    move-exception p0

    :try_start_57
    monitor-exit v0
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_56

    throw p0

    .line 52
    :catch_59
    move-exception p0

    .line 53
    return-void
.end method
