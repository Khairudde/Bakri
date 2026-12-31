.class public final Lid/analisispasar/ai/SignalEngine$Candle;
.super Ljava/lang/Object;
.source "SignalEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/analisispasar/ai/SignalEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Candle"
.end annotation


# instance fields
.field public final close:D

.field public final high:D

.field public final low:D

.field public final open:D

.field public final time:J


# direct methods
.method public constructor <init>(DDDD)V
    .locals 11

    const-wide/16 v9, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move-wide/from16 v5, p5

    move-wide/from16 v7, p7

    .line 21
    invoke-direct/range {v0 .. v10}, Lid/analisispasar/ai/SignalEngine$Candle;-><init>(DDDDJ)V

    return-void
.end method

.method public constructor <init>(DDDDJ)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-wide p1, p0, Lid/analisispasar/ai/SignalEngine$Candle;->open:D

    .line 26
    iput-wide p3, p0, Lid/analisispasar/ai/SignalEngine$Candle;->high:D

    .line 27
    iput-wide p5, p0, Lid/analisispasar/ai/SignalEngine$Candle;->low:D

    .line 28
    iput-wide p7, p0, Lid/analisispasar/ai/SignalEngine$Candle;->close:D

    .line 29
    iput-wide p9, p0, Lid/analisispasar/ai/SignalEngine$Candle;->time:J

    return-void
.end method
