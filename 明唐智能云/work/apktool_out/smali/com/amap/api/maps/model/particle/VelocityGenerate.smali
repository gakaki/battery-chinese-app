.class public abstract Lcom/amap/api/maps/model/particle/VelocityGenerate;
.super Ljava/lang/Object;
.source "VelocityGenerate.java"


# instance fields
.field protected final TYPE_DEFAULT:I

.field protected final TYPE_RANDOMVELOCITYBETWEENTWOCONSTANTS:I

.field protected type:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 17
    iput v0, p0, Lcom/amap/api/maps/model/particle/VelocityGenerate;->TYPE_DEFAULT:I

    const/4 v1, 0x0

    .line 20
    iput v1, p0, Lcom/amap/api/maps/model/particle/VelocityGenerate;->TYPE_RANDOMVELOCITYBETWEENTWOCONSTANTS:I

    .line 23
    iput v0, p0, Lcom/amap/api/maps/model/particle/VelocityGenerate;->type:I

    return-void
.end method


# virtual methods
.method public abstract getX()F
.end method

.method public abstract getY()F
.end method

.method public abstract getZ()F
.end method
