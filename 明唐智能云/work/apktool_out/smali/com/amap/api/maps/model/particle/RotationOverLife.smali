.class public abstract Lcom/amap/api/maps/model/particle/RotationOverLife;
.super Ljava/lang/Object;
.source "RotationOverLife.java"


# instance fields
.field protected final TYPE_CONSTANTROTATIONOVERLIFE:I

.field protected final TYPE_DEFAULT:I

.field protected type:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 17
    iput v0, p0, Lcom/amap/api/maps/model/particle/RotationOverLife;->TYPE_DEFAULT:I

    const/4 v1, 0x0

    .line 20
    iput v1, p0, Lcom/amap/api/maps/model/particle/RotationOverLife;->TYPE_CONSTANTROTATIONOVERLIFE:I

    .line 23
    iput v0, p0, Lcom/amap/api/maps/model/particle/RotationOverLife;->type:I

    return-void
.end method


# virtual methods
.method public abstract getRotate()F
.end method
