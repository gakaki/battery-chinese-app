.class public Lcom/amap/api/maps/model/animation/RotateAnimation;
.super Lcom/amap/api/maps/model/animation/Animation;
.source "RotateAnimation.java"


# instance fields
.field private mFromDegrees:F

.field private mToDegrees:F


# direct methods
.method public constructor <init>(FF)V
    .locals 7

    .line 41
    invoke-direct {p0}, Lcom/amap/api/maps/model/animation/Animation;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput v0, p0, Lcom/amap/api/maps/model/animation/RotateAnimation;->mFromDegrees:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 21
    iput v0, p0, Lcom/amap/api/maps/model/animation/RotateAnimation;->mToDegrees:F

    .line 42
    new-instance v0, Lcom/autonavi/amap/mapcore/animation/GLRotateAnimation;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v0

    move v2, p1

    move v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/autonavi/amap/mapcore/animation/GLRotateAnimation;-><init>(FFFFF)V

    iput-object v0, p0, Lcom/amap/api/maps/model/animation/RotateAnimation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    .line 43
    iput p1, p0, Lcom/amap/api/maps/model/animation/RotateAnimation;->mFromDegrees:F

    .line 44
    iput p2, p0, Lcom/amap/api/maps/model/animation/RotateAnimation;->mToDegrees:F

    return-void
.end method

.method public constructor <init>(FFFFF)V
    .locals 7

    .line 28
    invoke-direct {p0}, Lcom/amap/api/maps/model/animation/Animation;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput v0, p0, Lcom/amap/api/maps/model/animation/RotateAnimation;->mFromDegrees:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 21
    iput v0, p0, Lcom/amap/api/maps/model/animation/RotateAnimation;->mToDegrees:F

    .line 29
    new-instance v0, Lcom/autonavi/amap/mapcore/animation/GLRotateAnimation;

    move-object v1, v0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/autonavi/amap/mapcore/animation/GLRotateAnimation;-><init>(FFFFF)V

    iput-object v0, p0, Lcom/amap/api/maps/model/animation/RotateAnimation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    .line 30
    iput p1, p0, Lcom/amap/api/maps/model/animation/RotateAnimation;->mFromDegrees:F

    .line 31
    iput p2, p0, Lcom/amap/api/maps/model/animation/RotateAnimation;->mToDegrees:F

    return-void
.end method


# virtual methods
.method protected getAnimationType()Ljava/lang/String;
    .locals 1

    const-string v0, "RotateAnimation"

    return-object v0
.end method
