.class public Lcom/amap/api/maps/InfoWindowAnimationManager;
.super Ljava/lang/Object;
.source "InfoWindowAnimationManager.java"


# instance fields
.field a:Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;


# direct methods
.method public constructor <init>(Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/amap/api/maps/InfoWindowAnimationManager;->a:Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;

    return-void
.end method


# virtual methods
.method public setInfoWindowAnimation(Lcom/amap/api/maps/model/animation/Animation;Lcom/amap/api/maps/model/animation/Animation$AnimationListener;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/InfoWindowAnimationManager;->a:Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;

    .line 32
    invoke-interface {v0, p1, p2}, Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;->setInfoWindowAnimation(Lcom/amap/api/maps/model/animation/Animation;Lcom/amap/api/maps/model/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public setInfoWindowAppearAnimation(Lcom/amap/api/maps/model/animation/Animation;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/InfoWindowAnimationManager;->a:Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;

    .line 41
    invoke-interface {v0, p1}, Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;->setInfoWindowAppearAnimation(Lcom/amap/api/maps/model/animation/Animation;)V

    return-void
.end method

.method public setInfoWindowBackColor(I)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/InfoWindowAnimationManager;->a:Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;

    .line 50
    invoke-interface {v0, p1}, Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;->setInfoWindowBackColor(I)V

    return-void
.end method

.method public setInfoWindowBackEnable(Z)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/InfoWindowAnimationManager;->a:Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;

    .line 59
    invoke-interface {v0, p1}, Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;->setInfoWindowBackEnable(Z)V

    return-void
.end method

.method public setInfoWindowBackScale(FF)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/InfoWindowAnimationManager;->a:Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;

    .line 69
    invoke-interface {v0, p1, p2}, Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;->setInfoWindowBackScale(FF)V

    return-void
.end method

.method public setInfoWindowDisappearAnimation(Lcom/amap/api/maps/model/animation/Animation;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/InfoWindowAnimationManager;->a:Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;

    .line 78
    invoke-interface {v0, p1}, Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;->setInfoWindowDisappearAnimation(Lcom/amap/api/maps/model/animation/Animation;)V

    return-void
.end method

.method public setInfoWindowMovingAnimation(Lcom/amap/api/maps/model/animation/Animation;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/InfoWindowAnimationManager;->a:Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;

    .line 87
    invoke-interface {v0, p1}, Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;->setInfoWindowMovingAnimation(Lcom/amap/api/maps/model/animation/Animation;)V

    return-void
.end method

.method public startAnimation()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/InfoWindowAnimationManager;->a:Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;

    .line 94
    invoke-interface {v0}, Lcom/autonavi/amap/mapcore/interfaces/IInfoWindowManager;->startAnimation()V

    return-void
.end method
