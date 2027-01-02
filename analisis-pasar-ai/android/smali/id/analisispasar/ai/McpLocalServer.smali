.class public final Lid/analisispasar/ai/McpLocalServer;
.super Ljava/lang/Object;
.source "McpLocalServer.java"


# static fields
.field private static final LOCK:Ljava/lang/Object;

.field private static appContext:Landroid/content/Context;

.field private static loop:Ljava/lang/Thread;

.field private static volatile port:I

.field private static volatile running:Z

.field private static server:Ljava/net/ServerSocket;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 18
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lid/analisispasar/ai/McpLocalServer;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    .line 17
    invoke-static {}, Lid/analisispasar/ai/McpLocalServer;->serve()V

    return-void
.end method

.method public static diminta(Landroid/content/Context;)Z
    .registers 5

    .line 83
    const-string v0, "mcpBawaanAktif"

    const/4 v1, 0x0

    if-eqz p0, :cond_a

    :try_start_5
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_c

    :cond_a
    sget-object p0, Lid/analisispasar/ai/McpLocalServer;->appContext:Landroid/content/Context;

    .line 84
    :goto_c
    if-nez p0, :cond_f

    return v1

    .line 85
    :cond_f
    invoke-static {p0}, Lid/analisispasar/ai/McpCoinAssist;->loadSettings(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v2

    .line 86
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1e

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0

    .line 87
    :cond_1e
    invoke-static {p0}, Lid/analisispasar/ai/MarketMonitorStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_26} :catch_27

    return p0

    .line 88
    :catch_27
    move-exception p0

    .line 89
    return v1
.end method

