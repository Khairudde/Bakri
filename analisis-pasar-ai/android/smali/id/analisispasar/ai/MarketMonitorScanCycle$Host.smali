.class public interface abstract Lid/analisispasar/ai/MarketMonitorScanCycle$Host;
.super Ljava/lang/Object;
.source "MarketMonitorScanCycle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/analisispasar/ai/MarketMonitorScanCycle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Host"
.end annotation


# virtual methods
.method public abstract acquireWakeLock()V
.end method

.method public abstract releaseWakeLock()V
.end method

.method public abstract reschedule()V
.end method

.method public abstract scan()V
.end method

.method public abstract wakeLockHeld()Z
.end method
