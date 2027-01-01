.class Lid/analisispasar/ai/McpLocalServer$1;
.super Ljava/lang/Object;
.source "McpLocalServer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/analisispasar/ai/McpLocalServer;->start(Landroid/content/Context;)Lorg/json/JSONObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 42
    # invokes: Lid/analisispasar/ai/McpLocalServer;->serve()V
    invoke-static {}, Lid/analisispasar/ai/McpLocalServer;->access$000()V

    .line 43
    return-void
.end method
