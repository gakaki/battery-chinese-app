.class public Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;
.super Lcom/zyao89/view/zloading/ZLoadingBuilder;
.source "SingleCircleBuilder.java"


# static fields
.field private static final FINAL_STATE:I = 0x2

.field private static final OUTER_CIRCLE_ANGLE:I = 0x140


# instance fields
.field private mCurrAnimatorState:I

.field private mOuterCircleRectF:Landroid/graphics/RectF;

.field private mRotateAngle:I

.field private mStartRotateAngle:I

.field private mStrokePaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput v0, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mCurrAnimatorState:I

    return-void
.end method

.method private initPaint(F)V
    .locals 3

    .line 56
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    .line 57
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 58
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 59
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 60
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 61
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 62
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 63
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method


# virtual methods
.method protected computeUpdateValue(Landroid/animation/ValueAnimator;F)V
    .locals 2

    const/high16 p1, 0x43b40000    # 360.0f

    mul-float p1, p1, p2

    float-to-int p1, p1

    .line 96
    iput p1, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mStartRotateAngle:I

    .line 97
    iget p1, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mCurrAnimatorState:I

    const/high16 v0, 0x43a00000    # 320.0f

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_0

    goto :goto_0

    :cond_0
    mul-float p2, p2, v0

    float-to-int p1, p2

    rsub-int p1, p1, 0x140

    .line 103
    iput p1, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mRotateAngle:I

    goto :goto_0

    :cond_1
    mul-float p2, p2, v0

    float-to-int p1, p2

    .line 100
    iput p1, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mRotateAngle:I

    :goto_0
    return-void
.end method

.method protected initParams(Landroid/content/Context;)V
    .locals 5

    .line 39
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->getAllSize()F

    move-result p1

    const v0, 0x3f19999a    # 0.6f

    mul-float v0, v0, p1

    const v1, 0x3ecccccd    # 0.4f

    mul-float v0, v0, v1

    .line 43
    invoke-direct {p0, v0}, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->initPaint(F)V

    const/4 v0, 0x0

    .line 45
    iput v0, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mStartRotateAngle:I

    .line 47
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mOuterCircleRectF:Landroid/graphics/RectF;

    .line 48
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->getViewCenterX()F

    move-result v1

    sub-float/2addr v1, p1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->getViewCenterY()F

    move-result v2

    sub-float/2addr v2, p1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->getViewCenterX()F

    move-result v3

    add-float/2addr v3, p1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->getViewCenterY()F

    move-result v4

    add-float/2addr v4, p1

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 1

    .line 113
    iget p1, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mCurrAnimatorState:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mCurrAnimatorState:I

    const/4 v0, 0x2

    if-le p1, v0, :cond_0

    const/4 p1, 0x0

    .line 115
    iput p1, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mCurrAnimatorState:I

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 69
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 71
    iget-object v1, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mOuterCircleRectF:Landroid/graphics/RectF;

    iget v0, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mStartRotateAngle:I

    rem-int/lit16 v0, v0, 0x168

    int-to-float v2, v0

    iget v0, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mRotateAngle:I

    rem-int/lit16 v0, v0, 0x168

    int-to-float v3, v0

    iget-object v5, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 72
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

    .line 78
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method protected setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/SingleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
