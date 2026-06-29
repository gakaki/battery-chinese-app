.class Lcom/mtxny/ibms/ListBottomFragment$2;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "ListBottomFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ListBottomFragment;->postGetAppList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/ListBottomFragment;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ListBottomFragment;)V
    .locals 0

    .line 262
    iput-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 265
    iget-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-virtual {p1}, Lcom/mtxny/ibms/ListBottomFragment;->getUserVisibleHint()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 266
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 267
    iget-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-virtual {p1}, Lcom/mtxny/ibms/ListBottomFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const p2, 0x7f0f0243

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    .line 269
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    iget-object p1, p1, Lcom/mtxny/ibms/ListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    if-eqz p1, :cond_1

    .line 271
    :try_start_0
    iget-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    iget-object p1, p1, Lcom/mtxny/ibms/ListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->finishRefresh()Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    .line 272
    iget-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    iget-object p1, p1, Lcom/mtxny/ibms/ListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->finishLoadmore()Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 274
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 262
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ListBottomFragment$2;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 5

    .line 281
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-virtual {v0}, Lcom/mtxny/ibms/ListBottomFragment;->getUserVisibleHint()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 282
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 283
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    iget-object v0, v0, Lcom/mtxny/ibms/ListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    if-eqz v0, :cond_1

    .line 285
    :try_start_0
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    iget-object v0, v0, Lcom/mtxny/ibms/ListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    invoke-virtual {v0}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->finishRefresh()Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    .line 286
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    iget-object v0, v0, Lcom/mtxny/ibms/ListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    invoke-virtual {v0}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->finishLoadmore()Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 288
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 293
    :cond_1
    :goto_0
    :try_start_1
    const-class v0, Lcom/mtxny/ibms/bean/ApplistBeanForList;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/ApplistBeanForList;

    if-nez p1, :cond_2

    return-void

    .line 298
    :cond_2
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/ListBottomFragment;->access$100(Lcom/mtxny/ibms/ListBottomFragment;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 299
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/ListBottomFragment;->access$200(Lcom/mtxny/ibms/ListBottomFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 300
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/ListBottomFragment;->access$300(Lcom/mtxny/ibms/ListBottomFragment;)Lcom/mtxny/ibms/AppListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/AppListAdapter;->notifyDataSetChanged()V

    .line 303
    :cond_3
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ApplistBeanForList;->getResult()Ljava/lang/String;

    move-result-object v0

    const-string v2, "1"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 304
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/ListBottomFragment;->access$200(Lcom/mtxny/ibms/ListBottomFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v2, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v2}, Lcom/mtxny/ibms/ListBottomFragment;->access$100(Lcom/mtxny/ibms/ListBottomFragment;)I

    move-result v2

    sub-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x32

    if-le v0, v2, :cond_4

    .line 305
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/ListBottomFragment;->access$200(Lcom/mtxny/ibms/ListBottomFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v1

    :goto_1
    iget-object v2, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v2}, Lcom/mtxny/ibms/ListBottomFragment;->access$100(Lcom/mtxny/ibms/ListBottomFragment;)I

    move-result v2

    sub-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x32

    sub-int/2addr v2, v1

    if-le v0, v2, :cond_4

    .line 306
    iget-object v2, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v2}, Lcom/mtxny/ibms/ListBottomFragment;->access$200(Lcom/mtxny/ibms/ListBottomFragment;)Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v3}, Lcom/mtxny/ibms/ListBottomFragment;->access$200(Lcom/mtxny/ibms/ListBottomFragment;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 310
    :cond_4
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/ListBottomFragment;->access$200(Lcom/mtxny/ibms/ListBottomFragment;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ApplistBeanForList;->getData()Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 311
    iget-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {p1}, Lcom/mtxny/ibms/ListBottomFragment;->access$300(Lcom/mtxny/ibms/ListBottomFragment;)Lcom/mtxny/ibms/AppListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/AppListAdapter;->notifyDataSetChanged()V

    .line 313
    iget-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {p1}, Lcom/mtxny/ibms/ListBottomFragment;->access$000(Lcom/mtxny/ibms/ListBottomFragment;)I

    move-result p1

    sget v0, Lcom/mtxny/ibms/ListBottomFragment;->curFragmentIndex:I

    if-ne p1, v0, :cond_9

    .line 315
    iget-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-virtual {p1}, Lcom/mtxny/ibms/ListBottomFragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/HomeBottomFragment2;

    .line 316
    sget v0, Lcom/mtxny/ibms/ListBottomFragment;->curFragmentIndex:I

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->clearOtherSelectIndex(I)V

    .line 318
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/ListBottomFragment;->access$200(Lcom/mtxny/ibms/ListBottomFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_9

    .line 320
    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getSelectNumber()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 321
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/ListBottomFragment;->access$200(Lcom/mtxny/ibms/ListBottomFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;

    .line 322
    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->getNumber()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getSelectNumber()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 323
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/ListBottomFragment;->access$200(Lcom/mtxny/ibms/ListBottomFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Lcom/mtxny/ibms/ListBottomFragment;->access$402(I)I

    .line 324
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/ListBottomFragment;->access$200(Lcom/mtxny/ibms/ListBottomFragment;)Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lcom/mtxny/ibms/ListBottomFragment;->access$400()I

    move-result v2

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->setCheck(Z)V

    .line 325
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/ListBottomFragment;->access$300(Lcom/mtxny/ibms/ListBottomFragment;)Lcom/mtxny/ibms/AppListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/AppListAdapter;->notifyDataSetChanged()V

    goto :goto_2

    .line 329
    :cond_6
    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getSelectNumber()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    .line 330
    new-instance v0, Lcom/mtxny/ibms/bean/DeviceInfoEvent;

    invoke-direct {v0}, Lcom/mtxny/ibms/bean/DeviceInfoEvent;-><init>()V

    .line 331
    iget-object v2, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v2}, Lcom/mtxny/ibms/ListBottomFragment;->access$200(Lcom/mtxny/ibms/ListBottomFragment;)Ljava/util/List;

    move-result-object v2

    invoke-static {}, Lcom/mtxny/ibms/ListBottomFragment;->access$400()I

    move-result v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;

    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/bean/DeviceInfoEvent;->setData(Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;)V

    .line 332
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 333
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/ListBottomFragment;->access$200(Lcom/mtxny/ibms/ListBottomFragment;)Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lcom/mtxny/ibms/ListBottomFragment;->access$400()I

    move-result v2

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->setCheck(Z)V

    .line 334
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/ListBottomFragment;->access$200(Lcom/mtxny/ibms/ListBottomFragment;)Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lcom/mtxny/ibms/ListBottomFragment;->access$400()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->getNumber()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->setSelectNumber(Ljava/lang/String;)V

    .line 335
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/ListBottomFragment;->access$300(Lcom/mtxny/ibms/ListBottomFragment;)Lcom/mtxny/ibms/AppListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/AppListAdapter;->notifyDataSetChanged()V

    .line 338
    :cond_7
    :goto_2
    invoke-static {}, Lcom/mtxny/ibms/ListBottomFragment;->access$400()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_9

    iget-boolean v0, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->scrollFlag:Z

    if-eqz v0, :cond_9

    const/4 v0, 0x0

    .line 339
    iput-boolean v0, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->scrollFlag:Z

    .line 340
    iget-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    iget-object p1, p1, Lcom/mtxny/ibms/ListBottomFragment;->mAllrecycler:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    invoke-static {}, Lcom/mtxny/ibms/ListBottomFragment;->access$400()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->scrollToPosition(I)V

    .line 341
    iget-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$2;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    iget-object p1, p1, Lcom/mtxny/ibms/ListBottomFragment;->mAllrecycler:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    invoke-virtual {p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 342
    invoke-static {}, Lcom/mtxny/ibms/ListBottomFragment;->access$400()I

    move-result v1

    invoke-virtual {p1, v1, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollToPositionWithOffset(II)V

    goto :goto_3

    .line 351
    :cond_8
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ApplistBeanForList;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception p1

    .line 354
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_9
    :goto_3
    return-void
.end method
