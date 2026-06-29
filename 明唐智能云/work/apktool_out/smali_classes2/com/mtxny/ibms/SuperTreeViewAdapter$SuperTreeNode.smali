.class public Lcom/mtxny/ibms/SuperTreeViewAdapter$SuperTreeNode;
.super Ljava/lang/Object;
.source "SuperTreeViewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/SuperTreeViewAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SuperTreeNode"
.end annotation


# instance fields
.field childs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/TreeViewAdapter$TreeNode;",
            ">;"
        }
    .end annotation
.end field

.field parent:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/SuperTreeViewAdapter$SuperTreeNode;->childs:Ljava/util/List;

    return-void
.end method
