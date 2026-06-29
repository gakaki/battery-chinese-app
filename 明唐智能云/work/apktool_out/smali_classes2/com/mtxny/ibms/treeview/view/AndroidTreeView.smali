.class public Lcom/mtxny/ibms/treeview/view/AndroidTreeView;
.super Ljava/lang/Object;
.source "AndroidTreeView.java"


# static fields
.field private static final NODES_PATH_SEPARATOR:Ljava/lang/String; = ";"


# instance fields
.field private applyForRoot:Z

.field private containerStyle:I

.field private defaultViewHolderClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;",
            ">;"
        }
    .end annotation
.end field

.field private enableAutoToggle:Z

.field private mContext:Landroid/content/Context;

.field public mRoot:Lcom/mtxny/ibms/treeview/model/TreeNode;

.field private mSelectionModeEnabled:Z

.field private mUseDefaultAnimation:Z

.field private nodeClickListener:Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;

.field private nodeLongClickListener:Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeLongClickListener;

.field private use2dScroll:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->containerStyle:I

    .line 39
    const-class v1, Lcom/mtxny/ibms/treeview/holder/SimpleViewHolder;

    iput-object v1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->defaultViewHolderClass:Ljava/lang/Class;

    .line 43
    iput-boolean v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mUseDefaultAnimation:Z

    .line 44
    iput-boolean v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->use2dScroll:Z

    const/4 v0, 0x1

    .line 45
    iput-boolean v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->enableAutoToggle:Z

    .line 48
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mContext:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/mtxny/ibms/treeview/model/TreeNode;)V
    .locals 2

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->containerStyle:I

    .line 39
    const-class v1, Lcom/mtxny/ibms/treeview/holder/SimpleViewHolder;

    iput-object v1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->defaultViewHolderClass:Ljava/lang/Class;

    .line 43
    iput-boolean v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mUseDefaultAnimation:Z

    .line 44
    iput-boolean v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->use2dScroll:Z

    const/4 v0, 0x1

    .line 45
    iput-boolean v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->enableAutoToggle:Z

    .line 56
    iput-object p2, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mRoot:Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 57
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/treeview/view/AndroidTreeView;)Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->nodeClickListener:Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;

    return-object p0
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/treeview/view/AndroidTreeView;)Z
    .locals 0

    .line 32
    iget-boolean p0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->enableAutoToggle:Z

    return p0
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/treeview/view/AndroidTreeView;)Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeLongClickListener;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->nodeLongClickListener:Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeLongClickListener;

    return-object p0
.end method

