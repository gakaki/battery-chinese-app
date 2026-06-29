.class public Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;
.super Ljava/lang/Object;
.source "MovingPointOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;,
        Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$MoveListener;,
        Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;
    }
.end annotation


# instance fields
.field private STATUS:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

.field private baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

.field private duration:J

.field private eachDistance:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field exitFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private index:I

.field private mAMap:Lcom/amap/api/maps/AMap;

.field private mAnimationBeginTime:J

.field private mLock:Ljava/lang/Object;

.field private mStepDuration:J

.field private mThreadPools:Lcom/amap/api/col/3l/jd;

.field private moveListener:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$MoveListener;

.field private pauseMillis:J

.field private points:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;"
        }
    .end annotation
.end field

.field private remainDistance:D

.field private totalDistance:D

.field private useDefaultDescriptor:Z


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/AMap;Lcom/amap/api/maps/model/BasePointOverlay;)V
    .locals 2

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x2710

    .line 30
    iput-wide v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->duration:J

    const-wide/16 v0, 0x14

    .line 31
    iput-wide v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mStepDuration:J

    .line 36
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->points:Ljava/util/LinkedList;

    .line 40
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->eachDistance:Ljava/util/LinkedList;

    const-wide/16 v0, 0x0

    .line 41
    iput-wide v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->totalDistance:D

    .line 42
    iput-wide v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->remainDistance:D

    .line 44
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 49
    iput-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

    const/4 v0, 0x0

    .line 55
    iput v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->index:I

    .line 57
    iput-boolean v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->useDefaultDescriptor:Z

    .line 59
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->exitFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 89
    sget-object v0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    iput-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->STATUS:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    .line 98
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mAnimationBeginTime:J

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 125
    :cond_0
    iput-object p1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    const-string p1, "AMapMoveSmoothThread"

    .line 126
    invoke-static {p1}, Lcom/amap/api/col/3l/dw;->a(Ljava/lang/String;)Lcom/amap/api/col/3l/jd;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mThreadPools:Lcom/amap/api/col/3l/jd;

    .line 127
    iput-object p2, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic access$100(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;)J
    .locals 2

    .line 24
    iget-wide v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mAnimationBeginTime:J

    return-wide v0
.end method

.method static synthetic access$102(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;J)J
    .locals 0

    .line 24
    iput-wide p1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mAnimationBeginTime:J

    return-wide p1
.end method

.method static synthetic access$200(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;)Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->STATUS:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    return-object p0
.end method

.method static synthetic access$202(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;)Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->STATUS:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    return-object p1
.end method

.method static synthetic access$300(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;)I
    .locals 0

    .line 24
    iget p0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->index:I

    return p0
.end method

.method static synthetic access$400(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;)Ljava/util/LinkedList;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->points:Ljava/util/LinkedList;

    return-object p0
.end method

.method static synthetic access$500(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;)Ljava/lang/Object;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$600(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;J)Lcom/autonavi/amap/mapcore/IPoint;
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->getCurPosition(J)Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;)Lcom/amap/api/maps/model/BasePointOverlay;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

    return-object p0
.end method

.method static synthetic access$800(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;)J
    .locals 2

    .line 24
    iget-wide v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mStepDuration:J

    return-wide v0
.end method

