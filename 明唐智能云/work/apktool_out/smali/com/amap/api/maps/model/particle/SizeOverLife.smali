.class public abstract Lcom/amap/api/maps/model/particle/SizeOverLife;
.super Ljava/lang/Object;
.source "SizeOverLife.java"


# instance fields
.field public final DEFAULT_SIZE:I

.field protected final TYPE_CURVESIZEOVERLIFE:I

.field protected final TYPE_DEFAULT:I

.field protected type:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 16
    iput v0, p0, Lcom/amap/api/maps/model/particle/SizeOverLife;->TYPE_DEFAULT:I

    const/4 v1, 0x0

    .line 18
    iput v1, p0, Lcom/amap/api/maps/model/particle/SizeOverLife;->TYPE_CURVESIZEOVERLIFE:I

    .line 21
    iput v0, p0, Lcom/amap/api/maps/model/particle/SizeOverLife;->type:I

    .line 29
    iput v1, p0, Lcom/amap/api/maps/model/particle/SizeOverLife;->DEFAULT_SIZE:I

    return-void
.end method


# virtual methods
.method public abstract getSizeX(F)F
.end method

.method public abstract getSizeY(F)F
.end method

.method public abstract getSizeZ(F)F
.end method
