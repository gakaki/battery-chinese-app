.class Lcom/mtxny/ibms/HomeBottomFragment2$22;
.super Ljava/lang/Object;
.source "HomeBottomFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment2;->scrollNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

.field final synthetic val$finalOffset:I

.field final synthetic val$view:Landroid/widget/ScrollView;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment2;Landroid/widget/ScrollView;I)V
    .locals 0

    .line 1419
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$22;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$22;->val$view:Landroid/widget/ScrollView;

    iput p3, p0, Lcom/mtxny/ibms/HomeBottomFragment2$22;->val$finalOffset:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1422
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$22;->val$view:Landroid/widget/ScrollView;

    iget v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$22;->val$finalOffset:I

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/widget/ScrollView;->scrollBy(II)V

    return-void
.end method
