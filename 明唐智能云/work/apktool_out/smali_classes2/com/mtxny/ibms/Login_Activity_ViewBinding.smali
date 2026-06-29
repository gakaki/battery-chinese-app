.class public Lcom/mtxny/ibms/Login_Activity_ViewBinding;
.super Ljava/lang/Object;
.source "Login_Activity_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/mtxny/ibms/Login_Activity;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/Login_Activity;)V
    .locals 1

    .line 22
    invoke-virtual {p1}, Lcom/mtxny/ibms/Login_Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/Login_Activity_ViewBinding;-><init>(Lcom/mtxny/ibms/Login_Activity;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/mtxny/ibms/Login_Activity;Landroid/view/View;)V
    .locals 3

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity_ViewBinding;->target:Lcom/mtxny/ibms/Login_Activity;

    .line 29
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f090048

    const-string v2, "field \'account_number\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/mtxny/ibms/Login_Activity;->account_number:Landroid/widget/EditText;

    .line 30
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f0901fe

    const-string v2, "field \'password_et\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/mtxny/ibms/Login_Activity;->password_et:Landroid/widget/EditText;

    .line 31
    const-class v0, Landroid/widget/CheckBox;

    const v1, 0x7f0900ce

    const-string v2, "field \'ck_remember_pwd\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p1, Lcom/mtxny/ibms/Login_Activity;->ck_remember_pwd:Landroid/widget/CheckBox;

    .line 32
    const-class v0, Landroid/widget/Button;

    const v1, 0x7f090258

    const-string v2, "field \'btn_share\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p1, Lcom/mtxny/ibms/Login_Activity;->btn_share:Landroid/widget/Button;

    .line 33
    const-class v0, Landroid/widget/ImageView;

    const v1, 0x7f09017d

    const-string v2, "field \'iv_more\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/mtxny/ibms/Login_Activity;->iv_more:Landroid/widget/ImageView;

    .line 34
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f090233

    const-string v2, "field \'rl_login_user\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p1, Lcom/mtxny/ibms/Login_Activity;->rl_login_user:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 40
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity_ViewBinding;->target:Lcom/mtxny/ibms/Login_Activity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 42
    iput-object v1, p0, Lcom/mtxny/ibms/Login_Activity_ViewBinding;->target:Lcom/mtxny/ibms/Login_Activity;

    .line 44
    iput-object v1, v0, Lcom/mtxny/ibms/Login_Activity;->account_number:Landroid/widget/EditText;

    .line 45
    iput-object v1, v0, Lcom/mtxny/ibms/Login_Activity;->password_et:Landroid/widget/EditText;

    .line 46
    iput-object v1, v0, Lcom/mtxny/ibms/Login_Activity;->ck_remember_pwd:Landroid/widget/CheckBox;

    .line 47
    iput-object v1, v0, Lcom/mtxny/ibms/Login_Activity;->btn_share:Landroid/widget/Button;

    .line 48
    iput-object v1, v0, Lcom/mtxny/ibms/Login_Activity;->iv_more:Landroid/widget/ImageView;

    .line 49
    iput-object v1, v0, Lcom/mtxny/ibms/Login_Activity;->rl_login_user:Landroid/widget/LinearLayout;

    return-void

    .line 41
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
