.class Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder$1;
.super Ljava/lang/Object;
.source "ArrowExpandSelectableHeaderHolder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 56
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder$1;->this$0:Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;

    iput-object p2, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder$1;->val$node:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 59
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder$1;->this$0:Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;

    invoke-static {p1}, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->access$000(Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;)Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder$1;->val$node:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->toggleNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    return-void
.end method
