.class public Lcom/zyao89/view/zloading/text/TextBuilder;
.super Lcom/zyao89/view/zloading/ZLoadingBuilder;
.source "TextBuilder.java"


# static fields
.field private static final BASE_ALPHA:I = 0x64

.field private static final DEFAULT_TEXT:Ljava/lang/String; = "Zyao89"

.field private static final DURATION_TIME:J = 0x14dL


# instance fields
.field private mDrawTextCount:I

.field private mTextChars:Ljava/lang/String;

.field private mTextPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;-><init>()V

    const/4 v0, 0x0

    .line 29
    iput v0, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mDrawTextCount:I

    return-void
.end method

.method private isNotEmpty()Z
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextChars:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method protected computeUpdateValue(Landroid/animation/ValueAnimator;F)V
    .locals 1

    .line 82
    iget-object p1, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextPaint:Landroid/graphics/Paint;

    const/high16 v0, 0x431b0000    # 155.0f

    mul-float p2, p2, v0

    float-to-int p2, p2

    add-int/lit8 p2, p2, 0x64

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method protected initParams(Landroid/content/Context;)V
    .locals 2

    .line 34
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextPaint:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    .line 35
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 36
    iget-object p1, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setDither(Z)V

    .line 37
    iget-object p1, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 38
    iget-object p1, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextPaint:Landroid/graphics/Paint;

    const/high16 v0, 0x42600000    # 56.0f

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 39
    iget-object p1, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 40
    iget-object p1, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const-string p1, "Zyao89"

    .line 43
    iput-object p1, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextChars:Ljava/lang/String;

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 1

    .line 88
    invoke-direct {p0}, Lcom/zyao89/view/zloading/text/TextBuilder;->isNotEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 90
    iget p1, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mDrawTextCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mDrawTextCount:I

    iget-object v0, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextChars:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    array-length v0, v0

    if-le p1, v0, :cond_0

    const/4 p1, 0x0

    .line 92
    iput p1, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mDrawTextCount:I

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    .line 49
    invoke-direct/range {p0 .. p0}, Lcom/zyao89/view/zloading/text/TextBuilder;->isNotEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 51
    iget-object v1, v0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextChars:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    array-length v5, v1

    .line 52
    iget-object v1, v0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextPaint:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextChars:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;II)F

    move-result v1

    .line 53
    new-instance v8, Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextPaint:Landroid/graphics/Paint;

    invoke-direct {v8, v2}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    const/16 v2, 0x64

    .line 54
    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 55
    iget-object v3, v0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextChars:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/zyao89/view/zloading/text/TextBuilder;->getViewCenterX()F

    move-result v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v1, v6

    sub-float v6, v2, v1

    invoke-virtual/range {p0 .. p0}, Lcom/zyao89/view/zloading/text/TextBuilder;->getViewCenterY()F

    move-result v7

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    .line 56
    iget-object v10, v0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextChars:Ljava/lang/String;

    const/4 v11, 0x0

    iget v12, v0, Lcom/zyao89/view/zloading/text/TextBuilder;->mDrawTextCount:I

    invoke-virtual/range {p0 .. p0}, Lcom/zyao89/view/zloading/text/TextBuilder;->getViewCenterX()F

    move-result v2

    sub-float v13, v2, v1

    invoke-virtual/range {p0 .. p0}, Lcom/zyao89/view/zloading/text/TextBuilder;->getViewCenterY()F

    move-result v14

    iget-object v15, v0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextPaint:Landroid/graphics/Paint;

    move-object/from16 v9, p1

    invoke-virtual/range {v9 .. v15}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method protected prepareEnd()V
    .locals 0

    return-void
.end method

.method protected prepareStart(Landroid/animation/ValueAnimator;)V
    .locals 2

    const-wide/16 v0, 0x14d

    .line 69
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 70
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void
.end method

.method protected setAlpha(I)V
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method protected setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 3

    .line 105
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    .line 110
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/text/TextBuilder;->getIntrinsicWidth()F

    move-result v1

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_1

    const/high16 v1, 0x42600000    # 56.0f

    div-float/2addr v0, v1

    .line 113
    iget-object v1, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/text/TextBuilder;->getIntrinsicWidth()F

    move-result v2

    div-float/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 115
    :cond_1
    iput-object p1, p0, Lcom/zyao89/view/zloading/text/TextBuilder;->mTextChars:Ljava/lang/String;

    return-void
.end method
