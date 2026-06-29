.class Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder$2;
.super Ljava/lang/Object;
.source "ArrowExpandSelectableHeaderHolder.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->createNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;

.field final synthetic val$node:Lcom/mtxny/ibms/treeview/model/TreeNode;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;Lcom/mtxny/ibms/treeview/model/TreeNode;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder$2;->this$0:Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;

    iput-object p2, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder$2;->val$node:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 67
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder$2;->val$node:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/treeview/model/TreeNode;->setSelected(Z)V

    .line 68
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder$2;->val$node:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 69
    iget-object v1, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder$2;->this$0:Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;

    invoke-virtual {v1}, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->getTreeView()Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    move-result-object v1

    invoke-virtual {v1, v0, p2}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->selectNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V

    goto :goto_0

    :cond_0
    return-void
.end method
