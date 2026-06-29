.class Lcom/mtxny/ibms/RepairListBottomFragment$3;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "RepairListBottomFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/RepairListBottomFragment;->getRepairsIndex()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/RepairListBottomFragment;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/RepairListBottomFragment;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment$3;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 124
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment$3;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    iget-object p1, p1, Lcom/mtxny/ibms/RepairListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    if-eqz p1, :cond_0

    .line 126
    :try_start_0
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment$3;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    iget-object p1, p1, Lcom/mtxny/ibms/RepairListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->finishRefresh()Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    .line 127
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment$3;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    iget-object p1, p1, Lcom/mtxny/ibms/RepairListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->finishLoadmore()Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 129
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 121
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/RepairListBottomFragment$3;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 2

    .line 136
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottomFragment$3;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    iget-object v0, v0, Lcom/mtxny/ibms/RepairListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    if-eqz v0, :cond_0

    .line 138
    :try_start_0
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottomFragment$3;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    iget-object v0, v0, Lcom/mtxny/ibms/RepairListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    invoke-virtual {v0}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->finishRefresh()Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    .line 139
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottomFragment$3;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    iget-object v0, v0, Lcom/mtxny/ibms/RepairListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    invoke-virtual {v0}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->finishLoadmore()Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 141
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 146
    :cond_0
    :goto_0
    :try_start_1
    const-class v0, Lcom/mtxny/ibms/bean/RepairsInfoBean;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/RepairsInfoBean;

    if-nez p1, :cond_1

    .line 148
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    return-void

    .line 152
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottomFragment$3;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/RepairListBottomFragment;->access$100(Lcom/mtxny/ibms/RepairListBottomFragment;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 153
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottomFragment$3;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/RepairListBottomFragment;->access$000(Lcom/mtxny/ibms/RepairListBottomFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 155
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottomFragment$3;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    iget-object v0, v0, Lcom/mtxny/ibms/RepairListBottomFragment;->qsNoDataView:Lcom/mtxny/ibms/widget/QSNotDataNetworkView;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/RepairsInfoBean;->getData()Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean;->getRows()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_2

    const/16 v1, 0x8

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->setVisibility(I)V

    .line 157
    :cond_3
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/RepairsInfoBean;->getResult()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 158
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottomFragment$3;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/RepairListBottomFragment;->access$000(Lcom/mtxny/ibms/RepairListBottomFragment;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/RepairsInfoBean;->getData()Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 159
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment$3;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    iget-object p1, p1, Lcom/mtxny/ibms/RepairListBottomFragment;->adapter:Lcom/mtxny/ibms/FruitAdapter;

    invoke-virtual {p1}, Lcom/mtxny/ibms/FruitAdapter;->notifyDataSetChanged()V

    goto :goto_2

    .line 161
    :cond_4
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/RepairsInfoBean;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 165
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method
