.class public Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;
.super Ljava/lang/Object;
.source "RefreshContentWrapper.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "AbsListViewScrollComponent"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent$ItemRecod;
    }
.end annotation


# instance fields
.field kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

.field lastScrollDy:I

.field lastScrolly:I

.field mScrollListener:Landroid/widget/AbsListView$OnScrollListener;

.field recordSp:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent$ItemRecod;",
            ">;"
        }
    .end annotation
.end field

.field scrollDy:I

.field scrollY:I

.field final synthetic this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;


# direct methods
.method constructor <init>(Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;Lcom/scwang/smartrefresh/layout/api/RefreshKernel;)V
    .locals 1

    .line 530
    iput-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 527
    new-instance p1, Landroid/util/SparseArray;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Landroid/util/SparseArray;-><init>(I)V

    iput-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->recordSp:Landroid/util/SparseArray;

    .line 531
    iput-object p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    return-void
.end method


# virtual methods
.method attach(Landroid/widget/AbsListView;)V
    .locals 6

    .line 583
    const-class v0, Landroid/widget/AbsListView;

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 585
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 586
    const-class v4, Landroid/widget/AbsListView$OnScrollListener;

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x1

    .line 588
    :try_start_0
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 589
    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 590
    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 591
    check-cast v3, Landroid/widget/AbsListView$OnScrollListener;

    iput-object v3, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->mScrollListener:Landroid/widget/AbsListView$OnScrollListener;
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 594
    invoke-virtual {v3}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    :cond_0
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 599
    :cond_1
    invoke-virtual {p1, p0}, Landroid/widget/AbsListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    return-void
.end method

.method protected getScrollY(Landroid/widget/AbsListView;I)I
    .locals 3

    const/4 v0, 0x0

    .line 603
    invoke-virtual {p1, v0}, Landroid/widget/AbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 605
    iget-object v1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->recordSp:Landroid/util/SparseArray;

    invoke-virtual {v1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent$ItemRecod;

    if-nez v1, :cond_0

    .line 607
    new-instance v1, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent$ItemRecod;

    invoke-direct {v1, p0}, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent$ItemRecod;-><init>(Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;)V

    .line 609
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    iput v2, v1, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent$ItemRecod;->height:I

    .line 610
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    iput p1, v1, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent$ItemRecod;->top:I

    .line 611
    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->recordSp:Landroid/util/SparseArray;

    invoke-virtual {p1, p2, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const/4 p1, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v0, p2, :cond_2

    .line 615
    iget-object v2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->recordSp:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent$ItemRecod;

    if-eqz v2, :cond_1

    .line 617
    iget v1, v2, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent$ItemRecod;->height:I

    add-int/2addr p1, v1

    .line 618
    iget v1, v2, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent$ItemRecod;->height:I

    goto :goto_1

    :cond_1
    add-int/2addr p1, v1

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 623
    :cond_2
    iget-object v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->recordSp:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent$ItemRecod;

    if-nez p2, :cond_3

    .line 625
    new-instance p2, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent$ItemRecod;

    invoke-direct {p2, p0}, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent$ItemRecod;-><init>(Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;)V

    .line 627
    :cond_3
    iget p2, p2, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent$ItemRecod;->top:I

    sub-int/2addr p1, p2

    return p1

    :cond_4
    return v0
.end method

.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 1

    .line 543
    iget-object v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->mScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    if-eqz v0, :cond_0

    .line 544
    invoke-interface {v0, p1, p2, p3, p4}, Landroid/widget/AbsListView$OnScrollListener;->onScroll(Landroid/widget/AbsListView;III)V

    .line 547
    :cond_0
    iget p3, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->scrollY:I

    iput p3, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->lastScrolly:I

    .line 548
    iget p3, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->scrollDy:I

    iput p3, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->lastScrollDy:I

    .line 549
    invoke-virtual {p0, p1, p2}, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->getScrollY(Landroid/widget/AbsListView;I)I

    move-result p3

    iput p3, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->scrollY:I

    .line 550
    iget v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->lastScrolly:I

    sub-int/2addr v0, p3

    iput v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->scrollDy:I

    .line 552
    iget p3, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->lastScrollDy:I

    add-int/2addr p3, v0

    if-lez p4, :cond_5

    .line 553
    iget-object v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object v0, v0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mMotionEvent:Landroid/view/MotionEvent;

    if-nez v0, :cond_5

    .line 554
    iget-object v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->getRefreshLayout()Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    move-result-object v0

    if-lez p3, :cond_2

    if-nez p2, :cond_5

    .line 557
    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableRefresh()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 558
    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableOverScrollBounce()Z

    move-result p2

    if-nez p2, :cond_1

    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isRefreshing()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 559
    :cond_1
    invoke-static {p1}, Lcom/scwang/smartrefresh/layout/util/ScrollBoundaryUtil;->canScrollUp(Landroid/view/View;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 560
    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    iget-object p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget p2, p2, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mHeaderHeight:I

    invoke-static {p3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-interface {p1, p2}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->animSpinnerBounce(I)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    goto :goto_0

    :cond_2
    if-gez p3, :cond_5

    .line 563
    invoke-virtual {p1}, Landroid/widget/AbsListView;->getLastVisiblePosition()I

    move-result p2

    add-int/lit8 p4, p4, -0x1

    if-ne p2, p4, :cond_5

    if-lez p2, :cond_5

    .line 565
    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableLoadmore()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 566
    invoke-static {p1}, Lcom/scwang/smartrefresh/layout/util/ScrollBoundaryUtil;->canScrollDown(Landroid/view/View;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 567
    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->getState()Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    move-result-object p1

    sget-object p2, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->None:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-ne p1, p2, :cond_3

    .line 568
    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableAutoLoadmore()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 569
    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isLoadmoreFinished()Z

    move-result p1

    if-nez p1, :cond_3

    .line 570
    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnablePureScrollMode()Z

    move-result p1

    if-nez p1, :cond_3

    const/4 p1, 0x0

    const/high16 p2, 0x3f800000    # 1.0f

    .line 571
    invoke-interface {v0, p1, p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->autoLoadmore(IF)Z

    goto :goto_0

    .line 572
    :cond_3
    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableOverScrollBounce()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-interface {v0}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isLoading()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 573
    :cond_4
    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    iget-object p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget p2, p2, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mFooterHeight:I

    neg-int p2, p2

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-interface {p1, p2}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->animSpinnerBounce(I)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    :cond_5
    :goto_0
    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 1

    .line 536
    iget-object v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$AbsListViewScrollComponent;->mScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    if-eqz v0, :cond_0

    .line 537
    invoke-interface {v0, p1, p2}, Landroid/widget/AbsListView$OnScrollListener;->onScrollStateChanged(Landroid/widget/AbsListView;I)V

    :cond_0
    return-void
.end method