.method private getCurPosition(J)Lcom/autonavi/amap/mapcore/IPoint;
    .locals 10

    .line 233
    iget-wide v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->duration:J

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    cmp-long v6, p1, v0

    if-lez v6, :cond_1

    .line 234
    iget-object p1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->exitFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 235
    new-instance p1, Lcom/autonavi/amap/mapcore/IPoint;

    invoke-direct {p1}, Lcom/autonavi/amap/mapcore/IPoint;-><init>()V

    .line 236
    iget-object p2, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->points:Ljava/util/LinkedList;

    invoke-virtual {p2}, Ljava/util/LinkedList;->size()I

    move-result p2

    sub-int/2addr p2, v5

    iput p2, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->index:I

    .line 237
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->points:Ljava/util/LinkedList;

    invoke-virtual {v0, p2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/amap/api/maps/model/LatLng;

    .line 238
    iget v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->index:I

    sub-int/2addr v0, v5

    iput v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->index:I

    .line 239
    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->index:I

    .line 240
    iput-wide v2, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->remainDistance:D

    .line 241
    iget-wide v0, p2, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-wide v2, p2, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v0, v1, v2, v3, p1}, Lcom/autonavi/amap/mapcore/MapProjection;->lonlat2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    .line 242
    iget-object p2, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->moveListener:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$MoveListener;

    if-eqz p2, :cond_0

    .line 243
    iget-wide v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->remainDistance:D

    invoke-interface {p2, v0, v1}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$MoveListener;->move(D)V

    :cond_0
    return-object p1

    :cond_1
    long-to-double p1, p1

    .line 248
    iget-wide v6, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->totalDistance:D

    mul-double p1, p1, v6

    long-to-double v0, v0

    div-double/2addr p1, v0

    sub-double/2addr v6, p1

    .line 249
    iput-wide v6, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->remainDistance:D

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    const/4 v6, 0x0

    .line 252
    :goto_0
    iget-object v7, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->eachDistance:Ljava/util/LinkedList;

    invoke-virtual {v7}, Ljava/util/LinkedList;->size()I

    move-result v7

    if-ge v6, v7, :cond_4

    .line 253
    iget-object v7, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->eachDistance:Ljava/util/LinkedList;

    invoke-virtual {v7, v6}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Double;

    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    cmpl-double v9, p1, v7

    if-lez v9, :cond_2

    sub-double/2addr p1, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    cmpl-double v4, v7, v2

    if-lez v4, :cond_3

    div-double v0, p1, v7

    :cond_3
    move v4, v6

    .line 265
    :cond_4
    iget p1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->index:I

    if-eq v4, p1, :cond_5

    .line 266
    iget-object p1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->moveListener:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$MoveListener;

    if-eqz p1, :cond_5

    .line 267
    iget-wide v2, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->remainDistance:D

    invoke-interface {p1, v2, v3}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$MoveListener;->move(D)V

    .line 271
    :cond_5
    iput v4, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->index:I

    .line 272
    iget-object p1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->points:Ljava/util/LinkedList;

    invoke-virtual {p1, v4}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/LatLng;

    .line 273
    iget-object p2, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->points:Ljava/util/LinkedList;

    add-int/2addr v4, v5

    invoke-virtual {p2, v4}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/amap/api/maps/model/LatLng;

    .line 275
    new-instance v2, Lcom/autonavi/amap/mapcore/IPoint;

    invoke-direct {v2}, Lcom/autonavi/amap/mapcore/IPoint;-><init>()V

    .line 276
    iget-wide v3, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-wide v5, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v3, v4, v5, v6, v2}, Lcom/autonavi/amap/mapcore/MapProjection;->lonlat2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    .line 278
    new-instance v3, Lcom/autonavi/amap/mapcore/IPoint;

    invoke-direct {v3}, Lcom/autonavi/amap/mapcore/IPoint;-><init>()V

    .line 279
    iget-wide v4, p2, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-wide v6, p2, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v4, v5, v6, v7, v3}, Lcom/autonavi/amap/mapcore/MapProjection;->lonlat2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    .line 281
    iget v4, v3, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    iget v5, v2, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    sub-int/2addr v4, v5

    .line 282
    iget v5, v3, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    iget v6, v2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    sub-int/2addr v5, v6

    .line 284
    invoke-static {p1, p2}, Lcom/amap/api/maps/AMapUtils;->calculateLineDistance(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_6

    .line 287
    invoke-direct {p0, v2, v3}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->getRotate(Lcom/autonavi/amap/mapcore/IPoint;Lcom/autonavi/amap/mapcore/IPoint;)F

    move-result p1

    .line 288
    iget-object p2, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    if-eqz p2, :cond_6

    .line 289
    invoke-virtual {p2}, Lcom/amap/api/maps/AMap;->getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object p2

    if-eqz p2, :cond_6

    .line 291
    iget-object v3, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

    const/high16 v6, 0x43b40000    # 360.0f

    sub-float/2addr v6, p1

    iget p1, p2, Lcom/amap/api/maps/model/CameraPosition;->bearing:F

    add-float/2addr v6, p1

    invoke-virtual {v3, v6}, Lcom/amap/api/maps/model/BasePointOverlay;->setRotateAngle(F)V

    .line 297
    :cond_6
    new-instance p1, Lcom/autonavi/amap/mapcore/IPoint;

    iget p2, v2, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-double v6, p2

    int-to-double v3, v4

    mul-double v3, v3, v0

    add-double/2addr v6, v3

    double-to-int p2, v6

    iget v2, v2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-double v2, v2

    int-to-double v4, v5

    mul-double v4, v4, v0

    add-double/2addr v2, v4

    double-to-int v0, v2

    invoke-direct {p1, p2, v0}, Lcom/autonavi/amap/mapcore/IPoint;-><init>(II)V

    return-object p1
.end method

.method private getRotate(Lcom/autonavi/amap/mapcore/IPoint;Lcom/autonavi/amap/mapcore/IPoint;)F
    .locals 6

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 313
    :cond_0
    iget v0, p2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-double v0, v0

    .line 314
    iget v2, p1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-double v2, v2

    .line 315
    iget p1, p1, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-double v4, p1

    .line 316
    iget p1, p2, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-double p1, p1

    sub-double/2addr p1, v4

    sub-double/2addr v2, v0

    .line 318
    invoke-static {p1, p2, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p1

    const-wide v0, 0x400921fb54442d18L    # Math.PI

    div-double/2addr p1, v0

    const-wide v0, 0x4066800000000000L    # 180.0

    mul-double p1, p1, v0

    double-to-float p1, p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method private reset()V
    .locals 5

    .line 180
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->STATUS:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    sget-object v1, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;->c:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->STATUS:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    sget-object v1, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;->d:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    if-ne v0, v1, :cond_1

    .line 181
    :cond_0
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->exitFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 182
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mThreadPools:Lcom/amap/api/col/3l/jd;

    iget-wide v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mStepDuration:J

    const-wide/16 v3, 0x14

    add-long/2addr v1, v3

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lcom/amap/api/col/3l/jd;->a(JLjava/util/concurrent/TimeUnit;)V

    .line 183
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/BasePointOverlay;->setAnimation(Lcom/amap/api/maps/model/animation/Animation;)V

    .line 184
    sget-object v0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    iput-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->STATUS:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception v0

    .line 187
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 2

    .line 378
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->removeMarker()V

    .line 379
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mThreadPools:Lcom/amap/api/col/3l/jd;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/jd;->e()V

    .line 380
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 381
    :try_start_1
    iget-object v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->points:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    .line 382
    iget-object v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->eachDistance:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    .line 383
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    .line 385
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public getIndex()I
    .locals 1

    .line 367
    iget v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->index:I

    return v0
.end method

.method public getObject()Lcom/amap/api/maps/model/BasePointOverlay;
    .locals 1

    .line 343
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

    return-object v0
.end method

.method public getPosition()Lcom/amap/api/maps/model/LatLng;
    .locals 1

    .line 353
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v0, :cond_0

    .line 354
    invoke-virtual {v0}, Lcom/amap/api/maps/model/BasePointOverlay;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public removeMarker()V
    .locals 1

    .line 394
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->reset()V

    .line 395
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v0, :cond_0

    .line 396
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/BasePointOverlay;->remove()V

    const/4 v0, 0x0

    .line 397
    iput-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

    .line 399
    :cond_0
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->points:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 400
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->eachDistance:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 402
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public resetIndex()V
    .locals 1

    const/4 v0, 0x0

    .line 193
    iput v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->index:I

    return-void
.end method

.method public setMoveListener(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$MoveListener;)V
    .locals 0

    .line 463
    iput-object p1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->moveListener:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$MoveListener;

    return-void
.end method

.method public setPoints(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)V"
        }
    .end annotation

    .line 138
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_4

    .line 143
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    goto/16 :goto_3

    .line 146
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->stopMove()V

    .line 147
    iget-object v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->points:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    .line 148
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/LatLng;

    if-eqz v1, :cond_1

    .line 150
    iget-object v2, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->points:Ljava/util/LinkedList;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 154
    :cond_2
    iget-object p1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->eachDistance:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->clear()V

    const-wide/16 v1, 0x0

    .line 155
    iput-wide v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->totalDistance:D

    const/4 p1, 0x0

    const/4 v1, 0x0

    .line 158
    :goto_1
    iget-object v2, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->points:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_3

    .line 159
    iget-object v2, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->points:Ljava/util/LinkedList;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/model/LatLng;

    iget-object v3, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->points:Ljava/util/LinkedList;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v3, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/maps/model/LatLng;

    invoke-static {v2, v3}, Lcom/amap/api/maps/AMapUtils;->calculateLineDistance(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)F

    move-result v2

    float-to-double v2, v2

    .line 160
    iget-object v4, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->eachDistance:Ljava/util/LinkedList;

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 161
    iget-wide v4, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->totalDistance:D

    add-double/2addr v4, v2

    iput-wide v4, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->totalDistance:D

    goto :goto_1

    .line 163
    :cond_3
    iget-wide v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->totalDistance:D

    iput-wide v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->remainDistance:D

    .line 165
    iget-object v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->points:Ljava/util/LinkedList;

    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/LatLng;

    .line 166
    iget-object v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-virtual {v1, p1}, Lcom/amap/api/maps/model/BasePointOverlay;->setPosition(Lcom/amap/api/maps/model/LatLng;)V

    .line 167
    invoke-direct {p0}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->reset()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    .line 169
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 171
    :goto_2
    monitor-exit v0

    return-void

    .line 144
    :cond_4
    :goto_3
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p1

    .line 171
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p1
.end method

.method public setPosition(Lcom/amap/api/maps/model/LatLng;)V
    .locals 1

    .line 411
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v0, :cond_0

    .line 412
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/BasePointOverlay;->setPosition(Lcom/amap/api/maps/model/LatLng;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    .line 415
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public setRotate(F)V
    .locals 3

    .line 427
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v0, :cond_0

    .line 428
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    if-eqz v0, :cond_0

    .line 429
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0}, Lcom/amap/api/maps/AMap;->getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 431
    iget-object v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

    const/high16 v2, 0x43b40000    # 360.0f

    sub-float/2addr v2, p1

    iget p1, v0, Lcom/amap/api/maps/model/CameraPosition;->bearing:F

    add-float/2addr v2, p1

    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/BasePointOverlay;->setRotateAngle(F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    .line 436
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public setTotalDuration(I)V
    .locals 2

    mul-int/lit16 p1, p1, 0x3e8

    int-to-long v0, p1

    .line 203
    iput-wide v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->duration:J

    return-void
.end method

.method public setVisible(Z)V
    .locals 1

    .line 448
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v0, :cond_0

    .line 449
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->baseOverlay:Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/BasePointOverlay;->setVisible(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    .line 452
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public startSmoothMove()V
    .locals 4

    .line 212
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->STATUS:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    sget-object v1, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;->d:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    if-ne v0, v1, :cond_0

    .line 213
    sget-object v0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;->c:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    iput-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->STATUS:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    .line 214
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->pauseMillis:J

    sub-long/2addr v0, v2

    .line 215
    iget-wide v2, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mAnimationBeginTime:J

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mAnimationBeginTime:J

    return-void

    .line 218
    :cond_0
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->STATUS:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    sget-object v1, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;->a:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->STATUS:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    sget-object v1, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;->e:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    if-ne v0, v1, :cond_3

    .line 219
    :cond_1
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->points:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-gtz v0, :cond_2

    return-void

    :cond_2
    const/4 v0, 0x0

    .line 222
    iput v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->index:I

    .line 224
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mThreadPools:Lcom/amap/api/col/3l/jd;

    new-instance v2, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;

    invoke-direct {v2, p0, v0}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$b;-><init>(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;B)V

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3l/jd;->a(Lcom/amap/api/col/3l/je;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 226
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    return-void
.end method

.method public stopMove()V
    .locals 3

    .line 328
    iget-object v0, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 329
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->STATUS:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    sget-object v2, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;->c:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    if-ne v1, v2, :cond_0

    .line 330
    sget-object v1, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;->d:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    iput-object v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->STATUS:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$a;

    .line 331
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->pauseMillis:J

    .line 333
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
