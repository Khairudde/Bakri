.class final Lid/analisispasar/ai/MarketMonitorStore$ConfigRead;
.super Ljava/lang/Object;
.source "MarketMonitorStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/analisispasar/ai/MarketMonitorStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ConfigRead"
.end annotation


# instance fields
.field final config:Lorg/json/JSONObject;

.field final state:I


# direct methods
.method constructor <init>(ILorg/json/JSONObject;)V
    .locals 0

    .line 376
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 377
    iput p1, p0, Lid/analisispasar/ai/MarketMonitorStore$ConfigRead;->state:I

    .line 378
    iput-object p2, p0, Lid/analisispasar/ai/MarketMonitorStore$ConfigRead;->config:Lorg/json/JSONObject;

    return-void
.end method
