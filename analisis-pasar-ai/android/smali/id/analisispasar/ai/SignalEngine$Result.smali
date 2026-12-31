.class public final Lid/analisispasar/ai/SignalEngine$Result;
.super Ljava/lang/Object;
.source "SignalEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/analisispasar/ai/SignalEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public final bias:Ljava/lang/String;

.field public final entry:D

.field public final orderKind:Ljava/lang/String;

.field public final price:D

.field public final reason:Ljava/lang/String;

.field public final riskReward:D

.field public final stopLoss:D

.field public final takeProfit1:D


# direct methods
.method public constructor <init>(Ljava/lang/String;DDDDDLjava/lang/String;)V
    .locals 14

    move-object v13, p1

    move-object v0, p0

    move-object v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-wide/from16 v6, p6

    move-wide/from16 v8, p8

    move-wide/from16 v10, p10

    move-object/from16 v12, p12

    .line 44
    invoke-direct/range {v0 .. v13}, Lid/analisispasar/ai/SignalEngine$Result;-><init>(Ljava/lang/String;DDDDDLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;DDDDDLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lid/analisispasar/ai/SignalEngine$Result;->bias:Ljava/lang/String;

    .line 49
    iput-wide p2, p0, Lid/analisispasar/ai/SignalEngine$Result;->price:D

    .line 50
    iput-wide p4, p0, Lid/analisispasar/ai/SignalEngine$Result;->entry:D

    .line 51
    iput-wide p6, p0, Lid/analisispasar/ai/SignalEngine$Result;->stopLoss:D

    .line 52
    iput-wide p8, p0, Lid/analisispasar/ai/SignalEngine$Result;->takeProfit1:D

    .line 53
    iput-wide p10, p0, Lid/analisispasar/ai/SignalEngine$Result;->riskReward:D

    .line 54
    iput-object p12, p0, Lid/analisispasar/ai/SignalEngine$Result;->reason:Ljava/lang/String;

    .line 55
    iput-object p13, p0, Lid/analisispasar/ai/SignalEngine$Result;->orderKind:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public actionable()Z
    .locals 2

    .line 59
    const-string v0, "BUY"

    iget-object v1, p0, Lid/analisispasar/ai/SignalEngine$Result;->bias:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "STRONG BUY"

    iget-object v1, p0, Lid/analisispasar/ai/SignalEngine$Result;->bias:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "SELL"

    iget-object v1, p0, Lid/analisispasar/ai/SignalEngine$Result;->bias:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "STRONG SELL"

    iget-object v1, p0, Lid/analisispasar/ai/SignalEngine$Result;->bias:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method
