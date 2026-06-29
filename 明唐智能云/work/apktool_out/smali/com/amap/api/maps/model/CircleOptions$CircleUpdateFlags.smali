.class public Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;
.super Lcom/amap/api/maps/model/BaseOptions$BaseUpdateFlags;
.source "CircleOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/maps/model/CircleOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "CircleUpdateFlags"
.end annotation


# instance fields
.field protected isCenterUpdated:Z

.field protected isHoleOptionsUpdated:Z

.field protected isRadiusUpdated:Z


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 429
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions$BaseUpdateFlags;-><init>()V

    const/4 v0, 0x0

    .line 430
    iput-boolean v0, p0, Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;->isCenterUpdated:Z

    .line 431
    iput-boolean v0, p0, Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;->isRadiusUpdated:Z

    .line 432
    iput-boolean v0, p0, Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;->isHoleOptionsUpdated:Z

    return-void
.end method


# virtual methods
.method public reset()V
    .locals 1

    .line 436
    invoke-super {p0}, Lcom/amap/api/maps/model/BaseOptions$BaseUpdateFlags;->reset()V

    const/4 v0, 0x0

    .line 437
    iput-boolean v0, p0, Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;->isCenterUpdated:Z

    .line 438
    iput-boolean v0, p0, Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;->isRadiusUpdated:Z

    .line 439
    iput-boolean v0, p0, Lcom/amap/api/maps/model/CircleOptions$CircleUpdateFlags;->isHoleOptionsUpdated:Z

    return-void
.end method
