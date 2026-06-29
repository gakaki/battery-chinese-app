.class public abstract Lcom/scwang/smartrefresh/header/fungame/FunGameView;
.super Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;
.source "FunGameView.java"


# static fields
.field protected static final STATUS_GAME_FAIL:I = 0x4

.field protected static final STATUS_GAME_FINISHED:I = 0x3

.field protected static final STATUS_GAME_OVER:I = 0x2

.field protected static final STATUS_GAME_PLAY:I = 0x1

.field protected static final STATUS_GAME_PREPAR:I = 0x0

.field protected static final VIEW_HEIGHT_RATIO:F = 0.161f

.field public static textGameOver:Ljava/lang/String; = "\u6e38\u620f\u7ed3\u675f"

.field public static textLoading:Ljava/lang/String; = "\u73a9\u4e2a\u6e38\u620f\u89e3\u89e3\u95f7"

.field public static textLoadingFail:Ljava/lang/String; = "\u5237\u65b0\u5931\u8d25"

.field public static textLoadingFinished:Ljava/lang/String; = "\u5237\u65b0\u5b8c\u6210"


# instance fields
.field protected controllerPosition:F

.field protected controllerSize:I

.field protected lModelColor:I

.field protected mBackColor:I

.field protected mBoundaryColor:I

.field protected mModelColor:I

.field protected mPaint:Landroid/graphics/Paint;

.field protected rModelColor:I

.field protected status:I

