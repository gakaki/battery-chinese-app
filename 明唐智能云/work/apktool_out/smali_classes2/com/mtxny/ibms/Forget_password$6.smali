.class Lcom/mtxny/ibms/Forget_password$6;
.super Ljava/lang/Object;
.source "Forget_password.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

    .line 152
    iput-object p1, p0, Lcom/mtxny/ibms/Forget_password$6;->this$0:Lcom/mtxny/ibms/Forget_password;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 165
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$6;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object p1, p1, Lcom/mtxny/ibms/Forget_password;->phoneET:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/CommonUtils;->isMobile(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 166
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$6;->this$0:Lcom/mtxny/ibms/Forget_password;

    invoke-static {p1}, Lcom/mtxny/ibms/Forget_password;->access$000(Lcom/mtxny/ibms/Forget_password;)V

    :cond_0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
