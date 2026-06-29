.class public Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;
.super Lcom/zyao89/view/zloading/ZLoadingBuilder;
.source "SnakeCircleBuilder.java"


# static fields
.field private static final FINAL_STATE:I = 0x1


# instance fields
.field private mAlpha:I

.field private mAntiRotateAngle:F

.field private mCurrAnimatorState:I

.field private mDrawPath:Landroid/graphics/Path;

.field private mInterCircleRectF:Landroid/graphics/RectF;

.field private mInterRF:F

.field private mOuterCircleRectF:Landroid/graphics/RectF;

.field private mOuterRF:F

.field private mPath:Landroid/graphics/Path;

.field private mPathMeasure:Landroid/graphics/PathMeasure;

.field private mRotateAngle:F

.field private mStrokePaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mCurrAnimatorState:I

    const/16 v0, 0xff

    .line 34
    iput v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mAlpha:I

    return-void
.end method

.method private initPaint(F)V
    .locals 3

    .line 69
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    .line 70
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 71
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 72
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 73
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 74
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 75
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 76
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method

.method private initPathMeasure()V
    .locals 1

    .line 81
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mDrawPath:Landroid/graphics/Path;

    .line 82
    new-instance v0, Landroid/graphics/PathMeasure;

    invoke-direct {v0}, Landroid/graphics/PathMeasure;-><init>()V

    iput-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    return-void
.end method

