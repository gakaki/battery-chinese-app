.class public Lcom/mtxny/ibms/ListBottomFragment;
.super Lcom/mtxny/ibms/base/BaseFragment;
.source "ListBottomFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/ListBottomFragment$TopSmoothScroller;
    }
.end annotation


# static fields
.field static curFragmentIndex:I

.field private static curFragmentListIndex:I


# instance fields
.field private adapter:Lcom/mtxny/ibms/AppListAdapter;

.field mAllrecycler:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09023c
    .end annotation
.end field

.field private mCurrentStatus:I

.field private mPage:I

.field private mTopCurPosition:I

.field private mUnbinder:Lbutterknife/Unbinder;

.field refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09021e
    .end annotation
.end field

.field private rowsDataList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseFragment;-><init>()V

    const/4 v0, 0x0

    .line 60
    iput v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->mTopCurPosition:I

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->rowsDataList:Ljava/util/List;

    const/4 v0, 0x1

    .line 65
    iput v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->mPage:I

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/ListBottomFragment;)I
    .locals 0

    .line 47
    iget p0, p0, Lcom/mtxny/ibms/ListBottomFragment;->mCurrentStatus:I

    return p0
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/ListBottomFragment;)I
    .locals 0

    .line 47
    iget p0, p0, Lcom/mtxny/ibms/ListBottomFragment;->mPage:I

    return p0
.end method

.method static synthetic access$108(Lcom/mtxny/ibms/ListBottomFragment;)I
    .locals 2

    .line 47
    iget v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->mPage:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/mtxny/ibms/ListBottomFragment;->mPage:I

    return v0
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/ListBottomFragment;)Ljava/util/List;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/mtxny/ibms/ListBottomFragment;->rowsDataList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$300(Lcom/mtxny/ibms/ListBottomFragment;)Lcom/mtxny/ibms/AppListAdapter;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/mtxny/ibms/ListBottomFragment;->adapter:Lcom/mtxny/ibms/AppListAdapter;

    return-object p0
.end method

.method static synthetic access$400()I
    .locals 1

    .line 47
    sget v0, Lcom/mtxny/ibms/ListBottomFragment;->curFragmentListIndex:I

    return v0
.end method

.method static synthetic access$402(I)I
    .locals 0

    .line 47
    sput p0, Lcom/mtxny/ibms/ListBottomFragment;->curFragmentListIndex:I

    return p0
.end method

.method private initData()V
    .locals 3

    .line 118
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListBottomFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "statu"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->mCurrentStatus:I

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "initData: =====\u5185\u5b58\u5730\u5740"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "test"

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    new-instance v0, Lcom/mtxny/ibms/AppListAdapter;

    iget-object v1, p0, Lcom/mtxny/ibms/ListBottomFragment;->rowsDataList:Ljava/util/List;

    const v2, 0x7f0c005e

    invoke-direct {v0, v2, v1}, Lcom/mtxny/ibms/AppListAdapter;-><init>(ILjava/util/List;)V

    iput-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->adapter:Lcom/mtxny/ibms/AppListAdapter;

    .line 122
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->mAllrecycler:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/mtxny/ibms/ListBottomFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 123
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->mAllrecycler:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    iget-object v1, p0, Lcom/mtxny/ibms/ListBottomFragment;->adapter:Lcom/mtxny/ibms/AppListAdapter;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 127
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListBottomFragment;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c006c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 128
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    iget-object v1, p0, Lcom/mtxny/ibms/ListBottomFragment;->adapter:Lcom/mtxny/ibms/AppListAdapter;

    invoke-virtual {v1, v0}, Lcom/mtxny/ibms/AppListAdapter;->setEmptyView(Landroid/view/View;)V

    .line 133
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->adapter:Lcom/mtxny/ibms/AppListAdapter;

    new-instance v1, Lcom/mtxny/ibms/-$$Lambda$ListBottomFragment$zEPj-DGhHwPxRnp8saUDSSe9Wd4;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/-$$Lambda$ListBottomFragment$zEPj-DGhHwPxRnp8saUDSSe9Wd4;-><init>(Lcom/mtxny/ibms/ListBottomFragment;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/AppListAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/listener/OnItemClickListener;)V

    .line 173
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    new-instance v1, Lcom/mtxny/ibms/ListBottomFragment$1;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/ListBottomFragment$1;-><init>(Lcom/mtxny/ibms/ListBottomFragment;)V

    invoke-virtual {v0, v1}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->setOnRefreshLoadmoreListener(Lcom/scwang/smartrefresh/layout/listener/OnRefreshLoadmoreListener;)Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    .line 197
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->setEnableRefresh(Z)Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    .line 198
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    invoke-virtual {v0, v1}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->setEnableLoadmore(Z)Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    .line 200
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListBottomFragment;->toRefreshData()V

    return-void
