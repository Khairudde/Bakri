.class public final Lid/analisispasar/ai/MarketMonitorTicker;
.super Ljava/lang/Object;
.source "MarketMonitorTicker.java"


# static fields
.field private static final HANDLER:Landroid/os/Handler;

.field private static final TICK:Ljava/lang/Runnable;

.field private static app:Landroid/content/Context;

.field private static started:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 12
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lid/analisispasar/ai/MarketMonitorTicker;->HANDLER:Landroid/os/Handler;

    .line 16
    new-instance v0, Lid/analisispasar/ai/MarketMonitorTicker$1;

    invoke-direct {v0}, Lid/analisispasar/ai/MarketMonitorTicker$1;-><init>()V

    sput-object v0, Lid/analisispasar/ai/MarketMonitorTicker;->TICK:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/content/Context;
    .registers 1

    .line 11
    sget-object v0, Lid/analisispasar/ai/MarketMonitorTicker;->app:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$100()Z
    .registers 1

    .line 11
    sget-boolean v0, Lid/analisispasar/ai/MarketMonitorTicker;->started:Z

    return v0
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .registers 1

    .line 11
    sget-object v0, Lid/analisispasar/ai/MarketMonitorTicker;->HANDLER:Landroid/os/Handler;

    return-object v0
.end method

.method public static declared-synchronized start(Landroid/content/Context;)V
    .registers 5

    const-class v0, Lid/analisispasar/ai/MarketMonitorTicker;

    monitor-enter v0

    .line 41
    if-nez p0, :cond_7

    .line 42
    monitor-exit v0

    return-void

    .line 44
    :cond_7
    :try_start_7
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 45
    if-eqz v1, :cond_e

    move-object p0, v1

    :cond_e
    sput-object p0, Lid/analisispasar/ai/MarketMonitorTicker;->app:Landroid/content/Context;

    .line 46
    sget-boolean p0, Lid/analisispasar/ai/MarketMonitorTicker;->started:Z
    :try_end_12
    .catchall {:try_start_7 .. :try_end_12} :catchall_28

    if-eqz p0, :cond_16

    .line 47
    monitor-exit v0

    return-void

    .line 49
    :cond_16
    const/4 p0, 0x1

    :try_start_17
    sput-boolean p0, Lid/analisispasar/ai/MarketMonitorTicker;->started:Z

    .line 50
    sget-object p0, Lid/analisispasar/ai/MarketMonitorTicker;->HANDLER:Landroid/os/Handler;

    sget-object v1, Lid/analisispasar/ai/MarketMonitorTicker;->TICK:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 51
    const-wide/32 v2, 0x1d4c0

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_26
    .catchall {:try_start_17 .. :try_end_26} :catchall_28

    .line 52
    monitor-exit v0

    return-void

    .line 40
    :catchall_28
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized stop()V
    .registers 3

    const-class v0, Lid/analisispasar/ai/MarketMonitorTicker;

    monitor-enter v0

    .line 55
    const/4 v1, 0x0

    :try_start_4
    sput-boolean v1, Lid/analisispasar/ai/MarketMonitorTicker;->started:Z

    .line 56
    sget-object v1, Lid/analisispasar/ai/MarketMonitorTicker;->HANDLER:Landroid/os/Handler;

    sget-object v2, Lid/analisispasar/ai/MarketMonitorTicker;->TICK:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_f

    .line 57
    monitor-exit v0

    return-void

    .line 54
    :catchall_f
    move-exception v1

    monitor-exit v0

    throw v1
.end method
