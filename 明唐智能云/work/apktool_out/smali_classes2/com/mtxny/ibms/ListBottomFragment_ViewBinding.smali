.class public Lcom/mtxny/ibms/ListBottomFragment_ViewBinding;
.super Ljava/lang/Object;
.source "ListBottomFragment_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/mtxny/ibms/ListBottomFragment;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/ListBottomFragment;Landroid/view/View;)V
    .locals 3

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/mtxny/ibms/ListBottomFragment_ViewBinding;->target:Lcom/mtxny/ibms/ListBottomFragment;

    .line 21
    const-class v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    const v1, 0x7f09023c

    const-string v2, "field \'mAllrecycler\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    iput-object v0, p1, Lcom/mtxny/ibms/ListBottomFragment;->mAllrecycler:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    .line 22
    const-class v0, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    const v1, 0x7f09021e

    const-string v2, "field \'refreshLayout\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    iput-object p2, p1, Lcom/mtxny/ibms/ListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 28
    iget-object v0, p0, Lcom/mtxny/ibms/ListBottomFragment_ViewBinding;->target:Lcom/mtxny/ibms/ListBottomFragment;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 30
    iput-object v1, p0, Lcom/mtxny/ibms/ListBottomFragment_ViewBinding;->target:Lcom/mtxny/ibms/ListBottomFragment;

    .line 32
    iput-object v1, v0, Lcom/mtxny/ibms/ListBottomFragment;->mAllrecycler:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    .line 33
    iput-object v1, v0, Lcom/mtxny/ibms/ListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    return-void

    .line 29
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
