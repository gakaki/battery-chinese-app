.class Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$1;
.super Ljava/lang/Object;
.source "IconTreeItemHolder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder;->createNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder;

.field final synthetic val$node:Lcom/mtxny/ibms/treeview/model/TreeNode;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder;Lcom/mtxny/ibms/treeview/model/TreeNode;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$1;->this$0:Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder;

    iput-object p2, p0, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$1;->val$node:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 39
    new-instance p1, Lcom/mtxny/ibms/treeview/model/TreeNode;

    new-instance v0, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;

    const v1, 0x7f0f012d

    const-string v2, "New Folder"

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;-><init>(ILjava/lang/String;Ljava/lang/Object;)V

    invoke-direct {p1, v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;-><init>(Ljava/lang/Object;)V

    .line 40
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$1;->this$0:Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder;

    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder;->getTreeView()Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$1;->val$node:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {v0, v1, p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->addNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    return-void
.end method
