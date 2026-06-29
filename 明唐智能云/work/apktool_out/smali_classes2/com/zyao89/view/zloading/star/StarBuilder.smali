.class public Lcom/zyao89/view/zloading/star/StarBuilder;
.super Lcom/zyao89/view/zloading/ZLoadingBuilder;
.source "StarBuilder.java"


# instance fields
.field private final mAnimatorUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

.field private mFullPaint:Landroid/graphics/Paint;

.field private mOffsetTranslateY:F

.field private mOvalRectF:Landroid/graphics/RectF;

.field private mShadowAnimator:Landroid/animation/ValueAnimator;

.field private mShadowWidth:F

.field private mStarInMidR:F

.field private mStarInR:F

.field private mStarOutMidR:F

.field private mStarOutR:F

.field private mStarPath:Landroid/graphics/Path;

.field private mStartAngle:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;-><init>()V

    .line 39
    new-instance v0, Lcom/zyao89/view/zloading/star/StarBuilder$1;

    invoke-direct {v0, p0}, Lcom/zyao89/view/zloading/star/StarBuilder$1;-><init>(Lcom/zyao89/view/zloading/star/StarBuilder;)V

    iput-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mAnimatorUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    return-void
.end method

.method static synthetic access$000(Lcom/zyao89/view/zloading/star/StarBuilder;)F
    .locals 0

    .line 24
    iget p0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mOffsetTranslateY:F

    return p0
.end method

.method static synthetic access$002(Lcom/zyao89/view/zloading/star/StarBuilder;F)F
    .locals 0

    .line 24
    iput p1, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mOffsetTranslateY:F

    return p1
.end method

.method static synthetic access$100(Lcom/zyao89/view/zloading/star/StarBuilder;)F
    .locals 0

    .line 24
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterY()F

    move-result p0

    return p0
.end method

.method static synthetic access$202(Lcom/zyao89/view/zloading/star/StarBuilder;F)F
    .locals 0

    .line 24
    iput p1, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowWidth:F

    return p1
.end method

