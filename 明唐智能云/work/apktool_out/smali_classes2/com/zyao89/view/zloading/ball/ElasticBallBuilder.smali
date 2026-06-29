.class public Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;
.super Lcom/zyao89/view/zloading/ball/BaseBallBuilder;
.source "ElasticBallBuilder.java"


# static fields
.field private static final DURATION_TIME:J = 0x14dL

.field private static final FINAL_STATE:I = 0x2

.field private static final SUM_POINT_POS:I = 0x5


# instance fields
.field private final mBGCircles:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;",
            ">;"
        }
    .end annotation
.end field

.field private mBallR:F

.field private mCanvasTranslateOffset:F

.field private mCurrAnimatorState:I

.field private mCurrPointPos:I

.field private mIsReverse:Z

.field private mPath:Landroid/graphics/Path;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;-><init>()V

    .line 31
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBGCircles:Ljava/util/LinkedList;

    const/4 v0, 0x0

    .line 35
    iput v0, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCurrAnimatorState:I

    .line 39
    iput-boolean v0, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mIsReverse:Z

    .line 41
    iput v0, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCurrPointPos:I

    return-void
.end method

.method private drawBG(Landroid/graphics/Canvas;)V
    .locals 4

    .line 104
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 105
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 106
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBGCircles:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    .line 108
    iget v2, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallR:F

    iget-object v3, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, p1, v2, v3}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->draw(Landroid/graphics/Canvas;FLandroid/graphics/Paint;)V

    goto :goto_0

    .line 110
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private drawBall(Landroid/graphics/Canvas;)V
    .locals 3

    .line 89
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 90
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 91
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBGCircles:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget v1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCanvasTranslateOffset:F

    mul-float v0, v0, v1

    neg-float v0, v0

    .line 92
    iget v2, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCurrPointPos:I

    int-to-float v2, v2

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 93
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-super {p0, p1, v0, v1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->drawBall(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 94
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private initBGPoints()V
    .locals 9

    .line 59
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->getViewCenterX()F

    move-result v0

    .line 60
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->getViewCenterY()F

    move-result v1

    .line 61
    new-instance v2, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    iget v3, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCanvasTranslateOffset:F

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v3, v3, v4

    sub-float v3, v0, v3

    invoke-direct {v2, v3, v1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;-><init>(FF)V

    .line 62
    new-instance v3, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    iget v5, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCanvasTranslateOffset:F

    sub-float v5, v0, v5

    invoke-direct {v3, v5, v1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;-><init>(FF)V

    .line 63
    new-instance v5, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-direct {v5, v0, v1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;-><init>(FF)V

    .line 64
    new-instance v6, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    iget v7, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCanvasTranslateOffset:F

    add-float/2addr v7, v0

    invoke-direct {v6, v7, v1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;-><init>(FF)V

    .line 65
    new-instance v7, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    iget v8, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCanvasTranslateOffset:F

    mul-float v8, v8, v4

    add-float/2addr v0, v8

    invoke-direct {v7, v0, v1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;-><init>(FF)V

    const/4 v0, 0x0

    .line 67
    invoke-virtual {v2, v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setEnabled(Z)V

    .line 68
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBGCircles:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 69
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBGCircles:Ljava/util/LinkedList;

    invoke-virtual {v0, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 70
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBGCircles:Ljava/util/LinkedList;

    invoke-virtual {v0, v5}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 71
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBGCircles:Ljava/util/LinkedList;

    invoke-virtual {v0, v6}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 72
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBGCircles:Ljava/util/LinkedList;

    invoke-virtual {v0, v7}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method protected computeUpdateValue(Landroid/animation/ValueAnimator;F)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 128
    iget v2, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCanvasTranslateOffset:F

    .line 129
    iget-boolean v3, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mIsReverse:Z

    const/4 v4, 0x3

    if-eqz v3, :cond_0

    iget v3, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCurrAnimatorState:I

    add-int/2addr v3, v4

    goto :goto_0

    :cond_0
    iget v3, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCurrAnimatorState:I

    :goto_0
    const/4 v5, 0x7

    const/4 v6, 0x6

    const/4 v9, 0x5

    if-eqz v3, :cond_6

    const/16 v12, 0x8

    const-wide/16 v13, 0x1bc

    const/4 v15, 0x4

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eq v3, v8, :cond_5

    const/4 v8, 0x0

    const-wide/16 v10, 0x29a

    if-eq v3, v7, :cond_4

    const/high16 v16, 0x3f800000    # 1.0f

    if-eq v3, v4, :cond_3

    if-eq v3, v15, :cond_2

    if-eq v3, v9, :cond_1

    goto/16 :goto_1

    .line 174
    :cond_1
    invoke-virtual {v1, v10, v11}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 175
    new-instance v3, Landroid/view/animation/BounceInterpolator;

    invoke-direct {v3}, Landroid/view/animation/BounceInterpolator;-><init>()V

    invoke-virtual {v1, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 176
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v9}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    sub-float v16, v16, p2

    mul-float v2, v2, v16

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 177
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v6}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 178
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v5}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    goto/16 :goto_1

    .line 164
    :cond_2
    invoke-virtual {v1, v13, v14}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 165
    new-instance v3, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 166
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v7}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    sub-float v16, v16, p2

    mul-float v2, v2, v16

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 167
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v4}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 168
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v15}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 169
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v12}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 170
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/16 v3, 0x9

    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 171
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    goto/16 :goto_1

    :cond_3
    const-wide/16 v3, 0x14d

    .line 157
    invoke-virtual {v1, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 158
    new-instance v3, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v1, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 159
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v8}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    sub-float v16, v16, p2

    mul-float v2, v2, v16

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 160
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 161
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/16 v3, 0xb

    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    goto/16 :goto_1

    .line 150
    :cond_4
    invoke-virtual {v1, v10, v11}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 151
    new-instance v3, Landroid/view/animation/BounceInterpolator;

    invoke-direct {v3}, Landroid/view/animation/BounceInterpolator;-><init>()V

    invoke-virtual {v1, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 152
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v8}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    mul-float v2, v2, p2

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 153
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 154
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/16 v3, 0xb

    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    goto/16 :goto_1

    .line 140
    :cond_5
    invoke-virtual {v1, v13, v14}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 141
    new-instance v3, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 142
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v7}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    mul-float v2, v2, p2

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 143
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v4}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 144
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v15}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 145
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v12}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 146
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/16 v3, 0x9

    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 147
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    goto :goto_1

    :cond_6
    const-wide/16 v3, 0x14d

    .line 133
    invoke-virtual {v1, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 134
    new-instance v3, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v1, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 135
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v9}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    mul-float v2, v2, p2

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 136
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v6}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    .line 137
    iget-object v1, v0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v1, v5}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    :goto_1
    return-void
