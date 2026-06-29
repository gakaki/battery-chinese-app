.class public Lcom/zyao89/view/zloading/rect/StairsRectBuilder;
.super Lcom/zyao89/view/zloading/base/BaseStateBuilder;
.source "StairsRectBuilder.java"


# instance fields
.field private final ANIMATE_DURATION_TIME:I

.field private final FLOOR_NUM:I

.field private volatile mCurrAnimatedValue:F

.field private volatile mCurrFloorNum:I

.field private mPaint:Landroid/graphics/Paint;

.field private mR:F

.field private mStairRectF:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Lcom/zyao89/view/zloading/base/BaseStateBuilder;-><init>()V

    const/4 v0, 0x5

    .line 23
    iput v0, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->FLOOR_NUM:I

    const/16 v0, 0x1f4

    .line 27
    iput v0, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->ANIMATE_DURATION_TIME:I

    const/4 v0, 0x0

    .line 31
    iput v0, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mCurrFloorNum:I

    const/4 v0, 0x0

    .line 32
    iput v0, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mCurrAnimatedValue:F

    return-void
.end method


# virtual methods
.method protected getStateCount()I
    .locals 1

    const/4 v0, 0x5

    return v0
.end method

.method protected initParams(Landroid/content/Context;Landroid/graphics/Paint;)V
    .locals 0

    .line 46
    iput-object p2, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mPaint:Landroid/graphics/Paint;

    .line 47
    sget-object p1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 48
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->getAllSize()F

    move-result p1

    iput p1, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mR:F

    .line 49
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mStairRectF:Landroid/graphics/RectF;

    return-void
.end method

.method protected onComputeUpdateValue(Landroid/animation/ValueAnimator;FI)V
    .locals 0

    .line 55
    iput p3, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mCurrFloorNum:I

    .line 56
    iput p2, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mCurrAnimatedValue:F

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 63
    iget v0, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mR:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v0, v0, v1

    const/high16 v1, 0x40a00000    # 5.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v1, v1, v0

    .line 66
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->getViewCenterX()F

    move-result v2

    iget v3, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mR:F

    sub-float/2addr v2, v3

    .line 67
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->getViewCenterY()F

    move-result v3

    iget v4, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mR:F

    add-float/2addr v3, v4

    .line 70
    iget-object v4, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mStairRectF:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->setEmpty()V

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x5

    if-ge v4, v5, :cond_2

    .line 73
    iget v5, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mCurrFloorNum:I

    if-le v4, v5, :cond_0

    goto :goto_2

    .line 77
    :cond_0
    iget v5, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mCurrFloorNum:I

    if-ne v4, v5, :cond_1

    .line 79
    iget-object v5, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mStairRectF:Landroid/graphics/RectF;

    add-int/lit8 v6, v4, 0x1

    int-to-float v6, v6

    mul-float v6, v6, v0

    sub-float v7, v3, v6

    add-float/2addr v7, v1

    add-float/2addr v6, v2

    iget v8, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mCurrAnimatedValue:F

    mul-float v6, v6, v8

    int-to-float v8, v4

    mul-float v8, v8, v0

    sub-float v8, v3, v8

    invoke-virtual {v5, v2, v7, v6, v8}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_1

    .line 83
    :cond_1
    iget-object v5, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mStairRectF:Landroid/graphics/RectF;

    add-int/lit8 v6, v4, 0x1

    int-to-float v6, v6

    mul-float v6, v6, v0

    sub-float v7, v3, v6

    add-float/2addr v7, v1

    add-float/2addr v6, v2

    int-to-float v8, v4

    mul-float v8, v8, v0

    sub-float v8, v3, v8

    invoke-virtual {v5, v2, v7, v6, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 85
    :goto_1
    iget-object v5, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mStairRectF:Landroid/graphics/RectF;

    iget-object v6, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    return-void
.end method

.method protected prepareEnd()V
    .locals 1

    const/4 v0, 0x0

    .line 100
    iput v0, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mCurrFloorNum:I

    const/4 v0, 0x0

    .line 101
    iput v0, p0, Lcom/zyao89/view/zloading/rect/StairsRectBuilder;->mCurrAnimatedValue:F

    return-void
.end method

.method protected prepareStart(Landroid/animation/ValueAnimator;)V
    .locals 2

    const-wide/16 v0, 0x1f4

    .line 93
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 94
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void
.end method
