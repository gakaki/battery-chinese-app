.class public Lcom/g/gysdk/view/GTGifView;
.super Landroid/view/View;


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private a:I

.field private b:Landroid/graphics/Movie;

.field private c:J

.field private d:I

.field private e:F

.field private f:F

.field private g:F

.field private h:I

.field private i:I

.field private volatile j:Z

.field private k:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Landroid/util/AttributeSet;

    invoke-direct {p0, p1, v0}, Lcom/g/gysdk/view/GTGifView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    sget v0, Lcom/g/gysdk/R$styleable;->gtCustomTheme_gtGifViewStyle:I

    invoke-direct {p0, p1, p2, v0}, Lcom/g/gysdk/view/GTGifView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/g/gysdk/view/GTGifView;->k:Z

    invoke-direct {p0, p1, p2, p3}, Lcom/g/gysdk/view/GTGifView;->a(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private a(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/g/gysdk/view/GTGifView;->setLayerType(ILandroid/graphics/Paint;)V

    sget-object v0, Lcom/g/gysdk/R$styleable;->gtGifView:[I

    sget v1, Lcom/g/gysdk/R$style;->gtWidget_GifView:I

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    sget p2, Lcom/g/gysdk/R$styleable;->gtGifView_gtGif:I

    const/4 p3, -0x1

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/g/gysdk/view/GTGifView;->a:I

    sget p2, Lcom/g/gysdk/R$styleable;->gtGifView_gtPaused:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/g/gysdk/view/GTGifView;->j:Z

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    iget p1, p0, Lcom/g/gysdk/view/GTGifView;->a:I

    if-eq p1, p3, :cond_0

    invoke-virtual {p0}, Lcom/g/gysdk/view/GTGifView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget p2, p0, Lcom/g/gysdk/view/GTGifView;->a:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/Movie;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Movie;

    move-result-object p1

    iput-object p1, p0, Lcom/g/gysdk/view/GTGifView;->b:Landroid/graphics/Movie;

    :cond_0
    return-void
.end method

.method private a(Landroid/graphics/Canvas;)V
    .locals 4

    iget-object v0, p0, Lcom/g/gysdk/view/GTGifView;->b:Landroid/graphics/Movie;

    iget v1, p0, Lcom/g/gysdk/view/GTGifView;->d:I

    invoke-virtual {v0, v1}, Landroid/graphics/Movie;->setTime(I)Z

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    new-instance v0, Landroid/graphics/PaintFlagsDrawFilter;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Landroid/graphics/PaintFlagsDrawFilter;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->setDrawFilter(Landroid/graphics/DrawFilter;)V

    iget v0, p0, Lcom/g/gysdk/view/GTGifView;->g:F

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v0, p0, Lcom/g/gysdk/view/GTGifView;->b:Landroid/graphics/Movie;

    iget v1, p0, Lcom/g/gysdk/view/GTGifView;->e:F

    iget v2, p0, Lcom/g/gysdk/view/GTGifView;->g:F

    div-float/2addr v1, v2

    iget v3, p0, Lcom/g/gysdk/view/GTGifView;->f:F

    div-float/2addr v3, v2

    invoke-virtual {v0, p1, v1, v3}, Landroid/graphics/Movie;->draw(Landroid/graphics/Canvas;FF)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private c()V
    .locals 1

    iget-boolean v0, p0, Lcom/g/gysdk/view/GTGifView;->k:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/g/gysdk/view/GTGifView;->postInvalidateOnAnimation()V

    :cond_0
    return-void
.end method

.method private d()V
    .locals 7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/g/gysdk/view/GTGifView;->c:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_0

    iput-wide v0, p0, Lcom/g/gysdk/view/GTGifView;->c:J

    :cond_0
    iget-object v2, p0, Lcom/g/gysdk/view/GTGifView;->b:Landroid/graphics/Movie;

    invoke-virtual {v2}, Landroid/graphics/Movie;->duration()I

    move-result v2

    if-nez v2, :cond_1

    const/16 v2, 0x3e8

    :cond_1
    iget-wide v3, p0, Lcom/g/gysdk/view/GTGifView;->c:J

    sub-long/2addr v0, v3

    int-to-long v2, v2

    rem-long/2addr v0, v2

    long-to-int v1, v0

    iput v1, p0, Lcom/g/gysdk/view/GTGifView;->d:I

    return-void
.end method


# virtual methods
.method public a()V
    .locals 4

    iget-boolean v0, p0, Lcom/g/gysdk/view/GTGifView;->j:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/g/gysdk/view/GTGifView;->j:Z

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/GTGifView;->setVisibility(I)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget v2, p0, Lcom/g/gysdk/view/GTGifView;->d:I

    int-to-long v2, v2

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/g/gysdk/view/GTGifView;->c:J

    invoke-virtual {p0}, Lcom/g/gysdk/view/GTGifView;->invalidate()V

    :cond_0
    return-void
.end method

.method public b()V
    .locals 1

    iget-boolean v0, p0, Lcom/g/gysdk/view/GTGifView;->j:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/g/gysdk/view/GTGifView;->j:Z

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/GTGifView;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/g/gysdk/view/GTGifView;->invalidate()V

    :cond_0
    return-void
.end method

.method public getGifResource()I
    .locals 1

    iget v0, p0, Lcom/g/gysdk/view/GTGifView;->a:I

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/view/GTGifView;->b:Landroid/graphics/Movie;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/g/gysdk/view/GTGifView;->j:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/g/gysdk/view/GTGifView;->d()V

    invoke-direct {p0, p1}, Lcom/g/gysdk/view/GTGifView;->a(Landroid/graphics/Canvas;)V

    invoke-direct {p0}, Lcom/g/gysdk/view/GTGifView;->c()V

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/g/gysdk/view/GTGifView;->a(Landroid/graphics/Canvas;)V

    :cond_1
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    move-object p1, p0

    invoke-virtual {p0}, Lcom/g/gysdk/view/GTGifView;->getWidth()I

    move-result p2

    iget p3, p1, Lcom/g/gysdk/view/GTGifView;->h:I

    sub-int/2addr p2, p3

    int-to-float p2, p2

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr p2, p3

    iput p2, p1, Lcom/g/gysdk/view/GTGifView;->e:F

    invoke-virtual {p0}, Lcom/g/gysdk/view/GTGifView;->getHeight()I

    move-result p2

    iget p4, p1, Lcom/g/gysdk/view/GTGifView;->i:I

    sub-int/2addr p2, p4

    int-to-float p2, p2

    div-float/2addr p2, p3

    iput p2, p1, Lcom/g/gysdk/view/GTGifView;->f:F

    invoke-virtual {p0}, Lcom/g/gysdk/view/GTGifView;->getVisibility()I

    move-result p2

    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-boolean p2, p1, Lcom/g/gysdk/view/GTGifView;->k:Z

    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    iget-object v0, p0, Lcom/g/gysdk/view/GTGifView;->b:Landroid/graphics/Movie;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Movie;->width()I

    move-result v0

    iget-object v1, p0, Lcom/g/gysdk/view/GTGifView;->b:Landroid/graphics/Movie;

    invoke-virtual {v1}, Landroid/graphics/Movie;->height()I

    move-result v1

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v2, :cond_0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    if-le v0, p1, :cond_0

    int-to-float v2, v0

    int-to-float p1, p1

    div-float/2addr v2, p1

    goto :goto_0

    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_0
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    if-le v1, p1, :cond_1

    int-to-float p2, v1

    int-to-float p1, p1

    div-float/2addr p2, p1

    goto :goto_1

    :cond_1
    const/high16 p2, 0x3f800000    # 1.0f

    :goto_1
    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    div-float/2addr v3, p1

    iput v3, p0, Lcom/g/gysdk/view/GTGifView;->g:F

    int-to-float p1, v0

    mul-float p1, p1, v3

    float-to-int p1, p1

    iput p1, p0, Lcom/g/gysdk/view/GTGifView;->h:I

    int-to-float p2, v1

    mul-float p2, p2, v3

    float-to-int p2, p2

    iput p2, p0, Lcom/g/gysdk/view/GTGifView;->i:I

    :goto_2
    invoke-virtual {p0, p1, p2}, Lcom/g/gysdk/view/GTGifView;->setMeasuredDimension(II)V

    return-void

    :cond_2
    invoke-virtual {p0}, Lcom/g/gysdk/view/GTGifView;->getSuggestedMinimumWidth()I

    move-result p1

    invoke-virtual {p0}, Lcom/g/gysdk/view/GTGifView;->getSuggestedMinimumHeight()I

    move-result p2

    goto :goto_2
.end method

.method public onScreenStateChanged(I)V
    .locals 1

    invoke-super {p0, p1}, Landroid/view/View;->onScreenStateChanged(I)V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/g/gysdk/view/GTGifView;->k:Z

    invoke-direct {p0}, Lcom/g/gysdk/view/GTGifView;->c()V

    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    if-nez p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/g/gysdk/view/GTGifView;->k:Z

    invoke-direct {p0}, Lcom/g/gysdk/view/GTGifView;->c()V

    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/g/gysdk/view/GTGifView;->k:Z

    invoke-direct {p0}, Lcom/g/gysdk/view/GTGifView;->c()V

    return-void
.end method

.method public setGifResource(I)V
    .locals 1

    iput p1, p0, Lcom/g/gysdk/view/GTGifView;->a:I

    invoke-virtual {p0}, Lcom/g/gysdk/view/GTGifView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, p0, Lcom/g/gysdk/view/GTGifView;->a:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/Movie;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Movie;

    move-result-object p1

    iput-object p1, p0, Lcom/g/gysdk/view/GTGifView;->b:Landroid/graphics/Movie;

    invoke-virtual {p0}, Lcom/g/gysdk/view/GTGifView;->requestLayout()V

    return-void
.end method
