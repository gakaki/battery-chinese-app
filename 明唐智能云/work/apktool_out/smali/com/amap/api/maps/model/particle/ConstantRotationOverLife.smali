.class public Lcom/amap/api/maps/model/particle/ConstantRotationOverLife;
.super Lcom/amap/api/maps/model/particle/RotationOverLife;
.source "ConstantRotationOverLife.java"


# instance fields
.field private rotate:F


# direct methods
.method public constructor <init>(F)V
    .locals 1

    .line 22
    invoke-direct {p0}, Lcom/amap/api/maps/model/particle/RotationOverLife;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput v0, p0, Lcom/amap/api/maps/model/particle/ConstantRotationOverLife;->rotate:F

    .line 23
    iput p1, p0, Lcom/amap/api/maps/model/particle/ConstantRotationOverLife;->rotate:F

    const/4 p1, 0x0

    .line 25
    iput p1, p0, Lcom/amap/api/maps/model/particle/ConstantRotationOverLife;->type:I

    return-void
.end method


# virtual methods
.method public getRotate()F
    .locals 1

    .line 36
    iget v0, p0, Lcom/amap/api/maps/model/particle/ConstantRotationOverLife;->rotate:F

    return v0
.end method
