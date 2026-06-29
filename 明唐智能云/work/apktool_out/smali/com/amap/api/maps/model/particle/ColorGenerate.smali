.class public abstract Lcom/amap/api/maps/model/particle/ColorGenerate;
.super Ljava/lang/Object;
.source "ColorGenerate.java"


# instance fields
.field protected final TYPE_DEFAULT:I

.field protected final TYPE_RANDOMCOLORBETWEENTWOCONSTANTS:I

.field protected type:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 16
    iput v0, p0, Lcom/amap/api/maps/model/particle/ColorGenerate;->TYPE_DEFAULT:I

    const/4 v1, 0x0

    .line 18
    iput v1, p0, Lcom/amap/api/maps/model/particle/ColorGenerate;->TYPE_RANDOMCOLORBETWEENTWOCONSTANTS:I

    .line 21
    iput v0, p0, Lcom/amap/api/maps/model/particle/ColorGenerate;->type:I

    return-void
.end method


# virtual methods
.method public abstract getColor()[F
.end method
