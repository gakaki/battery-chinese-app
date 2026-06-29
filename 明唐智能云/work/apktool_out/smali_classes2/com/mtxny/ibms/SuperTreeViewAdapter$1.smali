.class Lcom/mtxny/ibms/SuperTreeViewAdapter$1;
.super Ljava/lang/Object;
.source "SuperTreeViewAdapter.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnGroupExpandListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/SuperTreeViewAdapter;->getChildView(IIZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/SuperTreeViewAdapter;

.field final synthetic val$treeNode:Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;

.field final synthetic val$treeView:Landroid/widget/ExpandableListView;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/SuperTreeViewAdapter;Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;Landroid/widget/ExpandableListView;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter$1;->this$0:Lcom/mtxny/ibms/SuperTreeViewAdapter;

    iput-object p2, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter$1;->val$treeNode:Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;

    iput-object p3, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter$1;->val$treeView:Landroid/widget/ExpandableListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGroupExpand(I)V
    .locals 2

    .line 90
    new-instance p1, Landroid/widget/AbsListView$LayoutParams;

    iget-object v0, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter$1;->val$treeNode:Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;

    iget-object v0, v0, Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;->childs:Ljava/util/List;

    .line 92
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    mul-int/lit8 v0, v0, 0x28

    add-int/lit8 v0, v0, 0xa

    const/4 v1, -0x1

    invoke-direct {p1, v1, v0}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    .line 93
    iget-object v0, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter$1;->val$treeView:Landroid/widget/ExpandableListView;

    invoke-virtual {v0, p1}, Landroid/widget/ExpandableListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
