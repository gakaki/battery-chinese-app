.class public Lcom/scwang/smartrefresh/header/fungame/FunGameBase;
.super Landroid/widget/FrameLayout;
.source "FunGameBase.java"

# interfaces
.implements Lcom/scwang/smartrefresh/layout/api/RefreshHeader;


# instance fields
.field enableLoadmore:Z

.field protected mHeaderHeight:I

.field protected mIsFinish:Z

.field protected mLastFinish:Z

.field protected mManualOperation:Z

.field protected mOffset:I

.field protected mRefreshContent:Lcom/scwang/smartrefresh/layout/api/RefreshContent;

.field protected mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

.field protected mScreenHeightPixels:I

.field protected mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

.field protected mTouchY:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 45
    invoke-direct {p0, p1}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 50
    invoke-direct {p0, p1}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 55
    invoke-direct {p0, p1}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 60
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 61
    invoke-direct {p0, p1}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->initView(Landroid/content/Context;)V

    return-void
.end method

.method private initView(Landroid/content/Context;)V
    .locals 0

    .line 65
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    iput p1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mScreenHeightPixels:I

    return-void
.end method


# virtual methods
.method public getSpinnerStyle()Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;
    .locals 1

    .line 243
    sget-object v0, Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;->MatchLayout:Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;

    return-object v0
.end method

.method public getView()Landroid/view/View;
    .locals 0

    return-object p0
.end method

.method public isSupportHorizontalDrag()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 123
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    const/4 v0, 0x0

    .line 124
    iput-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    .line 125
    iput-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshContent:Lcom/scwang/smartrefresh/layout/api/RefreshContent;

    return-void
.end method

.method public onFinish(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Z)I
    .locals 3

    .line 216
    iput-boolean p2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mLastFinish:Z

    .line 217
    iget-boolean v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mIsFinish:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 218
    iput-boolean v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mIsFinish:Z

    .line 219
    iget-boolean v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mManualOperation:Z

    if-eqz v0, :cond_1

    .line 220
    iget v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mTouchY:F

    const/high16 v2, -0x40800000    # -1.0f

    cmpl-float v0, v0, v2

    if-nez v0, :cond_0

    .line 221
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->onManualOperationRelease()V

    .line 222
    invoke-virtual {p0, p1, p2}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->onFinish(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Z)I

    return v1

    :cond_0
    const p1, 0x7fffffff

    return p1

    :cond_1
    return v1
.end method

.method public onHorizontalDrag(FII)V
    .locals 0

    return-void
.end method

.method public onInitialized(Lcom/scwang/smartrefresh/layout/api/RefreshKernel;II)V
    .locals 0

    .line 208
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    .line 209
    iput p2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mHeaderHeight:I

    .line 210
    iget p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mOffset:I

    sub-int/2addr p3, p2

    int-to-float p2, p3

    invoke-virtual {p0, p2}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->setTranslationY(F)V

    const/4 p2, 0x1

    .line 211
    invoke-interface {p1, p2}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->requestHeaderNeedTouchEventWhenRefreshing(Z)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 77
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    sget-object v1, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-eq v0, v1, :cond_1

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method protected onManualOperationMove(FIII)V
    .locals 0

    return-void
.end method

.method protected onManualOperationRelease()V
    .locals 4

    .line 150
    iget-boolean v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mIsFinish:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 151
    iput-boolean v2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mManualOperation:Z

    .line 152
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->getRefreshLayout()Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    move-result-object v0

    iget-boolean v3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->enableLoadmore:Z

    invoke-interface {v0, v3}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->setEnableLoadmore(Z)Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    .line 153
    iget v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mTouchY:F

    const/high16 v3, -0x40800000    # -1.0f

    cmpl-float v0, v0, v3

    if-eqz v0, :cond_0

    .line 154
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->getRefreshLayout()Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    move-result-object v0

    iget-boolean v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mLastFinish:Z

    invoke-virtual {p0, v0, v1}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->onFinish(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Z)I

    .line 155
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->setStateRefresingFinish()Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    .line 156
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    invoke-interface {v0, v2}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->animSpinner(I)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    goto :goto_0

    .line 159
    :cond_0
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    iget v2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mHeaderHeight:I

    invoke-interface {v0, v2, v1}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->moveSpinner(IZ)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    .line 161
    :goto_0
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshContent:Lcom/scwang/smartrefresh/layout/api/RefreshContent;

    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshContent;->getView()Landroid/view/View;

    move-result-object v0

    .line 162
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 163
    iget v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mHeaderHeight:I

    sub-int/2addr v2, v3

    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 164
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 166
    :cond_1
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    invoke-interface {v0, v2, v1}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->moveSpinner(IZ)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    :goto_1
    return-void
.end method

.method protected onManualOperationStart()V
    .locals 4

    .line 133
    iget-boolean v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mManualOperation:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 134
    iput-boolean v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mManualOperation:Z

    .line 135
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->getRefreshContent()Lcom/scwang/smartrefresh/layout/api/RefreshContent;

    move-result-object v0

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshContent:Lcom/scwang/smartrefresh/layout/api/RefreshContent;

    .line 136
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->getRefreshLayout()Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    move-result-object v0

    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableLoadmore()Z

    move-result v0

    iput-boolean v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->enableLoadmore:Z

    .line 137
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->getRefreshLayout()Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->setEnableLoadmore(Z)Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    .line 138
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshContent:Lcom/scwang/smartrefresh/layout/api/RefreshContent;

    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshContent;->getView()Landroid/view/View;

    move-result-object v0

    .line 139
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 140
    iget v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mHeaderHeight:I

    add-int/2addr v2, v3

    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 141
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method

