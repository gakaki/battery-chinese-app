.class public Lcom/mtxny/ibms/TreeViewAdapter;
.super Landroid/widget/BaseExpandableListAdapter;
.source "TreeViewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/TreeViewAdapter$TextViewListener;,
        Lcom/mtxny/ibms/TreeViewAdapter$ChildViewHolder;,
        Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;,
        Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;
    }
.end annotation


# static fields
.field public static final ItemHeight:I = 0x28

.field public static final PaddingLeft:I = 0x14


# instance fields
.field private myPaddingLeft:I

.field parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

.field treeNodes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment2;I)V
    .locals 1

    .line 33
    invoke-direct {p0}, Landroid/widget/BaseExpandableListAdapter;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lcom/mtxny/ibms/TreeViewAdapter;->myPaddingLeft:I

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/TreeViewAdapter;->treeNodes:Ljava/util/List;

    .line 34
    iput-object p1, p0, Lcom/mtxny/ibms/TreeViewAdapter;->parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

    .line 35
    iput p2, p0, Lcom/mtxny/ibms/TreeViewAdapter;->myPaddingLeft:I

    return-void
.end method


# virtual methods
.method public GetTreeNode()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;",
            ">;"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lcom/mtxny/ibms/TreeViewAdapter;->treeNodes:Ljava/util/List;

    return-object v0
.end method

.method public RemoveAll()V
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/mtxny/ibms/TreeViewAdapter;->treeNodes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public UpdateTreeNode(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;",
            ">;)V"
        }
    .end annotation

    .line 43
    iput-object p1, p0, Lcom/mtxny/ibms/TreeViewAdapter;->treeNodes:Ljava/util/List;

    return-void
.end method

