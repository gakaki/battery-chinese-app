.class public Lcom/zyao89/view/zloading/circle/PacManBuilder;
.super Lcom/zyao89/view/zloading/ZLoadingBuilder;
.source "PacManBuilder.java"


# static fields
.field private static final DURATION_TIME:J = 0x14dL

.field private static final FINAL_STATE:I = 0x9

.field private static final MAX_MOUTH_ANGLE:I = 0x2d


# instance fields
.field private HorizontalAngle:I

.field private mCurrAnimatorState:I

.field private mDefaultStartMoveX:F

.field private mFullPaint:Landroid/graphics/Paint;

.field private mLastMoveDistance:F

.field private mMaxMoveRange:F

.field private mMouthAngle:I

.field private mMoveDistance:F

.field private mOuterCircleRectF:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mCurrAnimatorState:I

    return-void
.end method

.method private initPaint()V
    .locals 3

    .line 54
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mFullPaint:Landroid/graphics/Paint;

    .line 55
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 56
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mFullPaint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 57
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 58
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 59
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mFullPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 60
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mFullPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method


# virtual methods
.method protected computeUpdateValue(Landroid/animation/ValueAnimator;F)V
    .locals 2

    .line 95
    iget p1, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mMaxMoveRange:F

    const/4 v0, 0x5

    int-to-float v1, v0

    div-float/2addr p1, v1

    .line 96
    iget v1, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mCurrAnimatorState:I

    if-ge v1, v0, :cond_0

    const/4 v1, 0x0

    .line 98
    iput v1, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->HorizontalAngle:I

    .line 99
    iget v1, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mLastMoveDistance:F

    mul-float p1, p1, p2

    add-float/2addr v1, p1

    iput v1, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mMoveDistance:F

    goto :goto_0

    :cond_0
    const/16 v1, 0xb4

    .line 103
    iput v1, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->HorizontalAngle:I

    .line 104
    iget v1, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mLastMoveDistance:F

    mul-float p1, p1, p2

    sub-float/2addr v1, p1

    iput v1, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mMoveDistance:F

    .line 107
    :goto_0
    iget p1, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mCurrAnimatorState:I

    rem-int/lit8 p1, p1, 0x2

    const/high16 v1, 0x42340000    # 45.0f

    if-nez p1, :cond_1

    mul-float p2, p2, v1

    float-to-int p1, p2

    add-int/2addr p1, v0

    .line 109
    iput p1, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mMouthAngle:I

    goto :goto_1

    :cond_1
    const/high16 p1, 0x3f800000    # 1.0f

    sub-float/2addr p1, p2

    mul-float p1, p1, v1

    float-to-int p1, p1

    add-int/2addr p1, v0

    .line 113
    iput p1, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mMouthAngle:I

    :goto_1
    return-void
.end method

.method protected initParams(Landroid/content/Context;)V
    .locals 5

    .line 41
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/PacManBuilder;->getAllSize()F

    move-result p1

    const v0, 0x3f333333    # 0.7f

    mul-float p1, p1, v0

    .line 43
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/PacManBuilder;->getIntrinsicWidth()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v1, v1, p1

    add-float/2addr v0, v1

    iput v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mMaxMoveRange:F

    .line 44
    invoke-direct {p0}, Lcom/zyao89/view/zloading/circle/PacManBuilder;->initPaint()V

    const/16 v0, 0x2d

    .line 45
    iput v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mMouthAngle:I

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->HorizontalAngle:I

    .line 47
    iget v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mMaxMoveRange:F

    neg-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v0, v0, v1

    iput v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mDefaultStartMoveX:F

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mMoveDistance:F

    .line 49
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/PacManBuilder;->getViewCenterX()F

    move-result v1

    sub-float/2addr v1, p1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/PacManBuilder;->getViewCenterY()F

    move-result v2

    sub-float/2addr v2, p1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/PacManBuilder;->getViewCenterX()F

    move-result v3

    add-float/2addr v3, p1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/PacManBuilder;->getViewCenterY()F

    move-result v4

    add-float/2addr v4, p1

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mOuterCircleRectF:Landroid/graphics/RectF;

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 2

    .line 120
    iget p1, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mCurrAnimatorState:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mCurrAnimatorState:I

    const/16 v0, 0x9

    if-le p1, v0, :cond_0

    const/4 p1, 0x0

    .line 122
    iput p1, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mCurrAnimatorState:I

    :cond_0
    const/4 p1, 0x5

    .line 126
    iget v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mMaxMoveRange:F

    int-to-float v1, p1

    div-float/2addr v0, v1

    .line 127
    iget v1, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mCurrAnimatorState:I

    if-ge v1, p1, :cond_1

    int-to-float p1, v1

    mul-float v0, v0, p1

    .line 129
    iput v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mLastMoveDistance:F

    goto :goto_0

    .line 133
    :cond_1
    rem-int/2addr v1, p1

    sub-int/2addr p1, v1

    int-to-float p1, p1

    mul-float v0, v0, p1

    iput v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mLastMoveDistance:F

    :goto_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 66
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 67
    iget v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mDefaultStartMoveX:F

    iget v1, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mMoveDistance:F

    add-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 68
    iget v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->HorizontalAngle:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/PacManBuilder;->getViewCenterX()F

    move-result v1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/PacManBuilder;->getViewCenterY()F

    move-result v2

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 69
    iget-object v4, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mOuterCircleRectF:Landroid/graphics/RectF;

    iget v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mMouthAngle:I

    int-to-float v5, v0

    mul-int/lit8 v0, v0, 0x2

    rsub-int v0, v0, 0x168

    int-to-float v6, v0

    iget-object v8, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mFullPaint:Landroid/graphics/Paint;

    const/4 v7, 0x1

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 70
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected prepareEnd()V
    .locals 0

    return-void
.end method

.method protected prepareStart(Landroid/animation/ValueAnimator;)V
    .locals 2

    const-wide/16 v0, 0x14d

    .line 82
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    return-void
.end method

.method protected setAlpha(I)V
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method protected setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/PacManBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
