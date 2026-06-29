.class public abstract Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;
.super Ljava/lang/Object;
.source "TreeNode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/treeview/model/TreeNode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "BaseNodeViewHolder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field protected containerStyle:I

.field protected context:Landroid/content/Context;

.field protected mNode:Lcom/mtxny/ibms/treeview/model/TreeNode;

.field private mView:Landroid/view/View;

.field protected tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 294
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 295
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public abstract createNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/Object;)Landroid/view/View;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mtxny/ibms/treeview/model/TreeNode;",
            "TE;)",
            "Landroid/view/View;"
        }
    .end annotation
.end method

.method public getContainerStyle()I
    .locals 1

    .line 335
    iget v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->containerStyle:I

    return v0
.end method

.method public getNodeItemsView()Landroid/view/ViewGroup;
    .locals 2

    .line 327
    invoke-virtual {p0}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0901df

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    return-object v0
.end method

.method public getNodeView()Landroid/view/View;
    .locals 2

    .line 323
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->mNode:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->createNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public getTreeView()Lcom/mtxny/ibms/treeview/view/AndroidTreeView;
    .locals 1

    .line 315
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    return-object v0
.end method

.method public getView()Landroid/view/View;
    .locals 4

    .line 299
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->mView:Landroid/view/View;

    if-eqz v0, :cond_0

    return-object v0

    .line 302
    :cond_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->getNodeView()Landroid/view/View;

    move-result-object v0

    .line 303
    new-instance v1, Lcom/mtxny/ibms/treeview/view/TreeNodeWrapperView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->getContainerStyle()I

    move-result v3

    invoke-direct {v1, v2, v3}, Lcom/mtxny/ibms/treeview/view/TreeNodeWrapperView;-><init>(Landroid/content/Context;I)V

    .line 304
    invoke-virtual {v1, v0}, Lcom/mtxny/ibms/treeview/view/TreeNodeWrapperView;->insertNodeView(Landroid/view/View;)V

    .line 305
    iput-object v1, p0, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->mView:Landroid/view/View;

    return-object v1
.end method

.method public isInitialized()Z
    .locals 1

    .line 331
    iget-object v0, p0, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->mView:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setContainerStyle(I)V
    .locals 0

    .line 319
    iput p1, p0, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->containerStyle:I

    return-void
.end method

.method public setTreeViev(Lcom/mtxny/ibms/treeview/view/AndroidTreeView;)V
    .locals 0

    .line 311
    iput-object p1, p0, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    return-void
.end method

.method public toggle(Z)V
    .locals 0

    return-void
.end method

.method public toggleSelectionMode(Z)V
    .locals 0

    return-void
.end method