.method private initPaths()V
    .locals 6

    .line 88
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mPath:Landroid/graphics/Path;

    .line 89
    iget v1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mOuterRF:F

    const v2, 0x3e99999a    # 0.3f

    mul-float v3, v1, v2

    mul-float v1, v1, v2

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v1, v1, v2

    .line 91
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterX()F

    move-result v2

    iget v4, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mOuterRF:F

    const v5, 0x3f4ccccd    # 0.8f

    mul-float v4, v4, v5

    sub-float/2addr v2, v4

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterY()F

    move-result v4

    invoke-virtual {v0, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 92
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mPath:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterX()F

    move-result v2

    sub-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterY()F

    move-result v4

    invoke-virtual {v0, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 93
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mPath:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterX()F

    move-result v2

    sub-float/2addr v2, v1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterY()F

    move-result v4

    add-float/2addr v4, v1

    invoke-virtual {v0, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 94
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mPath:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterX()F

    move-result v2

    add-float/2addr v2, v1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterY()F

    move-result v4

    sub-float/2addr v4, v1

    invoke-virtual {v0, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 95
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mPath:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterX()F

    move-result v1

    add-float/2addr v1, v3

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 96
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mPath:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterX()F

    move-result v1

    iget v2, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mOuterRF:F

    mul-float v2, v2, v5

    add-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    return-void
.end method

.method private resetDrawPath()V
    .locals 2

    .line 195
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mDrawPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 196
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mDrawPath:Landroid/graphics/Path;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Path;->lineTo(FF)V

    return-void
.end method


# virtual methods
.method protected computeUpdateValue(Landroid/animation/ValueAnimator;F)V
    .locals 3

    const/high16 p1, 0x43b40000    # 360.0f

    mul-float v0, p2, p1

    .line 154
    iput v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mRotateAngle:F

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    mul-float v0, v0, p1

    .line 155
    iput v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mAntiRotateAngle:F

    .line 157
    iget p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mCurrAnimatorState:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 167
    :cond_0
    invoke-direct {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->resetDrawPath()V

    .line 168
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v2, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mPath:Landroid/graphics/Path;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 169
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {p1}, Landroid/graphics/PathMeasure;->getLength()F

    move-result p1

    .line 170
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {v0}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v0

    mul-float v0, v0, p2

    .line 171
    iget-object p2, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v2, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mDrawPath:Landroid/graphics/Path;

    invoke-virtual {p2, v0, p1, v2, v1}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    goto :goto_0

    .line 160
    :cond_1
    invoke-direct {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->resetDrawPath()V

    .line 161
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v2, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mPath:Landroid/graphics/Path;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 162
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {p1}, Landroid/graphics/PathMeasure;->getLength()F

    move-result p1

    mul-float p1, p1, p2

    const/4 p2, 0x0

    .line 164
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v2, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mDrawPath:Landroid/graphics/Path;

    invoke-virtual {v0, p2, p1, v2, v1}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    :goto_0
    return-void
.end method

.method protected initParams(Landroid/content/Context;)V
    .locals 5

    .line 47
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getAllSize()F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float p1, p1, v0

    iput p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mOuterRF:F

    const v0, 0x3f333333    # 0.7f

    mul-float p1, p1, v0

    .line 49
    iput p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mInterRF:F

    const v0, 0x3ecccccd    # 0.4f

    mul-float p1, p1, v0

    .line 51
    invoke-direct {p0, p1}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->initPaint(F)V

    const/4 p1, 0x0

    .line 53
    iput p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mRotateAngle:F

    .line 55
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mOuterCircleRectF:Landroid/graphics/RectF;

    .line 56
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterX()F

    move-result v0

    iget v1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mOuterRF:F

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterY()F

    move-result v1

    iget v2, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mOuterRF:F

    sub-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterX()F

    move-result v2

    iget v3, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mOuterRF:F

    add-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterY()F

    move-result v3

    iget v4, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mOuterRF:F

    add-float/2addr v3, v4

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 57
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mInterCircleRectF:Landroid/graphics/RectF;

    .line 58
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterX()F

    move-result v0

    iget v1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mInterRF:F

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterY()F

    move-result v1

    iget v2, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mInterRF:F

    sub-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterX()F

    move-result v2

    iget v3, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mInterRF:F

    add-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterY()F

    move-result v3

    iget v4, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mInterRF:F

    add-float/2addr v3, v4

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 60
    invoke-direct {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->initPathMeasure()V

    .line 61
    invoke-direct {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->initPaths()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 1

    .line 181
    iget p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mCurrAnimatorState:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mCurrAnimatorState:I

    if-le p1, v0, :cond_0

    const/4 p1, 0x0

    .line 183
    iput p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mCurrAnimatorState:I

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 102
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 104
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mOuterRF:F

    const v2, 0x3d4ccccd    # 0.05f

    mul-float v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 105
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mAlpha:I

    int-to-float v1, v1

    const v6, 0x3f19999a    # 0.6f

    mul-float v1, v1, v6

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 106
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterX()F

    move-result v0

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterY()F

    move-result v1

    iget v2, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mOuterRF:F

    iget-object v3, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 107
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterX()F

    move-result v0

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterY()F

    move-result v1

    iget v2, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mInterRF:F

    iget-object v3, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 108
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 110
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 111
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mOuterRF:F

    const v7, 0x3dcccccd    # 0.1f

    mul-float v1, v1, v7

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 112
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mAlpha:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 113
    iget v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mRotateAngle:F

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterX()F

    move-result v1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterY()F

    move-result v2

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 114
    iget-object v1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mOuterCircleRectF:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/high16 v3, 0x42f00000    # 120.0f

    const/4 v4, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 115
    iget-object v1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mOuterCircleRectF:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    const/high16 v2, 0x43340000    # 180.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 116
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 119
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 120
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mAlpha:I

    int-to-float v1, v1

    mul-float v1, v1, v6

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 121
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mDrawPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 122
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 124
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 125
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mOuterRF:F

    mul-float v1, v1, v7

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 126
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mAlpha:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 127
    iget v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mAntiRotateAngle:F

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterX()F

    move-result v1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->getViewCenterY()F

    move-result v2

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 128
    iget-object v1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mInterCircleRectF:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    const/high16 v2, 0x42700000    # 60.0f

    const/high16 v3, 0x42700000    # 60.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 129
    iget-object v1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mInterCircleRectF:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    const/high16 v2, 0x43340000    # 180.0f

    const/high16 v3, 0x43340000    # 180.0f

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 130
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected prepareEnd()V
    .locals 0

    return-void
.end method

.method protected prepareStart(Landroid/animation/ValueAnimator;)V
    .locals 0

    return-void
.end method

.method protected setAlpha(I)V
    .locals 0

    .line 136
    iput p1, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mAlpha:I

    return-void
.end method

.method protected setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SnakeCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