.end method

.method protected initParams(Landroid/content/Context;)V
    .locals 1

    .line 46
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->getAllSize()F

    move-result p1

    const/high16 v0, 0x40a00000    # 5.0f

    div-float/2addr p1, v0

    iput p1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallR:F

    .line 47
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->getIntrinsicWidth()F

    move-result p1

    div-float/2addr p1, v0

    iput p1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCanvasTranslateOffset:F

    .line 48
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mPath:Landroid/graphics/Path;

    .line 49
    invoke-virtual {p0, v0}, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->initPaint(F)V

    .line 50
    iget p1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallR:F

    invoke-virtual {p0, p1}, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->initPoints(F)V

    .line 51
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->initBGPoints()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 4

    .line 186
    iget p1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCurrAnimatorState:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCurrAnimatorState:I

    const/4 v1, 0x2

    if-le p1, v1, :cond_8

    const/4 p1, 0x0

    .line 188
    iput p1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCurrAnimatorState:I

    .line 191
    iget-boolean v1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mIsReverse:Z

    if-eqz v1, :cond_0

    .line 193
    iget v1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCurrPointPos:I

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCurrPointPos:I

    goto :goto_0

    .line 197
    :cond_0
    iget v1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCurrPointPos:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCurrPointPos:I

    .line 201
    :goto_0
    iget v1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCurrPointPos:I

    const/4 v2, 0x4

    if-lt v1, v2, :cond_2

    .line 203
    iput-boolean v0, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mIsReverse:Z

    const/4 v1, 0x3

    .line 204
    iput v1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCurrPointPos:I

    const/4 v1, 0x0

    .line 205
    :goto_1
    iget-object v2, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBGCircles:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 207
    iget-object v2, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBGCircles:Ljava/util/LinkedList;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    .line 208
    iget-object v3, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBGCircles:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->size()I

    move-result v3

    sub-int/2addr v3, v0

    if-ne v1, v3, :cond_1

    .line 210
    invoke-virtual {v2, v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setEnabled(Z)V

    goto :goto_2

    .line 214
    :cond_1
    invoke-virtual {v2, p1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setEnabled(Z)V

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    if-gez v1, :cond_4

    .line 221
    iput-boolean p1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mIsReverse:Z

    .line 222
    iput p1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCurrPointPos:I

    const/4 v1, 0x0

    .line 223
    :goto_3
    iget-object v2, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBGCircles:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 225
    iget-object v2, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBGCircles:Ljava/util/LinkedList;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    if-nez v1, :cond_3

    .line 228
    invoke-virtual {v2, p1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setEnabled(Z)V

    goto :goto_4

    .line 232
    :cond_3
    invoke-virtual {v2, v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setEnabled(Z)V

    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 239
    :cond_4
    iget-boolean v1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mIsReverse:Z

    if-eqz v1, :cond_6

    .line 242
    iget-object p1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    .line 244
    iget v2, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCanvasTranslateOffset:F

    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    goto :goto_5

    .line 246
    :cond_5
    iget-object p1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBGCircles:Ljava/util/LinkedList;

    iget v1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCurrPointPos:I

    add-int/2addr v1, v0

    invoke-virtual {p1, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {p1, v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setEnabled(Z)V

    goto :goto_7

    .line 251
    :cond_6
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    const/4 v2, 0x0

    .line 253
    invoke-virtual {v1, v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setOffsetX(F)V

    goto :goto_6

    .line 255
    :cond_7
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mBGCircles:Ljava/util/LinkedList;

    iget v1, p0, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->mCurrPointPos:I

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0, p1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->setEnabled(Z)V

    :cond_8
    :goto_7
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 78
    invoke-direct {p0, p1}, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->drawBG(Landroid/graphics/Canvas;)V

    .line 79
    invoke-direct {p0, p1}, Lcom/zyao89/view/zloading/ball/ElasticBallBuilder;->drawBall(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected prepareEnd()V
    .locals 0

    return-void
.end method

.method protected prepareStart(Landroid/animation/ValueAnimator;)V
    .locals 2

    const-wide/16 v0, 0x14d

    .line 116
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    return-void
.end method
