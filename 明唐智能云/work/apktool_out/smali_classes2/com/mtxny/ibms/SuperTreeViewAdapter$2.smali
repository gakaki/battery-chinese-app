.class Lcom/mtxny/ibms/SuperTreeViewAdapter$2;
.super Ljava/lang/Object;
.source "SuperTreeViewAdapter.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnGroupCollapseListener;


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

.field final synthetic val$treeView:Landroid/widget/ExpandableListView;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/SuperTreeViewAdapter;Landroid/widget/ExpandableListView;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter$2;->this$0:Lcom/mtxny/ibms/SuperTreeViewAdapter;

    iput-object p2, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter$2;->val$treeView:Landroid/widget/ExpandableListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGroupCollapse(I)V
    .locals 2

    .line 104
    new-instance p1, Landroid/widget/AbsListView$LayoutParams;

    const/4 v0, -0x1

    const/16 v1, 0x28

    invoke-direct {p1, v0, v1}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    .line 106
    iget-object v0, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter$2;->val$treeView:Landroid/widget/ExpandableListView;

    invoke-virtual {v0, p1}, Landroid/widget/ExpandableListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
