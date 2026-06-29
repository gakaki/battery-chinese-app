.class public Lcom/mtxny/ibms/SuperTreeViewAdapter;
.super Landroid/widget/BaseExpandableListAdapter;
.source "SuperTreeViewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/SuperTreeViewAdapter$SuperTreeNode;
    }
.end annotation


# instance fields
.field private parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

.field private stvClickEvent:Landroid/widget/ExpandableListView$OnChildClickListener;

.field private superTreeNodes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/SuperTreeViewAdapter$SuperTreeNode;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment2;Landroid/widget/ExpandableListView$OnChildClickListener;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Landroid/widget/BaseExpandableListAdapter;-><init>()V

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter;->superTreeNodes:Ljava/util/List;

    .line 33
    iput-object p1, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter;->parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

    .line 34
    iput-object p2, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter;->stvClickEvent:Landroid/widget/ExpandableListView$OnChildClickListener;

    return-void
.end method


# virtual methods
.method public GetTreeNode()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/SuperTreeViewAdapter$SuperTreeNode;",
            ">;"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter;->superTreeNodes:Ljava/util/List;

    return-object v0
.end method

.method public RemoveAll()V
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter;->superTreeNodes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public UpdateTreeNode(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/SuperTreeViewAdapter$SuperTreeNode;",
            ">;)V"
        }
    .end annotation

    .line 42
    iput-object p1, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter;->superTreeNodes:Ljava/util/List;

    return-void
.end method

.method public getChild(II)Ljava/lang/Object;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter;->superTreeNodes:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/SuperTreeViewAdapter$SuperTreeNode;

    iget-object p1, p1, Lcom/mtxny/ibms/SuperTreeViewAdapter$SuperTreeNode;->childs:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getChildId(II)J
    .locals 0

    int-to-long p1, p2

    return-wide p1
.end method

.method public getChildView(IIZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 72
    invoke-virtual {p0}, Lcom/mtxny/ibms/SuperTreeViewAdapter;->getExpandableListView()Landroid/widget/ExpandableListView;

    move-result-object p3

    .line 73
    new-instance p4, Lcom/mtxny/ibms/TreeViewAdapter;

    iget-object p5, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter;->parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

    const/4 v0, 0x0

    invoke-direct {p4, p5, v0}, Lcom/mtxny/ibms/TreeViewAdapter;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;I)V

    .line 74
    invoke-virtual {p4}, Lcom/mtxny/ibms/TreeViewAdapter;->GetTreeNode()Ljava/util/List;

    move-result-object p5

    .line 75
    invoke-virtual {p0, p1, p2}, Lcom/mtxny/ibms/SuperTreeViewAdapter;->getChild(II)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;

    .line 76
    invoke-interface {p5, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 77
    invoke-virtual {p4, p5}, Lcom/mtxny/ibms/TreeViewAdapter;->UpdateTreeNode(Ljava/util/List;)V

    .line 78
    invoke-virtual {p3, p4}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 81
    iget-object p2, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter;->stvClickEvent:Landroid/widget/ExpandableListView$OnChildClickListener;

    invoke-virtual {p3, p2}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    .line 86
    new-instance p2, Lcom/mtxny/ibms/SuperTreeViewAdapter$1;

    invoke-direct {p2, p0, p1, p3}, Lcom/mtxny/ibms/SuperTreeViewAdapter$1;-><init>(Lcom/mtxny/ibms/SuperTreeViewAdapter;Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;Landroid/widget/ExpandableListView;)V

    invoke-virtual {p3, p2}, Landroid/widget/ExpandableListView;->setOnGroupExpandListener(Landroid/widget/ExpandableListView$OnGroupExpandListener;)V

    .line 100
    new-instance p1, Lcom/mtxny/ibms/SuperTreeViewAdapter$2;

    invoke-direct {p1, p0, p3}, Lcom/mtxny/ibms/SuperTreeViewAdapter$2;-><init>(Lcom/mtxny/ibms/SuperTreeViewAdapter;Landroid/widget/ExpandableListView;)V

    invoke-virtual {p3, p1}, Landroid/widget/ExpandableListView;->setOnGroupCollapseListener(Landroid/widget/ExpandableListView$OnGroupCollapseListener;)V

    const/16 p1, 0x14

    .line 109
    invoke-virtual {p3, p1, v0, v0, v0}, Landroid/widget/ExpandableListView;->setPadding(IIII)V

    return-object p3
.end method

.method public getChildrenCount(I)I
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter;->superTreeNodes:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/SuperTreeViewAdapter$SuperTreeNode;

    iget-object p1, p1, Lcom/mtxny/ibms/SuperTreeViewAdapter$SuperTreeNode;->childs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method public getExpandableListView()Landroid/widget/ExpandableListView;
    .locals 3

    .line 59
    new-instance v0, Landroid/widget/AbsListView$LayoutParams;

    const/4 v1, -0x1

    const/16 v2, 0x28

    invoke-direct {v0, v1, v2}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    .line 61
    new-instance v1, Landroid/widget/ExpandableListView;

    iget-object v2, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter;->parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v2}, Lcom/mtxny/ibms/HomeBottomFragment2;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/ExpandableListView;-><init>(Landroid/content/Context;)V

    .line 62
    invoke-virtual {v1, v0}, Landroid/widget/ExpandableListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method public getGroup(I)Ljava/lang/Object;
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter;->superTreeNodes:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/SuperTreeViewAdapter$SuperTreeNode;

    iget-object p1, p1, Lcom/mtxny/ibms/SuperTreeViewAdapter$SuperTreeNode;->parent:Ljava/lang/Object;

    return-object p1
.end method

.method public getGroupCount()I
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter;->superTreeNodes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getGroupId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getGroupView(IZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p3, :cond_0

    .line 124
    invoke-virtual {p4}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p3

    const v0, 0x7f0c0042

    const/4 v1, 0x0

    invoke-virtual {p3, v0, p4, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    .line 125
    new-instance p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;

    invoke-direct {p4}, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;-><init>()V

    const v0, 0x7f0901f2

    .line 126
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_tv:Landroid/widget/TextView;

    const v0, 0x7f0901f0

    .line 127
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_image:Landroid/widget/ImageView;

    .line 128
    invoke-virtual {p3, p4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/16 v0, 0x64

    .line 129
    invoke-virtual {p3, v0, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_0

    .line 131
    :cond_0
    invoke-virtual {p3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;

    .line 134
    :goto_0
    iget-object v0, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_tv:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/SuperTreeViewAdapter;->getGroup(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 135
    iget-object p1, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_tv:Landroid/widget/TextView;

    const-string v0, "#FF333333"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 136
    iget-object p1, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_tv:Landroid/widget/TextView;

    const/high16 v0, 0x41700000    # 15.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 137
    iget-object p1, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_tv:Landroid/widget/TextView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLines(I)V

    .line 138
    iget-object p1, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_tv:Landroid/widget/TextView;

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    if-eqz p2, :cond_1

    .line 142
    iget-object p1, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_image:Landroid/widget/ImageView;

    iget-object p2, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter;->parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->getContext()Landroid/content/Context;

    move-result-object p2

    const p4, 0x7f080081

    invoke-static {p2, p4}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 144
    :cond_1
    iget-object p1, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_image:Landroid/widget/ImageView;

    iget-object p2, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter;->parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->getContext()Landroid/content/Context;

    move-result-object p2

    const p4, 0x7f080082

    invoke-static {p2, p4}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_1
    return-object p3
.end method

.method public hasStableIds()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isChildSelectable(II)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
