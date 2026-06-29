.class Lcom/mtxny/ibms/HomeBottomFragment2$12;
.super Ljava/lang/Object;
.source "HomeBottomFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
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

    .line 569
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$12;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 572
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$12;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->et_nav_search:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 573
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$12;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$000(Lcom/mtxny/ibms/HomeBottomFragment2;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$100(Lcom/mtxny/ibms/HomeBottomFragment2;I)V

    .line 574
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$12;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$000(Lcom/mtxny/ibms/HomeBottomFragment2;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$200(Lcom/mtxny/ibms/HomeBottomFragment2;I)V

    .line 575
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$12;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$300(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 576
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$12;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$002(Lcom/mtxny/ibms/HomeBottomFragment2;I)I

    return-void
.end method
