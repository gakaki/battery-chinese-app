.class public Lcom/zyao89/view/zloading/ball/IntertwineBuilder;
.super Lcom/zyao89/view/zloading/ball/BaseBallBuilder;
.source "IntertwineBuilder.java"


# static fields
.field private static final FINAL_STATE:I = 0x1


# instance fields
.field private mBallR:F

.field private mCurrAnimatorState:I

.field private mPath:Landroid/graphics/Path;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;-><init>()V

    const/4 v0, 0x0

    .line 25
    iput v0, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mCurrAnimatorState:I

    return-void
.end method

.method private drawBall(Landroid/graphics/Canvas;)V
    .locals 2

    .line 49
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 50
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 51
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-super {p0, p1, v0, v1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->drawBall(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 52
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method


# virtual methods
.method protected computeUpdateValue(Landroid/animation/ValueAnimator;F)V
    .locals 5

    .line 70
    iget v0, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mCurrAnimatorState:I

    const/4 v1, 0x7

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    const/4 v4, 0x1

    if-eq v0, v4, :cond_0

    goto/16 :goto_4

    .line 73
    :cond_0
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 74
    :goto_0
    iget-object p1, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p1

    if-ge v3, p1, :cond_4

    .line 76
    iget-object p1, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {p1, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    const/high16 v0, 0x3f800000    # 1.0f

    if-gt v2, v3, :cond_1

    if-gt v3, v1, :cond_1

    .line 79
    iget v4, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mBallR:F

    neg-float v4, v4

    sub-float/2addr v0, p2

    mul-float v4, v4, v0

    invoke-virtual {p1, v4}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 80
    iget v4, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mBallR:F

    neg-float v4, v4

    mul-float v4, v4, v0

    invoke-virtual {p1, v4}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    goto :goto_1

    .line 84
    :cond_1
    iget v4, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mBallR:F

    sub-float/2addr v0, p2

    mul-float v4, v4, v0

    invoke-virtual {p1, v4}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 85
    iget v4, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mBallR:F

    mul-float v4, v4, v0

    invoke-virtual {p1, v4}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 90
    :cond_2
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 91
    :goto_2
    iget-object p1, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p1

    if-ge v3, p1, :cond_4

    .line 93
    iget-object p1, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {p1, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    if-gt v2, v3, :cond_3

    if-gt v3, v1, :cond_3

    .line 96
    iget v0, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mBallR:F

    neg-float v0, v0

    mul-float v0, v0, p2

    invoke-virtual {p1, v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 97
    iget v0, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mBallR:F

    neg-float v0, v0

    mul-float v0, v0, p2

    invoke-virtual {p1, v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    goto :goto_3

    .line 101
    :cond_3
    iget v0, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mBallR:F

    mul-float v0, v0, p2

    invoke-virtual {p1, v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 102
    iget v0, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mBallR:F

    mul-float v0, v0, p2

    invoke-virtual {p1, v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_4
    :goto_4
    return-void
.end method

.method protected initParams(Landroid/content/Context;)V
    .locals 0

    .line 30
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->getAllSize()F

    move-result p1

    iput p1, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mBallR:F

    .line 31
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mPath:Landroid/graphics/Path;

    const/high16 p1, 0x40a00000    # 5.0f

    .line 32
    invoke-virtual {p0, p1}, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->initPaint(F)V

    .line 33
    iget p1, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mBallR:F

    invoke-virtual {p0, p1}, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->initPoints(F)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 2

    .line 112
    iget p1, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mCurrAnimatorState:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mCurrAnimatorState:I

    if-le p1, v0, :cond_0

    const/4 p1, 0x0

    .line 114
    iput p1, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mCurrAnimatorState:I

    .line 115
    iget-object p1, p0, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    const/4 v1, 0x0

    .line 117
    invoke-virtual {v0, v1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    .line 118
    invoke-virtual {v0, v1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lcom/zyao89/view/zloading/ball/IntertwineBuilder;->drawBall(Landroid/graphics/Canvas;)V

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
