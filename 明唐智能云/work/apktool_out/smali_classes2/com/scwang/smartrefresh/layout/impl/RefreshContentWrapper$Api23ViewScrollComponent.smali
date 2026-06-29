.class public Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;
.super Ljava/lang/Object;
.source "RefreshContentWrapper.java"

# interfaces
.implements Landroid/view/View$OnScrollChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "Api23ViewScrollComponent"
.end annotation


# instance fields
.field kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

.field lastOldScrollY:I

.field lastScrollY:I

.field lastTime:J

.field lastTimeOld:J

.field mScrollListener:Landroid/view/View$OnScrollChangeListener;

.field final synthetic this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;


# direct methods
.method constructor <init>(Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;Lcom/scwang/smartrefresh/layout/api/RefreshKernel;)V
    .locals 2

    .line 399
    iput-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 392
    iput-wide v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastTime:J

    .line 393
    iput-wide v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastTimeOld:J

    const/4 p1, 0x0

    .line 394
    iput p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastScrollY:I

    .line 395
    iput p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastOldScrollY:I

    .line 400
    iput-object p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    return-void
.end method


# virtual methods
.method attach(Landroid/view/View;)V
    .locals 6

    .line 436
    const-class v0, Landroid/view/View;

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 438
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 439
    const-class v4, Landroid/view/View$OnScrollChangeListener;

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x1

    .line 441
    :try_start_0
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 442
    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 443
    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 444
    check-cast v3, Landroid/view/View$OnScrollChangeListener;

    iput-object v3, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->mScrollListener:Landroid/view/View$OnScrollChangeListener;
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 447
    invoke-virtual {v3}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    :cond_0
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 452
    :cond_1
    new-instance v0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;

    iget-object v1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object v2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    invoke-direct {v0, v1, v2}, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;-><init>(Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;Lcom/scwang/smartrefresh/layout/api/RefreshKernel;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    return-void
.end method

.method public onScrollChange(Landroid/view/View;IIII)V
    .locals 8

    .line 405
    iget-object v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->mScrollListener:Landroid/view/View$OnScrollChangeListener;

    if-eqz v0, :cond_0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    .line 406
    invoke-interface/range {v0 .. v5}, Landroid/view/View$OnScrollChangeListener;->onScrollChange(Landroid/view/View;IIII)V

    .line 408
    :cond_0
    iget p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastScrollY:I

    if-ne p2, p3, :cond_1

    iget p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastOldScrollY:I

    if-ne p2, p5, :cond_1

    return-void

    .line 411
    :cond_1
    iget-object p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->getRefreshLayout()Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    move-result-object p2

    .line 412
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

    .line 413
    iget-object v4, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object v4, v4, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mMotionEvent:Landroid/view/MotionEvent;

    if-nez v4, :cond_4

    iget-wide v4, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastTime:J

    iget-wide v6, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastTimeOld:J

    sub-long/2addr v4, v6

    cmp-long v6, v4, v2

    if-lez v6, :cond_4

    if-eqz p4, :cond_4

    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableRefresh()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 415
    iget p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastOldScrollY:I

    sub-int/2addr p1, p5

    mul-int/lit16 p1, p1, 0x3e80

    iget-wide v2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastTime:J

    iget-wide v4, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastTimeOld:J

    sub-long/2addr v2, v4

    long-to-float p2, v2

    div-float/2addr p2, v1

    float-to-int p2, p2

    div-int/2addr p1, p2

    .line 416
    iget-object p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    iget-object p4, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget p4, p4, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mHeaderHeight:I

    invoke-static {p1, p4}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-interface {p2, p1}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->animSpinnerBounce(I)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    goto :goto_2

    :cond_4
    if-ge p5, p3, :cond_6

    .line 417
    iget-object v4, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object v4, v4, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mMotionEvent:Landroid/view/MotionEvent;

    if-nez v4, :cond_6

    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableLoadmore()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 418
    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isLoadmoreFinished()Z

    move-result v4

    if-nez v4, :cond_5

    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableAutoLoadmore()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 419
    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnablePureScrollMode()Z

    move-result v4

    if-nez v4, :cond_5

    .line 420
    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->getState()Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    move-result-object p2

    sget-object v4, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->None:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-ne p2, v4, :cond_5

    .line 421
    invoke-static {p1}, Lcom/scwang/smartrefresh/layout/util/ScrollBoundaryUtil;->canScrollDown(Landroid/view/View;)Z

    move-result p2

    if-nez p2, :cond_5

    .line 422
    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    invoke-interface {p1}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->getRefreshLayout()Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-interface {p1, v0, p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->autoLoadmore(IF)Z

    goto :goto_2

    :cond_5
    if-eqz p4, :cond_6

    .line 424
    iget-wide v4, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastTime:J

    iget-wide v6, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastTimeOld:J

    sub-long/2addr v4, v6

    cmp-long p2, v4, v2

    if-lez p2, :cond_6

    invoke-static {p1}, Lcom/scwang/smartrefresh/layout/util/ScrollBoundaryUtil;->canScrollDown(Landroid/view/View;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 425
    iget p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastOldScrollY:I

    sub-int/2addr p1, p5

    mul-int/lit16 p1, p1, 0x3e80

    iget-wide v2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastTime:J

    iget-wide v4, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastTimeOld:J

    sub-long/2addr v2, v4

    long-to-float p2, v2

    div-float/2addr p2, v1

    float-to-int p2, p2

    div-int/2addr p1, p2

    .line 426
    iget-object p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    iget-object p4, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget p4, p4, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mFooterHeight:I

    neg-int p4, p4

    invoke-static {p1, p4}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-interface {p2, p1}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->animSpinnerBounce(I)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    .line 429
    :cond_6
    :goto_2
    iput p3, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastScrollY:I

    .line 430
    iput p5, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastOldScrollY:I

    .line 431
    iget-wide p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastTime:J

    iput-wide p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastTimeOld:J

    .line 432
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$Api23ViewScrollComponent;->lastTime:J

    return-void
.end method
