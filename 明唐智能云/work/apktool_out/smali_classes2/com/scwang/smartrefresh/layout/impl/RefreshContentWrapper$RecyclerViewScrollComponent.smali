.class public Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$RecyclerViewScrollComponent;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "RefreshContentWrapper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "RecyclerViewScrollComponent"
.end annotation


# instance fields
.field kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

.field final synthetic this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;


# direct methods
.method constructor <init>(Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;Lcom/scwang/smartrefresh/layout/api/RefreshKernel;)V
    .locals 0

    .line 640
    iput-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$RecyclerViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    .line 641
    iput-object p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$RecyclerViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    return-void
.end method


# virtual methods
.method attach(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    .line 667
    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    return-void
.end method

.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    return-void
.end method

.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 1

    .line 648
    iget-object p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$RecyclerViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object p2, p2, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mMotionEvent:Landroid/view/MotionEvent;

    if-nez p2, :cond_4

    .line 649
    iget-object p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$RecyclerViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->getRefreshLayout()Lcom/scwang/smartrefresh/layout/api/RefreshLayout;

    move-result-object p2

    if-gez p3, :cond_1

    .line 650
    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableRefresh()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 651
    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableOverScrollBounce()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isRefreshing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 652
    :cond_0
    invoke-static {p1}, Lcom/scwang/smartrefresh/layout/util/ScrollBoundaryUtil;->canScrollUp(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 653
    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$RecyclerViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    neg-int p2, p3

    mul-int/lit8 p2, p2, 0x2

    iget-object p3, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$RecyclerViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget p3, p3, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mHeaderHeight:I

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-interface {p1, p2}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->animSpinnerBounce(I)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    goto :goto_0

    :cond_1
    if-lez p3, :cond_4

    .line 654
    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableLoadmore()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {p1}, Lcom/scwang/smartrefresh/layout/util/ScrollBoundaryUtil;->canScrollDown(Landroid/view/View;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 655
    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->getState()Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    move-result-object p1

    sget-object v0, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->None:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-ne p1, v0, :cond_2

    .line 656
    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableAutoLoadmore()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 657
    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isLoadmoreFinished()Z

    move-result p1

    if-nez p1, :cond_2

    .line 658
    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnablePureScrollMode()Z

    move-result p1

    if-nez p1, :cond_2

    const/4 p1, 0x0

    const/high16 p3, 0x3f800000    # 1.0f

    .line 659
    invoke-interface {p2, p1, p3}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->autoLoadmore(IF)Z

    goto :goto_0

    .line 660
    :cond_2
    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isEnableOverScrollBounce()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-interface {p2}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->isLoading()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 661
    :cond_3
    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$RecyclerViewScrollComponent;->kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    neg-int p2, p3

    mul-int/lit8 p2, p2, 0x2

    iget-object p3, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$RecyclerViewScrollComponent;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget p3, p3, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mFooterHeight:I

    neg-int p3, p3

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-interface {p1, p2}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->animSpinnerBounce(I)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    :cond_4
    :goto_0
    return-void
.end method