.method public onPullingDown(FIII)V
    .locals 1

    .line 184
    iget-boolean v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mManualOperation:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->onManualOperationMove(FIII)V

    goto :goto_0

    .line 186
    :cond_0
    iput p2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mOffset:I

    .line 187
    iget p1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mHeaderHeight:I

    sub-int/2addr p2, p1

    int-to-float p1, p2

    invoke-virtual {p0, p1}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->setTranslationY(F)V

    :goto_0
    return-void
.end method

.method public onReleasing(FIII)V
    .locals 0

    .line 193
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->onPullingDown(FIII)V

    return-void
.end method

.method public onStartAnimator(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;II)V
    .locals 0

    const/4 p1, 0x0

    .line 198
    iput-boolean p1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mIsFinish:Z

    return-void
.end method

.method public onStateChanged(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Lcom/scwang/smartrefresh/layout/constant/RefreshState;Lcom/scwang/smartrefresh/layout/constant/RefreshState;)V
    .locals 0

    .line 203
    iput-object p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 15

    move-object v0, p0

    .line 82
    iget-object v1, v0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    sget-object v2, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-eq v1, v2, :cond_1

    iget-object v1, v0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    sget-object v2, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->RefreshFinish:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 118
    :cond_0
    invoke-super/range {p0 .. p1}, Landroid/widget/FrameLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1

    return v1

    .line 83
    :cond_1
    :goto_0
    iget-boolean v1, v0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mManualOperation:Z

    if-nez v1, :cond_2

    .line 84
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->onManualOperationStart()V

    .line 86
    :cond_2
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    const/4 v3, 0x1

    if-eqz v1, :cond_7

    if-eq v1, v3, :cond_5

    const/4 v4, 0x3

    const/4 v5, 0x2

    if-eq v1, v5, :cond_3

    if-eq v1, v4, :cond_5

    goto/16 :goto_2

    .line 92
    :cond_3
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iget v6, v0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mTouchY:F

    sub-float/2addr v1, v6

    const/4 v6, 0x0

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    const-wide/high16 v11, 0x3fe0000000000000L    # 0.5

    const-wide/16 v13, 0x0

    cmpl-float v6, v1, v6

    if-ltz v6, :cond_4

    .line 94
    iget v6, v0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mHeaderHeight:I

    mul-int/lit8 v6, v6, 0x2

    int-to-double v2, v6

    .line 95
    iget v6, v0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mScreenHeightPixels:I

    mul-int/lit8 v6, v6, 0x2

    div-int/2addr v6, v4

    int-to-double v4, v6

    float-to-double v9, v1

    mul-double v9, v9, v11

    .line 96
    invoke-static {v13, v14, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v9

    neg-double v11, v9

    div-double/2addr v11, v4

    .line 97
    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double v4, v6, v4

    mul-double v2, v2, v4

    invoke-static {v2, v3, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    .line 98
    iget-object v3, v0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    double-to-int v1, v1

    const/4 v2, 0x0

    invoke-interface {v3, v1, v2}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->moveSpinner(IZ)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    goto :goto_1

    .line 100
    :cond_4
    iget v2, v0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mHeaderHeight:I

    mul-int/lit8 v2, v2, 0x2

    int-to-double v2, v2

    .line 101
    iget v6, v0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mScreenHeightPixels:I

    mul-int/lit8 v6, v6, 0x2

    div-int/2addr v6, v4

    int-to-double v4, v6

    float-to-double v9, v1

    mul-double v9, v9, v11

    .line 102
    invoke-static {v13, v14, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    neg-double v9, v9

    neg-double v11, v9

    div-double/2addr v11, v4

    .line 103
    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double v4, v6, v4

    mul-double v2, v2, v4

    invoke-static {v2, v3, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    neg-double v1, v1

    .line 104
    iget-object v3, v0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    double-to-int v1, v1

    const/4 v2, 0x0

    invoke-interface {v3, v1, v2}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->moveSpinner(IZ)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    goto :goto_1

    .line 109
    :cond_5
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->onManualOperationRelease()V

    const/high16 v1, -0x40800000    # -1.0f

    .line 110
    iput v1, v0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mTouchY:F

    .line 111
    iget-boolean v1, v0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mIsFinish:Z

    if-eqz v1, :cond_6

    .line 112
    iget-object v1, v0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    iget v2, v0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mHeaderHeight:I

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->moveSpinner(IZ)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    goto :goto_2

    :cond_6
    :goto_1
    const/4 v3, 0x1

    goto :goto_2

    .line 88
    :cond_7
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iput v1, v0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mTouchY:F

    .line 89
    iget-object v1, v0, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    const/4 v2, 0x0

    invoke-interface {v1, v2, v3}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->moveSpinner(IZ)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    :goto_2
    return v3
.end method

.method public varargs setPrimaryColors([I)V
    .locals 0

    return-void
.end method

.method public setTranslationY(F)V
    .locals 1

    .line 70
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_0

    .line 71
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    :cond_0
    return-void
.end method
