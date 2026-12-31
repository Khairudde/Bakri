.class public final Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;
.super Ljava/lang/Object;
.source "LockedPlanMethodEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/analisispasar/ai/LockedPlanMethodEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Decision"
.end annotation


# instance fields
.field public final entry:D

.field public final entryHigh:D

.field public final entryLow:D

.field public final grade:Ljava/lang/String;

.field public final hold:Z

.field public final orderKind:Ljava/lang/String;

.field public final reason:Ljava/lang/String;

.field public final riskReward:D

.field public final side:Ljava/lang/String;

.field public final stopLoss:D

.field public final takeProfit1:D

.field public final takeProfit2:D

.field public final takeProfit3:D

.field public final triggerPrice:D


# direct methods
.method constructor <init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;DDDDDDDDDLjava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-boolean p1, p0, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->hold:Z

    .line 30
    iput-object p2, p0, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->reason:Ljava/lang/String;

    .line 31
    iput-object p3, p0, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->side:Ljava/lang/String;

    .line 32
    iput-object p4, p0, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->orderKind:Ljava/lang/String;

    .line 33
    iput-wide p5, p0, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->entry:D

    .line 34
    iput-wide p7, p0, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->entryLow:D

    .line 35
    iput-wide p9, p0, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->entryHigh:D

    .line 36
    iput-wide p11, p0, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->triggerPrice:D

    .line 37
    iput-wide p13, p0, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->stopLoss:D

    move-wide p1, p15

    .line 38
    iput-wide p1, p0, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->takeProfit1:D

    move-wide/from16 p1, p17

    .line 39
    iput-wide p1, p0, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->takeProfit2:D

    move-wide/from16 p1, p19

    .line 40
    iput-wide p1, p0, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->takeProfit3:D

    move-wide/from16 p1, p21

    .line 41
    iput-wide p1, p0, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->riskReward:D

    move-object/from16 p1, p23

    .line 42
    iput-object p1, p0, Lid/analisispasar/ai/LockedPlanMethodEngine$Decision;->grade:Ljava/lang/String;

    return-void
.end method