.method private createStarPath(II)Landroid/graphics/Path;
    .locals 11

    .line 113
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    const/16 v1, 0x168

    .line 114
    div-int/2addr v1, p1

    .line 116
    div-int/lit8 v2, v1, 0x2

    .line 117
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterX()F

    move-result v3

    iget v4, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarOutMidR:F

    add-int/lit8 v5, p2, -0x5

    invoke-virtual {p0, v5}, Lcom/zyao89/view/zloading/star/StarBuilder;->cos(I)F

    move-result v6

    mul-float v4, v4, v6

    add-float/2addr v3, v4

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterY()F

    move-result v4

    iget v6, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarOutMidR:F

    invoke-virtual {p0, v5}, Lcom/zyao89/view/zloading/star/StarBuilder;->sin(I)F

    move-result v5

    mul-float v6, v6, v5

    add-float/2addr v4, v6

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p1, :cond_0

    mul-int v4, v1, v3

    add-int/2addr v4, p2

    .line 121
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterX()F

    move-result v5

    iget v6, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarOutMidR:F

    add-int/lit8 v7, v4, -0x5

    invoke-virtual {p0, v7}, Lcom/zyao89/view/zloading/star/StarBuilder;->cos(I)F

    move-result v8

    mul-float v6, v6, v8

    add-float/2addr v5, v6

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterY()F

    move-result v6

    iget v8, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarOutMidR:F

    invoke-virtual {p0, v7}, Lcom/zyao89/view/zloading/star/StarBuilder;->sin(I)F

    move-result v7

    mul-float v8, v8, v7

    add-float/2addr v6, v8

    invoke-virtual {v0, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 123
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterX()F

    move-result v5

    iget v6, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarOutR:F

    invoke-virtual {p0, v4}, Lcom/zyao89/view/zloading/star/StarBuilder;->cos(I)F

    move-result v7

    mul-float v6, v6, v7

    add-float/2addr v5, v6

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterY()F

    move-result v6

    iget v7, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarOutR:F

    invoke-virtual {p0, v4}, Lcom/zyao89/view/zloading/star/StarBuilder;->sin(I)F

    move-result v8

    mul-float v7, v7, v8

    add-float/2addr v6, v7

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterX()F

    move-result v7

    iget v8, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarOutMidR:F

    add-int/lit8 v9, v4, 0x5

    invoke-virtual {p0, v9}, Lcom/zyao89/view/zloading/star/StarBuilder;->cos(I)F

    move-result v10

    mul-float v8, v8, v10

    add-float/2addr v7, v8

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterY()F

    move-result v8

    iget v10, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarOutMidR:F

    invoke-virtual {p0, v9}, Lcom/zyao89/view/zloading/star/StarBuilder;->sin(I)F

    move-result v9

    mul-float v10, v10, v9

    add-float/2addr v8, v10

    invoke-virtual {v0, v5, v6, v7, v8}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 124
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterX()F

    move-result v5

    iget v6, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarInR:F

    add-int/2addr v4, v2

    add-int/lit8 v7, v4, -0x5

    invoke-virtual {p0, v7}, Lcom/zyao89/view/zloading/star/StarBuilder;->cos(I)F

    move-result v8

    mul-float v6, v6, v8

    add-float/2addr v5, v6

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterY()F

    move-result v6

    iget v8, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarInR:F

    invoke-virtual {p0, v7}, Lcom/zyao89/view/zloading/star/StarBuilder;->sin(I)F

    move-result v7

    mul-float v8, v8, v7

    add-float/2addr v6, v8

    invoke-virtual {v0, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 126
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterX()F

    move-result v5

    iget v6, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarInMidR:F

    invoke-virtual {p0, v4}, Lcom/zyao89/view/zloading/star/StarBuilder;->cos(I)F

    move-result v7

    mul-float v6, v6, v7

    add-float/2addr v5, v6

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterY()F

    move-result v6

    iget v7, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarInMidR:F

    invoke-virtual {p0, v4}, Lcom/zyao89/view/zloading/star/StarBuilder;->sin(I)F

    move-result v8

    mul-float v7, v7, v8

    add-float/2addr v6, v7

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterX()F

    move-result v7

    iget v8, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarInR:F

    add-int/lit8 v4, v4, 0x5

    invoke-virtual {p0, v4}, Lcom/zyao89/view/zloading/star/StarBuilder;->cos(I)F

    move-result v9

    mul-float v8, v8, v9

    add-float/2addr v7, v8

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterY()F

    move-result v8

    iget v9, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarInR:F

    invoke-virtual {p0, v4}, Lcom/zyao89/view/zloading/star/StarBuilder;->sin(I)F

    move-result v4

    mul-float v9, v9, v4

    add-float/2addr v8, v9

    invoke-virtual {v0, v5, v6, v7, v8}, Landroid/graphics/Path;->quadTo(FFFF)V

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 128
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    return-object v0
.end method

.method private initAnimator()V
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 66
    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    .line 67
    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 68
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x535

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 69
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x14d

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    .line 70
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private initValue(Landroid/content/Context;)V
    .locals 2

    .line 75
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getAllSize()F

    move-result v0

    const/high16 v1, 0x40a00000    # 5.0f

    .line 76
    invoke-static {p1, v1}, Lcom/zyao89/view/zloading/star/StarBuilder;->dip2px(Landroid/content/Context;F)F

    move-result p1

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarOutR:F

    const p1, 0x3f666666    # 0.9f

    mul-float v0, v0, p1

    .line 77
    iput v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarOutMidR:F

    const v1, 0x3f19999a    # 0.6f

    mul-float v0, v0, v1

    .line 78
    iput v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarInR:F

    mul-float v0, v0, p1

    .line 79
    iput v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarInMidR:F

    const/4 p1, 0x0

    .line 80
    iput p1, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStartAngle:I

    const/4 p1, 0x0

    .line 81
    iput p1, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mOffsetTranslateY:F

    const/4 p1, 0x5

    const/16 v0, -0x12

    .line 84
    invoke-direct {p0, p1, v0}, Lcom/zyao89/view/zloading/star/StarBuilder;->createStarPath(II)Landroid/graphics/Path;

    move-result-object p1

    iput-object p1, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarPath:Landroid/graphics/Path;

    .line 87
    iget p1, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarOutR:F

    iput p1, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowWidth:F

    .line 88
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mOvalRectF:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method protected computeUpdateValue(Landroid/animation/ValueAnimator;F)V
    .locals 0

    const/high16 p1, 0x43b40000    # 360.0f

    mul-float p2, p2, p1

    float-to-int p1, p2

    .line 163
    iput p1, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStartAngle:I

    return-void
.end method

.method protected final cos(I)F
    .locals 4

    int-to-double v0, p1

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double v0, v0, v2

    const-wide v2, 0x4066800000000000L    # 180.0

    div-double/2addr v0, v2

    .line 174
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method protected initParams(Landroid/content/Context;)V
    .locals 3

    .line 53
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mFullPaint:Landroid/graphics/Paint;

    .line 54
    sget-object v2, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 55
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mFullPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 56
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mFullPaint:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 57
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 58
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 60
    invoke-direct {p0, p1}, Lcom/zyao89/view/zloading/star/StarBuilder;->initValue(Landroid/content/Context;)V

    .line 61
    invoke-direct {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->initAnimator()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 94
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 95
    iget v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mOffsetTranslateY:F

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 96
    iget v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStartAngle:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterX()F

    move-result v1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterY()F

    move-result v2

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 97
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mStarPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 98
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 100
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mOvalRectF:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterX()F

    move-result v1

    iget v2, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowWidth:F

    sub-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getIntrinsicHeight()F

    move-result v2

    const/high16 v3, 0x41a00000    # 20.0f

    sub-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getViewCenterX()F

    move-result v3

    iget v4, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowWidth:F

    add-float/2addr v3, v4

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/StarBuilder;->getIntrinsicHeight()F

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    sub-float/2addr v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 101
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mOvalRectF:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method protected prepareEnd()V
    .locals 3

    .line 153
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    .line 154
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllListeners()V

    .line 155
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 156
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 157
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    return-void
.end method

.method protected prepareStart(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 141
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 143
    iget-object p1, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowAnimator:Landroid/animation/ValueAnimator;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 144
    iget-object p1, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x535

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 145
    iget-object p1, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x14d

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    .line 146
    iget-object p1, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowAnimator:Landroid/animation/ValueAnimator;

    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mAnimatorUpdateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 147
    iget-object p1, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mShadowAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method protected setAlpha(I)V
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method protected setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method

.method protected final sin(I)F
    .locals 4

    int-to-double v0, p1

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double v0, v0, v2

    const-wide v2, 0x4066800000000000L    # 180.0

    div-double/2addr v0, v2

    .line 179
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method
