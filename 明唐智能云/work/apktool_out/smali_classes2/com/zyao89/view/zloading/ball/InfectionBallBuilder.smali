.class public Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;
.super Lcom/zyao89/view/zloading/ball/BaseBallBuilder;
.source "InfectionBallBuilder.java"


# static fields
.field private static final DURATION_TIME:J = 0x378L

.field private static final DURATION_TIME_1:J = 0xdeL

.field private static final DURATION_TIME_2:J = 0x14dL

.field private static final DURATION_TIME_3:J = 0x535L

.field private static final DURATION_TIME_4:J = 0x535L

.field private static final FINAL_STATE:I = 0x4

.field private static final SUM_POINT_POS:I = 0x3


# instance fields
.field private mBallR:F

.field private mCanvasTranslateOffset:F

.field private mCurrAnimatorState:I

.field private mPath:Landroid/graphics/Path;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput v0, p0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mCurrAnimatorState:I

    return-void
.end method

.method private drawBall(Landroid/graphics/Canvas;)V
    .locals 2

    .line 61
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 62
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 63
    iget v0, p0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mCanvasTranslateOffset:F

    neg-float v0, v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 64
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-super {p0, p1, v0, v1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->drawBall(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 65
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method


# virtual methods
.method protected computeUpdateValue(Landroid/animation/ValueAnimator;F)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    .line 83
    iget v3, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mCanvasTranslateOffset:F

    .line 84
    iget v4, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mCurrAnimatorState:I

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x2

    if-eqz v4, :cond_6

    const/16 v8, 0xb

    const/4 v9, 0x7

    const/4 v10, 0x6

    const/4 v11, 0x5

    const/4 v13, 0x1

    if-eq v4, v13, :cond_5

    const/16 v14, 0xa

    const/16 v15, 0x8

    if-eq v4, v7, :cond_2

    const-wide/16 v12, 0x535

    if-eq v4, v6, :cond_1

    if-eq v4, v5, :cond_0

    goto/16 :goto_3

    .line 135
    :cond_0
    invoke-virtual {v1, v12, v13}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 136
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, v2

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float v3, v3, v2

    float-to-int v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    goto/16 :goto_3

    .line 119
    :cond_1
    invoke-virtual {v1, v12, v13}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 120
    new-instance v4, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v4}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 122
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v15}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    mul-float v4, v2, v3

    add-float v5, v4, v3

    invoke-virtual {v1, v5}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    .line 123
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/16 v6, 0x9

    invoke-virtual {v1, v6}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v5}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    .line 124
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v14}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v5}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    .line 127
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v11}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v4}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 128
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v10}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v4}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 129
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v9}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v4}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 130
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    neg-float v2, v2

    mul-float v2, v2, v3

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 131
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 132
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v8}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    goto/16 :goto_3

    :cond_2
    const-wide/16 v4, 0x14d

    .line 104
    invoke-virtual {v1, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 105
    new-instance v4, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v4}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v1, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const/4 v12, 0x0

    .line 106
    :goto_0
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    if-ge v12, v1, :cond_7

    if-gt v12, v14, :cond_4

    if-ge v12, v15, :cond_3

    goto :goto_1

    .line 114
    :cond_3
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v12}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    mul-float v4, v2, v3

    invoke-virtual {v1, v4}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    goto :goto_2

    .line 110
    :cond_4
    :goto_1
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v12}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    mul-float v4, v2, v3

    add-float/2addr v4, v3

    invoke-virtual {v1, v4}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    :goto_2
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    :cond_5
    const-wide/16 v4, 0xde

    .line 94
    invoke-virtual {v1, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 95
    new-instance v4, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v4}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v1, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 96
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v11}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    mul-float v2, v2, v3

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    .line 97
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v10}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    .line 98
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v9}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    .line 99
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    .line 100
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    .line 101
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v8}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    goto :goto_3

    :cond_6
    const-wide/16 v8, 0x378

    .line 87
    invoke-virtual {v1, v8, v9}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 88
    new-instance v4, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v4}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v1, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 89
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v7}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    mul-float v2, v2, v3

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    .line 90
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v6}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    .line 91
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v5}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    :cond_7
    :goto_3
    return-void
.end method

.method protected initParams(Landroid/content/Context;)V
    .locals 1

    .line 41
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->getAllSize()F

    move-result p1

    const/high16 v0, 0x40400000    # 3.0f

    div-float/2addr p1, v0

    iput p1, p0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallR:F

    .line 42
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->getIntrinsicWidth()F

    move-result p1

    div-float/2addr p1, v0

    iput p1, p0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mCanvasTranslateOffset:F

    .line 43
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mPath:Landroid/graphics/Path;

    const/high16 p1, 0x40a00000    # 5.0f

    .line 44
    invoke-virtual {p0, p1}, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->initPaint(F)V

    .line 45
    iget p1, p0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallR:F

    invoke-virtual {p0, p1}, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->initPoints(F)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 2

    .line 144
    iget p1, p0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mCurrAnimatorState:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mCurrAnimatorState:I

    const/4 v0, 0x4

    if-le p1, v0, :cond_1

    const/4 p1, 0x0

    .line 146
    iput p1, p0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mCurrAnimatorState:I

    .line 147
    iget-object p1, p0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mBallPoints:Ljava/util/LinkedList;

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

    .line 149
    invoke-virtual {v0, v1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetY(F)V

    .line 150
    invoke-virtual {v0, v1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    goto :goto_0

    .line 152
    :cond_0
    iget-object p1, p0, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->mPaint:Landroid/graphics/Paint;

    const/16 v0, 0xff

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    :cond_1
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lcom/zyao89/view/zloading/ball/InfectionBallBuilder;->drawBall(Landroid/graphics/Canvas;)V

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
