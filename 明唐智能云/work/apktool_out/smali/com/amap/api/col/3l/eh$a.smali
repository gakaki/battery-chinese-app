.class public final Lcom/amap/api/col/3l/eh$a;
.super Landroid/view/ViewGroup$LayoutParams;
.source "MapOverlayViewGroup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/eh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:Lcom/autonavi/base/amap/mapcore/FPoint;

.field public b:Z

.field public c:I

.field public d:I

.field public e:I


# direct methods
.method public constructor <init>(IIFFIII)V
    .locals 0

    .line 539
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 526
    new-instance p1, Lcom/autonavi/base/amap/mapcore/FPoint;

    invoke-direct {p1}, Lcom/autonavi/base/amap/mapcore/FPoint;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3l/eh$a;->a:Lcom/autonavi/base/amap/mapcore/FPoint;

    const/4 p2, 0x0

    .line 527
    iput-boolean p2, p0, Lcom/amap/api/col/3l/eh$a;->b:Z

    .line 528
    iput p2, p0, Lcom/amap/api/col/3l/eh$a;->c:I

    .line 529
    iput p2, p0, Lcom/amap/api/col/3l/eh$a;->d:I

    const/16 p2, 0x33

    .line 530
    iput p2, p0, Lcom/amap/api/col/3l/eh$a;->e:I

    .line 541
    iput p3, p1, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    .line 542
    iget-object p1, p0, Lcom/amap/api/col/3l/eh$a;->a:Lcom/autonavi/base/amap/mapcore/FPoint;

    iput p4, p1, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    .line 543
    iput p5, p0, Lcom/amap/api/col/3l/eh$a;->c:I

    .line 544
    iput p6, p0, Lcom/amap/api/col/3l/eh$a;->d:I

    .line 545
    iput p7, p0, Lcom/amap/api/col/3l/eh$a;->e:I

    return-void
.end method

.method public constructor <init>(Lcom/autonavi/base/amap/mapcore/FPoint;I)V
    .locals 8

    .line 534
    iget v3, p1, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    iget v4, p1, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    const/4 v1, -0x2

    const/4 v2, -0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/amap/api/col/3l/eh$a;-><init>(IIFFIII)V

    return-void
.end method
