.class public Lcom/mtxny/ibms/treeview/holder/SimpleViewHolder;
.super Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;
.source "SimpleViewHolder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public createNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/Object;)Landroid/view/View;
    .locals 1

    .line 21
    new-instance p1, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/mtxny/ibms/treeview/holder/SimpleViewHolder;->context:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 22
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p1
.end method

.method public toggle(Z)V
    .locals 0

    return-void
.end method
