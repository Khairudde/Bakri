.class public final Lid/analisispasar/ai/LockedPlanEngine$Tick;
.super Ljava/lang/Object;
.source "LockedPlanEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/analisispasar/ai/LockedPlanEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Tick"
.end annotation


# instance fields
.field public final high:D

.field public final low:D

.field public final now:J

.field public final price:D


# direct methods
.method public constructor <init>(DDDJ)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-wide p1, p0, Lid/analisispasar/ai/LockedPlanEngine$Tick;->price:D

    .line 17
    iput-wide p3, p0, Lid/analisispasar/ai/LockedPlanEngine$Tick;->high:D

    .line 18
    iput-wide p5, p0, Lid/analisispasar/ai/LockedPlanEngine$Tick;->low:D

    .line 19
    iput-wide p7, p0, Lid/analisispasar/ai/LockedPlanEngine$Tick;->now:J

    return-void
.end method
