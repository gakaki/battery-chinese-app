.class Lcom/mtxny/ibms/Login_Activity$12;
.super Ljava/lang/Object;
.source "Login_Activity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Login_Activity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Login_Activity;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Login_Activity;)V
    .locals 0

    .line 327
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity$12;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 330
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$12;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object p1, p1, Lcom/mtxny/ibms/Login_Activity;->account_number:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$12;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object p1, p1, Lcom/mtxny/ibms/Login_Activity;->password_et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 331
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$12;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-static {p1}, Lcom/mtxny/ibms/Login_Activity;->access$000(Lcom/mtxny/ibms/Login_Activity;)V

    :cond_0
    return-void
.end method
