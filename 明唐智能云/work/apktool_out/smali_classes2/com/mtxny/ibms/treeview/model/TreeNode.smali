.class public Lcom/mtxny/ibms/treeview/model/TreeNode;
.super Ljava/lang/Object;
.source "TreeNode.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;,
        Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeLongClickListener;,
        Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;
    }
.end annotation


# static fields
.field public static final NODES_ID_SEPARATOR:Ljava/lang/String; = ":"


# instance fields
.field private final children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/treeview/model/TreeNode;",
            ">;"
        }
    .end annotation
.end field

.field private mClickListener:Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;

.field private mExpanded:Z

.field private mId:I

.field private mLastId:I

.field private mLongClickListener:Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeLongClickListener;

.field private mParent:Lcom/mtxny/ibms/treeview/model/TreeNode;

.field private mSelectable:Z

.field private mSelected:Z

.field private mValue:Ljava/lang/Object;

.field private mViewHolder:Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;

.field private nodeView:Landroid/view/View;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 26
    iput-boolean v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mSelectable:Z

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->children:Ljava/util/List;

    .line 46
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mValue:Ljava/lang/Object;

    return-void
.end method

.method private generateId()I
    .locals 1

    .line 41
    iget v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mLastId:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mLastId:I

    return v0
.end method

.method public static root()Lcom/mtxny/ibms/treeview/model/TreeNode;
    .locals 2

    .line 35
    new-instance v0, Lcom/mtxny/ibms/treeview/model/TreeNode;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mtxny/ibms/treeview/model/TreeNode;-><init>(Ljava/lang/Object;)V

    const/4 v1, 0x0

    .line 36
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->setSelectable(Z)V

    return-object v0
.end method


