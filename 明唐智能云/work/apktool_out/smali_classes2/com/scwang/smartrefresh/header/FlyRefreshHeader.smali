.class public Lcom/scwang/smartrefresh/header/FlyRefreshHeader;
.super Lcom/scwang/smartrefresh/layout/header/FalsifyHeader;
.source "FlyRefreshHeader.java"

# interfaces
.implements Lcom/scwang/smartrefresh/layout/api/RefreshHeader;


# instance fields
.field private mCurrentPercent:F

.field private mFlyAnimator:Landroid/animation/AnimatorSet;

.field private mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

.field private mIsRefreshing:Z

.field private mOffset:I

.field private mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

.field private mRefreshLayout:Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

.field private mScenceView:Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/scwang/smartrefresh/layout/header/FalsifyHeader;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 39
    iput-boolean p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mIsRefreshing:Z

    .line 40
    iput p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mOffset:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/layout/header/FalsifyHeader;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 39
    iput-boolean p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mIsRefreshing:Z

    .line 40
    iput p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mOffset:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2, p3}, Lcom/scwang/smartrefresh/layout/header/FalsifyHeader;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 39
    iput-boolean p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mIsRefreshing:Z

    .line 40
    iput p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mOffset:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 57
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/scwang/smartrefresh/layout/header/FalsifyHeader;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p1, 0x0

    .line 39
    iput-boolean p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mIsRefreshing:Z

    .line 40
    iput p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mOffset:I

    return-void
.end method

.method static synthetic access$000(Lcom/scwang/smartrefresh/header/FlyRefreshHeader;)Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/scwang/smartrefresh/header/FlyRefreshHeader;)Lcom/scwang/smartrefresh/layout/api/RefreshLayout;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mRefreshLayout:Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    return-object p0
.end method


# virtual methods
.method public finishRefresh()V
    .locals 1

    const/4 v0, 0x0

    .line 205
    invoke-virtual {p0, v0}, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->finishRefresh(Landroid/animation/AnimatorListenerAdapter;)V

    return-void
.end method

