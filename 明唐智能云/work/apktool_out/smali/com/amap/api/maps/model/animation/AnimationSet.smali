.class public Lcom/amap/api/maps/model/animation/AnimationSet;
.super Lcom/amap/api/maps/model/animation/Animation;
.source "AnimationSet.java"


# instance fields
.field private mAnimations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/animation/Animation;",
            ">;"
        }
    .end annotation
.end field

.field private shareInterpolator:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 1

    .line 29
    invoke-direct {p0}, Lcom/amap/api/maps/model/animation/Animation;-><init>()V

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/animation/AnimationSet;->mAnimations:Ljava/util/List;

    const/4 v0, 0x0

    .line 25
    iput-boolean v0, p0, Lcom/amap/api/maps/model/animation/AnimationSet;->shareInterpolator:Z

    .line 30
    new-instance v0, Lcom/autonavi/amap/mapcore/animation/GLAnimationSet;

    invoke-direct {v0, p1}, Lcom/autonavi/amap/mapcore/animation/GLAnimationSet;-><init>(Z)V

    iput-object v0, p0, Lcom/amap/api/maps/model/animation/AnimationSet;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    .line 31
    iput-boolean p1, p0, Lcom/amap/api/maps/model/animation/AnimationSet;->shareInterpolator:Z

    return-void
.end method


# virtual methods
.method public addAnimation(Lcom/amap/api/maps/model/animation/Animation;)V
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/amap/api/maps/model/animation/AnimationSet;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    check-cast v0, Lcom/autonavi/amap/mapcore/animation/GLAnimationSet;

    invoke-virtual {v0, p1}, Lcom/autonavi/amap/mapcore/animation/GLAnimationSet;->addAnimation(Lcom/amap/api/maps/model/animation/Animation;)V

    .line 41
    iget-object v0, p0, Lcom/amap/api/maps/model/animation/AnimationSet;->mAnimations:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public cleanAnimation()V
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/amap/api/maps/model/animation/AnimationSet;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    check-cast v0, Lcom/autonavi/amap/mapcore/animation/GLAnimationSet;

    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/animation/GLAnimationSet;->cleanAnimation()V

    .line 50
    iget-object v0, p0, Lcom/amap/api/maps/model/animation/AnimationSet;->mAnimations:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method protected getAnimationType()Ljava/lang/String;
    .locals 1

    const-string v0, "AnimationSet"

    return-object v0
.end method
