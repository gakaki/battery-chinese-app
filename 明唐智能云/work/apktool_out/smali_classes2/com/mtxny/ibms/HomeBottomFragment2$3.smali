.class Lcom/mtxny/ibms/HomeBottomFragment2$3;
.super Ljava/lang/Object;
.source "HomeBottomFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment2;->lambda$onActivityCreated$0(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment2;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V
    .locals 0

    .line 265
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 268
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->currTreeNode:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-static {v0, v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$2400(Lcom/mtxny/ibms/HomeBottomFragment2;Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    return-void
.end method
