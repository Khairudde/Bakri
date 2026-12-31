.class final Lid/analisispasar/ai/SignalEngine$Adx;
.super Ljava/lang/Object;
.source "SignalEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/analisispasar/ai/SignalEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Adx"
.end annotation


# instance fields
.field final adx:Ljava/lang/Double;

.field final minusDi:Ljava/lang/Double;

.field final plusDi:Ljava/lang/Double;


# direct methods
.method constructor <init>(Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;)V
    .locals 0

    .line 304
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 305
    iput-object p1, p0, Lid/analisispasar/ai/SignalEngine$Adx;->adx:Ljava/lang/Double;

    .line 306
    iput-object p2, p0, Lid/analisispasar/ai/SignalEngine$Adx;->plusDi:Ljava/lang/Double;

    .line 307
    iput-object p3, p0, Lid/analisispasar/ai/SignalEngine$Adx;->minusDi:Ljava/lang/Double;

    return-void
.end method
