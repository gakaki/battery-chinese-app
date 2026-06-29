.class public Lcom/zyao89/view/zloading/clock/CircleBuilder;
.super Lcom/zyao89/view/zloading/ZLoadingBuilder;
.source "CircleBuilder.java"


# static fields
.field private static final DEFAULT_ANGLE:F = -90.0f


# instance fields
.field private mEndAngle:F

.field private mInnerCircleRectF:Landroid/graphics/RectF;

.field private mIsFirstState:Z

.field private mPaint:Landroid/graphics/Paint;

.field private mStartAngle:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;-><init>()V

    const/4 v0, 0x1

    .line 28
    iput-boolean v0, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mIsFirstState:Z

    return-void
.end method

.method private initValues(Landroid/content/Context;)V
    .locals 5

    .line 32
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/clock/CircleBuilder;->getAllSize()F

    move-result v0

    const/high16 v1, 0x40400000    # 3.0f

    .line 33
    invoke-static {p1, v1}, Lcom/zyao89/view/zloading/clock/CircleBuilder;->dip2px(Landroid/content/Context;F)F

    move-result p1

    sub-float/2addr v0, p1

    .line 34
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mInnerCircleRectF:Landroid/graphics/RectF;

    const/high16 p1, -0x3d4c0000    # -90.0f

    .line 36
    iput p1, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mStartAngle:F

    .line 37
    iput p1, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mEndAngle:F

    .line 39
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/clock/CircleBuilder;->getViewCenterX()F

    move-result p1

    .line 40
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/clock/CircleBuilder;->getViewCenterY()F

    move-result v1

    .line 42
    iget-object v2, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mInnerCircleRectF:Landroid/graphics/RectF;

    sub-float v3, p1, v0

    sub-float v4, v1, v0

    add-float/2addr p1, v0

    add-float/2addr v1, v0

    invoke-virtual {v2, v3, v4, p1, v1}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method


# virtual methods
.method protected computeUpdateValue(Landroid/animation/ValueAnimator;F)V
    .locals 2

    .line 82
    iget-boolean p1, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mIsFirstState:Z

    const/high16 v0, -0x3d4c0000    # -90.0f

    const/high16 v1, 0x43b40000    # 360.0f

    if-eqz p1, :cond_0

    mul-float p2, p2, v1

    add-float/2addr p2, v0

    .line 84
    iput p2, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mEndAngle:F

    goto :goto_0

    :cond_0
    mul-float p2, p2, v1

    add-float/2addr p2, v0

    .line 88
    iput p2, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mStartAngle:F

    :goto_0
    return-void
.end method

.method protected getPaint()Landroid/graphics/Paint;
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mPaint:Landroid/graphics/Paint;

    return-object v0
.end method

.method protected initParams(Landroid/content/Context;)V
    .locals 2

    .line 48
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mPaint:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    .line 49
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 50
    invoke-direct {p0, p1}, Lcom/zyao89/view/zloading/clock/CircleBuilder;->initValues(Landroid/content/Context;)V

    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const/high16 p1, -0x3d4c0000    # -90.0f

    .line 115
    iput p1, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mStartAngle:F

    .line 116
    iput p1, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mEndAngle:F

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    const/high16 p1, -0x3d4c0000    # -90.0f

    .line 108
    iput p1, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mStartAngle:F

    .line 109
    iput p1, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mEndAngle:F

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 1

    .line 122
    iget-boolean p1, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mIsFirstState:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mIsFirstState:Z

    const/high16 v0, -0x3d4c0000    # -90.0f

    if-eqz p1, :cond_0

    .line 125
    iput v0, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mStartAngle:F

    .line 126
    iput v0, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mEndAngle:F

    goto :goto_0

    .line 130
    :cond_0
    iput v0, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mStartAngle:F

    const/high16 p1, 0x43870000    # 270.0f

    .line 131
    iput p1, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mEndAngle:F

    :goto_0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    const/high16 p1, -0x3d4c0000    # -90.0f

    .line 101
    iput p1, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mStartAngle:F

    .line 102
    iput p1, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mEndAngle:F

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 56
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 57
    iget-object v1, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mInnerCircleRectF:Landroid/graphics/RectF;

    iget v2, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mStartAngle:F

    iget v0, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mEndAngle:F

    sub-float v3, v0, v2

    iget-object v5, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mPaint:Landroid/graphics/Paint;

    const/4 v4, 0x1

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 58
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
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method protected setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/zyao89/view/zloading/clock/CircleBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
