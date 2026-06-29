.class public Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;
.super Lcom/zyao89/view/zloading/ZLoadingBuilder;
.source "RotateCircleBuilder.java"


# static fields
.field private static final CIRCLE_NUM:I = 0xa


# instance fields
.field private mDefaultAngle:F

.field private mFullPaint:Landroid/graphics/Paint;

.field private mInterRadius:F

.field private mOuterRadius:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;-><init>()V

    return-void
.end method

.method private drawCircles(Landroid/graphics/Canvas;)V
    .locals 5

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0xa

    if-ge v0, v1, :cond_0

    const/16 v1, 0x24

    mul-int v1, v1, v0

    int-to-float v1, v1

    .line 51
    iget v2, p0, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->mDefaultAngle:F

    add-float/2addr v1, v2

    float-to-int v1, v1

    .line 52
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->getViewCenterX()F

    move-result v2

    iget v3, p0, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->mOuterRadius:F

    invoke-virtual {p0, v1}, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->cos(I)F

    move-result v4

    mul-float v3, v3, v4

    add-float/2addr v2, v3

    .line 53
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->getViewCenterY()F

    move-result v3

    iget v4, p0, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->mOuterRadius:F

    invoke-virtual {p0, v1}, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->sin(I)F

    move-result v1

    mul-float v4, v4, v1

    add-float/2addr v3, v4

    .line 54
    iget-object v1, p0, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->mFullPaint:Landroid/graphics/Paint;

    const/16 v4, 0x19

    mul-int v4, v4, v0

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    int-to-float v1, v0

    .line 55
    iget v4, p0, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->mInterRadius:F

    add-float/2addr v1, v4

    iget-object v4, p0, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private initPaint()V
    .locals 3

    .line 37
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->mFullPaint:Landroid/graphics/Paint;

    .line 38
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 39
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->mFullPaint:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 40
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 41
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 42
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->mFullPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 43
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->mFullPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method


# virtual methods
.method protected computeUpdateValue(Landroid/animation/ValueAnimator;F)V
    .locals 0

    const/high16 p1, 0x43b40000    # 360.0f

    mul-float p2, p2, p1

    .line 86
    iput p2, p0, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->mDefaultAngle:F

    return-void
.end method

.method protected final cos(I)F
    .locals 4

    int-to-double v0, p1

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double v0, v0, v2

    const-wide v2, 0x4066800000000000L    # 180.0

    div-double/2addr v0, v2

    .line 97
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method protected initParams(Landroid/content/Context;)V
    .locals 1

    .line 30
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->getAllSize()F

    move-result v0

    iput v0, p0, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->mOuterRadius:F

    .line 31
    invoke-direct {p0}, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->initPaint()V

    const/high16 v0, 0x40000000    # 2.0f

    .line 32
    invoke-static {p1, v0}, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->dip2px(Landroid/content/Context;F)F

    move-result p1

    iput p1, p0, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->mInterRadius:F

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 62
    invoke-direct {p0, p1}, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->drawCircles(Landroid/graphics/Canvas;)V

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

    .line 68
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->mFullPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method protected setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/zyao89/view/zloading/circle/RotateCircleBuilder;->mFullPaint:Landroid/graphics/Paint;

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

    .line 102
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method