.method private addNode(Landroid/view/ViewGroup;Lcom/mtxny/ibms/treeview/model/TreeNode;)V
    .locals 5

    .line 287
    invoke-direct {p0, p2}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->getViewHolderForNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;

    move-result-object v0

    .line 288
    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->getView()Landroid/view/View;

    move-result-object v1

    .line 289
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 290
    iget-boolean p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mSelectionModeEnabled:Z

    if-eqz p1, :cond_0

    .line 291
    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->toggleSelectionMode(Z)V

    .line 293
    :cond_0
    invoke-virtual {p2, v1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->setNodeView(Landroid/view/View;)V

    .line 296
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/mtxny/ibms/HomeBottom;

    .line 297
    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottom;->getFragmentList()Ljava/util/ArrayList;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/HomeBottomFragment2;

    .line 298
    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getTreeNodeHighlightType()Ljava/lang/String;

    move-result-object v0

    .line 299
    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getTreeNodeHighLightId()Ljava/lang/String;

    move-result-object v2

    .line 301
    invoke-virtual {p2}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;

    .line 302
    iget-object v3, v3, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    .line 303
    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 304
    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getPreView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 305
    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getPreView()Landroid/view/View;

    move-result-object v0

    iget-object v2, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0600c1

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 308
    :cond_1
    invoke-virtual {p2}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getNodeView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 310
    invoke-virtual {p2}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isLeaf()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    .line 313
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 315
    :goto_0
    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->setPreView(Landroid/view/View;)V

    .line 316
    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->setCurrTreeNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    .line 317
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f080174

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 318
    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getPreView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 322
    :cond_3
    new-instance p1, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$2;

    invoke-direct {p1, p0, p2}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$2;-><init>(Lcom/mtxny/ibms/treeview/view/AndroidTreeView;Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    invoke-virtual {v1, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 337
    new-instance p1, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$3;

    invoke-direct {p1, p0, p2}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$3;-><init>(Lcom/mtxny/ibms/treeview/view/AndroidTreeView;Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    invoke-virtual {v1, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method private static collapse(Landroid/view/View;)V
    .locals 4

    .line 502
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    .line 504
    new-instance v1, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$5;

    invoke-direct {v1, p0, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$5;-><init>(Landroid/view/View;I)V

    int-to-float v0, v0

    .line 522
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v0, v2

    float-to-int v0, v0

    int-to-long v2, v0

    invoke-virtual {v1, v2, v3}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 523
    invoke-virtual {p0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method private collapseNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V
    .locals 4

    const/4 v0, 0x0

    .line 250
    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->setExpanded(Z)Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 251
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->getViewHolderForNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;

    move-result-object v1

    .line 253
    iget-boolean v2, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mUseDefaultAnimation:Z

    if-eqz v2, :cond_0

    .line 254
    invoke-virtual {v1}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->getNodeItemsView()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-static {v2}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->collapse(Landroid/view/View;)V

    goto :goto_0

    .line 256
    :cond_0
    invoke-virtual {v1}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->getNodeItemsView()Landroid/view/ViewGroup;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 258
    :goto_0
    invoke-virtual {v1, v0}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->toggle(Z)V

    if-eqz p2, :cond_1

    .line 260
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 261
    invoke-direct {p0, v0, p2}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->collapseNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method private static expand(Landroid/view/View;)V
    .locals 4

    const/4 v0, -0x1

    const/4 v1, -0x2

    .line 476
    invoke-virtual {p0, v0, v1}, Landroid/view/View;->measure(II)V

    .line 477
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    .line 479
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const/4 v2, 0x0

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 480
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 481
    new-instance v1, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$4;

    invoke-direct {v1, p0, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$4;-><init>(Landroid/view/View;I)V

    int-to-float v0, v0

    .line 497
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v0, v2

    float-to-int v0, v0

    int-to-long v2, v0

    invoke-virtual {v1, v2, v3}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 498
    invoke-virtual {p0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method private expandLevel(Lcom/mtxny/ibms/treeview/model/TreeNode;I)V
    .locals 1

    .line 188
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getLevel()I

    move-result v0

    if-gt v0, p2, :cond_0

    const/4 v0, 0x0

    .line 189
    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->expandNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V

    .line 191
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 192
    invoke-direct {p0, v0, p2}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->expandLevel(Lcom/mtxny/ibms/treeview/model/TreeNode;I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private expandNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V
    .locals 3

    const/4 v0, 0x1

    .line 267
    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->setExpanded(Z)Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 268
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->getViewHolderForNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;

    move-result-object v1

    .line 269
    invoke-virtual {v1}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->getNodeItemsView()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 270
    invoke-virtual {v1, v0}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->toggle(Z)V

    .line 272
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 273
    invoke-virtual {v1}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->getNodeItemsView()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-direct {p0, v2, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->addNode(Landroid/view/ViewGroup;Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    .line 275
    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isExpanded()Z

    move-result v2

    if-nez v2, :cond_1

    if-eqz p2, :cond_0

    .line 276
    :cond_1
    invoke-direct {p0, v0, p2}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->expandNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V

    goto :goto_0

    .line 279
    :cond_2
    iget-boolean p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mUseDefaultAnimation:Z

    if-eqz p1, :cond_3

    .line 280
    invoke-virtual {v1}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->getNodeItemsView()Landroid/view/ViewGroup;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->expand(Landroid/view/View;)V

    goto :goto_1

    .line 282
    :cond_3
    invoke-virtual {v1}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->getNodeItemsView()Landroid/view/ViewGroup;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->setVisibility(I)V

    :goto_1
    return-void
.end method

.method private getSaveState(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/StringBuilder;)V
    .locals 2

    .line 232
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 233
    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isExpanded()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 234
    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";"

    .line 235
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    invoke-direct {p0, v0, p2}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->getSaveState(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/StringBuilder;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private getSelected(Lcom/mtxny/ibms/treeview/model/TreeNode;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mtxny/ibms/treeview/model/TreeNode;",
            ")",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/treeview/model/TreeNode;",
            ">;"
        }
    .end annotation

    .line 404
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 405
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 406
    invoke-virtual {v1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isSelected()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 407
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 409
    :cond_0
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->getSelected(Lcom/mtxny/ibms/treeview/model/TreeNode;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getViewHolderForNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;
    .locals 5

    .line 456
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getViewHolder()Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;

    move-result-object v0

    if-nez v0, :cond_0

    .line 459
    :try_start_0
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->defaultViewHolderClass:Ljava/lang/Class;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mContext:Landroid/content/Context;

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 460
    check-cast v0, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;

    .line 461
    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->setViewHolder(Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;)Lcom/mtxny/ibms/treeview/model/TreeNode;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 463
    :catch_0
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Could not instantiate class "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->defaultViewHolderClass:Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 466
    :cond_0
    :goto_0
    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->getContainerStyle()I

    move-result p1

    if-gtz p1, :cond_1

    .line 467
    iget p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->containerStyle:I

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->setContainerStyle(I)V

    .line 469
    :cond_1
    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->getTreeView()Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    move-result-object p1

    if-nez p1, :cond_2

    .line 470
    invoke-virtual {v0, p0}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->setTreeViev(Lcom/mtxny/ibms/treeview/view/AndroidTreeView;)V

    :cond_2
    return-object v0
.end method

.method private makeAllSelection(ZZ)V
    .locals 2

    .line 423
    iget-boolean v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mSelectionModeEnabled:Z

    if-eqz v0, :cond_0

    .line 424
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mRoot:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 425
    invoke-direct {p0, v1, p1, p2}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->selectNode(Lcom/mtxny/ibms/treeview/model/TreeNode;ZZ)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private restoreNodeState(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mtxny/ibms/treeview/model/TreeNode;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 223
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 224
    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 225
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->expandNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    .line 226
    invoke-direct {p0, v0, p2}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->restoreNodeState(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/util/Set;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private selectNode(Lcom/mtxny/ibms/treeview/model/TreeNode;ZZ)V
    .locals 1

    .line 438
    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/treeview/model/TreeNode;->setSelected(Z)V

    const/4 v0, 0x1

    .line 439
    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->toogleSelectionForNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V

    if-eqz p3, :cond_0

    .line 440
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isExpanded()Z

    move-result v0

    :cond_0
    if-eqz v0, :cond_1

    .line 442
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 443
    invoke-direct {p0, v0, p2, p3}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->selectNode(Lcom/mtxny/ibms/treeview/model/TreeNode;ZZ)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private toggleSelectionMode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V
    .locals 1

    .line 386
    invoke-direct {p0, p1, p2}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->toogleSelectionForNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V

    .line 387
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isExpanded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 388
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

    .line 389
    invoke-direct {p0, v0, p2}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->toggleSelectionMode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private toogleSelectionForNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V
    .locals 1

    .line 449
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->getViewHolderForNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;

    move-result-object v0

    .line 450
    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 451
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->getViewHolderForNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->toggleSelectionMode(Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Lcom/mtxny/ibms/treeview/model/TreeNode;)V
    .locals 1

    .line 530
    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/treeview/model/TreeNode;->addChild(Lcom/mtxny/ibms/treeview/model/TreeNode;)Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 531
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isExpanded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 532
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->getViewHolderForNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;

    move-result-object p1

    .line 533
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->getNodeItemsView()Landroid/view/ViewGroup;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->addNode(Landroid/view/ViewGroup;Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    :cond_0
    return-void
.end method

.method public collapseAll()V
    .locals 3

    .line 106
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mRoot:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/treeview/model/TreeNode;

    const/4 v2, 0x1

    .line 107
    invoke-direct {p0, v1, v2}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->collapseNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public collapseNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)V
    .locals 1

    const/4 v0, 0x0

    .line 201
    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->collapseNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V

    return-void
.end method

.method public deselectAll()V
    .locals 1

    const/4 v0, 0x0

    .line 419
    invoke-direct {p0, v0, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->makeAllSelection(ZZ)V

    return-void
.end method

.method public expandAll()V
    .locals 2

    .line 102
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mRoot:Lcom/mtxny/ibms/treeview/model/TreeNode;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->expandNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V

    return-void
.end method

.method public expandCurrentNodeAndParent(Lcom/mtxny/ibms/treeview/model/TreeNode;)V
    .locals 2

    .line 158
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 159
    :goto_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getParent()Lcom/mtxny/ibms/treeview/model/TreeNode;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 160
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getParent()Lcom/mtxny/ibms/treeview/model/TreeNode;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getParent()Lcom/mtxny/ibms/treeview/model/TreeNode;

    move-result-object p1

    goto :goto_0

    .line 163
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 164
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->expandNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public expandLevel(I)V
    .locals 2

    .line 152
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mRoot:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 153
    invoke-direct {p0, v1, p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->expandLevel(Lcom/mtxny/ibms/treeview/model/TreeNode;I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public expandNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)V
    .locals 1

    const/4 v0, 0x0

    .line 197
    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->expandNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V

    return-void
.end method

.method public expandNodeParent(Lcom/mtxny/ibms/treeview/model/TreeNode;)V
    .locals 1

    .line 170
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getParent()Lcom/mtxny/ibms/treeview/model/TreeNode;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 171
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getParent()Lcom/mtxny/ibms/treeview/model/TreeNode;

    move-result-object p1

    .line 172
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isExpanded()Z

    move-result v0

    if-nez v0, :cond_0

    .line 173
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->expandNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public getSaveState()Ljava/lang/String;
    .locals 2

    .line 205
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 206
    iget-object v1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mRoot:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-direct {p0, v1, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->getSaveState(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/StringBuilder;)V

    .line 207
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 208
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 210
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSelected()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/treeview/model/TreeNode;",
            ">;"
        }
    .end annotation

    .line 395
    iget-boolean v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mSelectionModeEnabled:Z

    if-eqz v0, :cond_0

    .line 396
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mRoot:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-direct {p0, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->getSelected(Lcom/mtxny/ibms/treeview/model/TreeNode;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 398
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public getSelectedValues(Ljava/lang/Class;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Ljava/util/List<",
            "TE;>;"
        }
    .end annotation

    .line 370
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 371
    invoke-virtual {p0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->getSelected()Ljava/util/List;

    move-result-object v1

    .line 372
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 373
    invoke-virtual {v2}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 374
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 375
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getView()Landroid/view/View;
    .locals 1

    const/4 v0, -0x1

    .line 148
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->getView(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public getView(I)Landroid/view/View;
    .locals 4

    if-lez p1, :cond_1

    .line 115
    new-instance v0, Landroid/view/ContextThemeWrapper;

    iget-object v1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 116
    iget-boolean p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->use2dScroll:Z

    if-eqz p1, :cond_0

    new-instance p1, Lcom/mtxny/ibms/treeview/view/TwoDScrollView;

    invoke-direct {p1, v0}, Lcom/mtxny/ibms/treeview/view/TwoDScrollView;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 118
    :cond_1
    iget-boolean p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->use2dScroll:Z

    if-eqz p1, :cond_2

    new-instance p1, Lcom/mtxny/ibms/treeview/view/TwoDScrollView;

    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/mtxny/ibms/treeview/view/TwoDScrollView;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_2
    new-instance p1, Landroid/widget/ScrollView;

    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 121
    :goto_0
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mContext:Landroid/content/Context;

    .line 122
    iget v1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->containerStyle:I

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->applyForRoot:Z

    if-eqz v1, :cond_3

    .line 123
    new-instance v0, Landroid/view/ContextThemeWrapper;

    iget-object v1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->containerStyle:I

    invoke-direct {v0, v1, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 125
    :cond_3
    new-instance v1, Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    iget v3, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->containerStyle:I

    invoke-direct {v1, v0, v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const v0, 0x7f090321

    .line 127
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setId(I)V

    const/4 v0, 0x1

    .line 128
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 129
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 131
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mRoot:Lcom/mtxny/ibms/treeview/model/TreeNode;

    new-instance v2, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$1;

    iget-object v3, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mContext:Landroid/content/Context;

    invoke-direct {v2, p0, v3, v1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView$1;-><init>(Lcom/mtxny/ibms/treeview/view/AndroidTreeView;Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/treeview/model/TreeNode;->setViewHolder(Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;)Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 143
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mRoot:Lcom/mtxny/ibms/treeview/model/TreeNode;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->expandNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V

    return-object p1
.end method

.method public is2dScrollEnabled()Z
    .locals 1

    .line 78
    iget-boolean v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->use2dScroll:Z

    return v0
.end method

.method public isAutoToggleEnabled()Z
    .locals 1

    .line 86
    iget-boolean v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->enableAutoToggle:Z

    return v0
.end method

.method public isSelectionModeEnabled()Z
    .locals 1

    .line 382
    iget-boolean v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mSelectionModeEnabled:Z

    return v0
.end method

.method public nodeAllParentExpand(Lcom/mtxny/ibms/treeview/model/TreeNode;)Z
    .locals 1

    .line 179
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getParent()Lcom/mtxny/ibms/treeview/model/TreeNode;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 180
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getParent()Lcom/mtxny/ibms/treeview/model/TreeNode;

    move-result-object p1

    .line 181
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isExpanded()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public removeNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)V
    .locals 2

    .line 538
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getParent()Lcom/mtxny/ibms/treeview/model/TreeNode;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 539
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getParent()Lcom/mtxny/ibms/treeview/model/TreeNode;

    move-result-object v0

    .line 540
    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->deleteChild(Lcom/mtxny/ibms/treeview/model/TreeNode;)I

    move-result p1

    .line 541
    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isExpanded()Z

    move-result v1

    if-eqz v1, :cond_0

    if-ltz p1, :cond_0

    .line 542
    invoke-direct {p0, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->getViewHolderForNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;

    move-result-object v0

    .line 543
    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->getNodeItemsView()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeViewAt(I)V

    :cond_0
    return-void
.end method

.method public restoreState(Ljava/lang/String;)V
    .locals 1

    .line 214
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 215
    invoke-virtual {p0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->collapseAll()V

    const-string v0, ";"

    .line 216
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 217
    new-instance v0, Ljava/util/HashSet;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 218
    iget-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mRoot:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->restoreNodeState(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/util/Set;)V

    :cond_0
    return-void
.end method

.method public selectAll(Z)V
    .locals 1

    const/4 v0, 0x1

    .line 415
    invoke-direct {p0, v0, p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->makeAllSelection(ZZ)V

    return-void
.end method

.method public selectNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V
    .locals 1

    .line 431
    iget-boolean v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mSelectionModeEnabled:Z

    if-eqz v0, :cond_0

    .line 432
    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/treeview/model/TreeNode;->setSelected(Z)V

    const/4 p2, 0x1

    .line 433
    invoke-direct {p0, p1, p2}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->toogleSelectionForNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V

    :cond_0
    return-void
.end method

.method public setDefaultAnimation(Z)V
    .locals 0

    .line 61
    iput-boolean p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mUseDefaultAnimation:Z

    return-void
.end method

.method public setDefaultContainerStyle(I)V
    .locals 1

    const/4 v0, 0x0

    .line 65
    invoke-virtual {p0, p1, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->setDefaultContainerStyle(IZ)V

    return-void
.end method

.method public setDefaultContainerStyle(IZ)V
    .locals 0

    .line 69
    iput p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->containerStyle:I

    .line 70
    iput-boolean p2, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->applyForRoot:Z

    return-void
.end method

.method public setDefaultNodeClickListener(Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->nodeClickListener:Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;

    return-void
.end method

.method public setDefaultNodeLongClickListener(Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeLongClickListener;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->nodeLongClickListener:Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeLongClickListener;

    return-void
.end method

.method public setDefaultViewHolder(Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;",
            ">;)V"
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->defaultViewHolderClass:Ljava/lang/Class;

    return-void
.end method

.method public setRoot(Lcom/mtxny/ibms/treeview/model/TreeNode;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mRoot:Lcom/mtxny/ibms/treeview/model/TreeNode;

    return-void
.end method

.method public setSelectionModeEnabled(Z)V
    .locals 2

    if-nez p1, :cond_0

    .line 359
    invoke-virtual {p0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->deselectAll()V

    .line 361
    :cond_0
    iput-boolean p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mSelectionModeEnabled:Z

    .line 363
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mRoot:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 364
    invoke-direct {p0, v1, p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->toggleSelectionMode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setUse2dScroll(Z)V
    .locals 0

    .line 74
    iput-boolean p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->use2dScroll:Z

    return-void
.end method

.method public setUseAutoToggle(Z)V
    .locals 0

    .line 82
    iput-boolean p1, p0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->enableAutoToggle:Z

    return-void
.end method

.method public toggleNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)V
    .locals 2

    .line 242
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isExpanded()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 243
    invoke-direct {p0, p1, v1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->collapseNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V

    goto :goto_0

    .line 245
    :cond_0
    invoke-direct {p0, p1, v1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->expandNode(Lcom/mtxny/ibms/treeview/model/TreeNode;Z)V

    :goto_0
    return-void
.end method
