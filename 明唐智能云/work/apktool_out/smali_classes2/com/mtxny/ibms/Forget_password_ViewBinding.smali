.class public Lcom/mtxny/ibms/Forget_password_ViewBinding;
.super Ljava/lang/Object;
.source "Forget_password_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/mtxny/ibms/Forget_password;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/Forget_password;)V
    .locals 1

    .line 21
    invoke-virtual {p1}, Lcom/mtxny/ibms/Forget_password;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/Forget_password_ViewBinding;-><init>(Lcom/mtxny/ibms/Forget_password;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/mtxny/ibms/Forget_password;Landroid/view/View;)V
    .locals 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/mtxny/ibms/Forget_password_ViewBinding;->target:Lcom/mtxny/ibms/Forget_password;

    .line 28
    const-class v0, Landroid/widget/Button;

    const v1, 0x7f0900ba

    const-string v2, "field \'platformBtn\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p1, Lcom/mtxny/ibms/Forget_password;->platformBtn:Landroid/widget/Button;

    .line 29
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f09032d

    const-string v2, "field \'tvImgCode\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/Forget_password;->tvImgCode:Landroid/widget/TextView;

    .line 30
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f09011b

    const-string v2, "field \'accountET\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/mtxny/ibms/Forget_password;->accountET:Landroid/widget/EditText;

    .line 31
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f09011c

    const-string v2, "field \'phoneET\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/mtxny/ibms/Forget_password;->phoneET:Landroid/widget/EditText;

    .line 32
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f09011d

    const-string v2, "field \'imgCodeET\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/mtxny/ibms/Forget_password;->imgCodeET:Landroid/widget/EditText;

    .line 33
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f090182

    const-string v2, "field \'ivShowCode\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/mtxny/ibms/Forget_password;->ivShowCode:Landroid/widget/ImageView;

    .line 34
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f09011e

    const-string v2, "field \'smsCodeET\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/mtxny/ibms/Forget_password;->smsCodeET:Landroid/widget/EditText;

    .line 35
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0901d1

    const-string v2, "field \'sendSmsTV\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/Forget_password;->sendSmsTV:Landroid/widget/TextView;

    .line 36
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f09011f

    const-string v2, "field \'password1\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/mtxny/ibms/Forget_password;->password1:Landroid/widget/EditText;

    .line 37
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f090120

    const-string v2, "field \'password2\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p1, Lcom/mtxny/ibms/Forget_password;->password2:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 43
    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password_ViewBinding;->target:Lcom/mtxny/ibms/Forget_password;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 45
    iput-object v1, p0, Lcom/mtxny/ibms/Forget_password_ViewBinding;->target:Lcom/mtxny/ibms/Forget_password;

    .line 47
    iput-object v1, v0, Lcom/mtxny/ibms/Forget_password;->platformBtn:Landroid/widget/Button;

    .line 48
    iput-object v1, v0, Lcom/mtxny/ibms/Forget_password;->tvImgCode:Landroid/widget/TextView;

    .line 49
    iput-object v1, v0, Lcom/mtxny/ibms/Forget_password;->accountET:Landroid/widget/EditText;

    .line 50
    iput-object v1, v0, Lcom/mtxny/ibms/Forget_password;->phoneET:Landroid/widget/EditText;

    .line 51
    iput-object v1, v0, Lcom/mtxny/ibms/Forget_password;->imgCodeET:Landroid/widget/EditText;

    .line 52
    iput-object v1, v0, Lcom/mtxny/ibms/Forget_password;->ivShowCode:Landroid/widget/ImageView;

    .line 53
    iput-object v1, v0, Lcom/mtxny/ibms/Forget_password;->smsCodeET:Landroid/widget/EditText;

    .line 54
    iput-object v1, v0, Lcom/mtxny/ibms/Forget_password;->sendSmsTV:Landroid/widget/TextView;

    .line 55
    iput-object v1, v0, Lcom/mtxny/ibms/Forget_password;->password1:Landroid/widget/EditText;

    .line 56
    iput-object v1, v0, Lcom/mtxny/ibms/Forget_password;->password2:Landroid/widget/EditText;

    return-void

    .line 44
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
