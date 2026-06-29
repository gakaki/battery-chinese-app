.class final Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;
.super Lcom/amap/api/col/3sl/me;
.source "MovingPointOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;


# direct methods
.method private constructor <init>(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 467
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;B)V
    .locals 0

    .line 467
    invoke-direct {p0, p1}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;-><init>(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;)V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 471
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->access$102(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;J)J

    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 472
    sget-object v1, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;->b:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    invoke-static {v0, v1}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->access$202(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;)Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 473
    iget-object v0, v0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->exitFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :goto_0
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 474
    iget-object v0, v0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->exitFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    invoke-static {v0}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->access$300(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;)I

    move-result v0

    iget-object v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    invoke-static {v1}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->access$400(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;)Ljava/util/LinkedList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-gt v0, v1, :cond_2

    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 476
    invoke-static {v0}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->access$500(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 477
    iget-object v1, v1, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->exitFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 478
    monitor-exit v0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 480
    invoke-static {v1}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->access$200(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;)Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    move-result-object v1

    sget-object v2, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;->d:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    if-eq v1, v2, :cond_1

    .line 481
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v3, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    invoke-static {v3}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->access$100(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;)J

    move-result-wide v3

    sub-long/2addr v1, v3

    iget-object v3, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 482
    invoke-static {v3, v1, v2}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->access$600(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;J)Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 483
    invoke-static {v2}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->access$700(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;)Lcom/amap/api/maps/model/BasePointOverlay;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/amap/api/maps/model/BasePointOverlay;->setGeoPoint(Lcom/autonavi/amap/mapcore/IPoint;)V

    iget-object v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 484
    sget-object v2, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;->c:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    invoke-static {v1, v2}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->access$202(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;)Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    .line 486
    :cond_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 487
    invoke-static {v0}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->access$800(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 486
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1

    :cond_2
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    .line 489
    sget-object v1, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;->e:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    invoke-static {v0, v1}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->access$202(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;)Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    return-void

    :catchall_1
    move-exception v0

    .line 491
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