.method public getChild(II)Ljava/lang/Object;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/mtxny/ibms/TreeViewAdapter;->treeNodes:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;

    iget-object p1, p1, Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;->childs:Ljava/util/List;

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
    .locals 3

    const/4 p3, 0x0

    if-nez p4, :cond_0

    .line 101
    invoke-virtual {p5}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-static {p4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p4

    const v0, 0x7f0c0041

    invoke-virtual {p4, v0, p5, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p4

    .line 102
    new-instance p5, Lcom/mtxny/ibms/TreeViewAdapter$ChildViewHolder;

    invoke-direct {p5}, Lcom/mtxny/ibms/TreeViewAdapter$ChildViewHolder;-><init>()V

    const v0, 0x7f0900cb

    .line 103
    invoke-virtual {p4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p5, Lcom/mtxny/ibms/TreeViewAdapter$ChildViewHolder;->child_tv:Landroid/widget/TextView;

    const v0, 0x7f0900cc

    .line 104
    invoke-virtual {p4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p5, Lcom/mtxny/ibms/TreeViewAdapter$ChildViewHolder;->child_type_image:Landroid/widget/ImageView;

    .line 105
    invoke-virtual {p4, p5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 106
    iget-object v0, p0, Lcom/mtxny/ibms/TreeViewAdapter;->parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/DensityUtil;->dip2px(Landroid/content/Context;F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    invoke-virtual {p4, v0, p3, p3, p3}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_0

    .line 108
    :cond_0
    invoke-virtual {p4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lcom/mtxny/ibms/TreeViewAdapter$ChildViewHolder;

    .line 110
    :goto_0
    iget-object v0, p5, Lcom/mtxny/ibms/TreeViewAdapter$ChildViewHolder;->child_tv:Landroid/widget/TextView;

    invoke-virtual {p0, p1, p2}, Lcom/mtxny/ibms/TreeViewAdapter;->getChild(II)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    aget-object p3, v1, p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    iget-object p3, p5, Lcom/mtxny/ibms/TreeViewAdapter$ChildViewHolder;->child_tv:Landroid/widget/TextView;

    const-string v0, "#FF333333"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 112
    iget-object p3, p5, Lcom/mtxny/ibms/TreeViewAdapter$ChildViewHolder;->child_tv:Landroid/widget/TextView;

    const/high16 v0, 0x41700000    # 15.0f

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 113
    iget-object p3, p5, Lcom/mtxny/ibms/TreeViewAdapter$ChildViewHolder;->child_tv:Landroid/widget/TextView;

    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setLines(I)V

    .line 114
    iget-object p3, p5, Lcom/mtxny/ibms/TreeViewAdapter$ChildViewHolder;->child_tv:Landroid/widget/TextView;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 116
    invoke-virtual {p0, p1, p2}, Lcom/mtxny/ibms/TreeViewAdapter;->getChild(II)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, v0

    const-string p2, "operator"

    .line 117
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 118
    iget-object p1, p5, Lcom/mtxny/ibms/TreeViewAdapter$ChildViewHolder;->child_type_image:Landroid/widget/ImageView;

    iget-object p2, p0, Lcom/mtxny/ibms/TreeViewAdapter;->parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f08017c

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    :cond_1
    const-string p2, "manufacturer"

    .line 119
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 120
    iget-object p1, p5, Lcom/mtxny/ibms/TreeViewAdapter$ChildViewHolder;->child_type_image:Landroid/widget/ImageView;

    iget-object p2, p0, Lcom/mtxny/ibms/TreeViewAdapter;->parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f08017b

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    :cond_2
    const-string p2, "store"

    .line 121
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 122
    iget-object p1, p5, Lcom/mtxny/ibms/TreeViewAdapter$ChildViewHolder;->child_type_image:Landroid/widget/ImageView;

    iget-object p2, p0, Lcom/mtxny/ibms/TreeViewAdapter;->parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f08017d

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_3
    :goto_1
    return-object p4
.end method

.method public getChildrenCount(I)I
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/mtxny/ibms/TreeViewAdapter;->treeNodes:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;

    iget-object p1, p1, Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;->childs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method public getGroup(I)Ljava/lang/Object;
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/mtxny/ibms/TreeViewAdapter;->treeNodes:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;

    iget-object p1, p1, Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;->parent:Ljava/lang/Object;

    return-object p1
.end method

.method public getGroupCount()I
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/mtxny/ibms/TreeViewAdapter;->treeNodes:Ljava/util/List;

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
    .locals 4

    const/4 v0, 0x0

    if-nez p3, :cond_0

    .line 131
    invoke-virtual {p4}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p3

    const v1, 0x7f0c0042

    invoke-virtual {p3, v1, p4, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    .line 132
    new-instance p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;

    invoke-direct {p4}, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;-><init>()V

    const v1, 0x7f0901f2

    .line 133
    invoke-virtual {p3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_tv:Landroid/widget/TextView;

    const v1, 0x7f0901f0

    .line 134
    invoke-virtual {p3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_image:Landroid/widget/ImageView;

    const v1, 0x7f0901f3

    .line 135
    invoke-virtual {p3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_type_image:Landroid/widget/ImageView;

    .line 136
    invoke-virtual {p3, p4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 137
    iget-object v1, p0, Lcom/mtxny/ibms/TreeViewAdapter;->parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {v1, v2}, Lcom/mtxny/ibms/util/DensityUtil;->dip2px(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p3, v1, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_0

    .line 139
    :cond_0
    invoke-virtual {p3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;

    .line 142
    :goto_0
    iget-object v1, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_tv:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/TreeViewAdapter;->getGroup(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    aget-object v0, v2, v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 143
    iget-object v0, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_tv:Landroid/widget/TextView;

    const-string v1, "#FF333333"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 144
    iget-object v0, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_tv:Landroid/widget/TextView;

    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 145
    iget-object v0, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_tv:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLines(I)V

    .line 146
    iget-object v0, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_tv:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 148
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/TreeViewAdapter;->getGroup(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v1

    const-string v1, "operator"

    .line 149
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 150
    iget-object v0, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_type_image:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/mtxny/ibms/TreeViewAdapter;->parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f08017c

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    :cond_1
    const-string v1, "manufacturer"

    .line 151
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 152
    iget-object v0, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_type_image:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/mtxny/ibms/TreeViewAdapter;->parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f08017b

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    :cond_2
    const-string v1, "store"

    .line 153
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 154
    iget-object v0, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_type_image:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/mtxny/ibms/TreeViewAdapter;->parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f08017d

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_3
    :goto_1
    if-eqz p2, :cond_4

    .line 160
    iget-object p2, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_image:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/mtxny/ibms/TreeViewAdapter;->parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f080082

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2

    .line 162
    :cond_4
    iget-object p2, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_image:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/mtxny/ibms/TreeViewAdapter;->parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f080081

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 165
    :goto_2
    iget-object p2, p4, Lcom/mtxny/ibms/TreeViewAdapter$GroupViewHolder;->parent_tv:Landroid/widget/TextView;

    new-instance p4, Lcom/mtxny/ibms/TreeViewAdapter$TextViewListener;

    iget-object v0, p0, Lcom/mtxny/ibms/TreeViewAdapter;->parentContext:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p4, p0, p1, v0}, Lcom/mtxny/ibms/TreeViewAdapter$TextViewListener;-><init>(Lcom/mtxny/ibms/TreeViewAdapter;ILcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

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
