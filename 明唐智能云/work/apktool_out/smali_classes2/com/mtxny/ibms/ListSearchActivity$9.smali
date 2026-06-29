.class Lcom/mtxny/ibms/ListSearchActivity$9;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "ListSearchActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ListSearchActivity;->getSearchList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/ListSearchActivity;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ListSearchActivity;)V
    .locals 0

    .line 377
    iput-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$9;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 380
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 381
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$9;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    const p2, 0x7f0f0243

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/ListSearchActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    .line 382
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$9;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    iget-object p1, p1, Lcom/mtxny/ibms/ListSearchActivity;->smartRL_lsf:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    if-eqz p1, :cond_0

    .line 384
    :try_start_0
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$9;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    iget-object p1, p1, Lcom/mtxny/ibms/ListSearchActivity;->smartRL_lsf:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->finishRefresh()Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    .line 385
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$9;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    iget-object p1, p1, Lcom/mtxny/ibms/ListSearchActivity;->smartRL_lsf:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->finishLoadmore()Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 387
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 377
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ListSearchActivity$9;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 2

    .line 394
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity$9;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    iget-object v0, v0, Lcom/mtxny/ibms/ListSearchActivity;->smartRL_lsf:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    if-eqz v0, :cond_0

    .line 396
    :try_start_0
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity$9;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    iget-object v0, v0, Lcom/mtxny/ibms/ListSearchActivity;->smartRL_lsf:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    invoke-virtual {v0}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->finishRefresh()Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    .line 397
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity$9;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    iget-object v0, v0, Lcom/mtxny/ibms/ListSearchActivity;->smartRL_lsf:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    invoke-virtual {v0}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->finishLoadmore()Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 399
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 404
    :cond_0
    :goto_0
    :try_start_1
    const-class v0, Lcom/mtxny/ibms/bean/ApplistBeanForList;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/ApplistBeanForList;

    if-nez p1, :cond_1

    return-void

    .line 409
    :cond_1
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ApplistBeanForList;->getResult()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 410
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 412
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ApplistBeanForList;->getData()Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;->getRows()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_3

    .line 414
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity$9;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-static {v0}, Lcom/mtxny/ibms/ListSearchActivity;->access$400(Lcom/mtxny/ibms/ListSearchActivity;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 415
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity$9;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-static {v0}, Lcom/mtxny/ibms/ListSearchActivity;->access$300(Lcom/mtxny/ibms/ListSearchActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 417
    :cond_2
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity$9;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-static {v0}, Lcom/mtxny/ibms/ListSearchActivity;->access$300(Lcom/mtxny/ibms/ListSearchActivity;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ApplistBeanForList;->getData()Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ApplistBeanForList$ApplistData;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 418
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$9;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-static {p1}, Lcom/mtxny/ibms/ListSearchActivity;->access$600(Lcom/mtxny/ibms/ListSearchActivity;)Lcom/mtxny/ibms/AppListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/AppListAdapter;->notifyDataSetChanged()V

    goto :goto_1

    .line 420
    :cond_3
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$9;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    const v0, 0x7f0f02eb

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/ListSearchActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    goto :goto_1

    .line 423
    :cond_4
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 424
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ApplistBeanForList;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 428
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method
