.class public Lid/analisispasar/ai/McpServerPlugin;
.super Lcom/getcapacitor/Plugin;
.source "McpServerPlugin.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "McpServer"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    return-void
.end method

.method private static toJs(Lorg/json/JSONObject;)Lcom/getcapacitor/JSObject;
    .registers 5

    .line 41
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 42
    if-nez p0, :cond_8

    return-object v0

    .line 43
    :cond_8
    const-string v1, "aktif"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v0, v1, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 44
    const-string v1, "port"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 45
    const-string v1, ""

    const-string v2, "url"

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v2, p0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 46
    return-object v0
.end method


# virtual methods
.method public buat(Lcom/getcapacitor/PluginCall;)V
    .registers 4
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 15
    :try_start_0
    invoke-virtual {p0}, Lid/analisispasar/ai/McpServerPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lid/analisispasar/ai/McpLocalServer;->start(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    .line 16
    invoke-static {v0}, Lid/analisispasar/ai/McpServerPlugin;->toJs(Lorg/json/JSONObject;)Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    .line 19
    goto :goto_21

    .line 17
    :catch_10
    move-exception v0

    .line 18
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1a

    const-string v0, "MCP server aplikasi gagal dibuat."

    goto :goto_1e

    :cond_1a
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_1e
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 20
    :goto_21
    return-void
.end method

.method public hentikan(Lcom/getcapacitor/PluginCall;)V
    .registers 4
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 34
    :try_start_0
    invoke-static {}, Lid/analisispasar/ai/McpLocalServer;->stop()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lid/analisispasar/ai/McpServerPlugin;->toJs(Lorg/json/JSONObject;)Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_b} :catch_c

    .line 37
    goto :goto_1d

    .line 35
    :catch_c
    move-exception v0

    .line 36
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_16

    const-string v0, "MCP server aplikasi gagal dimatikan."

    goto :goto_1a

    :cond_16
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_1a
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 38
    :goto_1d
    return-void
.end method

.method public status(Lcom/getcapacitor/PluginCall;)V
    .registers 4
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 25
    :try_start_0
    invoke-static {}, Lid/analisispasar/ai/McpLocalServer;->status()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lid/analisispasar/ai/McpServerPlugin;->toJs(Lorg/json/JSONObject;)Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_b} :catch_c

    .line 28
    goto :goto_1d

    .line 26
    :catch_c
    move-exception v0

    .line 27
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_16

    const-string v0, "Status MCP server tidak terbaca."

    goto :goto_1a

    :cond_16
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_1a
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 29
    :goto_1d
    return-void
.end method
