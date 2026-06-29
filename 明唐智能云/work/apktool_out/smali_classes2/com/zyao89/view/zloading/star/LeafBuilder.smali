.class public Lcom/zyao89/view/zloading/star/LeafBuilder;
.super Lcom/zyao89/view/zloading/ZLoadingBuilder;
.source "LeafBuilder.java"


# static fields
.field private static final FINAL_STATE:I = 0x2


# instance fields
.field private mCenterCircleR:F

.field private mCurrAnimatorState:I

.field private mFullPaint:Landroid/graphics/Paint;

.field private mRotateAngle:I

.field private mStarInMidR:F

.field private mStarInR:F

.field private mStarOutMidR:F

.field private mStarOutR:F

.field private mStarPath:Landroid/graphics/Path;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;-><init>()V

    const/4 v0, 0x0

    .line 35
    iput v0, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mCurrAnimatorState:I

    return-void
.end method

.method private createStarPath(Landroid/graphics/Path;II)V
    .locals 10

    .line 100
    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    const/16 v0, 0x168

    .line 101
    div-int/2addr v0, p2

    .line 103
    div-int/lit8 v1, v0, 0x2

    .line 104
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterX()F

    move-result v2

    iget v3, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarOutMidR:F

    add-int/lit8 v4, p3, -0x5

    invoke-virtual {p0, v4}, Lcom/zyao89/view/zloading/star/LeafBuilder;->cos(I)F

    move-result v5

    mul-float v3, v3, v5

    add-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterY()F

    move-result v3

    iget v5, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarOutMidR:F

    invoke-virtual {p0, v4}, Lcom/zyao89/view/zloading/star/LeafBuilder;->sin(I)F

    move-result v4

    mul-float v5, v5, v4

    add-float/2addr v3, v5

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p2, :cond_0

    mul-int v3, v0, v2

    add-int/2addr v3, p3

    .line 108
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterX()F

    move-result v4

    iget v5, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarOutMidR:F

    add-int/lit8 v6, v3, -0x5

    invoke-virtual {p0, v6}, Lcom/zyao89/view/zloading/star/LeafBuilder;->cos(I)F

    move-result v7

    mul-float v5, v5, v7

    add-float/2addr v4, v5

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterY()F

    move-result v5

    iget v7, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarOutMidR:F

    invoke-virtual {p0, v6}, Lcom/zyao89/view/zloading/star/LeafBuilder;->sin(I)F

    move-result v6

    mul-float v7, v7, v6

    add-float/2addr v5, v7

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 110
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterX()F

    move-result v4

    iget v5, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarOutR:F

    invoke-virtual {p0, v3}, Lcom/zyao89/view/zloading/star/LeafBuilder;->cos(I)F

    move-result v6

    mul-float v5, v5, v6

    add-float/2addr v4, v5

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterY()F

    move-result v5

    iget v6, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarOutR:F

    invoke-virtual {p0, v3}, Lcom/zyao89/view/zloading/star/LeafBuilder;->sin(I)F

    move-result v7

    mul-float v6, v6, v7

    add-float/2addr v5, v6

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterX()F

    move-result v6

    iget v7, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarOutMidR:F

    add-int/lit8 v8, v3, 0x5

    invoke-virtual {p0, v8}, Lcom/zyao89/view/zloading/star/LeafBuilder;->cos(I)F

    move-result v9

    mul-float v7, v7, v9

    add-float/2addr v6, v7

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterY()F

    move-result v7

    iget v9, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarOutMidR:F

    invoke-virtual {p0, v8}, Lcom/zyao89/view/zloading/star/LeafBuilder;->sin(I)F

    move-result v8

    mul-float v9, v9, v8

    add-float/2addr v7, v9

    invoke-virtual {p1, v4, v5, v6, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 111
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterX()F

    move-result v4

    iget v5, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarInR:F

    add-int/2addr v3, v1

    add-int/lit8 v6, v3, -0x5

    invoke-virtual {p0, v6}, Lcom/zyao89/view/zloading/star/LeafBuilder;->cos(I)F

    move-result v7

    mul-float v5, v5, v7

    add-float/2addr v4, v5

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterY()F

    move-result v5

    iget v7, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarInR:F

    invoke-virtual {p0, v6}, Lcom/zyao89/view/zloading/star/LeafBuilder;->sin(I)F

    move-result v6

    mul-float v7, v7, v6

    add-float/2addr v5, v7

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 113
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterX()F

    move-result v4

    iget v5, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarInMidR:F

    invoke-virtual {p0, v3}, Lcom/zyao89/view/zloading/star/LeafBuilder;->cos(I)F

    move-result v6

    mul-float v5, v5, v6

    add-float/2addr v4, v5

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterY()F

    move-result v5

    iget v6, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarInMidR:F

    invoke-virtual {p0, v3}, Lcom/zyao89/view/zloading/star/LeafBuilder;->sin(I)F

    move-result v7

    mul-float v6, v6, v7

    add-float/2addr v5, v6

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterX()F

    move-result v6

    iget v7, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarInR:F

    add-int/lit8 v3, v3, 0x5

    invoke-virtual {p0, v3}, Lcom/zyao89/view/zloading/star/LeafBuilder;->cos(I)F

    move-result v8

    mul-float v7, v7, v8

    add-float/2addr v6, v7

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterY()F

    move-result v7

    iget v8, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarInR:F

    invoke-virtual {p0, v3}, Lcom/zyao89/view/zloading/star/LeafBuilder;->sin(I)F

    move-result v3

    mul-float v8, v8, v3

    add-float/2addr v7, v8

    invoke-virtual {p1, v4, v5, v6, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 115
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    return-void
.end method

.method private initPaint()V
    .locals 3

    .line 65
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mFullPaint:Landroid/graphics/Paint;

    .line 66
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 67
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mFullPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 68
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mFullPaint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 69
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 70
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    return-void
.end method


# virtual methods
.method protected computeUpdateValue(Landroid/animation/ValueAnimator;F)V
    .locals 3

    .line 139
    iget p1, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mCurrAnimatorState:I

    const/high16 v0, 0x43b40000    # 360.0f

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    if-eq p1, v1, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 149
    :cond_0
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getAllSize()F

    move-result p1

    sub-float/2addr v2, p2

    mul-float p1, p1, v2

    iput p1, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarOutMidR:F

    goto :goto_0

    :cond_1
    sub-float/2addr v2, p2

    mul-float v2, v2, v0

    float-to-int p1, v2

    .line 146
    iput p1, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mRotateAngle:I

    goto :goto_0

    .line 142
    :cond_2
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getAllSize()F

    move-result p1

    mul-float p1, p1, p2

    iput p1, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarOutMidR:F

    mul-float p2, p2, v0

    float-to-int p1, p2

    .line 143
    iput p1, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mRotateAngle:I

    :goto_0
    return-void
.end method

.method protected final cos(I)F
    .locals 4

    int-to-double v0, p1

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double v0, v0, v2

    const-wide v2, 0x4066800000000000L    # 180.0

    div-double/2addr v0, v2

    .line 171
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method protected initParams(Landroid/content/Context;)V
    .locals 2

    .line 41
    invoke-direct {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->initPaint()V

    .line 44
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getAllSize()F

    move-result v0

    iput v0, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarOutR:F

    const v1, 0x3f666666    # 0.9f

    mul-float v1, v1, v0

    .line 46
    iput v1, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarOutMidR:F

    const v1, 0x3f333333    # 0.7f

    mul-float v1, v1, v0

    .line 48
    iput v1, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarInR:F

    const v1, 0x3e99999a    # 0.3f

    mul-float v0, v0, v1

    .line 50
    iput v0, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarInMidR:F

    const/high16 v0, 0x40400000    # 3.0f

    .line 53
    invoke-static {p1, v0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->dip2px(Landroid/content/Context;F)F

    move-result p1

    iput p1, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mCenterCircleR:F

    const/4 p1, 0x0

    .line 55
    iput p1, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mRotateAngle:I

    .line 57
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarPath:Landroid/graphics/Path;

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 1

    .line 157
    iget p1, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mCurrAnimatorState:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mCurrAnimatorState:I

    const/4 v0, 0x2

    if-le p1, v0, :cond_0

    const/4 p1, 0x0

    .line 159
    iput p1, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mCurrAnimatorState:I

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 76
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 78
    iget v0, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mRotateAngle:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterX()F

    move-result v1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterY()F

    move-result v2

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 80
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarPath:Landroid/graphics/Path;

    const/4 v1, 0x5

    const/16 v2, -0x12

    invoke-direct {p0, v0, v1, v2}, Lcom/zyao89/view/zloading/star/LeafBuilder;->createStarPath(Landroid/graphics/Path;II)V

    .line 82
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarPath:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterX()F

    move-result v1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/star/LeafBuilder;->getViewCenterY()F

    move-result v2

    iget v3, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mCenterCircleR:F

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 84
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarPath:Landroid/graphics/Path;

    sget-object v1, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 86
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mStarPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 87
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected prepareEnd()V
    .locals 0

    return-void
.end method

.method protected prepareStart(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 127
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void
.end method

.method protected setAlpha(I)V
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method protected setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/LeafBuilder;->mFullPaint:Landroid/graphics/Paint;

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

    .line 176
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method
