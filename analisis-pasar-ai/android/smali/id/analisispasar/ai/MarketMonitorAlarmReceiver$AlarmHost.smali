.class public interface abstract Lid/analisispasar/ai/MarketMonitorAlarmReceiver$AlarmHost;
.super Ljava/lang/Object;
.source "MarketMonitorAlarmReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/analisispasar/ai/MarketMonitorAlarmReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "AlarmHost"
.end annotation


# virtual methods
.method public abstract cancel()V
.end method

.method public abstract scan()V
.end method

.method public abstract scheduleNext()V
.end method

.method public abstract shouldCancel()Z
.end method

.method public abstract shouldKeep()Z
.end method

.method public abstract startService()V
.end method
