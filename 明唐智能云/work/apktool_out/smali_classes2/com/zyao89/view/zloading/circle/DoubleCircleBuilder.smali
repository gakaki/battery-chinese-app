.class public Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;
.super Lcom/zyao89/view/zloading/ZLoadingBuilder;
.source "DoubleCircleBuilder.java"


# static fields
.field private static final INTER_CIRCLE_ANGLE:I = 0x5a

.field private static final OUTER_CIRCLE_ANGLE:I = 0x10e


# instance fields
.field private mInnerCircleRectF:Landroid/graphics/RectF;

.field private mOuterCircleRectF:Landroid/graphics/RectF;

.field private mRotateAngle:I

.field private mStrokePaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;-><init>()V

    return-void
.end method

.method private initPaint(F)V
    .locals 3

    .line 54
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    .line 55
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 56
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 57
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 58
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 59
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 60
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 61
    iget-object p1, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method


# virtual methods
.method protected computeUpdateValue(Landroid/animation/ValueAnimator;F)V
    .locals 0

    const/high16 p1, 0x43b40000    # 360.0f

    mul-float p2, p2, p1

    float-to-int p1, p2

    .line 96
    iput p1, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mRotateAngle:I

    return-void
.end method

.method protected initParams(Landroid/content/Context;)V
    .locals 6

    .line 34
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->getAllSize()F

    move-result p1

    const v0, 0x3f19999a    # 0.6f

    mul-float v0, v0, p1

    const v1, 0x3ecccccd    # 0.4f

    mul-float v1, v1, v0

    .line 38
    invoke-direct {p0, v1}, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->initPaint(F)V

    const/4 v1, 0x0

    .line 40
    iput v1, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mRotateAngle:I

    .line 42
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mOuterCircleRectF:Landroid/graphics/RectF;

    .line 43
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->getViewCenterX()F

    move-result v2

    sub-float/2addr v2, p1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->getViewCenterY()F

    move-result v3

    sub-float/2addr v3, p1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->getViewCenterX()F

    move-result v4

    add-float/2addr v4, p1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->getViewCenterY()F

    move-result v5

    add-float/2addr v5, p1

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 44
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mInnerCircleRectF:Landroid/graphics/RectF;

    .line 45
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->getViewCenterX()F

    move-result v1

    sub-float/2addr v1, v0

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->getViewCenterY()F

    move-result v2

    sub-float/2addr v2, v0

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->getViewCenterX()F

    move-result v3

    add-float/2addr v3, v0

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->getViewCenterY()F

    move-result v4

    add-float/2addr v4, v0

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 67
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 69
    iget-object v1, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mOuterCircleRectF:Landroid/graphics/RectF;

    iget v0, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mRotateAngle:I

    rem-int/lit16 v0, v0, 0x168

    int-to-float v2, v0

    iget-object v5, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    const/high16 v3, 0x43870000    # 270.0f

    const/4 v4, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 71
    iget-object v7, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mInnerCircleRectF:Landroid/graphics/RectF;

    iget v0, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mRotateAngle:I

    rem-int/lit16 v0, v0, 0x168

    rsub-int v0, v0, 0x10e

    int-to-float v8, v0

    iget-object v11, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    const/high16 v9, 0x42b40000    # 90.0f

    const/4 v10, 0x0

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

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
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method protected setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/DoubleCircleBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
