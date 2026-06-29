.class Lcom/mtxny/ibms/HomeBottomFragment2$21;
.super Ljava/lang/Object;
.source "HomeBottomFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment2;->scrollNodeViewExt(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

.field final synthetic val$finalOffset:I

.field final synthetic val$node:Lcom/mtxny/ibms/treeview/model/TreeNode;

.field final synthetic val$searchText:Ljava/lang/String;

.field final synthetic val$view:Landroid/widget/ScrollView;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment2;Landroid/widget/ScrollView;ILcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/String;)V
    .locals 0

    .line 1388
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$21;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$21;->val$view:Landroid/widget/ScrollView;

    iput p3, p0, Lcom/mtxny/ibms/HomeBottomFragment2$21;->val$finalOffset:I

    iput-object p4, p0, Lcom/mtxny/ibms/HomeBottomFragment2$21;->val$node:Lcom/mtxny/ibms/treeview/model/TreeNode;

    iput-object p5, p0, Lcom/mtxny/ibms/HomeBottomFragment2$21;->val$searchText:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1391
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$21;->val$view:Landroid/widget/ScrollView;

    iget v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$21;->val$finalOffset:I

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/widget/ScrollView;->scrollBy(II)V

    .line 1392
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$21;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$21;->val$node:Lcom/mtxny/ibms/treeview/model/TreeNode;

    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$21;->val$searchText:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$2200(Lcom/mtxny/ibms/HomeBottomFragment2;Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/String;)V

    .line 1393
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$21;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$000(Lcom/mtxny/ibms/HomeBottomFragment2;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$100(Lcom/mtxny/ibms/HomeBottomFragment2;I)V

    return-void
.end method