.method private static handle(Ljava/net/Socket;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 124
    const/16 v0, 0x4e20

    invoke-virtual {p0, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 125
    invoke-virtual {p0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 126
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 127
    nop

    .line 128
    const/4 v2, 0x0

    move v3, v2

    .line 129
    :goto_11
    const/4 v4, 0x4

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-ge v3, v4, :cond_47

    .line 130
    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v4

    .line 131
    if-gez v4, :cond_1d

    return-void

    .line 132
    :cond_1d
    invoke-virtual {v1, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 133
    const/16 v7, 0xd

    if-eqz v3, :cond_26

    if-ne v3, v5, :cond_2b

    :cond_26
    if-ne v4, v7, :cond_2b

    add-int/lit8 v3, v3, 0x1

    goto :goto_3c

    .line 134
    :cond_2b
    if-eq v3, v6, :cond_30

    const/4 v5, 0x3

    if-ne v3, v5, :cond_37

    :cond_30
    const/16 v5, 0xa

    if-ne v4, v5, :cond_37

    add-int/lit8 v3, v3, 0x1

    goto :goto_3c

    .line 135
    :cond_37
    if-ne v4, v7, :cond_3a

    goto :goto_3b

    :cond_3a
    move v6, v2

    :goto_3b
    move v3, v6

    .line 136
    :goto_3c
    nop

    .line 137
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    const/16 v5, 0x4000

    if-le v4, v5, :cond_46

    return-void

    .line 138
    :cond_46
    goto :goto_11

    .line 139
    :cond_47
    new-instance v3, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v3, v1, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 140
    const-string v1, "\r\n"

    invoke-virtual {v3, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 141
    array-length v3, v1

    if-nez v3, :cond_5e

    const-string v3, ""

    goto :goto_60

    :cond_5e
    aget-object v3, v1, v2

    .line 142
    :goto_60
    nop

    .line 143
    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 144
    array-length v7, v4

    if-lt v7, v5, :cond_6d

    aget-object v4, v4, v6

    goto :goto_6f

    :cond_6d
    const-string v4, "/"

    .line 145
    :goto_6f
    nop

    .line 146
    move v5, v2

    :goto_71
    array-length v7, v1

    if-ge v6, v7, :cond_a3

    .line 147
    aget-object v7, v1, v6

    .line 148
    const/16 v8, 0x3a

    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    .line 149
    if-gtz v8, :cond_7f

    goto :goto_a0

    .line 150
    :cond_7f
    invoke-virtual {v7, v2, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 151
    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 152
    const-string v8, "Content-Length"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_a0

    .line 154
    :try_start_99
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_9d
    .catch Ljava/lang/Exception; {:try_start_99 .. :try_end_9d} :catch_9e

    .line 157
    goto :goto_a0

    .line 155
    :catch_9e
    move-exception v5

    .line 156
    move v5, v2

    .line 146
    :cond_a0
    :goto_a0
    add-int/lit8 v6, v6, 0x1

    goto :goto_71

    .line 160
    :cond_a3
    if-ltz v5, :cond_aa

    const v1, 0x30d40

    if-le v5, v1, :cond_ab

    :cond_aa
    move v5, v2

    .line 161
    :cond_ab
    new-array v1, v5, [B

    .line 162
    move v6, v2

    .line 163
    :goto_ae
    if-ge v6, v5, :cond_bb

    .line 164
    sub-int v7, v5, v6

    invoke-virtual {v0, v1, v6, v7}, Ljava/io/InputStream;->read([BII)I

    move-result v7

    .line 165
    if-gez v7, :cond_b9

    goto :goto_bb

    .line 166
    :cond_b9
    add-int/2addr v6, v7

    .line 167
    goto :goto_ae

    .line 168
    :cond_bb
    :goto_bb
    new-instance v0, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2, v6, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 169
    const-string v1, "POST "

    invoke-virtual {v3, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    .line 170
    const-string v2, "GET "

    invoke-virtual {v3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    .line 172
    nop

    .line 173
    const-string v3, "/titip-pendamping"

    const/16 v5, 0xc8

    if-eqz v2, :cond_e8

    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_e8

    .line 174
    sget-object v0, Lid/analisispasar/ai/McpLocalServer;->appContext:Landroid/content/Context;

    invoke-static {v0}, Lid/analisispasar/ai/PendampingRencana;->bacaLokal(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    move v1, v5

    goto/16 :goto_160

    .line 175
    :cond_e8
    if-eqz v2, :cond_f5

    .line 176
    invoke-static {}, Lid/analisispasar/ai/McpLocalServer;->status()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    move v1, v5

    goto/16 :goto_160

    .line 177
    :cond_f5
    const-string v2, "{}"

    if-eqz v1, :cond_129

    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_129

    .line 179
    :try_start_ff
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_10c

    move-object v0, v2

    :cond_10c
    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lid/analisispasar/ai/PendampingRencana;->rapikan(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    .line 180
    sget-object v1, Lid/analisispasar/ai/McpLocalServer;->appContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lid/analisispasar/ai/PendampingRencana;->simpanLokal(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 181
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_11c
    .catch Ljava/lang/Exception; {:try_start_ff .. :try_end_11c} :catch_11e

    .line 185
    move v1, v5

    goto :goto_160

    .line 182
    :catch_11e
    move-exception v0

    .line 183
    nop

    .line 184
    nop

    .line 185
    const/16 v0, 0x190

    const-string v1, "{\"error\":\"json\"}"

    move-object v10, v1

    move v1, v0

    move-object v0, v10

    goto :goto_160

    .line 186
    :cond_129
    if-eqz v1, :cond_158

    .line 189
    :try_start_12b
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_138

    move-object v0, v2

    :cond_138
    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_13b
    .catch Ljava/lang/Exception; {:try_start_12b .. :try_end_13b} :catch_13c

    .line 192
    goto :goto_142

    .line 190
    :catch_13c
    move-exception v0

    .line 191
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 193
    :goto_142
    sget-object v0, Lid/analisispasar/ai/McpLocalServer;->appContext:Landroid/content/Context;

    invoke-static {v0}, Lid/analisispasar/ai/McpCoinAssist;->loadSettings(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    .line 194
    sget-object v3, Lid/analisispasar/ai/McpLocalServer;->appContext:Landroid/content/Context;

    invoke-static {v3, v0, v1}, Lid/analisispasar/ai/McpCoinAssist;->handleLocal(Landroid/content/Context;Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    .line 195
    if-nez v0, :cond_152

    move-object v0, v2

    goto :goto_156

    :cond_152
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    .line 196
    :goto_156
    move v1, v5

    goto :goto_160

    .line 197
    :cond_158
    nop

    .line 198
    const/16 v0, 0x195

    const-string v1, "{\"error\":\"method\"}"

    move-object v10, v1

    move v1, v0

    move-object v0, v10

    .line 200
    :goto_160
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 201
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HTTP/1.1 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    if-ne v1, v5, :cond_17a

    const-string v1, " OK"

    goto :goto_17c

    :cond_17a
    const-string v1, " Error"

    :goto_17c
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\r\nContent-Type: application/json; charset=utf-8\r\nMcp-Session-Id: bawaan\r\nContent-Length: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\r\nConnection: close\r\n\r\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 206
    invoke-virtual {p0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    .line 207
    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 208
    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write([B)V

    .line 209
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 210
    return-void
.end method

.method private static serve()V
    .registers 3

    .line 105
    nop

    :goto_1
    sget-boolean v0, Lid/analisispasar/ai/McpLocalServer;->running:Z

    if-eqz v0, :cond_47

    .line 106
    nop

    .line 108
    const/4 v0, 0x0

    :try_start_7
    sget-object v1, Lid/analisispasar/ai/McpLocalServer;->server:Ljava/net/ServerSocket;

    .line 109
    if-eqz v1, :cond_1f

    invoke-virtual {v1}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v2

    if-eqz v2, :cond_12

    goto :goto_1f

    .line 110
    :cond_12
    invoke-virtual {v1}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    .line 111
    invoke-static {v0}, Lid/analisispasar/ai/McpLocalServer;->handle(Ljava/net/Socket;)V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_19} :catch_24
    .catchall {:try_start_7 .. :try_end_19} :catchall_22

    .line 116
    if-eqz v0, :cond_3b

    :try_start_1b
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1e} :catch_39

    goto :goto_3b

    :cond_1f
    :goto_1f
    nop

    .line 118
    nop

    .line 109
    return-void

    .line 115
    :catchall_22
    move-exception v1

    goto :goto_3d

    .line 112
    :catch_24
    move-exception v1

    .line 113
    :try_start_25
    sget-boolean v1, Lid/analisispasar/ai/McpLocalServer;->running:Z
    :try_end_27
    .catchall {:try_start_25 .. :try_end_27} :catchall_22

    if-nez v1, :cond_33

    .line 116
    if-eqz v0, :cond_31

    :try_start_2b
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_2e} :catch_2f

    goto :goto_31

    .line 117
    :catch_2f
    move-exception v0

    goto :goto_32

    .line 118
    :cond_31
    :goto_31
    nop

    .line 113
    :goto_32
    return-void

    .line 116
    :cond_33
    if-eqz v0, :cond_3b

    :try_start_35
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_38} :catch_39

    goto :goto_3b

    .line 117
    :catch_39
    move-exception v0

    .line 119
    goto :goto_3c

    .line 118
    :cond_3b
    :goto_3b
    nop

    .line 120
    :goto_3c
    goto :goto_1

    .line 116
    :goto_3d
    if-eqz v0, :cond_45

    :try_start_3f
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_42} :catch_43

    goto :goto_45

    .line 117
    :catch_43
    move-exception v0

    goto :goto_46

    .line 118
    :cond_45
    :goto_45
    nop

    .line 119
    :goto_46
    throw v1

    .line 121
    :cond_47
    return-void
.end method

.method public static start(Landroid/content/Context;)Lorg/json/JSONObject;
    .registers 6

    .line 28
    sget-object v0, Lid/analisispasar/ai/McpLocalServer;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 30
    const/4 v1, 0x0

    if-eqz p0, :cond_c

    :try_start_6
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lid/analisispasar/ai/McpLocalServer;->appContext:Landroid/content/Context;

    .line 31
    :cond_c
    sget-boolean p0, Lid/analisispasar/ai/McpLocalServer;->running:Z

    if-eqz p0, :cond_24

    sget-object p0, Lid/analisispasar/ai/McpLocalServer;->server:Ljava/net/ServerSocket;

    if-eqz p0, :cond_24

    invoke-virtual {p0}, Ljava/net/ServerSocket;->isClosed()Z

    move-result p0

    if-nez p0, :cond_24

    sget p0, Lid/analisispasar/ai/McpLocalServer;->port:I

    if-lez p0, :cond_24

    .line 32
    invoke-static {}, Lid/analisispasar/ai/McpLocalServer;->status()Lorg/json/JSONObject;

    move-result-object p0
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_22} :catch_72
    .catchall {:try_start_6 .. :try_end_22} :catchall_70

    :try_start_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_70

    return-object p0

    .line 34
    :cond_24
    :try_start_24
    invoke-static {}, Lid/analisispasar/ai/McpLocalServer;->stopLocked()V

    .line 35
    new-instance p0, Ljava/net/ServerSocket;

    const-string v2, "127.0.0.1"

    invoke-static {v2}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    const/16 v3, 0x8

    invoke-direct {p0, v1, v3, v2}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    .line 36
    sput-object p0, Lid/analisispasar/ai/McpLocalServer;->server:Ljava/net/ServerSocket;

    .line 37
    invoke-virtual {p0}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result p0

    sput p0, Lid/analisispasar/ai/McpLocalServer;->port:I

    .line 38
    const/4 p0, 0x1

    sput-boolean p0, Lid/analisispasar/ai/McpLocalServer;->running:Z

    .line 39
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lid/analisispasar/ai/McpLocalServer$1;

    invoke-direct {v3}, Lid/analisispasar/ai/McpLocalServer$1;-><init>()V

    const-string v4, "mcp-local-server"

    invoke-direct {v2, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    sput-object v2, Lid/analisispasar/ai/McpLocalServer;->loop:Ljava/lang/Thread;

    .line 45
    invoke-virtual {v2, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 46
    sget-object v2, Lid/analisispasar/ai/McpLocalServer;->loop:Ljava/lang/Thread;

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 47
    sget-object v2, Lid/analisispasar/ai/McpLocalServer;->appContext:Landroid/content/Context;

    if-eqz v2, :cond_6a

    .line 48
    invoke-static {v2}, Lid/analisispasar/ai/MarketMonitorStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "mcpBawaanAktif"

    invoke-interface {v2, v3, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 50
    :cond_6a
    invoke-static {}, Lid/analisispasar/ai/McpLocalServer;->status()Lorg/json/JSONObject;

    move-result-object p0
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_6e} :catch_72
    .catchall {:try_start_24 .. :try_end_6e} :catchall_70

    :try_start_6e
    monitor-exit v0

    return-object p0

    .line 56
    :catchall_70
    move-exception p0

    goto :goto_7d

    .line 51
    :catch_72
    move-exception p0

    .line 52
    sput-boolean v1, Lid/analisispasar/ai/McpLocalServer;->running:Z

    .line 53
    sput v1, Lid/analisispasar/ai/McpLocalServer;->port:I

    .line 54
    invoke-static {}, Lid/analisispasar/ai/McpLocalServer;->status()Lorg/json/JSONObject;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 56
    :goto_7d
    monitor-exit v0
    :try_end_7e
    .catchall {:try_start_6e .. :try_end_7e} :catchall_70

    throw p0
.end method

.method public static status()Lorg/json/JSONObject;
    .registers 4

    .line 60
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 62
    :try_start_5
    sget-boolean v1, Lid/analisispasar/ai/McpLocalServer;->running:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_10

    sget v1, Lid/analisispasar/ai/McpLocalServer;->port:I

    if-lez v1, :cond_10

    const/4 v1, 0x1

    goto :goto_11

    :cond_10
    move v1, v2

    .line 63
    :goto_11
    const-string v3, "aktif"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 64
    const-string v3, "port"

    if-eqz v1, :cond_1c

    sget v2, Lid/analisispasar/ai/McpLocalServer;->port:I

    :cond_1c
    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 65
    const-string v2, "url"

    if-eqz v1, :cond_3f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "http://127.0.0.1:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v3, Lid/analisispasar/ai/McpLocalServer;->port:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/mcp"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_41

    :cond_3f
    const-string v1, ""

    :goto_41
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_44} :catch_45

    .line 67
    goto :goto_46

    .line 66
    :catch_45
    move-exception v1

    .line 68
    :goto_46
    return-object v0
.end method

.method public static stop()Lorg/json/JSONObject;
    .registers 4

    .line 72
    sget-object v0, Lid/analisispasar/ai/McpLocalServer;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 73
    :try_start_3
    invoke-static {}, Lid/analisispasar/ai/McpLocalServer;->stopLocked()V

    .line 74
    sget-object v1, Lid/analisispasar/ai/McpLocalServer;->appContext:Landroid/content/Context;

    if-eqz v1, :cond_1c

    .line 75
    invoke-static {v1}, Lid/analisispasar/ai/MarketMonitorStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "mcpBawaanAktif"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 77
    :cond_1c
    invoke-static {}, Lid/analisispasar/ai/McpLocalServer;->status()Lorg/json/JSONObject;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 78
    :catchall_22
    move-exception v1

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_22

    throw v1
.end method

.method private static stopLocked()V
    .registers 1

    .line 94
    const/4 v0, 0x0

    sput-boolean v0, Lid/analisispasar/ai/McpLocalServer;->running:Z

    .line 95
    sput v0, Lid/analisispasar/ai/McpLocalServer;->port:I

    .line 97
    :try_start_5
    sget-object v0, Lid/analisispasar/ai/McpLocalServer;->server:Ljava/net/ServerSocket;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_c} :catch_d

    .line 99
    :cond_c
    goto :goto_e

    .line 98
    :catch_d
    move-exception v0

    .line 100
    :goto_e
    const/4 v0, 0x0

    sput-object v0, Lid/analisispasar/ai/McpLocalServer;->server:Ljava/net/ServerSocket;

    .line 101
    sput-object v0, Lid/analisispasar/ai/McpLocalServer;->loop:Ljava/lang/Thread;

    .line 102
    return-void
.end method
