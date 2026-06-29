.class Lcom/mtxny/ibms/treeview/view/AndroidTreeView$3;
.super Ljava/lang/Object;
.source "AndroidTreeView.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->addNode(Landroid/view/ViewGroup;Lcom/mtxny/ibms/treeview/model/TreeNode;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

.field final synthetic val$n:Lcom/mtxny/ibms/treeview/model/TreeNode;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/treeview/view/AndroidTreeView;Lcom/mtxny/ibms/treeview/model/TreeNode;)V
    .locals 0

    .line 337
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$3;->this$0:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    iput-object p2, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$3;->val$n:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 340
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$3;->val$n:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getLongClickListener()Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeLongClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 341
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$3;->val$n:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getLongClickListener()Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeLongClickListener;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$3;->val$n:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeLongClickListener;->onLongClick(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 342
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$3;->this$0:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    invoke-static {p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->access$200(Lcom/mtxny/ibms/treeview/view/AndroidTreeView;)Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeLongClickListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 343
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$3;->this$0:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    invoke-static {p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->access$200(Lcom/mtxny/ibms/treeview/view/AndroidTreeView;)Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeLongClickListener;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$3;->val$n:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeLongClickListener;->onLongClick(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 345
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$3;->this$0:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    invoke-static {p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->access$100(Lcom/mtxny/ibms/treeview/view/AndroidTreeView;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 346
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$3;->this$0:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$3;->val$n:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->toggleNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    :cond_2
    const/4 p1, 0x0

    return p1
.end method
