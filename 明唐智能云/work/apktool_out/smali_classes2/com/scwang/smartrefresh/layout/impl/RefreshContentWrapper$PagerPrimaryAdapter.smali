.class public Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;
.super Landroidx/viewpager/widget/PagerAdapterWrapper;
.source "RefreshContentWrapper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "PagerPrimaryAdapter"
.end annotation


# instance fields
.field protected mViewPager:Landroidx/viewpager/widget/ViewPager;

.field final synthetic this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;


# direct methods
.method constructor <init>(Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;Landroidx/viewpager/widget/PagerAdapter;)V
    .locals 0

    .line 693
    iput-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    .line 694
    invoke-direct {p0, p2}, Landroidx/viewpager/widget/PagerAdapterWrapper;-><init>(Landroidx/viewpager/widget/PagerAdapter;)V

    return-void
.end method


# virtual methods
.method public attachViewPager(Landroidx/viewpager/widget/ViewPager;)V
    .locals 0

    .line 703
    iput-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 704
    invoke-super {p0, p1}, Landroidx/viewpager/widget/PagerAdapterWrapper;->attachViewPager(Landroidx/viewpager/widget/ViewPager;)V

    return-void
.end method

.method public setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 717
    invoke-super {p0, p1, p2, p3}, Landroidx/viewpager/widget/PagerAdapterWrapper;->setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    .line 718
    instance-of p1, p3, Landroid/view/View;

    if-eqz p1, :cond_0

    .line 719
    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    check-cast p3, Landroid/view/View;

    iput-object p3, p1, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mScrollableView:Landroid/view/View;

    goto :goto_0

    .line 720
    :cond_0
    instance-of p1, p3, Landroidx/fragment/app/Fragment;

    if-eqz p1, :cond_1

    .line 721
    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    check-cast p3, Landroidx/fragment/app/Fragment;

    invoke-virtual {p3}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object p2

    iput-object p2, p1, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mScrollableView:Landroid/view/View;

    .line 723
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object p1, p1, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mScrollableView:Landroid/view/View;

    if-eqz p1, :cond_2

    .line 724
    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object p2, p1, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mScrollableView:Landroid/view/View;

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->findScrollableViewInternal(Landroid/view/View;Z)Landroid/view/View;

    move-result-object p2

    iput-object p2, p1, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mScrollableView:Landroid/view/View;

    .line 725
    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object p1, p1, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mScrollableView:Landroid/view/View;

    instance-of p1, p1, Landroidx/core/view/NestedScrollingParent;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object p1, p1, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mScrollableView:Landroid/view/View;

    instance-of p1, p1, Landroidx/core/view/NestedScrollingChild;

    if-nez p1, :cond_2

    .line 727
    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object p2, p1, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mScrollableView:Landroid/view/View;

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->findScrollableViewInternal(Landroid/view/View;Z)Landroid/view/View;

    move-result-object p2

    iput-object p2, p1, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mScrollableView:Landroid/view/View;

    :cond_2
    return-void
.end method

.method public setViewPagerObserver(Landroid/database/DataSetObserver;)V
    .locals 1

    .line 709
    invoke-super {p0, p1}, Landroidx/viewpager/widget/PagerAdapterWrapper;->setViewPagerObserver(Landroid/database/DataSetObserver;)V

    if-nez p1, :cond_0

    .line 711
    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, v0, p0}, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->wrapperViewPager(Landroidx/viewpager/widget/ViewPager;Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;)V

    :cond_0
    return-void
.end method

.method wrapper(Landroidx/viewpager/widget/PagerAdapter;)V
    .locals 0

    .line 698
    iput-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$PagerPrimaryAdapter;->wrapped:Landroidx/viewpager/widget/PagerAdapter;

    return-void
.end method
