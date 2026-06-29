.class public Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;
.super Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;
.source "ArrowExpandSelectableHeaderHolder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder<",
        "Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;",
        ">;"
    }
.end annotation


# instance fields
.field private arrowView:Lcom/github/johnkil/print/PrintView;

.field private nodeSelector:Landroid/widget/CheckBox;

.field private tvValue:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;)Lcom/mtxny/ibms/treeview/view/AndroidTreeView;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    return-object p0
.end method


# virtual methods
.method public createNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;)Landroid/view/View;
    .locals 5

    .line 29
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    const v2, 0x7f0c0058

    const/4 v3, 0x0

    .line 30
    invoke-virtual {v0, v2, v3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const v2, 0x7f0901e1

    .line 32
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->tvValue:Landroid/widget/TextView;

    .line 33
    iget-object v3, p2, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;->text:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 35
    iget-object v2, p2, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    .line 36
    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getType()Ljava/lang/String;

    move-result-object v3

    const-string v4, "operator"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const v2, 0x7f0f0194

    .line 37
    iput v2, p2, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;->icon:I

    goto :goto_0

    .line 38
    :cond_0
    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getType()Ljava/lang/String;

    move-result-object v3

    const-string v4, "manufacturer"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const v2, 0x7f0f0149

    .line 39
    iput v2, p2, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;->icon:I

    goto :goto_0

    .line 40
    :cond_1
    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getType()Ljava/lang/String;

    move-result-object v2

    const-string v3, "store"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const v2, 0x7f0f0148

    .line 41
    iput v2, p2, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;->icon:I

    :cond_2
    :goto_0
    const v2, 0x7f090131

    .line 43
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/github/johnkil/print/PrintView;

    .line 44
    iget v3, p2, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;->icon:I

    if-eqz v3, :cond_3

    .line 45
    iget-object v3, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget p2, p2, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;->icon:I

    invoke-virtual {v3, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Lcom/github/johnkil/print/PrintView;->setIconText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_3
    const/16 p2, 0x8

    .line 47
    invoke-virtual {v2, p2}, Lcom/github/johnkil/print/PrintView;->setVisibility(I)V

    :goto_1
    const p2, 0x7f09008a

    .line 50
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/github/johnkil/print/PrintView;

    iput-object p2, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->arrowView:Lcom/github/johnkil/print/PrintView;

    const/16 v2, 0xa

    .line 52
    invoke-virtual {p2, v2, v2, v1, v2}, Lcom/github/johnkil/print/PrintView;->setPadding(IIII)V

    .line 53
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isLeaf()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 54
    iget-object p2, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->arrowView:Lcom/github/johnkil/print/PrintView;

    const/4 v1, 0x4

    invoke-virtual {p2, v1}, Lcom/github/johnkil/print/PrintView;->setVisibility(I)V

    .line 56
    :cond_4
    iget-object p2, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->arrowView:Lcom/github/johnkil/print/PrintView;

    new-instance v1, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder$1;

    invoke-direct {v1, p0, p1}, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder$1;-><init>(Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    invoke-virtual {p2, v1}, Lcom/github/johnkil/print/PrintView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0901e0

    .line 63
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    iput-object p2, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->nodeSelector:Landroid/widget/CheckBox;

    .line 64
    new-instance v1, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder$2;

    invoke-direct {v1, p0, p1}, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder$2;-><init>(Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 73
    iget-object p2, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->nodeSelector:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isSelected()Z

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-object v0
.end method

.method public bridge synthetic createNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/Object;)Landroid/view/View;
    .locals 0

    .line 18
    check-cast p2, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;

    invoke-virtual {p0, p1, p2}, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->createNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public getTextView()Landroid/widget/TextView;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->tvValue:Landroid/widget/TextView;

    return-object v0
.end method

.method public toggle(Z)V
    .locals 2

    .line 80
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->arrowView:Lcom/github/johnkil/print/PrintView;

    iget-object v1, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->context:Landroid/content/Context;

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

.method public toggleSelectionMode(Z)V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->nodeSelector:Landroid/widget/CheckBox;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 86
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->nodeSelector:Landroid/widget/CheckBox;

    iget-object v0, p0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->mNode:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isSelected()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method
