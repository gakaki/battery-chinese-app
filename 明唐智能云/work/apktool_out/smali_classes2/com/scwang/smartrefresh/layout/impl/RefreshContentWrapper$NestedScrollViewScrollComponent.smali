.class public Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;
.super Ljava/lang/Object;
.source "RefreshContentWrapper.java"

# interfaces
.implements Landroidx/core/widget/NestedScrollView$OnScrollChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "NestedScrollViewScrollComponent"
.end annotation


# instance fields
.field kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

.field lastOldScrollY:I

.field lastScrollY:I

.field lastTime:J

.field lastTimeOld:J

.field mScrollChangeListener:Landroidx/core/widget/NestedScrollView$OnScrollChangeListener;

.field final synthetic this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;


# direct methods
.method constructor <init>(Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;Lcom/scwang/smartrefresh/layout/api/RefreshKernel;)V
    .locals 2

    .line 464
    iput-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 457
    iput-wide v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastTime:J

    .line 458
    iput-wide v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastTimeOld:J

    const/4 p1, 0x0

    .line 459
    iput p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastScrollY:I

    .line 460
    iput p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastOldScrollY:I

    .line 465
    iput-object p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    return-void
.end method


# virtual methods
.method attach(Landroidx/core/widget/NestedScrollView;)V
    .locals 6

    .line 500
    const-class v0, Landroidx/core/widget/NestedScrollView;

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 502
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 503
    const-class v4, Landroidx/core/widget/NestedScrollView$OnScrollChangeListener;

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x1

    .line 505
    :try_start_0
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 506
    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 507
    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 508
    check-cast v3, Landroidx/core/widget/NestedScrollView$OnScrollChangeListener;

    iput-object v3, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->mScrollChangeListener:Landroidx/core/widget/NestedScrollView$OnScrollChangeListener;
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 511
    invoke-virtual {v3}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    :cond_0
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 516
    :cond_1
    invoke-virtual {p1, p0}, Landroidx/core/widget/NestedScrollView;->setOnScrollChangeListener(Landroidx/core/widget/NestedScrollView$OnScrollChangeListener;)V

    return-void
.end method

.method public onScrollChange(Landroidx/core/widget/NestedScrollView;IIII)V
    .locals 8

    .line 470
    iget-object v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->mScrollChangeListener:Landroidx/core/widget/NestedScrollView$OnScrollChangeListener;

    if-eqz v0, :cond_0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    .line 471
    invoke-interface/range {v0 .. v5}, Landroidx/core/widget/NestedScrollView$OnScrollChangeListener;->onScrollChange(Landroidx/core/widget/NestedScrollView;IIII)V

    .line 473
    :cond_0
    iget p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastScrollY:I

    if-ne p2, p3, :cond_1

    iget p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastOldScrollY:I

    if-ne p2, p5, :cond_1

    return-void

    .line 476
    :cond_1
    iget-object p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->getRefreshLayout()Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    move-result-object p2

    .line 477
    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableOverScrollBounce()Z

    move-result p4

    const/4 v0, 0x0

    if-nez p4, :cond_3

    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isRefreshing()Z

    move-result p4

    if-nez p4, :cond_3

    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isLoading()Z

    move-result p4

    if-eqz p4, :cond_2

    goto :goto_0

    :cond_2
    const/4 p4, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p4, 0x1

    :goto_1
    const/high16 v1, 0x447a0000    # 1000.0f

    const-wide/16 v2, 0x3e8

    if-gtz p3, :cond_4

    if-lez p5, :cond_4

    .line 478
    iget-object v4, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object v4, v4, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mMotionEvent:Landroid/view/MotionEvent;

    if-nez v4, :cond_4

    iget-wide v4, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastTime:J

    iget-wide v6, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastTimeOld:J

    sub-long/2addr v4, v6

    cmp-long v6, v4, v2

    if-lez v6, :cond_4

    if-eqz p4, :cond_4

    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableRefresh()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 479
    iget p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastOldScrollY:I

    sub-int/2addr p1, p5

    mul-int/lit16 p1, p1, 0x3e80

    iget-wide v2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastTime:J

    iget-wide v4, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastTimeOld:J

    sub-long/2addr v2, v4

    long-to-float p2, v2

    div-float/2addr p2, v1

    float-to-int p2, p2

    div-int/2addr p1, p2

    .line 480
    iget-object p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    iget-object p4, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget p4, p4, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mHeaderHeight:I

    invoke-static {p1, p4}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-interface {p2, p1}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->animSpinnerBounce(I)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    goto :goto_2

    :cond_4
    if-ge p5, p3, :cond_6

    .line 481
    iget-object v4, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object v4, v4, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mMotionEvent:Landroid/view/MotionEvent;

    if-nez v4, :cond_6

    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableLoadmore()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 482
    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isLoadmoreFinished()Z

    move-result v4

    if-nez v4, :cond_5

    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableAutoLoadmore()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 483
    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnablePureScrollMode()Z

    move-result v4

    if-nez v4, :cond_5

    .line 484
    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->getState()Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    move-result-object p2

    sget-object v4, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->None:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-ne p2, v4, :cond_5

    .line 485
    invoke-static {p1}, Lcom/scwang/smartrefresh/layout/util/ScrollBoundaryUtil;->canScrollDown(Landroid/view/View;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 486
    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    invoke-interface {p1}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->getRefreshLayout()Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-interface {p1, v0, p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->autoLoadmore(IF)Z

    goto :goto_2

    :cond_5
    if-eqz p4, :cond_6

    .line 487
    iget-wide p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastTime:J

    iget-wide v4, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastTimeOld:J

    sub-long/2addr p1, v4

    cmp-long p4, p1, v2

    if-lez p4, :cond_6

    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object p1, p1, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mScrollableView:Landroid/view/View;

    invoke-static {p1}, Lcom/scwang/smartrefresh/layout/util/ScrollBoundaryUtil;->canScrollDown(Landroid/view/View;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 488
    iget p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastOldScrollY:I

    sub-int/2addr p1, p5

    mul-int/lit16 p1, p1, 0x3e80

    iget-wide v2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastTime:J

    iget-wide v4, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastTimeOld:J

    sub-long/2addr v2, v4

    long-to-float p2, v2

    div-float/2addr p2, v1

    float-to-int p2, p2

    div-int/2addr p1, p2

    .line 489
    iget-object p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    iget-object p4, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget p4, p4, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mFooterHeight:I

    neg-int p4, p4

    invoke-static {p1, p4}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-interface {p2, p1}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->animSpinnerBounce(I)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    .line 492
    :cond_6
    :goto_2
    iput p3, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastScrollY:I

    .line 493
    iput p5, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastOldScrollY:I

    .line 494
    iget-wide p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastTime:J

    iput-wide p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastTimeOld:J

    .line 495
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$NestedScrollViewScrollComponent;->lastTime:J

    return-void
.end method
