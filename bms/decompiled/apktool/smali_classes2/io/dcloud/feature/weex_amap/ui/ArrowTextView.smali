.class public Lio/dcloud/feature/weex_amap/ui/ArrowTextView;
.super Landroid/widget/TextView;
.source "ArrowTextView.java"


# instance fields
.field private defPadding:I

.field private isSharp:Z

.field private mPadding:I

.field private mRadius:I

.field private mStrokeColor:I

.field private mStrokeWidth:I

.field private mTextBgColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "isSharp"
        }
    .end annotation

    .line 20
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput p1, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mRadius:I

    const/high16 v0, -0x1000000

    iput v0, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mTextBgColor:I

    const/16 v0, 0xa

    iput v0, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->defPadding:I

    iput p1, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mStrokeWidth:I

    iput p1, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mPadding:I

    iput p1, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mStrokeColor:I

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->isSharp:Z

    if-nez p2, :cond_0

    iput p1, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->defPadding:I

    :cond_0
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "canvas"
        }
    .end annotation

    .line 51
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/4 v1, 0x1

    .line 52
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 54
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->getHeight()I

    move-result v1

    .line 55
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->getWidth()I

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    .line 58
    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v3, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->defPadding:I

    iget v4, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mStrokeWidth:I

    add-int/2addr v3, v4

    .line 60
    new-instance v4, Landroid/graphics/RectF;

    int-to-float v5, v3

    sub-int v6, v2, v3

    int-to-float v6, v6

    sub-int v3, v1, v3

    int-to-float v3, v3

    invoke-direct {v4, v5, v5, v6, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v5, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mStrokeWidth:I

    if-lez v5, :cond_0

    .line 63
    new-instance v5, Landroid/graphics/RectF;

    iget v6, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->defPadding:I

    int-to-float v7, v6

    int-to-float v8, v6

    sub-int v9, v2, v6

    int-to-float v9, v9

    sub-int v6, v1, v6

    int-to-float v6, v6

    invoke-direct {v5, v7, v8, v9, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v6, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mStrokeColor:I

    .line 65
    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget v6, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mRadius:I

    int-to-float v7, v6

    int-to-float v6, v6

    .line 66
    invoke-virtual {p1, v5, v7, v6, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_0
    iget v5, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mTextBgColor:I

    .line 69
    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget v5, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mRadius:I

    int-to-float v6, v5

    int-to-float v5, v5

    .line 70
    invoke-virtual {p1, v4, v6, v5, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-boolean v4, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->isSharp:Z

    if-eqz v4, :cond_2

    iget v4, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mStrokeWidth:I

    if-lez v4, :cond_1

    .line 74
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    .line 76
    div-int/lit8 v5, v2, 0x2

    int-to-float v6, v5

    int-to-float v7, v1

    invoke-virtual {v4, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    iget v6, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->defPadding:I

    sub-int v7, v5, v6

    int-to-float v7, v7

    sub-int v6, v1, v6

    int-to-float v6, v6

    .line 77
    invoke-virtual {v4, v7, v6}, Landroid/graphics/Path;->lineTo(FF)V

    iget v6, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->defPadding:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    sub-int v6, v1, v6

    int-to-float v6, v6

    .line 78
    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    iget v5, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mStrokeColor:I

    .line 79
    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 80
    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 81
    invoke-virtual {p1, v4, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 84
    :cond_1
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    .line 85
    div-int/lit8 v2, v2, 0x2

    int-to-float v5, v2

    iget v6, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mStrokeWidth:I

    sub-int/2addr v1, v6

    int-to-float v1, v1

    invoke-virtual {v4, v5, v1}, Landroid/graphics/Path;->moveTo(FF)V

    iget v1, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->defPadding:I

    sub-int v1, v2, v1

    int-to-float v1, v1

    .line 86
    invoke-virtual {v4, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget v1, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->defPadding:I

    add-int/2addr v2, v1

    int-to-float v1, v2

    .line 87
    invoke-virtual {v4, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget v1, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mTextBgColor:I

    .line 88
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 89
    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 90
    invoke-virtual {p1, v4, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 92
    :cond_2
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public setBgColor(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "color"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mTextBgColor:I

    .line 34
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->invalidate()V

    return-void
.end method

.method public setRadius(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "r"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mRadius:I

    .line 29
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->invalidate()V

    return-void
.end method

.method public setStrokeColor(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "strokeColor"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mStrokeColor:I

    return-void
.end method

.method public setStrokeWidth(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "strokeWidth"
        }
    .end annotation

    mul-int/lit8 p1, p1, 0x2

    iput p1, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mStrokeWidth:I

    iget p1, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mPadding:I

    .line 46
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setTextPadding(I)V

    return-void
.end method

.method public setTextPadding(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "padding"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mPadding:I

    iget v0, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->defPadding:I

    add-int/2addr p1, v0

    iget v0, p0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->mStrokeWidth:I

    add-int/2addr p1, v0

    .line 40
    invoke-virtual {p0, p1, p1, p1, p1}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setPadding(IIII)V

    .line 41
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->invalidate()V

    return-void
.end method