.method public finishRefresh(Landroid/animation/AnimatorListenerAdapter;)V
    .locals 18

    move-object/from16 v0, p0

    .line 209
    iget-object v1, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    if-eqz v1, :cond_2

    iget-boolean v1, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mIsRefreshing:Z

    if-eqz v1, :cond_2

    iget-object v1, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mRefreshLayout:Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    if-nez v1, :cond_0

    goto/16 :goto_0

    .line 212
    :cond_0
    iget-object v1, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyAnimator:Landroid/animation/AnimatorSet;

    if-eqz v1, :cond_1

    .line 213
    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->end()V

    .line 214
    iget-object v1, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    invoke-virtual {v1}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->clearAnimation()V

    :cond_1
    const/4 v1, 0x0

    .line 217
    iput-boolean v1, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mIsRefreshing:Z

    .line 218
    iget-object v2, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mRefreshLayout:Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    invoke-interface {v2, v1}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->finishRefresh(I)Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    .line 220
    iget-object v2, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    invoke-virtual {v2}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->getRight()I

    move-result v2

    neg-int v2, v2

    const/high16 v3, 0x41200000    # 10.0f

    .line 221
    invoke-static {v3}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result v3

    neg-int v3, v3

    .line 222
    new-instance v4, Landroid/animation/AnimatorSet;

    invoke-direct {v4}, Landroid/animation/AnimatorSet;-><init>()V

    const-wide/16 v5, 0x320

    .line 223
    invoke-virtual {v4, v5, v6}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 224
    iget-object v7, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    const/4 v8, 0x2

    new-array v9, v8, [F

    invoke-virtual {v7}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->getTranslationX()F

    move-result v10

    aput v10, v9, v1

    int-to-float v2, v2

    const/4 v10, 0x1

    aput v2, v9, v10

    const-string v11, "translationX"

    invoke-static {v7, v11, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v7

    .line 225
    iget-object v9, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    new-array v12, v8, [F

    invoke-virtual {v9}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->getTranslationY()F

    move-result v13

    aput v13, v12, v1

    int-to-float v3, v3

    aput v3, v12, v10

    const-string v13, "translationY"

    invoke-static {v9, v13, v12}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v9

    const v12, 0x3dcccccd    # 0.1f

    const/high16 v14, 0x3f800000    # 1.0f

    .line 226
    invoke-static {v12, v14}, Lcom/scwang/smartrefresh/header/flyrefresh/PathInterpolatorCompat;->create(FF)Landroid/view/animation/Interpolator;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 227
    iget-object v12, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    new-array v14, v8, [F

    invoke-virtual {v12}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->getRotation()F

    move-result v15

    aput v15, v14, v1

    const/4 v15, 0x0

    aput v15, v14, v10

    const-string v15, "rotation"

    invoke-static {v12, v15, v14}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v12

    .line 228
    iget-object v14, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    new-array v15, v8, [F

    invoke-virtual {v14}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->getRotationX()F

    move-result v16

    aput v16, v15, v1

    const/high16 v16, 0x41f00000    # 30.0f

    aput v16, v15, v10

    const-string v5, "rotationX"

    invoke-static {v14, v5, v15}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    .line 229
    new-instance v14, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v14}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v12, v14}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const/4 v14, 0x6

    new-array v14, v14, [Landroid/animation/Animator;

    aput-object v7, v14, v1

    aput-object v9, v14, v10

    aput-object v12, v14, v8

    const/4 v7, 0x3

    aput-object v6, v14, v7

    .line 230
    iget-object v6, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    new-array v9, v8, [F

    .line 233
    invoke-virtual {v6}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->getScaleX()F

    move-result v12

    aput v12, v9, v1

    const v12, 0x3f666666    # 0.9f

    aput v12, v9, v10

    const-string v15, "scaleX"

    invoke-static {v6, v15, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    const/4 v9, 0x4

    aput-object v6, v14, v9

    iget-object v6, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    new-array v9, v8, [F

    .line 234
    invoke-virtual {v6}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->getScaleY()F

    move-result v17

    aput v17, v9, v1

    aput v12, v9, v10

    const-string v12, "scaleY"

    invoke-static {v6, v12, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    const/4 v9, 0x5

    aput-object v6, v14, v9

    .line 230
    invoke-virtual {v4, v14}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 236
    new-instance v6, Lcom/scwang/smartrefresh/header/FlyRefreshHeader$2;

    invoke-direct {v6, v0}, Lcom/scwang/smartrefresh/header/FlyRefreshHeader$2;-><init>(Lcom/scwang/smartrefresh/header/FlyRefreshHeader;)V

    invoke-virtual {v4, v6}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 244
    new-instance v6, Landroid/animation/AnimatorSet;

    invoke-direct {v6}, Landroid/animation/AnimatorSet;-><init>()V

    const-wide/16 v9, 0x320

    .line 245
    invoke-virtual {v6, v9, v10}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 246
    new-instance v9, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v9}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v6, v9}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 247
    iget-object v9, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    new-array v10, v8, [F

    aput v2, v10, v1

    const/4 v2, 0x0

    const/4 v14, 0x1

    aput v2, v10, v14

    invoke-static {v9, v11, v10}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v9

    .line 248
    iget-object v10, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    new-array v11, v8, [F

    aput v3, v11, v1

    aput v2, v11, v14

    invoke-static {v10, v13, v11}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    .line 249
    iget-object v3, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    new-array v10, v8, [F

    fill-array-data v10, :array_0

    invoke-static {v3, v5, v10}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    const/4 v5, 0x5

    new-array v5, v5, [Landroid/animation/Animator;

    aput-object v9, v5, v1

    aput-object v2, v5, v14

    aput-object v3, v5, v8

    .line 250
    iget-object v2, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    new-array v3, v8, [F

    fill-array-data v3, :array_1

    .line 252
    invoke-static {v2, v15, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    aput-object v2, v5, v7

    iget-object v2, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    new-array v3, v8, [F

    fill-array-data v3, :array_2

    .line 253
    invoke-static {v2, v12, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    const/4 v3, 0x4

    aput-object v2, v5, v3

    .line 250
    invoke-virtual {v6, v5}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    const-wide/16 v2, 0x64

    .line 255
    invoke-virtual {v6, v2, v3}, Landroid/animation/AnimatorSet;->setStartDelay(J)V

    .line 256
    new-instance v2, Lcom/scwang/smartrefresh/header/FlyRefreshHeader$3;

    move-object/from16 v3, p1

    invoke-direct {v2, v0, v3}, Lcom/scwang/smartrefresh/header/FlyRefreshHeader$3;-><init>(Lcom/scwang/smartrefresh/header/FlyRefreshHeader;Landroid/animation/AnimatorListenerAdapter;)V

    invoke-virtual {v6, v2}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 274
    new-instance v2, Landroid/animation/AnimatorSet;

    invoke-direct {v2}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v2, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyAnimator:Landroid/animation/AnimatorSet;

    new-array v3, v8, [Landroid/animation/Animator;

    aput-object v4, v3, v1

    const/4 v1, 0x1

    aput-object v6, v3, v1

    .line 275
    invoke-virtual {v2, v3}, Landroid/animation/AnimatorSet;->playSequentially([Landroid/animation/Animator;)V

    .line 276
    iget-object v1, v0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyAnimator:Landroid/animation/AnimatorSet;

    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

    :cond_2
    :goto_0
    return-void

    nop

    :array_0
    .array-data 4
        0x41f00000    # 30.0f
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x3f666666    # 0.9f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x3f666666    # 0.9f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public isSupportHorizontalDrag()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 62
    invoke-super {p0}, Lcom/scwang/smartrefresh/layout/header/FalsifyHeader;->onDetachedFromWindow()V

    const/4 v0, 0x0

    .line 63
    iput-object v0, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    .line 64
    iput-object v0, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mRefreshLayout:Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    .line 65
    iput-object v0, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    return-void
.end method

.method public onFinish(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Z)I
    .locals 1

    .line 182
    iget-boolean v0, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mIsRefreshing:Z

    if-eqz v0, :cond_0

    .line 183
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->finishRefresh()V

    .line 185
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/scwang/smartrefresh/layout/header/FalsifyHeader;->onFinish(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Z)I

    move-result p1

    return p1
.end method

.method public onHorizontalDrag(FII)V
    .locals 0

    return-void
.end method

.method public onInitialized(Lcom/scwang/smartrefresh/layout/api/RefreshKernel;II)V
    .locals 0

    .line 176
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    .line 177
    invoke-interface {p1}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->getRefreshLayout()Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    move-result-object p1

    iput-object p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mRefreshLayout:Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    return-void
.end method

.method public onPullingDown(FIII)V
    .locals 1

    if-gez p2, :cond_1

    .line 83
    iget p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mOffset:I

    if-lez p1, :cond_0

    const/4 p2, 0x0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    return-void

    .line 90
    :cond_1
    :goto_0
    iput p2, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mOffset:I

    .line 91
    iput p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mCurrentPercent:F

    .line 92
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mScenceView:Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;

    if-eqz v0, :cond_2

    .line 93
    invoke-virtual {v0, p1}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->updatePercent(F)V

    .line 94
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mScenceView:Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;

    invoke-virtual {v0}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->postInvalidate()V

    .line 96
    :cond_2
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    if-eqz v0, :cond_4

    add-int/2addr p3, p4

    const/high16 p4, -0x3dcc0000    # -45.0f

    if-lez p3, :cond_3

    int-to-float p1, p2

    mul-float p1, p1, p4

    int-to-float p2, p3

    div-float/2addr p1, p2

    .line 98
    invoke-virtual {v0, p1}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->setRotation(F)V

    goto :goto_1

    :cond_3
    mul-float p1, p1, p4

    .line 100
    invoke-virtual {v0, p1}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->setRotation(F)V

    :cond_4
    :goto_1
    return-void
.end method

.method public onReleasing(FIII)V
    .locals 1

    .line 107
    iget-boolean v0, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mIsRefreshing:Z

    if-nez v0, :cond_0

    .line 108
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->onPullingDown(FIII)V

    :cond_0
    return-void
.end method

.method public onStartAnimator(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;II)V
    .locals 8

    .line 117
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    const/4 p3, 0x0

    invoke-interface {p2, p3}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->animSpinner(I)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    .line 119
    iget p2, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mCurrentPercent:F

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x2

    cmpl-float v3, p2, v0

    if-lez v3, :cond_0

    new-array v3, v2, [F

    aput p2, v3, p3

    aput v0, v3, v1

    .line 120
    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p2

    const-wide/16 v3, 0x12c

    .line 121
    invoke-virtual {p2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 122
    new-instance v3, Lcom/scwang/smartrefresh/header/FlyRefreshHeader$1;

    invoke-direct {v3, p0}, Lcom/scwang/smartrefresh/header/FlyRefreshHeader$1;-><init>(Lcom/scwang/smartrefresh/header/FlyRefreshHeader;)V

    invoke-virtual {p2, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 128
    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->start()V

    .line 129
    iput v0, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mCurrentPercent:F

    .line 131
    :cond_0
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    if-eqz p2, :cond_2

    iget-boolean p2, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mIsRefreshing:Z

    if-nez p2, :cond_2

    .line 132
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyAnimator:Landroid/animation/AnimatorSet;

    if-eqz p2, :cond_1

    .line 133
    invoke-virtual {p2}, Landroid/animation/AnimatorSet;->end()V

    .line 134
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    invoke-virtual {p2}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->clearAnimation()V

    .line 136
    :cond_1
    iput-boolean v1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mIsRefreshing:Z

    .line 137
    invoke-interface {p1, p3}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->setEnableRefresh(Z)Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    .line 140
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mRefreshLayout:Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    iget-object p2, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    invoke-virtual {p2}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->getLeft()I

    move-result p2

    sub-int/2addr p1, p2

    .line 141
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    invoke-virtual {p2}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->getTop()I

    move-result p2

    iget v3, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mOffset:I

    sub-int/2addr p2, v3

    neg-int p2, p2

    mul-int/lit8 p2, p2, 0x2

    const/4 v3, 0x3

    div-int/2addr p2, v3

    .line 142
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    new-array v5, v2, [F

    aput v0, v5, p3

    int-to-float p1, p1

    aput p1, v5, v1

    const-string p1, "translationX"

    invoke-static {v4, p1, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 143
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    new-array v5, v2, [F

    aput v0, v5, p3

    int-to-float p2, p2

    aput p2, v5, v1

    const-string p2, "translationY"

    invoke-static {v4, p2, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p2

    const v4, 0x3f333333    # 0.7f

    const/high16 v5, 0x3f800000    # 1.0f

    .line 144
    invoke-static {v4, v5}, Lcom/scwang/smartrefresh/header/flyrefresh/PathInterpolatorCompat;->create(FF)Landroid/view/animation/Interpolator;

    move-result-object v4

    invoke-virtual {p2, v4}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 145
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    new-array v5, v2, [F

    invoke-virtual {v4}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->getRotation()F

    move-result v6

    aput v6, v5, p3

    aput v0, v5, v1

    const-string v0, "rotation"

    invoke-static {v4, v0, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 146
    new-instance v4, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v4}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v4}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 147
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    new-array v5, v2, [F

    invoke-virtual {v4}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->getRotationX()F

    move-result v6

    aput v6, v5, p3

    const/high16 v6, 0x42480000    # 50.0f

    aput v6, v5, v1

    const-string v6, "rotationX"

    invoke-static {v4, v6, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v4

    .line 148
    new-instance v5, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v5}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v4, v5}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 150
    new-instance v5, Landroid/animation/AnimatorSet;

    invoke-direct {v5}, Landroid/animation/AnimatorSet;-><init>()V

    const-wide/16 v6, 0x320

    .line 151
    invoke-virtual {v5, v6, v7}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    const/4 v6, 0x6

    new-array v6, v6, [Landroid/animation/Animator;

    aput-object p1, v6, p3

    aput-object p2, v6, v1

    aput-object v0, v6, v2

    aput-object v4, v6, v3

    const/4 p1, 0x4

    .line 152
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    new-array v0, v2, [F

    .line 156
    invoke-virtual {p2}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->getScaleX()F

    move-result v3

    aput v3, v0, p3

    const/high16 v3, 0x3f000000    # 0.5f

    aput v3, v0, v1

    const-string v4, "scaleX"

    invoke-static {p2, v4, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p2

    aput-object p2, v6, p1

    const/4 p1, 0x5

    iget-object p2, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    new-array v0, v2, [F

    .line 157
    invoke-virtual {p2}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->getScaleY()F

    move-result v2

    aput v2, v0, p3

    aput v3, v0, v1

    const-string p3, "scaleY"

    invoke-static {p2, p3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p2

    aput-object p2, v6, p1

    .line 152
    invoke-virtual {v5, v6}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 160
    iput-object v5, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyAnimator:Landroid/animation/AnimatorSet;

    .line 161
    invoke-virtual {v5}, Landroid/animation/AnimatorSet;->start()V

    :cond_2
    return-void
.end method

.method public varargs setPrimaryColors([I)V
    .locals 2

    .line 167
    array-length v0, p1

    if-lez v0, :cond_0

    .line 168
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mScenceView:Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 169
    aget p1, p1, v1

    invoke-virtual {v0, p1}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->setPrimaryColor(I)V

    :cond_0
    return-void
.end method

.method public setUp(Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;)V
    .locals 0

    .line 200
    invoke-virtual {p0, p2}, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->setUpFlyView(Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;)V

    .line 201
    invoke-virtual {p0, p1}, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->setUpMountanScenceView(Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;)V

    return-void
.end method

.method public setUpFlyView(Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mFlyView:Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;

    return-void
.end method

.method public setUpMountanScenceView(Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/FlyRefreshHeader;->mScenceView:Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;

    return-void
.end method
