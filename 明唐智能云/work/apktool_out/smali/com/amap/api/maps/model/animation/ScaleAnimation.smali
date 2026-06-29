.class public Lcom/amap/api/maps/model/animation/ScaleAnimation;
.super Lcom/amap/api/maps/model/animation/Animation;
.source "ScaleAnimation.java"


# instance fields
.field private mFromX:F

.field private mFromY:F

.field private mPivotX:F

.field private mPivotY:F

.field private mToX:F

.field private mToY:F


# direct methods
.method public constructor <init>(FFFF)V
    .locals 1

    .line 46
    invoke-direct {p0}, Lcom/amap/api/maps/model/animation/Animation;-><init>()V

    .line 47
    new-instance v0, Lcom/autonavi/amap/mapcore/animation/GLScaleAnimation;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/autonavi/amap/mapcore/animation/GLScaleAnimation;-><init>(FFFF)V

    iput-object v0, p0, Lcom/amap/api/maps/model/animation/ScaleAnimation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    .line 49
    iput p1, p0, Lcom/amap/api/maps/model/animation/ScaleAnimation;->mFromX:F

    .line 50
    iput p2, p0, Lcom/amap/api/maps/model/animation/ScaleAnimation;->mToX:F

    .line 51
    iput p3, p0, Lcom/amap/api/maps/model/animation/ScaleAnimation;->mFromY:F

    .line 52
    iput p4, p0, Lcom/amap/api/maps/model/animation/ScaleAnimation;->mToY:F

    const/4 p1, 0x0

    .line 53
    iput p1, p0, Lcom/amap/api/maps/model/animation/ScaleAnimation;->mPivotX:F

    .line 54
    iput p1, p0, Lcom/amap/api/maps/model/animation/ScaleAnimation;->mPivotY:F

    const/4 p1, 0x1

    .line 57
    invoke-virtual {p0, p1}, Lcom/amap/api/maps/model/animation/ScaleAnimation;->setFillMode(I)V

    return-void
.end method


# virtual methods
.method protected getAnimationType()Ljava/lang/String;
    .locals 1

    const-string v0, "ScaleAnimation"

    return-object v0
.end method
