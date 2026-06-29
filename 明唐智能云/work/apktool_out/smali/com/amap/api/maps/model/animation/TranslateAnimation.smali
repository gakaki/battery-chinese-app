.class public Lcom/amap/api/maps/model/animation/TranslateAnimation;
.super Lcom/amap/api/maps/model/animation/Animation;
.source "TranslateAnimation.java"


# instance fields
.field private x:D

.field private y:D


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/model/LatLng;)V
    .locals 2

    .line 32
    invoke-direct {p0}, Lcom/amap/api/maps/model/animation/Animation;-><init>()V

    .line 33
    new-instance v0, Lcom/autonavi/amap/mapcore/animation/GLTranslateAnimation;

    invoke-direct {v0, p1}, Lcom/autonavi/amap/mapcore/animation/GLTranslateAnimation;-><init>(Lcom/amap/api/maps/model/LatLng;)V

    iput-object v0, p0, Lcom/amap/api/maps/model/animation/TranslateAnimation;->glAnimation:Lcom/autonavi/amap/mapcore/animation/GLAnimation;

    .line 34
    iget-wide v0, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iput-wide v0, p0, Lcom/amap/api/maps/model/animation/TranslateAnimation;->x:D

    .line 35
    iget-wide v0, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iput-wide v0, p0, Lcom/amap/api/maps/model/animation/TranslateAnimation;->y:D

    return-void
.end method


# virtual methods
.method protected getAnimationType()Ljava/lang/String;
    .locals 1

    const-string v0, "TranslateAnimation"

    return-object v0
.end method
