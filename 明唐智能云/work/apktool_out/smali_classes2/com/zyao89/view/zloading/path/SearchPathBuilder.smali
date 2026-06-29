.class public Lcom/zyao89/view/zloading/path/SearchPathBuilder;
.super Lcom/zyao89/view/zloading/ZLoadingBuilder;
.source "SearchPathBuilder.java"


# static fields
.field private static final FINAL_STATE:I = 0x3


# instance fields
.field private mCurrAnimatorState:I

.field private mDrawPath:Landroid/graphics/Path;

.field private mPaint:Landroid/graphics/Paint;

.field private mPath:Landroid/graphics/Path;

.field private mPathMeasure:Landroid/graphics/PathMeasure;

.field private mPathZoom:Landroid/graphics/Path;

.field private mR:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;-><init>()V

    const/4 v0, 0x0

    .line 29
    iput v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mCurrAnimatorState:I

    return-void
.end method

.method private initPaint()V
    .locals 3

    .line 48
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPaint:Landroid/graphics/Paint;

    .line 49
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 50
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 51
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPaint:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 52
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 53
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 54
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 55
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method

.method private initPathMeasure()V
    .locals 1

    .line 75
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mDrawPath:Landroid/graphics/Path;

    .line 76
    new-instance v0, Landroid/graphics/PathMeasure;

    invoke-direct {v0}, Landroid/graphics/PathMeasure;-><init>()V

    iput-object v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    return-void
.end method

.method private initPaths()V
    .locals 11

    .line 60
    iget v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mR:F

    const v1, 0x3ecccccd    # 0.4f

    mul-float v0, v0, v1

    .line 62
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPath:Landroid/graphics/Path;

    .line 63
    new-instance v2, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->getViewCenterX()F

    move-result v3

    iget v4, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mR:F

    sub-float/2addr v3, v4

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->getViewCenterY()F

    move-result v4

    iget v5, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mR:F

    sub-float/2addr v4, v5

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->getViewCenterX()F

    move-result v5

    iget v6, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mR:F

    add-float/2addr v5, v6

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->getViewCenterY()F

    move-result v6

    iget v7, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mR:F

    add-float/2addr v6, v7

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v3, 0x43b3f333    # 359.9f

    const/high16 v4, 0x42340000    # 45.0f

    invoke-virtual {v1, v2, v4, v3}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 64
    iget-object v1, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v2, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPath:Landroid/graphics/Path;

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    const/4 v1, 0x2

    new-array v1, v1, [F

    .line 66
    iget-object v2, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v2, v6, v1, v7}, Landroid/graphics/PathMeasure;->getPosTan(F[F[F)Z

    .line 68
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPathZoom:Landroid/graphics/Path;

    .line 69
    new-instance v6, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->getViewCenterX()F

    move-result v7

    sub-float/2addr v7, v0

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->getViewCenterY()F

    move-result v8

    sub-float/2addr v8, v0

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->getViewCenterX()F

    move-result v9

    add-float/2addr v9, v0

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->getViewCenterY()F

    move-result v10

    add-float/2addr v10, v0

    invoke-direct {v6, v7, v8, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v2, v6, v4, v3}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 70
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPathZoom:Landroid/graphics/Path;

    aget v2, v1, v5

    const/4 v3, 0x1

    aget v1, v1, v3

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    return-void
.end method

.method private resetDrawPath()V
    .locals 2

    .line 151
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mDrawPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 152
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mDrawPath:Landroid/graphics/Path;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Path;->lineTo(FF)V

    return-void
.end method


# virtual methods
.method protected computeUpdateValue(Landroid/animation/ValueAnimator;F)V
    .locals 8

    .line 106
    iget p1, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mCurrAnimatorState:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_2

    if-eq p1, v1, :cond_2

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    const/4 v2, 0x3

    if-eq p1, v2, :cond_0

    goto :goto_0

    .line 124
    :cond_0
    iget-object p1, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v2, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPathZoom:Landroid/graphics/Path;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 125
    iget-object p1, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {p1}, Landroid/graphics/PathMeasure;->getLength()F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    mul-float v0, v0, p1

    .line 127
    iget-object p2, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v2, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mDrawPath:Landroid/graphics/Path;

    invoke-virtual {p2, v0, p1, v2, v1}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    goto :goto_0

    .line 117
    :cond_1
    invoke-direct {p0}, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->resetDrawPath()V

    .line 118
    iget-object p1, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v2, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPath:Landroid/graphics/Path;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 119
    iget-object p1, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {p1}, Landroid/graphics/PathMeasure;->getLength()F

    move-result p1

    mul-float p1, p1, p2

    const/4 p2, 0x0

    .line 121
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v2, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mDrawPath:Landroid/graphics/Path;

    invoke-virtual {v0, p2, p1, v2, v1}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    goto :goto_0

    .line 110
    :cond_2
    invoke-direct {p0}, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->resetDrawPath()V

    .line 111
    iget-object p1, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v2, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPath:Landroid/graphics/Path;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 112
    iget-object p1, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {p1}, Landroid/graphics/PathMeasure;->getLength()F

    move-result p1

    mul-float p1, p1, p2

    float-to-double v2, p1

    float-to-double v4, p2

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v4, v6

    .line 113
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    sub-double/2addr v6, v4

    const-wide/high16 v4, 0x4069000000000000L    # 200.0

    mul-double v6, v6, v4

    sub-double/2addr v2, v6

    double-to-float p2, v2

    .line 114
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v2, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mDrawPath:Landroid/graphics/Path;

    invoke-virtual {v0, p2, p1, v2, v1}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    :goto_0
    return-void
.end method

.method protected initParams(Landroid/content/Context;)V
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->getAllSize()F

    move-result p1

    iput p1, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mR:F

    .line 41
    invoke-direct {p0}, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->initPaint()V

    .line 42
    invoke-direct {p0}, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->initPathMeasure()V

    .line 43
    invoke-direct {p0}, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->initPaths()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 1

    .line 137
    iget p1, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mCurrAnimatorState:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mCurrAnimatorState:I

    const/4 v0, 0x3

    if-le p1, v0, :cond_0

    const/4 p1, 0x0

    .line 139
    iput p1, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mCurrAnimatorState:I

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 82
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mDrawPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method protected prepareEnd()V
    .locals 0

    return-void
.end method

.method protected prepareStart(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 94
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void
.end method

.method protected setAlpha(I)V
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method protected setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/SearchPathBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
