.class final Lid/analisispasar/ai/McpCoinAssist$Session;
.super Ljava/lang/Object;
.source "McpCoinAssist.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/analisispasar/ai/McpCoinAssist;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Session"
.end annotation


# instance fields
.field id:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 1005
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1006
    const-string v0, ""

    iput-object v0, p0, Lid/analisispasar/ai/McpCoinAssist$Session;->id:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lid/analisispasar/ai/McpCoinAssist$1;)V
    .registers 2

    .line 1005
    invoke-direct {p0}, Lid/analisispasar/ai/McpCoinAssist$Session;-><init>()V

    return-void
.end method