# virtual methods
.method public addChild(Lcom/mtxny/ibms/treeview/model/TreeNode;)Lcom/mtxny/ibms/treeview/model/TreeNode;
    .locals 1

    .line 50
    iput-object p0, p1, Lcom/mtxny/ibms/treeview/model/TreeNode;->mParent:Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 51
    invoke-direct {p0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->generateId()I

    move-result v0

    iput v0, p1, Lcom/mtxny/ibms/treeview/model/TreeNode;->mId:I

    .line 52
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->children:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addChildren(Ljava/util/Collection;)Lcom/mtxny/ibms/treeview/model/TreeNode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/mtxny/ibms/treeview/model/TreeNode;",
            ">;)",
            "Lcom/mtxny/ibms/treeview/model/TreeNode;"
        }
    .end annotation

    .line 64
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 65
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->addChild(Lcom/mtxny/ibms/treeview/model/TreeNode;)Lcom/mtxny/ibms/treeview/model/TreeNode;

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public varargs addChildren([Lcom/mtxny/ibms/treeview/model/TreeNode;)Lcom/mtxny/ibms/treeview/model/TreeNode;
    .locals 3

    .line 57
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 58
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/treeview/model/TreeNode;->addChild(Lcom/mtxny/ibms/treeview/model/TreeNode;)Lcom/mtxny/ibms/treeview/model/TreeNode;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public calDeep()I
    .locals 5

    .line 155
    invoke-virtual {p0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getNodeParentList()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 156
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v1, v3, :cond_0

    add-int/lit8 v3, v1, 0x1

    .line 157
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {p0, v4, v1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->calNodeDeep(Lcom/mtxny/ibms/treeview/model/TreeNode;Lcom/mtxny/ibms/treeview/model/TreeNode;)I

    move-result v1

    add-int/2addr v2, v1

    move v1, v3

    goto :goto_0

    :cond_0
    return v2
.end method

.method public calNodeDeep(Lcom/mtxny/ibms/treeview/model/TreeNode;Lcom/mtxny/ibms/treeview/model/TreeNode;)I
    .locals 4

    .line 179
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object v0

    .line 180
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const/4 p2, 0x0

    add-int/2addr p1, p2

    const/4 v1, 0x1

    if-nez p1, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, p1, 0x0

    :goto_0
    if-ge p2, p1, :cond_1

    .line 186
    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {v3}, Lcom/mtxny/ibms/treeview/model/TreeNode;->calNodeDeep2()I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    add-int/2addr v2, v1

    return v2
.end method

.method public calNodeDeep2()I
    .locals 4

    .line 196
    invoke-virtual {p0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isLeaf()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isExpanded()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 199
    :cond_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object v0

    .line 200
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 201
    invoke-virtual {v3}, Lcom/mtxny/ibms/treeview/model/TreeNode;->calNodeDeep2()I

    move-result v3

    add-int/2addr v1, v3

    goto :goto_0

    .line 203
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr v1, v0

    :cond_2
    :goto_1
    return v1
.end method

.method public deleteChild(Lcom/mtxny/ibms/treeview/model/TreeNode;)I
    .locals 3

    const/4 v0, 0x0

    .line 71
    :goto_0
    iget-object v1, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->children:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 72
    iget v1, p1, Lcom/mtxny/ibms/treeview/model/TreeNode;->mId:I

    iget-object v2, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->children:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mtxny/ibms/treeview/model/TreeNode;

    iget v2, v2, Lcom/mtxny/ibms/treeview/model/TreeNode;->mId:I

    if-ne v1, v2, :cond_0

    .line 73
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->children:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public getChildren()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/treeview/model/TreeNode;",
            ">;"
        }
    .end annotation

    .line 81
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->children:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getClickListener()Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;
    .locals 1

    .line 233
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mClickListener:Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;

    return-object v0
.end method

.method public getId()I
    .locals 1

    .line 93
    iget v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mId:I

    return v0
.end method

.method public getLevel()I
    .locals 2

    const/4 v0, 0x0

    move-object v1, p0

    .line 146
    :goto_0
    iget-object v1, v1, Lcom/mtxny/ibms/treeview/model/TreeNode;->mParent:Lcom/mtxny/ibms/treeview/model/TreeNode;

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public getLongClickListener()Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeLongClickListener;
    .locals 1

    .line 242
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mLongClickListener:Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeLongClickListener;

    return-object v0
.end method

.method public getNodeParentList()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/treeview/model/TreeNode;",
            ">;"
        }
    .end annotation

    .line 164
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 167
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v1, p0

    .line 168
    :goto_0
    invoke-virtual {v1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getParent()Lcom/mtxny/ibms/treeview/model/TreeNode;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 169
    invoke-virtual {v1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getParent()Lcom/mtxny/ibms/treeview/model/TreeNode;

    move-result-object v1

    .line 170
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getNodeView()Landroid/view/View;
    .locals 1

    .line 276
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->nodeView:Landroid/view/View;

    return-object v0
.end method

.method public getParent()Lcom/mtxny/ibms/treeview/model/TreeNode;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mParent:Lcom/mtxny/ibms/treeview/model/TreeNode;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 3

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v1, p0

    .line 132
    :cond_0
    :goto_0
    iget-object v2, v1, Lcom/mtxny/ibms/treeview/model/TreeNode;->mParent:Lcom/mtxny/ibms/treeview/model/TreeNode;

    if-eqz v2, :cond_1

    .line 133
    invoke-virtual {v1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 134
    iget-object v1, v1, Lcom/mtxny/ibms/treeview/model/TreeNode;->mParent:Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 135
    iget-object v2, v1, Lcom/mtxny/ibms/treeview/model/TreeNode;->mParent:Lcom/mtxny/ibms/treeview/model/TreeNode;

    if-eqz v2, :cond_0

    const-string v2, ":"

    .line 136
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 139
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Lcom/mtxny/ibms/treeview/model/TreeNode;
    .locals 2

    move-object v0, p0

    .line 263
    :goto_0
    iget-object v1, v0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mParent:Lcom/mtxny/ibms/treeview/model/TreeNode;

    if-eqz v1, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mValue:Ljava/lang/Object;

    return-object v0
.end method

.method public getViewHolder()Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;
    .locals 1

    .line 246
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mViewHolder:Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;

    return-object v0
.end method

.method public isExpanded()Z
    .locals 1

    .line 105
    iget-boolean v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mExpanded:Z

    return v0
.end method

.method public isFirstChild()Z
    .locals 3

    .line 250
    invoke-virtual {p0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isRoot()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 251
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mParent:Lcom/mtxny/ibms/treeview/model/TreeNode;

    iget-object v0, v0, Lcom/mtxny/ibms/treeview/model/TreeNode;->children:Ljava/util/List;

    .line 252
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/treeview/model/TreeNode;

    iget v0, v0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mId:I

    iget v2, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mId:I

    if-ne v0, v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isLastChild()Z
    .locals 4

    .line 209
    invoke-virtual {p0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isRoot()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 210
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mParent:Lcom/mtxny/ibms/treeview/model/TreeNode;

    iget-object v0, v0, Lcom/mtxny/ibms/treeview/model/TreeNode;->children:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 212
    iget-object v2, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mParent:Lcom/mtxny/ibms/treeview/model/TreeNode;

    iget-object v2, v2, Lcom/mtxny/ibms/treeview/model/TreeNode;->children:Ljava/util/List;

    const/4 v3, 0x1

    sub-int/2addr v0, v3

    .line 213
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/treeview/model/TreeNode;

    iget v0, v0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mId:I

    iget v2, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mId:I

    if-ne v0, v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isLeaf()Z
    .locals 1

    .line 97
    invoke-virtual {p0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isRoot()Z
    .locals 1

    .line 258
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mParent:Lcom/mtxny/ibms/treeview/model/TreeNode;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isSelectable()Z
    .locals 1

    .line 126
    iget-boolean v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mSelectable:Z

    return v0
.end method

.method public isSelected()Z
    .locals 1

    .line 118
    iget-boolean v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mSelectable:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mSelected:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setClickListener(Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;)Lcom/mtxny/ibms/treeview/model/TreeNode;
    .locals 0

    .line 228
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mClickListener:Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;

    return-object p0
.end method

.method public setExpanded(Z)Lcom/mtxny/ibms/treeview/model/TreeNode;
    .locals 0

    .line 109
    iput-boolean p1, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mExpanded:Z

    return-object p0
.end method

.method public setLongClickListener(Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeLongClickListener;)Lcom/mtxny/ibms/treeview/model/TreeNode;
    .locals 0

    .line 237
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mLongClickListener:Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeLongClickListener;

    return-object p0
.end method

.method public setNodeView(Landroid/view/View;)V
    .locals 0

    .line 272
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->nodeView:Landroid/view/View;

    return-void
.end method

.method public setSelectable(Z)V
    .locals 0

    .line 122
    iput-boolean p1, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mSelectable:Z

    return-void
.end method

.method public setSelected(Z)V
    .locals 0

    .line 114
    iput-boolean p1, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mSelected:Z

    return-void
.end method

.method public setViewHolder(Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;)Lcom/mtxny/ibms/treeview/model/TreeNode;
    .locals 0

    .line 220
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->mViewHolder:Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;

    if-eqz p1, :cond_0

    .line 222
    iput-object p0, p1, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->mNode:Lcom/mtxny/ibms/treeview/model/TreeNode;

    :cond_0
    return-object p0
.end method

.method public size()I
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode;->children:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method
