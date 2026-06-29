.class Lcom/mtxny/ibms/HomeBottomFragment2$13;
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

    .line 580
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$13;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 583
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$13;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->et_nav_search:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchText:Ljava/lang/String;

    .line 584
    sget-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchText:Ljava/lang/String;

    const-string v0, " "

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchText:Ljava/lang/String;

    .line 585
    sget-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchText:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_0

    .line 586
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$13;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    sget-object v0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->searchNavList(Ljava/lang/String;)V

    .line 587
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$13;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/CommonUtils;->hideSoftKeyboard(Landroid/app/Activity;)V

    goto :goto_0

    .line 589
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$13;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    const v0, 0x7f0f02d6

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
