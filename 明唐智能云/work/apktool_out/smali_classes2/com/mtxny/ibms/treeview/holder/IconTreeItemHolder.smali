.class public Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder;
.super Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;
.source "IconTreeItemHolder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder<",
        "Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;",
        ">;"
    }
.end annotation


# instance fields
.field private arrowView:Lcom/github/johnkil/print/PrintView;

.field private tvValue:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public createNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;)Landroid/view/View;
    .locals 4

    .line 26
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0054

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 27
    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0901e1

    .line 28
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder;->tvValue:Landroid/widget/TextView;

    .line 29
    iget-object v2, p2, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;->text:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f090131

    .line 31
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/github/johnkil/print/PrintView;

    .line 32
    iget-object v2, p0, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget p2, p2, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;->icon:I

    invoke-virtual {v2, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/github/johnkil/print/PrintView;->setIconText(Ljava/lang/CharSequence;)V

    const p2, 0x7f09008a

    .line 34
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/github/johnkil/print/PrintView;

    iput-object p2, p0, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder;->arrowView:Lcom/github/johnkil/print/PrintView;

    const p2, 0x7f0900b3

    .line 36
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v1, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$1;

    invoke-direct {v1, p0, p1}, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$1;-><init>(Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder;Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    invoke-virtual {p2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0900b6

    .line 44
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$2;

    invoke-direct {v2, p0, p1}, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$2;-><init>(Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder;Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 52
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getLevel()I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 53
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-object v0
.end method

.method public bridge synthetic createNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/Object;)Landroid/view/View;
    .locals 0

    .line 16
    check-cast p2, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;

    invoke-virtual {p0, p1, p2}, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder;->createNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public toggle(Z)V
    .locals 2

    .line 61
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder;->arrowView:Lcom/github/johnkil/print/PrintView;

    iget-object v1, p0, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz p1, :cond_0

    const p1, 0x7f0f0155

    goto :goto_0

    :cond_0
    const p1, 0x7f0f0157

    :goto_0
    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/github/johnkil/print/PrintView;->setIconText(Ljava/lang/CharSequence;)V

    return-void
.end method
