.class public Lio/dcloud/sdk/poly/base/utils/d;
.super Ljava/lang/Object;


# static fields
.field private static volatile a:Landroid/os/HandlerThread;

.field private static volatile b:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "dcloud_thread"

    const/16 v2, -0x13

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/dcloud/sdk/poly/base/utils/d;->a:Landroid/os/HandlerThread;

    sget-object v0, Lio/dcloud/sdk/poly/base/utils/d;->a:Landroid/os/HandlerThread;

    .line 21
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 22
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Lio/dcloud/sdk/poly/base/utils/d;->a:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lio/dcloud/sdk/poly/base/utils/d;->b:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Landroid/os/Handler;
    .locals 4

    sget-object v0, Lio/dcloud/sdk/poly/base/utils/d;->a:Landroid/os/HandlerThread;

    if-eqz v0, :cond_0

    sget-object v0, Lio/dcloud/sdk/poly/base/utils/d;->a:Landroid/os/HandlerThread;

    .line 1
    invoke-virtual {v0}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_3

    :cond_0
    const-class v0, Lio/dcloud/sdk/poly/base/utils/d;

    .line 2
    monitor-enter v0

    :try_start_0
    sget-object v1, Lio/dcloud/sdk/poly/base/utils/d;->a:Landroid/os/HandlerThread;

    if-eqz v1, :cond_1

    sget-object v1, Lio/dcloud/sdk/poly/base/utils/d;->a:Landroid/os/HandlerThread;

    .line 3
    invoke-virtual {v1}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v1

    if-nez v1, :cond_2

    .line 4
    :cond_1
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "dcloud_thread"

    const/16 v3, -0x13

    invoke-direct {v1, v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lio/dcloud/sdk/poly/base/utils/d;->a:Landroid/os/HandlerThread;

    sget-object v1, Lio/dcloud/sdk/poly/base/utils/d;->a:Landroid/os/HandlerThread;

    .line 5
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 6
    new-instance v1, Landroid/os/Handler;

    sget-object v2, Lio/dcloud/sdk/poly/base/utils/d;->a:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lio/dcloud/sdk/poly/base/utils/d;->b:Landroid/os/Handler;

    .line 8
    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    sget-object v0, Lio/dcloud/sdk/poly/base/utils/d;->b:Landroid/os/Handler;

    return-object v0

    :catchall_0
    move-exception v1

    .line 11
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
