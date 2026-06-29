.class public Lcom/zyao89/view/zloading/path/StairsPathBuilder;
.super Lcom/zyao89/view/zloading/base/BaseStateBuilder;
.source "StairsPathBuilder.java"


# instance fields
.field private final FLOOR_NUM:I

.field private mDrawPath:Landroid/graphics/Path;

.field private mPaint:Landroid/graphics/Paint;

.field private mPath:Landroid/graphics/Path;

.field private mPathFinal:Landroid/graphics/Path;

.field private mPathMeasure:Landroid/graphics/PathMeasure;

.field private mR:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Lcom/zyao89/view/zloading/base/BaseStateBuilder;-><init>()V

    const/4 v0, 0x6

    .line 21
    iput v0, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->FLOOR_NUM:I

    return-void
.end method

.method private initPathMeasure()V
    .locals 1

    .line 65
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mDrawPath:Landroid/graphics/Path;

    .line 66
    new-instance v0, Landroid/graphics/PathMeasure;

    invoke-direct {v0}, Landroid/graphics/PathMeasure;-><init>()V

    iput-object v0, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    return-void
.end method

.method private initPaths()V
    .locals 9

    .line 46
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPath:Landroid/graphics/Path;

    .line 47
    iget v0, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mR:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v0, v0, v1

    const/high16 v1, 0x40c00000    # 6.0f

    div-float/2addr v0, v1

    .line 48
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->getViewCenterX()F

    move-result v2

    iget v3, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mR:F

    sub-float/2addr v2, v3

    .line 49
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->getViewCenterY()F

    move-result v3

    iget v4, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mR:F

    add-float/2addr v3, v4

    .line 51
    iget-object v4, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPath:Landroid/graphics/Path;

    invoke-virtual {v4, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x6

    if-ge v4, v5, :cond_0

    .line 54
    iget-object v5, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPath:Landroid/graphics/Path;

    int-to-float v6, v4

    mul-float v6, v6, v0

    add-float/2addr v6, v2

    add-int/lit8 v4, v4, 0x1

    int-to-float v7, v4

    mul-float v7, v7, v0

    sub-float v8, v3, v7

    invoke-virtual {v5, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 55
    iget-object v5, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPath:Landroid/graphics/Path;

    add-float/2addr v7, v2

    invoke-virtual {v5, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_0

    .line 58
    :cond_0
    new-instance v4, Landroid/graphics/Path;

    iget-object v5, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPath:Landroid/graphics/Path;

    invoke-direct {v4, v5}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    iput-object v4, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPathFinal:Landroid/graphics/Path;

    mul-float v0, v0, v1

    add-float/2addr v0, v2

    .line 59
    invoke-virtual {v4, v0, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 60
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPathFinal:Landroid/graphics/Path;

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    return-void
.end method

.method private resetDrawPath()V
    .locals 2

    .line 121
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mDrawPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 122
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mDrawPath:Landroid/graphics/Path;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Path;->lineTo(FF)V

    return-void
.end method


# virtual methods
.method protected getStateCount()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method protected initParams(Landroid/content/Context;Landroid/graphics/Paint;)V
    .locals 0

    .line 38
    iput-object p2, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPaint:Landroid/graphics/Paint;

    .line 39
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->getAllSize()F

    move-result p1

    iput p1, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mR:F

    .line 40
    invoke-direct {p0}, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->initPathMeasure()V

    .line 41
    invoke-direct {p0}, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->initPaths()V

    return-void
.end method

.method protected onComputeUpdateValue(Landroid/animation/ValueAnimator;FI)V
    .locals 5

    const/4 p1, 0x0

    const/4 v0, 0x1

    if-eqz p3, :cond_2

    if-eq p3, v0, :cond_2

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eq p3, v1, :cond_1

    const/4 v1, 0x3

    if-eq p3, v1, :cond_0

    goto :goto_0

    .line 90
    :cond_0
    invoke-direct {p0}, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->resetDrawPath()V

    .line 91
    iget-object p3, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v1, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPathFinal:Landroid/graphics/Path;

    invoke-virtual {p3, v1, p1}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 92
    iget-object p1, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {p1}, Landroid/graphics/PathMeasure;->getLength()F

    move-result p1

    const/high16 p3, 0x3f800000    # 1.0f

    sub-float/2addr p3, p2

    mul-float p1, p1, p3

    .line 94
    iget-object p2, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object p3, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mDrawPath:Landroid/graphics/Path;

    invoke-virtual {p2, v2, p1, p3, v0}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    goto :goto_0

    .line 83
    :cond_1
    invoke-direct {p0}, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->resetDrawPath()V

    .line 84
    iget-object p3, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v1, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPathFinal:Landroid/graphics/Path;

    invoke-virtual {p3, v1, p1}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 85
    iget-object p1, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {p1}, Landroid/graphics/PathMeasure;->getLength()F

    move-result p1

    mul-float p1, p1, p2

    .line 87
    iget-object p2, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object p3, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mDrawPath:Landroid/graphics/Path;

    invoke-virtual {p2, v2, p1, p3, v0}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    goto :goto_0

    .line 76
    :cond_2
    invoke-direct {p0}, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->resetDrawPath()V

    .line 77
    iget-object p3, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v1, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPath:Landroid/graphics/Path;

    invoke-virtual {p3, v1, p1}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 78
    iget-object p1, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {p1}, Landroid/graphics/PathMeasure;->getLength()F

    move-result p1

    mul-float p1, p1, p2

    float-to-double v1, p1

    float-to-double p2, p2

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    sub-double/2addr p2, v3

    .line 79
    invoke-static {p2, p3}, Ljava/lang/Math;->abs(D)D

    move-result-wide p2

    sub-double/2addr v3, p2

    const-wide/high16 p2, 0x4069000000000000L    # 200.0

    mul-double v3, v3, p2

    sub-double/2addr v1, v3

    double-to-float p2, v1

    .line 80
    iget-object p3, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v1, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mDrawPath:Landroid/graphics/Path;

    invoke-virtual {p3, p2, p1, v1, v0}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    :goto_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 104
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mDrawPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/zyao89/view/zloading/path/StairsPathBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method protected prepareEnd()V
    .locals 0

    return-void
.end method

.method protected prepareStart(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 110
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void
.end method
