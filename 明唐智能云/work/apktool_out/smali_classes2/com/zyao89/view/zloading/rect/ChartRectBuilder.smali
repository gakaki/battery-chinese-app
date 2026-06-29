.class public Lcom/zyao89/view/zloading/rect/ChartRectBuilder;
.super Lcom/zyao89/view/zloading/base/BaseStateBuilder;
.source "ChartRectBuilder.java"


# instance fields
.field private final ANIMATE_DURATION_TIME:I

.field private final SUM_NUM:I

.field private volatile mCurrAnimatedValue:F

.field private volatile mCurrStateNum:I

.field private mPaint:Landroid/graphics/Paint;

.field private mR:F

.field private mStairRectF:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Lcom/zyao89/view/zloading/base/BaseStateBuilder;-><init>()V

    const/4 v0, 0x5

    .line 22
    iput v0, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->SUM_NUM:I

    const/16 v0, 0x1f4

    .line 26
    iput v0, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->ANIMATE_DURATION_TIME:I

    const/4 v0, 0x0

    .line 30
    iput v0, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mCurrStateNum:I

    const/4 v0, 0x0

    .line 31
    iput v0, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mCurrAnimatedValue:F

    return-void
.end method


# virtual methods
.method protected getStateCount()I
    .locals 1

    const/4 v0, 0x6

    return v0
.end method

.method protected initParams(Landroid/content/Context;Landroid/graphics/Paint;)V
    .locals 0

    .line 45
    iput-object p2, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mPaint:Landroid/graphics/Paint;

    .line 46
    sget-object p1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 47
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->getAllSize()F

    move-result p1

    iput p1, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mR:F

    .line 48
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mStairRectF:Landroid/graphics/RectF;

    return-void
.end method

.method protected onComputeUpdateValue(Landroid/animation/ValueAnimator;FI)V
    .locals 0

    .line 54
    iput p3, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mCurrStateNum:I

    .line 55
    iput p2, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mCurrAnimatedValue:F

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 62
    iget v0, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mR:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v0, v0, v1

    const/high16 v1, 0x40a00000    # 5.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v2, v0, v1

    .line 65
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->getViewCenterX()F

    move-result v3

    iget v4, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mR:F

    sub-float/2addr v3, v4

    .line 66
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->getViewCenterY()F

    move-result v4

    iget v5, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mR:F

    add-float/2addr v4, v5

    .line 69
    iget-object v5, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mStairRectF:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->setEmpty()V

    const/4 v5, 0x0

    :goto_0
    const/4 v6, 0x5

    if-ge v5, v6, :cond_2

    .line 72
    iget v6, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mCurrStateNum:I

    if-le v5, v6, :cond_0

    goto :goto_2

    .line 76
    :cond_0
    iget v6, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mCurrAnimatedValue:F

    sub-float/2addr v6, v1

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    sub-float v6, v1, v6

    mul-float v6, v6, v0

    .line 77
    rem-int/lit8 v7, v5, 0x3

    .line 78
    iget v8, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mCurrStateNum:I

    if-ne v5, v8, :cond_1

    .line 80
    iget-object v6, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mStairRectF:Landroid/graphics/RectF;

    int-to-float v8, v5

    mul-float v8, v8, v0

    add-float/2addr v8, v3

    add-int/lit8 v7, v7, 0x1

    int-to-float v7, v7

    mul-float v7, v7, v0

    iget v9, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mCurrAnimatedValue:F

    mul-float v7, v7, v9

    sub-float v7, v4, v7

    add-int/lit8 v9, v5, 0x1

    int-to-float v9, v9

    mul-float v9, v9, v0

    add-float/2addr v9, v3

    sub-float/2addr v9, v2

    invoke-virtual {v6, v8, v7, v9, v4}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_1

    .line 84
    :cond_1
    iget-object v8, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mStairRectF:Landroid/graphics/RectF;

    int-to-float v9, v5

    mul-float v9, v9, v0

    add-float/2addr v9, v3

    add-int/lit8 v7, v7, 0x1

    int-to-float v7, v7

    mul-float v7, v7, v0

    sub-float v7, v4, v7

    sub-float/2addr v7, v6

    add-int/lit8 v6, v5, 0x1

    int-to-float v6, v6

    mul-float v6, v6, v0

    add-float/2addr v6, v3

    sub-float/2addr v6, v2

    invoke-virtual {v8, v9, v7, v6, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 86
    :goto_1
    iget-object v6, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mStairRectF:Landroid/graphics/RectF;

    iget-object v7, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    return-void
.end method

.method protected prepareEnd()V
    .locals 1

    const/4 v0, 0x0

    .line 100
    iput v0, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mCurrStateNum:I

    const/4 v0, 0x0

    .line 101
    iput v0, p0, Lcom/zyao89/view/zloading/rect/ChartRectBuilder;->mCurrAnimatedValue:F

    return-void
.end method

.method protected prepareStart(Landroid/animation/ValueAnimator;)V
    .locals 2

    const-wide/16 v0, 0x1f4

    .line 94
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    return-void
.end method
