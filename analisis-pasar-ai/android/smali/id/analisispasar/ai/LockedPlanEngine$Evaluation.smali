.class public final Lid/analisispasar/ai/LockedPlanEngine$Evaluation;
.super Ljava/lang/Object;
.source "LockedPlanEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/analisispasar/ai/LockedPlanEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Evaluation"
.end annotation


# instance fields
.field public final activated:Z

.field public final finished:Ljava/lang/String;

.field public final notifyActivation:Z

.field public final notifyTp:I

.field public final plan:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;ZLjava/lang/String;Z)V
    .registers 11

    .line 37
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;-><init>(Lorg/json/JSONObject;ZLjava/lang/String;ZI)V

    .line 38
    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;ZLjava/lang/String;ZI)V
    .registers 6

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;->plan:Lorg/json/JSONObject;

    .line 42
    iput-boolean p2, p0, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;->activated:Z

    .line 43
    iput-object p3, p0, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;->finished:Ljava/lang/String;

    .line 44
    iput-boolean p4, p0, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;->notifyActivation:Z

    .line 45
    iput p5, p0, Lid/analisispasar/ai/LockedPlanEngine$Evaluation;->notifyTp:I

    .line 46
    return-void
.end method
