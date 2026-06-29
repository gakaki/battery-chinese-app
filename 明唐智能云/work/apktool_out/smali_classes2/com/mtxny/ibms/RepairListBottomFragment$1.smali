.class Lcom/mtxny/ibms/RepairListBottomFragment$1;
.super Ljava/lang/Object;
.source "RepairListBottomFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

    .line 77
    iput-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment$1;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 80
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment$1;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    invoke-static {p1}, Lcom/mtxny/ibms/RepairListBottomFragment;->access$000(Lcom/mtxny/ibms/RepairListBottomFragment;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;

    .line 83
    new-instance p2, Landroid/content/Intent;

    iget-object p3, p0, Lcom/mtxny/ibms/RepairListBottomFragment$1;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    invoke-virtual {p3}, Lcom/mtxny/ibms/RepairListBottomFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    const-class p4, Lcom/mtxny/ibms/Repair_details;

    invoke-direct {p2, p3, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 84
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;->getId()Ljava/lang/String;

    move-result-object p1

    const-string p3, "id"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 85
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment$1;->this$0:Lcom/mtxny/ibms/RepairListBottomFragment;

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/RepairListBottomFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
