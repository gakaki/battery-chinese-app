.class Lcom/mtxny/ibms/Forget_password$11;
.super Ljava/lang/Object;
.source "Forget_password.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Forget_password;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Forget_password;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Forget_password;)V
    .locals 0

    .line 322
    iput-object p1, p0, Lcom/mtxny/ibms/Forget_password$11;->this$0:Lcom/mtxny/ibms/Forget_password;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 331
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$11;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object p1, p1, Lcom/mtxny/ibms/Forget_password;->phoneET:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/CommonUtils;->isMobile(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 332
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$11;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v0, 0x7f0f0078

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/Forget_password;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 335
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$11;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object p1, p1, Lcom/mtxny/ibms/Forget_password;->imgCodeET:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 336
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$11;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v0, 0x7f0f0076

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/Forget_password;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 340
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$11;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object p1, p1, Lcom/mtxny/ibms/Forget_password;->accountET:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 341
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$11;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v0, 0x7f0f0074

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/Forget_password;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 345
    :cond_2
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$11;->this$0:Lcom/mtxny/ibms/Forget_password;

    invoke-static {p1}, Lcom/mtxny/ibms/Forget_password;->access$200(Lcom/mtxny/ibms/Forget_password;)V

    return-void
.end method
