.class public Lcom/zyao89/view/zloading/clock/ClockBuilder;
.super Lcom/zyao89/view/zloading/clock/CircleBuilder;
.source "ClockBuilder.java"


# instance fields
.field private mBottomBtnRectF:Landroid/graphics/RectF;

.field private mBtnRectF:Landroid/graphics/RectF;

.field private mCircleSpace:F

.field private mFillPaint:Landroid/graphics/Paint;

.field private mOuterRadius:F

.field private mStrokePaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/zyao89/view/zloading/clock/CircleBuilder;-><init>()V

    return-void
.end method

.method private createFillPaint()V
    .locals 2

    .line 57
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mFillPaint:Landroid/graphics/Paint;

    .line 58
    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 59
    iget-object v0, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mFillPaint:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private createStrokePaint()V
    .locals 2

    .line 49
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mStrokePaint:Landroid/graphics/Paint;

    .line 50
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 51
    iget-object v0, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mStrokePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mCircleSpace:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 52
    iget-object v0, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mStrokePaint:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private initOptions(Landroid/content/Context;)V
    .locals 8

    .line 36
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->getAllSize()F

    move-result v0

    const/high16 v1, 0x40800000    # 4.0f

    .line 37
    iput v1, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mCircleSpace:F

    sub-float v1, v0, v1

    .line 38
    iput v1, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mOuterRadius:F

    const/high16 v1, 0x41000000    # 8.0f

    .line 39
    invoke-static {p1, v1}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->dip2px(Landroid/content/Context;F)F

    move-result v1

    const/high16 v2, 0x40400000    # 3.0f

    .line 40
    invoke-static {p1, v2}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->dip2px(Landroid/content/Context;F)F

    move-result v3

    .line 41
    invoke-static {p1, v2}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->dip2px(Landroid/content/Context;F)F

    move-result v2

    const/high16 v4, 0x40000000    # 2.0f

    .line 42
    invoke-static {p1, v4}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->dip2px(Landroid/content/Context;F)F

    move-result p1

    .line 43
    new-instance v5, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->getViewCenterX()F

    move-result v6

    div-float/2addr v1, v4

    sub-float/2addr v6, v1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->getViewCenterY()F

    move-result v7

    sub-float/2addr v7, v0

    sub-float/2addr v7, p1

    sub-float/2addr v7, v3

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->getViewCenterX()F

    move-result v3

    add-float/2addr v3, v1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->getViewCenterY()F

    move-result v1

    sub-float/2addr v1, v0

    sub-float/2addr v1, p1

    invoke-direct {v5, v6, v7, v3, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v5, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mBtnRectF:Landroid/graphics/RectF;

    .line 44
    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->getViewCenterX()F

    move-result v3

    div-float/2addr v2, v4

    sub-float/2addr v3, v2

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->getViewCenterY()F

    move-result v4

    sub-float/2addr v4, v0

    sub-float/2addr v4, p1

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->getViewCenterX()F

    move-result p1

    add-float/2addr p1, v2

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->getViewCenterY()F

    move-result v2

    sub-float/2addr v2, v0

    invoke-direct {v1, v3, v4, p1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v1, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mBottomBtnRectF:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method protected initParams(Landroid/content/Context;)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lcom/zyao89/view/zloading/clock/CircleBuilder;->initParams(Landroid/content/Context;)V

    .line 29
    invoke-direct {p0, p1}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->initOptions(Landroid/content/Context;)V

    .line 30
    invoke-direct {p0}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->createStrokePaint()V

    .line 31
    invoke-direct {p0}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->createFillPaint()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 66
    invoke-super {p0, p1}, Lcom/zyao89/view/zloading/clock/CircleBuilder;->onDraw(Landroid/graphics/Canvas;)V

    .line 68
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->getViewCenterX()F

    move-result v0

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->getViewCenterY()F

    move-result v1

    iget v2, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mOuterRadius:F

    iget-object v3, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 71
    iget-object v0, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mBtnRectF:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mFillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 72
    iget-object v0, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mBottomBtnRectF:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mFillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 75
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 76
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->getViewCenterX()F

    move-result v0

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/clock/ClockBuilder;->getViewCenterY()F

    move-result v1

    const/high16 v2, 0x42340000    # 45.0f

    invoke-virtual {p1, v2, v0, v1}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 77
    iget-object v0, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mBottomBtnRectF:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mFillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 78
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    const/4 v0, 0x0

    const/high16 v1, 0x41a00000    # 20.0f

    .line 80
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    return-void
.end method

.method protected setAlpha(I)V
    .locals 1

    .line 86
    invoke-super {p0, p1}, Lcom/zyao89/view/zloading/clock/CircleBuilder;->setAlpha(I)V

    .line 87
    iget-object v0, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 88
    iget-object v0, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method protected setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 94
    invoke-super {p0, p1}, Lcom/zyao89/view/zloading/clock/CircleBuilder;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 95
    iget-object v0, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 96
    iget-object v0, p0, Lcom/zyao89/view/zloading/clock/ClockBuilder;->mFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
