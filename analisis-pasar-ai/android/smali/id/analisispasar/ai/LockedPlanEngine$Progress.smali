.class final Lid/analisispasar/ai/LockedPlanEngine$Progress;
.super Ljava/lang/Object;
.source "LockedPlanEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/analisispasar/ai/LockedPlanEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Progress"
.end annotation


# instance fields
.field final notifyTp:I

.field final plan:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lorg/json/JSONObject;I)V
    .registers 3

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    iput-object p1, p0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->plan:Lorg/json/JSONObject;

    .line 167
    iput p2, p0, Lid/analisispasar/ai/LockedPlanEngine$Progress;->notifyTp:I

    .line 168
    return-void
.end method
