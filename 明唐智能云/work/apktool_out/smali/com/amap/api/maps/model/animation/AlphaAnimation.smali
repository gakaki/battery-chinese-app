.class public Lcom/amap/api/maps/model/animation/AlphaAnimation;
.super Lcom/amap/api/maps/model/animation/Animation;
.source "AlphaAnimation.java"


# instance fields
.field private mFromAlpha:F

.field private mToAlpha:F


# direct methods
.method public constructor <init>(FF)V
    .locals 1

    .line 32
    invoke-direct {p0}, Lcom/amap/api/maps/model/animation/Animation;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput v0, p0, Lcom/amap/api/maps/model/animation/AlphaAnimation;->mFromAlpha:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 21
    iput v0, p0, Lcom/amap/api/maps/model/animation/AlphaAnimation;->mToAlpha:F

    .line 33
    new-instance v0, Lcom/autonavi/amap/mapcore/animation/GLAlphaAnimation;

    invoke-direct {v0, p1, p2}, Lcom/autonavi/amap/mapcore/animation/GLAlphaAnimation;-><init>(FF)V

    iput-object v0, p0, Lcom/amap/api/maps/model/animation/AlphaAnimation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    .line 34
    iput p1, p0, Lcom/amap/api/maps/model/animation/AlphaAnimation;->mFromAlpha:F

    .line 35
    iput p2, p0, Lcom/amap/api/maps/model/animation/AlphaAnimation;->mToAlpha:F

    return-void
.end method


# virtual methods
.method protected getAnimationType()Ljava/lang/String;
    .locals 1

    const-string v0, "AlphaAnimation"

    return-object v0
.end method
