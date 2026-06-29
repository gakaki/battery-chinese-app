.class Lcom/mtxny/ibms/treeview/view/AndroidTreeView$2;
.super Ljava/lang/Object;
.source "AndroidTreeView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 322
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$2;->this$0:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    iput-object p2, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$2;->val$n:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 326
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$2;->val$n:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getClickListener()Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 327
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$2;->val$n:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getClickListener()Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$2;->val$n:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;->onClick(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/Object;)V

    goto :goto_0

    .line 328
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$2;->this$0:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    invoke-static {p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->access$000(Lcom/mtxny/ibms/treeview/view/AndroidTreeView;)Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 329
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$2;->this$0:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    invoke-static {p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->access$000(Lcom/mtxny/ibms/treeview/view/AndroidTreeView;)Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$2;->val$n:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;->onClick(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/Object;)V

    .line 331
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$2;->this$0:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    invoke-static {p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->access$100(Lcom/mtxny/ibms/treeview/view/AndroidTreeView;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 332
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$2;->this$0:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$2;->val$n:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->toggleNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    :cond_2
    return-void
.end method
