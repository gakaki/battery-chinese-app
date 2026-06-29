.class public Lcom/amap/api/maps/model/animation/EmergeAnimation;
.super Lcom/amap/api/maps/model/animation/Animation;
.source "EmergeAnimation.java"


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/model/LatLng;)V
    .locals 1

    .line 15
    invoke-direct {p0}, Lcom/amap/api/maps/model/animation/Animation;-><init>()V

    .line 16
    new-instance v0, Lcom/autonavi/amap/mapcore/animation/GLEmergeAnimation;

    invoke-direct {v0, p1}, Lcom/autonavi/amap/mapcore/animation/GLEmergeAnimation;-><init>(Lcom/amap/api/maps/model/LatLng;)V

    iput-object v0, p0, Lcom/amap/api/maps/model/animation/EmergeAnimation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    return-void
.end method


# virtual methods
.method protected getAnimationType()Ljava/lang/String;
    .locals 1

    const-string v0, "EmergeAnimation"

    return-object v0
.end method
