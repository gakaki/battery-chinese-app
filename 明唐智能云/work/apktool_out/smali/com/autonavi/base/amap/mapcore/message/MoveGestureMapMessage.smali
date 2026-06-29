.class public Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;
.super Lcom/autonavi/base/amap/mapcore/message/AbstractGestureMapMessage;
.source "MoveGestureMapMessage.java"


# static fields
.field private static final M_POOL:Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool<",
            "Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;",
            ">;"
        }
    .end annotation
.end field

.field static newCount:I


# instance fields
.field public touchDeltaX:F

.field public touchDeltaY:F

.field public touchX:I

.field public touchY:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 21
    new-instance v0, Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;

    const/16 v1, 0x400

    invoke-direct {v0, v1}, Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;-><init>(I)V

    sput-object v0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->M_POOL:Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;

    return-void
.end method

.method public constructor <init>(IFF)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lcom/autonavi/base/amap/mapcore/message/AbstractGestureMapMessage;-><init>(I)V

    const/4 p1, 0x0

    .line 13
    iput p1, p0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->touchDeltaX:F

    .line 14
    iput p1, p0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->touchDeltaY:F

    const/4 p1, 0x0

    .line 16
    iput p1, p0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->touchX:I

    .line 17
    iput p1, p0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->touchY:I

    .line 56
    iput p2, p0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->touchDeltaX:F

    .line 57
    iput p3, p0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->touchDeltaY:F

    .line 58
    sget p1, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->newCount:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->newCount:I

    return-void
.end method

.method public static destory()V
    .locals 1

    .line 45
    sget-object v0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->M_POOL:Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;

    invoke-virtual {v0}, Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;->destory()V

    return-void
.end method

.method public static declared-synchronized obtain(IFFFF)Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;
    .locals 2

    const-class v0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;

    monitor-enter v0

    .line 24
    :try_start_0
    sget-object v1, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->M_POOL:Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;

    invoke-virtual {v1}, Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;->acquire()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;

    if-nez v1, :cond_0

    .line 26
    new-instance v1, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;

    invoke-direct {v1, p0, p1, p2}, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;-><init>(IFF)V

    goto :goto_0

    .line 29
    :cond_0
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->reset()V

    .line 30
    invoke-direct {v1, p0, p1, p2}, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->setParams(IFF)V

    :goto_0
    float-to-int p0, p3

    .line 33
    iput p0, v1, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->touchX:I

    float-to-int p0, p4

    .line 34
    iput p0, v1, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->touchY:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private setParams(IFF)V
    .locals 0

    .line 49
    invoke-virtual {p0, p1}, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->setState(I)V

    .line 50
    iput p2, p0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->touchDeltaX:F

    .line 51
    iput p3, p0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->touchDeltaY:F

    return-void
.end method


# virtual methods
.method public getType()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public recycle()V
    .locals 1

    .line 41
    sget-object v0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->M_POOL:Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;

    invoke-virtual {v0, p0}, Lcom/autonavi/ae/gmap/maploader/Pools$SynchronizedPool;->release(Ljava/lang/Object;)Z

    return-void
.end method

.method public runCameraUpdate(Lcom/autonavi/base/ae/gmap/GLMapState;)V
    .locals 8

    .line 69
    iget v0, p0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->touchDeltaX:F

    float-to-int v0, v0

    .line 70
    iget v1, p0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->touchDeltaY:F

    float-to-int v1, v1

    .line 72
    iget v2, p0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->touchX:I

    sub-int/2addr v2, v0

    .line 73
    iget v0, p0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->touchY:I

    sub-int/2addr v0, v1

    .line 74
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v1

    .line 75
    iget v3, p0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->touchX:I

    iget v4, p0, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->touchY:I

    invoke-virtual {p0, p1, v3, v4, v1}, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->win2geo(Lcom/autonavi/base/ae/gmap/GLMapState;IILcom/autonavi/amap/mapcore/IPoint;)V

    .line 76
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v3

    .line 77
    invoke-virtual {p0, p1, v2, v0, v3}, Lcom/autonavi/base/amap/mapcore/message/MoveGestureMapMessage;->win2geo(Lcom/autonavi/base/ae/gmap/GLMapState;IILcom/autonavi/amap/mapcore/IPoint;)V

    .line 79
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v0

    .line 80
    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapGeoCenter(Lcom/autonavi/amap/mapcore/IPoint;)V

    .line 82
    iget v2, v0, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    iget v4, v3, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    iget v5, v1, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    sub-int/2addr v4, v5

    add-int/2addr v2, v4

    int-to-double v4, v2

    iget v2, v0, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    iget v6, v3, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    iget v7, v1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    sub-int/2addr v6, v7

    add-int/2addr v2, v6

    int-to-double v6, v2

    invoke-virtual {p1, v4, v5, v6, v7}, Lcom/autonavi/base/ae/gmap/GLMapState;->setMapGeoCenter(DD)V

    .line 83
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapState;->recalculate()V

    .line 84
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    .line 86
    invoke-virtual {v1}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    .line 87
    invoke-virtual {v3}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    return-void
.end method
