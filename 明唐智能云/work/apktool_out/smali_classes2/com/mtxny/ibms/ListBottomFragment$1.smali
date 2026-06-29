.class Lcom/mtxny/ibms/ListBottomFragment$1;
.super Ljava/lang/Object;
.source "ListBottomFragment.java"

# interfaces
.implements Lcom/scwang/smartrefresh/layout/listener/OnRefreshLoadmoreListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ListBottomFragment;->initData()V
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

    .line 173
    iput-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$1;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadmore(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;)V
    .locals 2

    .line 177
    iget-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$1;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-virtual {p1}, Lcom/mtxny/ibms/ListBottomFragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/HomeBottomFragment2;

    .line 180
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$1;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/ListBottomFragment;->access$000(Lcom/mtxny/ibms/ListBottomFragment;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getListCountExt(I)I

    move-result p1

    .line 181
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$1;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {v0}, Lcom/mtxny/ibms/ListBottomFragment;->access$100(Lcom/mtxny/ibms/ListBottomFragment;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x32

    if-le p1, v0, :cond_0

    .line 182
    iget-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$1;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-static {p1}, Lcom/mtxny/ibms/ListBottomFragment;->access$108(Lcom/mtxny/ibms/ListBottomFragment;)I

    .line 183
    iget-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$1;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-virtual {p1}, Lcom/mtxny/ibms/ListBottomFragment;->postGetAppList()V

    goto :goto_0

    .line 185
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$1;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-virtual {p1}, Lcom/mtxny/ibms/ListBottomFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment$1;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    const v1, 0x7f0f02eb

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/ListBottomFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;Ljava/lang/String;)V

    .line 186
    iget-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$1;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    iget-object p1, p1, Lcom/mtxny/ibms/ListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->finishLoadmore()Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    :goto_0
    return-void
.end method

.method public onRefresh(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;)V
    .locals 0

    .line 194
    iget-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment$1;->this$0:Lcom/mtxny/ibms/ListBottomFragment;

    invoke-virtual {p1}, Lcom/mtxny/ibms/ListBottomFragment;->toRefreshData()V

    return-void
.end method