.field protected textPaint:Landroid/text/TextPaint;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 68
    invoke-direct {p0, p1}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 61
    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->status:I

    const v0, -0x9f9fa0

    .line 64
    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mBoundaryColor:I

    const/4 v0, 0x0

    .line 69
    invoke-direct {p0, p1, v0}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 73
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 61
    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->status:I

    const v0, -0x9f9fa0

    .line 64
    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mBoundaryColor:I

    .line 74
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 78
    invoke-direct {p0, p1, p2, p3}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 61
    iput p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->status:I

    const p3, -0x9f9fa0

    .line 64
    iput p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mBoundaryColor:I

    .line 79
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 84
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p3, 0x0

    .line 61
    iput p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->status:I

    const p3, -0x9f9fa0

    .line 64
    iput p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mBoundaryColor:I

    .line 85
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private drawBoundary(Landroid/graphics/Canvas;II)V
    .locals 8

    .line 133
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mBackColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float p2, p2

    int-to-float p3, p3

    .line 134
    iget-object v7, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    move v5, p2

    move v6, p3

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 135
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mBoundaryColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 136
    iget-object v7, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mPaint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 137
    iget v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->DIVIDING_LINE_SIZE:F

    sub-float v4, p3, v0

    iget v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->DIVIDING_LINE_SIZE:F

    sub-float v6, p3, v0

    iget-object v7, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawText(Landroid/graphics/Canvas;II)V
    .locals 3

    .line 157
    iget v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->status:I

    const/high16 v1, 0x41c80000    # 25.0f

    if-eqz v0, :cond_3

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    const/4 v1, 0x3

    const/high16 v2, 0x41a00000    # 20.0f

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 168
    :cond_0
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textPaint:Landroid/text/TextPaint;

    invoke-static {v2}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 169
    sget-object v0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textLoadingFail:Ljava/lang/String;

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->promptText(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto :goto_0

    .line 164
    :cond_1
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textPaint:Landroid/text/TextPaint;

    invoke-static {v2}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 165
    sget-object v0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textLoadingFinished:Ljava/lang/String;

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->promptText(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto :goto_0

    .line 172
    :cond_2
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textPaint:Landroid/text/TextPaint;

    invoke-static {v1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 173
    sget-object v0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textGameOver:Ljava/lang/String;

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->promptText(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    goto :goto_0

    .line 160
    :cond_3
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textPaint:Landroid/text/TextPaint;

    invoke-static {v1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 161
    sget-object v0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textLoading:Ljava/lang/String;

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->promptText(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    :goto_0
    return-void
.end method

.method private getScreenMetrics(Landroid/content/Context;)Landroid/util/DisplayMetrics;
    .locals 1

    const-string v0, "window"

    .line 228
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    .line 229
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 230
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    return-object v0
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 89
    sget-object v0, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 90
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameView_fgvBackColor:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mBackColor:I

    .line 91
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameView_fgvLeftColor:I

    invoke-static {v0, v0, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->lModelColor:I

    .line 92
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameView_fgvMiddleColor:I

    const/high16 v0, -0x1000000

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mModelColor:I

    .line 93
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameView_fgvRightColor:I

    const-string v0, "#A5A5A5"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->rModelColor:I

    .line 94
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameView_fgvTextGameOver:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 95
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameView_fgvTextGameOver:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textGameOver:Ljava/lang/String;

    .line 97
    :cond_0
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameView_fgvTextGameOver:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 98
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameView_fgvTextLoading:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textLoading:Ljava/lang/String;

    .line 100
    :cond_1
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameView_fgvTextGameOver:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 101
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameView_fgvTextLoadingFinished:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textLoadingFinished:Ljava/lang/String;

    .line 103
    :cond_2
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 105
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->initBaseTools()V

    .line 106
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->initBaseConfigParams()V

    .line 107
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->initConcreteView()V

    return-void
.end method

.method private promptText(Landroid/graphics/Canvas;Ljava/lang/String;II)V
    .locals 3

    int-to-float p3, p3

    .line 184
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    sub-float/2addr p3, v0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float p3, p3, v0

    int-to-float p4, p4

    mul-float p4, p4, v0

    .line 185
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->ascent()F

    move-result v1

    iget-object v2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->descent()F

    move-result v2

    add-float/2addr v1, v2

    mul-float v1, v1, v0

    sub-float/2addr p4, v1

    .line 186
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 144
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->getWidth()I

    move-result v0

    .line 145
    iget v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mHeaderHeight:I

    .line 146
    invoke-direct {p0, p1, v0, v1}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->drawBoundary(Landroid/graphics/Canvas;II)V

    .line 147
    invoke-direct {p0, p1, v0, v1}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->drawText(Landroid/graphics/Canvas;II)V

    .line 148
    invoke-virtual {p0, p1, v0, v1}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->drawGame(Landroid/graphics/Canvas;II)V

    .line 149
    invoke-super {p0, p1}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected abstract drawGame(Landroid/graphics/Canvas;II)V
.end method

.method public getCurrStatus()I
    .locals 1

    .line 194
    iget v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->status:I

    return v0
.end method

.method public getTextGameOver()Ljava/lang/String;
    .locals 1

    .line 198
    sget-object v0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textGameOver:Ljava/lang/String;

    return-object v0
.end method

.method public getTextLoading()Ljava/lang/String;
    .locals 1

    .line 206
    sget-object v0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textLoading:Ljava/lang/String;

    return-object v0
.end method

.method public getTextLoadingFinished()Ljava/lang/String;
    .locals 1

    .line 214
    sget-object v0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textLoadingFinished:Ljava/lang/String;

    return-object v0
.end method

.method protected initBaseConfigParams()V
    .locals 1

    .line 119
    iget v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->DIVIDING_LINE_SIZE:F

    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->controllerPosition:F

    return-void
.end method

.method protected initBaseTools()V
    .locals 3

    .line 111
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textPaint:Landroid/text/TextPaint;

    const-string v2, "#C1C2C2"

    .line 112
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 114
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mPaint:Landroid/graphics/Paint;

    .line 115
    iget v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->DIVIDING_LINE_SIZE:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method protected abstract initConcreteView()V
.end method

.method public moveController(F)V
    .locals 3

    .line 252
    iget v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mHeaderHeight:I

    int-to-float v0, v0

    iget v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->DIVIDING_LINE_SIZE:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->controllerSize:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    cmpl-float v1, p1, v0

    if-lez v1, :cond_0

    move p1, v0

    .line 258
    :cond_0
    iput p1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->controllerPosition:F

    .line 259
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->postInvalidate()V

    return-void
.end method

.method public onFinish(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Z)I
    .locals 1

    .line 287
    iget-boolean v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mManualOperation:Z

    if-eqz v0, :cond_1

    if-eqz p2, :cond_0

    const/4 v0, 0x3

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    .line 288
    :goto_0
    invoke-virtual {p0, v0}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->postStatus(I)V

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 290
    invoke-virtual {p0, v0}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->postStatus(I)V

    .line 292
    :goto_1
    invoke-super {p0, p1, p2}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->onFinish(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Z)I

    move-result p1

    return p1
.end method

.method protected onGameStart()V
    .locals 1

    const/4 v0, 0x1

    .line 240
    invoke-virtual {p0, v0}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->postStatus(I)V

    return-void
.end method

.method public onInitialized(Lcom/scwang/smartrefresh/layout/api/RefreshKernel;II)V
    .locals 0

    .line 280
    invoke-super {p0, p1, p2, p3}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->onInitialized(Lcom/scwang/smartrefresh/layout/api/RefreshKernel;II)V

    .line 281
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->initConcreteView()V

    const/4 p1, 0x0

    .line 282
    invoke-virtual {p0, p1}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->postStatus(I)V

    return-void
.end method

.method protected onManualOperationMove(FIII)V
    .locals 0

    const/4 p1, 0x0

    .line 245
    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->moveController(F)V

    return-void
.end method

.method public postStatus(I)V
    .locals 0

    .line 267
    iput p1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->status:I

    if-nez p1, :cond_0

    .line 270
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->resetConfigParams()V

    .line 273
    :cond_0
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->postInvalidate()V

    return-void
.end method

.method protected abstract resetConfigParams()V
.end method

.method public varargs setPrimaryColors([I)V
    .locals 3

    .line 297
    invoke-super {p0, p1}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->setPrimaryColors([I)V

    .line 298
    array-length v0, p1

    if-lez v0, :cond_2

    const/4 v0, 0x0

    .line 299
    aget v0, p1, v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mBackColor:I

    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mBoundaryColor:I

    if-eqz v0, :cond_0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    :cond_0
    const v0, -0x9f9fa0

    .line 301
    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mBoundaryColor:I

    .line 303
    :cond_1
    array-length v0, p1

    const/4 v1, 0x1

    if-le v0, v1, :cond_2

    .line 304
    aget v0, p1, v1

    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->mModelColor:I

    .line 305
    aget v0, p1, v1

    const/16 v2, 0xe1

    invoke-static {v0, v2}, Lcom/scwang/smartrefresh/layout/util/ColorUtils;->setAlphaComponent(II)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->lModelColor:I

    .line 306
    aget v0, p1, v1

    const/16 v2, 0xc8

    invoke-static {v0, v2}, Lcom/scwang/smartrefresh/layout/util/ColorUtils;->setAlphaComponent(II)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->rModelColor:I

    .line 307
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textPaint:Landroid/text/TextPaint;

    aget p1, p1, v1

    const/16 v1, 0x96

    invoke-static {p1, v1}, Lcom/scwang/smartrefresh/layout/util/ColorUtils;->setAlphaComponent(II)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setColor(I)V

    :cond_2
    return-void
.end method

.method public setTextGameOver(Ljava/lang/String;)V
    .locals 0

    .line 202
    sput-object p1, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textGameOver:Ljava/lang/String;

    return-void
.end method

.method public setTextLoading(Ljava/lang/String;)V
    .locals 0

    .line 210
    sput-object p1, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textLoading:Ljava/lang/String;

    return-void
.end method

.method public setTextLoadingFinished(Ljava/lang/String;)V
    .locals 0

    .line 218
    sput-object p1, Lcom/scwang/smartrefresh/header/fungame/FunGameView;->textLoadingFinished:Ljava/lang/String;

    return-void
.end method
