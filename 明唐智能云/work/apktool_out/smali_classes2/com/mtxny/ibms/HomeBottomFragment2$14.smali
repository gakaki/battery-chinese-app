.class Lcom/mtxny/ibms/HomeBottomFragment2$14;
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

    .line 595
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 598
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$700(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_0

    .line 599
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    const v0, 0x7f0f02f2

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    goto :goto_0

    .line 601
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1000(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroid/widget/PopupWindow;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 602
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1000(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroid/widget/PopupWindow;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    goto :goto_0

    .line 604
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1000(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroid/widget/PopupWindow;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$14;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->text_16_2:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, v1}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    :goto_0
    return-void
.end method
