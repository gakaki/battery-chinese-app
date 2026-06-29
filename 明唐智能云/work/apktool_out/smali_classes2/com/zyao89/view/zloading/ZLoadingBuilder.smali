.class public abstract Lcom/zyao89/view/zloading/ZLoadingBuilder;
.super Ljava/lang/Object;
.source "ZLoadingBuilder.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.implements Landroid/animation/Animator$AnimatorListener;


# static fields
.field protected static final ANIMATION_DURATION:J = 0x535L

.field protected static final ANIMATION_START_DELAY:J = 0x14dL

.field protected static final DEFAULT_SIZE:F = 56.0f


# instance fields
.field private mAllSize:F

.field private mCallback:Landroid/graphics/drawable/Drawable$Callback;

.field private mDuration:J

.field private mFloatValueAnimator:Landroid/animation/ValueAnimator;

.field private mViewHeight:F

.field private mViewWidth:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static dip2px(Landroid/content/Context;F)F
    .locals 0

    .line 171
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    return p1
.end method

.method private initAnimators()V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [F

    .line 45
    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mFloatValueAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    .line 46
    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 47
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mFloatValueAnimator:Landroid/animation/ValueAnimator;

    iget-wide v1, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mDuration:J

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 48
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mFloatValueAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x14d

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    .line 49
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mFloatValueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private invalidateSelf()V
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mCallback:Landroid/graphics/drawable/Drawable$Callback;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 116
    invoke-interface {v0, v1}, Landroid/graphics/drawable/Drawable$Callback;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected abstract computeUpdateValue(Landroid/animation/ValueAnimator;F)V
.end method

.method draw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 73
    invoke-virtual {p0, p1}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected final getAllSize()F
    .locals 1

    .line 166
    iget v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mAllSize:F

    return v0
.end method

.method protected getIntrinsicHeight()F
    .locals 1

    .line 146
    iget v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mViewHeight:F

    return v0
.end method

.method protected getIntrinsicWidth()F
    .locals 1

    .line 151
    iget v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mViewWidth:F

    return v0
.end method

.method protected final getViewCenterX()F
    .locals 2

    .line 156
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->getIntrinsicWidth()F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v0, v0, v1

    return v0
.end method

.method protected final getViewCenterY()F
    .locals 2

    .line 161
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->getIntrinsicHeight()F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v0, v0, v1

    return v0
.end method

.method init(Landroid/content/Context;)V
    .locals 2

    const/high16 v0, 0x41900000    # 18.0f

    .line 35
    invoke-static {p1, v0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->dip2px(Landroid/content/Context;F)F

    move-result v0

    iput v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mAllSize:F

    const/high16 v0, 0x42600000    # 56.0f

    .line 36
    invoke-static {p1, v0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->dip2px(Landroid/content/Context;F)F

    move-result v1

    iput v1, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mViewWidth:F

    .line 37
    invoke-static {p1, v0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->dip2px(Landroid/content/Context;F)F

    move-result p1

    iput p1, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mViewHeight:F

    const-wide/16 v0, 0x535

    .line 38
    iput-wide v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mDuration:J

    .line 40
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->initAnimators()V

    return-void
.end method

.method protected abstract initParams(Landroid/content/Context;)V
.end method

.method isRunning()Z
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mFloatValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    return v0
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 108
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->computeUpdateValue(Landroid/animation/ValueAnimator;F)V

    .line 109
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->invalidateSelf()V

    return-void
.end method

.method protected abstract onDraw(Landroid/graphics/Canvas;)V
.end method

.method protected abstract prepareEnd()V
.end method

.method protected abstract prepareStart(Landroid/animation/ValueAnimator;)V
.end method

.method protected abstract setAlpha(I)V
.end method

.method setCallback(Landroid/graphics/drawable/Drawable$Callback;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mCallback:Landroid/graphics/drawable/Drawable$Callback;

    return-void
.end method

.method protected abstract setColorFilter(Landroid/graphics/ColorFilter;)V
.end method

.method start()V
    .locals 3

    .line 78
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mFloatValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 82
    :cond_0
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mFloatValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 83
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mFloatValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 84
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mFloatValueAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 85
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mFloatValueAnimator:Landroid/animation/ValueAnimator;

    iget-wide v1, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mDuration:J

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 86
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mFloatValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p0, v0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->prepareStart(Landroid/animation/ValueAnimator;)V

    .line 87
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mFloatValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method stop()V
    .locals 3

    .line 92
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mFloatValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    .line 93
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mFloatValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllListeners()V

    .line 94
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mFloatValueAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 95
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mFloatValueAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 96
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->prepareEnd()V

    .line 97
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingBuilder;->mFloatValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    return-void
.end method