.end method

.method public static resetIndex()V
    .locals 1

    const/4 v0, 0x0

    .line 71
    sput v0, Lcom/mtxny/ibms/ListBottomFragment;->curFragmentIndex:I

    .line 72
    sput v0, Lcom/mtxny/ibms/ListBottomFragment;->curFragmentListIndex:I

    return-void
.end method

.method public static resetListIndex()V
    .locals 1

    const/4 v0, 0x0

    .line 79
    sput v0, Lcom/mtxny/ibms/ListBottomFragment;->curFragmentListIndex:I

    return-void
.end method


# virtual methods
.method public clearSelect()V
    .locals 3

    .line 105
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->rowsDataList:Ljava/util/List;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 106
    :goto_0
    iget-object v2, p0, Lcom/mtxny/ibms/ListBottomFragment;->rowsDataList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 107
    iget-object v2, p0, Lcom/mtxny/ibms/ListBottomFragment;->rowsDataList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;

    invoke-virtual {v2, v0}, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->setCheck(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 110
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->adapter:Lcom/mtxny/ibms/AppListAdapter;

    if-eqz v0, :cond_1

    .line 111
    invoke-virtual {v0}, Lcom/mtxny/ibms/AppListAdapter;->notifyDataSetChanged()V

    :cond_1
    return-void
.end method

.method public synthetic lambda$initData$0$ListBottomFragment(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 4

    const/4 p2, 0x0

    const-string v0, "key_login_identity"

    .line 135
    invoke-static {v0, p2}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "key_login_company_id"

    .line 136
    invoke-static {v1, p2}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    if-eq v1, v2, :cond_1

    .line 139
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->rowsDataList:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->getStatus()Ljava/lang/String;

    move-result-object v0

    const-string v1, "8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const p1, 0x7f0f02f7

    .line 140
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ListBottomFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 146
    :goto_0
    iget-object v1, p0, Lcom/mtxny/ibms/ListBottomFragment;->rowsDataList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 147
    iget-object v1, p0, Lcom/mtxny/ibms/ListBottomFragment;->rowsDataList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;

    if-ne v0, p3, :cond_2

    const/4 v3, 0x1

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v1, v3}, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->setCheck(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 149
    :cond_3
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->notifyDataSetChanged()V

    .line 150
    new-instance p1, Lcom/mtxny/ibms/bean/DeviceInfoEvent;

    invoke-direct {p1}, Lcom/mtxny/ibms/bean/DeviceInfoEvent;-><init>()V

    .line 151
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->rowsDataList:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/bean/DeviceInfoEvent;->setData(Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;)V

    .line 152
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    const-string p1, "click"

    const-string v0, "\u70b9\u51fb"

    .line 154
    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListBottomFragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/HomeBottomFragment2;

    .line 158
    iget v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->mCurrentStatus:I

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->clearOtherSelectIndex(I)V

    .line 162
    iget v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->mCurrentStatus:I

    sput v0, Lcom/mtxny/ibms/ListBottomFragment;->curFragmentIndex:I

    .line 163
    sput p3, Lcom/mtxny/ibms/ListBottomFragment;->curFragmentListIndex:I

    .line 164
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->rowsDataList:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;

    invoke-virtual {p3}, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->getNumber()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/mtxny/ibms/HomeBottomFragment2;->setSelectNumber(Ljava/lang/String;)V

    .line 169
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListBottomFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/HomeBottom;

    .line 170
    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottom;->mViewPager:Lcom/mtxny/ibms/widget/NoSlidingViewPager;

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/widget/NoSlidingViewPager;->setCurrentItem(I)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c005d

    const/4 v0, 0x0

    .line 87
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 88
    invoke-static {p0, p1}, Lbutterknife/ButterKnife;->bind(Ljava/lang/Object;Landroid/view/View;)Lbutterknife/Unbinder;

    move-result-object p2

    iput-object p2, p0, Lcom/mtxny/ibms/ListBottomFragment;->mUnbinder:Lbutterknife/Unbinder;

    .line 89
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p2

    invoke-virtual {p2, p0}, Lorg/greenrobot/eventbus/EventBus;->isRegistered(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 90
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p2

    invoke-virtual {p2, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 93
    :cond_0
    invoke-direct {p0}, Lcom/mtxny/ibms/ListBottomFragment;->initData()V

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 99
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseFragment;->onDestroy()V

    .line 101
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public onDestroyView()V
    .locals 1

    .line 362
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->mUnbinder:Lbutterknife/Unbinder;

    invoke-interface {v0}, Lbutterknife/Unbinder;->unbind()V

    .line 363
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseFragment;->onDestroyView()V

    return-void
.end method

.method public onReceiveSynStatusEvent(Lcom/mtxny/ibms/bean/ListBottomEvent;)V
    .locals 0
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    if-eqz p1, :cond_0

    .line 387
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ListBottomEvent;->getCurPosition()I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/ListBottomFragment;->mTopCurPosition:I

    .line 388
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListBottomFragment;->toRefreshData()V

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 2

    .line 205
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseFragment;->onResume()V

    const-string v0, "listtest"

    const-string v1, "-----listbottom onResume---"

    .line 206
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListBottomFragment;->toRefreshData()V

    return-void
.end method

.method public postGetAppList()V
    .locals 5

    const-string v0, "apitest"

    const-string v1, "---postGetAppList 111"

    .line 238
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 241
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/mtxny/ibms/ListBottomFragment;->mCurrentStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "status"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "device_ion"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/mtxny/ibms/HomeBottomFragment2;->user_type:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "user_type"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/mtxny/ibms/HomeBottomFragment2;->user_id:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "user_id"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    iget v1, p0, Lcom/mtxny/ibms/ListBottomFragment;->mPage:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "page"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "limit"

    const-string v2, "50"

    .line 247
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 250
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 253
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListBottomFragment;->getUserVisibleHint()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 254
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListBottomFragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 256
    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/HomeBottom;

    .line 257
    invoke-virtual {v1}, Lcom/mtxny/ibms/HomeBottom;->isUpdateDialogShowing()Z

    move-result v1

    if-nez v1, :cond_0

    .line 258
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListBottomFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v2, 0x7f0f0249

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V

    .line 262
    :cond_0
    new-instance v1, Lcom/mtxny/ibms/ListBottomFragment$2;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/ListBottomFragment$2;-><init>(Lcom/mtxny/ibms/ListBottomFragment;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/applist/getListExt"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public toRefreshData()V
    .locals 5

    const/4 v0, 0x1

    .line 370
    iput v0, p0, Lcom/mtxny/ibms/ListBottomFragment;->mPage:I

    .line 371
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListBottomFragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/HomeBottomFragment2;

    if-eqz v1, :cond_1

    .line 374
    invoke-virtual {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    check-cast v2, Lcom/mtxny/ibms/HomeBottom;

    .line 375
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "----list fragment getCurrIndex()==="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/mtxny/ibms/HomeBottom;->getCurrIndex()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "bttest"

    invoke-static {v4, v3}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    invoke-virtual {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getCurrIndex()I

    move-result v1

    iget v3, p0, Lcom/mtxny/ibms/ListBottomFragment;->mCurrentStatus:I

    if-ne v1, v3, :cond_1

    invoke-virtual {v2}, Lcom/mtxny/ibms/HomeBottom;->getCurrIndex()I

    move-result v1

    if-eq v1, v0, :cond_0

    invoke-virtual {v2}, Lcom/mtxny/ibms/HomeBottom;->getCurrIndex()I

    move-result v0

    if-nez v0, :cond_1

    .line 378
    :cond_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/mtxny/ibms/bean/ListCountBean;

    invoke-direct {v1}, Lcom/mtxny/ibms/bean/ListCountBean;-><init>()V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 379
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListBottomFragment;->postGetAppList()V

    :cond_1
    return-void
.end method
