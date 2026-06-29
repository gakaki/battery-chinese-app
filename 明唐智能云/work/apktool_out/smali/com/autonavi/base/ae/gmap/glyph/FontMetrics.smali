.class public Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;
.super Ljava/lang/Object;
.source "FontMetrics.java"


# instance fields
.field public bSuccess:Z

.field public fAscent:F

.field public fDescent:F

.field public fHeight:F

.field public fLeading:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 11
    iput-boolean v0, p0, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->bSuccess:Z

    const/4 v0, 0x0

    .line 12
    iput v0, p0, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->fAscent:F

    .line 13
    iput v0, p0, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->fDescent:F

    .line 14
    iput v0, p0, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->fLeading:F

    .line 15
    iput v0, p0, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->fHeight:F

    return-void
.end method

.method public constructor <init>(FFFF)V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->bSuccess:Z

    .line 20
    iput p1, p0, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->fAscent:F

    .line 21
    iput p2, p0, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->fDescent:F

    .line 22
    iput p3, p0, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->fLeading:F

    .line 23
    iput p4, p0, Lcom/autonavi/base/ae/gmap/glyph/FontMetrics;->fHeight:F

    return-void
.end method
