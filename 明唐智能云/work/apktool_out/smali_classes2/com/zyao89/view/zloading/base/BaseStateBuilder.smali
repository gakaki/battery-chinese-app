.class public abstract Lcom/zyao89/view/zloading/base/BaseStateBuilder;
.super Lcom/zyao89/view/zloading/ZLoadingBuilder;
.source "BaseStateBuilder.java"


# instance fields
.field private mCurrAnimatorState:I

.field private mPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->mCurrAnimatorState:I

    return-void
.end method

.method private initPaint()V
    .locals 3

    .line 59
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->mPaint:Landroid/graphics/Paint;

    .line 60
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 61
    iget-object v0, p0, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->mPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 62
    iget-object v0, p0, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->mPaint:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 63
    iget-object v0, p0, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 64
    iget-object v0, p0, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 65
    iget-object v0, p0, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 66
    iget-object v0, p0, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method


# virtual methods
.method protected computeUpdateValue(Landroid/animation/ValueAnimator;F)V
    .locals 1

    .line 78
    iget v0, p0, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->mCurrAnimatorState:I

    invoke-virtual {p0, p1, p2, v0}, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->onComputeUpdateValue(Landroid/animation/ValueAnimator;FI)V

    return-void
.end method

.method protected abstract getStateCount()I
.end method

.method protected final initParams(Landroid/content/Context;)V
    .locals 1

    .line 53
    invoke-direct {p0}, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->initPaint()V

    .line 54
    iget-object v0, p0, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v0}, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->initParams(Landroid/content/Context;Landroid/graphics/Paint;)V

    return-void
.end method

.method protected abstract initParams(Landroid/content/Context;Landroid/graphics/Paint;)V
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 1

    .line 84
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->getStateCount()I

    move-result p1

    .line 85
    iget v0, p0, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->mCurrAnimatorState:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->mCurrAnimatorState:I

    if-le v0, p1, :cond_0

    const/4 p1, 0x0

    .line 87
    iput p1, p0, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->mCurrAnimatorState:I

    :cond_0
    return-void
.end method

.method protected abstract onComputeUpdateValue(Landroid/animation/ValueAnimator;FI)V
.end method

.method protected setAlpha(I)V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method protected setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/zyao89/view/zloading/base/BaseStateBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
