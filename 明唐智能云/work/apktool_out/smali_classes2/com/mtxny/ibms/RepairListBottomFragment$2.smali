.class Lcom/mtxny/ibms/RepairListBottomFragment$2;
.super Ljava/lang/Object;
.source "RepairListBottomFragment.java"

# interfaces
.implements Lcom/scwang/smartrefresh/layout/listener/OnRefreshLoadmoreListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/RepairListBottomFragment;->onActivityCreated(Landroid/os/Bundle;)V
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

    .line 89
    iput-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment$2;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadmore(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;)V
    .locals 0

    .line 92
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment$2;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    invoke-static {p1}, Lcom/mtxny/ibms/RepairListBottomFragment;->access$108(Lcom/mtxny/ibms/RepairListBottomFragment;)I

    .line 93
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment$2;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    invoke-static {p1}, Lcom/mtxny/ibms/RepairListBottomFragment;->access$200(Lcom/mtxny/ibms/RepairListBottomFragment;)V

    return-void
.end method

.method public onRefresh(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;)V
    .locals 0

    .line 98
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment$2;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    invoke-static {p1}, Lcom/mtxny/ibms/RepairListBottomFragment;->access$300(Lcom/mtxny/ibms/RepairListBottomFragment;)V

    return-void
.end method
