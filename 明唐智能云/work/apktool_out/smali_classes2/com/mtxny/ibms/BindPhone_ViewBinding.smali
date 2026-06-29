.class public Lcom/mtxny/ibms/BindPhone_ViewBinding;
.super Ljava/lang/Object;
.source "BindPhone_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/mtxny/ibms/BindPhone;

.field private view7f090114:Landroid/view/View;

.field private view7f090173:Landroid/view/View;

.field private view7f090174:Landroid/view/View;

.field private view7f090181:Landroid/view/View;

.field private view7f090352:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/BindPhone;)V
    .locals 1

    .line 32
    invoke-virtual {p1}, Lcom/mtxny/ibms/BindPhone;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/BindPhone_ViewBinding;-><init>(Lcom/mtxny/ibms/BindPhone;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/mtxny/ibms/BindPhone;Landroid/view/View;)V
    .locals 4

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->target:Lcom/mtxny/ibms/BindPhone;

    .line 40
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f090109

    const-string v2, "field \'et_login_pwd\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/mtxny/ibms/BindPhone;->et_login_pwd:Landroid/widget/EditText;

    .line 41
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f090108

    const-string v2, "field \'et_bind_phone\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/mtxny/ibms/BindPhone;->et_bind_phone:Landroid/widget/EditText;

    const v0, 0x7f090352

    const-string v1, "field \'tv_submit\' and method \'onViewClick\'"

    .line 42
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 43
    const-class v2, Landroid/widget/TextView;

    const-string v3, "field \'tv_submit\'"

    invoke-static {v1, v0, v3, v2}, Lbutterknife/internal/Utils;->castView(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/BindPhone;->tv_submit:Landroid/widget/TextView;

    .line 44
    iput-object v1, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->view7f090352:Landroid/view/View;

    .line 45
    new-instance v0, Lcom/mtxny/ibms/BindPhone_ViewBinding$1;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/BindPhone_ViewBinding$1;-><init>(Lcom/mtxny/ibms/BindPhone_ViewBinding;Lcom/mtxny/ibms/BindPhone;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090173

    const-string v1, "field \'iv_del_phone\' and method \'onViewClick\'"

    .line 51
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 52
    const-class v2, Landroid/widget/ImageView;

    const-string v3, "field \'iv_del_phone\'"

    invoke-static {v1, v0, v3, v2}, Lbutterknife/internal/Utils;->castView(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/mtxny/ibms/BindPhone;->iv_del_phone:Landroid/widget/ImageView;

    .line 53
    iput-object v1, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->view7f090173:Landroid/view/View;

    .line 54
    new-instance v0, Lcom/mtxny/ibms/BindPhone_ViewBinding$2;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/BindPhone_ViewBinding$2;-><init>(Lcom/mtxny/ibms/BindPhone_ViewBinding;Lcom/mtxny/ibms/BindPhone;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090174

    const-string v1, "field \'iv_del_pwd\' and method \'onViewClick\'"

    .line 60
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 61
    const-class v2, Landroid/widget/ImageView;

    const-string v3, "field \'iv_del_pwd\'"

    invoke-static {v1, v0, v3, v2}, Lbutterknife/internal/Utils;->castView(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/mtxny/ibms/BindPhone;->iv_del_pwd:Landroid/widget/ImageView;

    .line 62
    iput-object v1, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->view7f090174:Landroid/view/View;

    .line 63
    new-instance v0, Lcom/mtxny/ibms/BindPhone_ViewBinding$3;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/BindPhone_ViewBinding$3;-><init>(Lcom/mtxny/ibms/BindPhone_ViewBinding;Lcom/mtxny/ibms/BindPhone;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090181

    const-string v1, "field \'iv_pwd_eye\' and method \'onViewClick\'"

    .line 69
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 70
    const-class v2, Landroid/widget/ImageView;

    const-string v3, "field \'iv_pwd_eye\'"

    invoke-static {v1, v0, v3, v2}, Lbutterknife/internal/Utils;->castView(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/mtxny/ibms/BindPhone;->iv_pwd_eye:Landroid/widget/ImageView;

    .line 71
    iput-object v1, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->view7f090181:Landroid/view/View;

    .line 72
    new-instance v0, Lcom/mtxny/ibms/BindPhone_ViewBinding$4;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/BindPhone_ViewBinding$4;-><init>(Lcom/mtxny/ibms/BindPhone_ViewBinding;Lcom/mtxny/ibms/BindPhone;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090114

    const-string v1, "field \'flBack\' and method \'onViewClick\'"

    .line 78
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 79
    const-class v1, Landroid/widget/FrameLayout;

    const-string v2, "field \'flBack\'"

    invoke-static {p2, v0, v2, v1}, Lbutterknife/internal/Utils;->castView(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p1, Lcom/mtxny/ibms/BindPhone;->flBack:Landroid/widget/FrameLayout;

    .line 80
    iput-object p2, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->view7f090114:Landroid/view/View;

    .line 81
    new-instance v0, Lcom/mtxny/ibms/BindPhone_ViewBinding$5;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/BindPhone_ViewBinding$5;-><init>(Lcom/mtxny/ibms/BindPhone_ViewBinding;Lcom/mtxny/ibms/BindPhone;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 92
    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->target:Lcom/mtxny/ibms/BindPhone;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 94
    iput-object v1, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->target:Lcom/mtxny/ibms/BindPhone;

    .line 96
    iput-object v1, v0, Lcom/mtxny/ibms/BindPhone;->et_login_pwd:Landroid/widget/EditText;

    .line 97
    iput-object v1, v0, Lcom/mtxny/ibms/BindPhone;->et_bind_phone:Landroid/widget/EditText;

    .line 98
    iput-object v1, v0, Lcom/mtxny/ibms/BindPhone;->tv_submit:Landroid/widget/TextView;

    .line 99
    iput-object v1, v0, Lcom/mtxny/ibms/BindPhone;->iv_del_phone:Landroid/widget/ImageView;

    .line 100
    iput-object v1, v0, Lcom/mtxny/ibms/BindPhone;->iv_del_pwd:Landroid/widget/ImageView;

    .line 101
    iput-object v1, v0, Lcom/mtxny/ibms/BindPhone;->iv_pwd_eye:Landroid/widget/ImageView;

    .line 102
    iput-object v1, v0, Lcom/mtxny/ibms/BindPhone;->flBack:Landroid/widget/FrameLayout;

    .line 104
    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->view7f090352:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    iput-object v1, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->view7f090352:Landroid/view/View;

    .line 106
    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->view7f090173:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 107
    iput-object v1, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->view7f090173:Landroid/view/View;

    .line 108
    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->view7f090174:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    iput-object v1, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->view7f090174:Landroid/view/View;

    .line 110
    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->view7f090181:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 111
    iput-object v1, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->view7f090181:Landroid/view/View;

    .line 112
    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->view7f090114:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    iput-object v1, p0, Lcom/mtxny/ibms/BindPhone_ViewBinding;->view7f090114:Landroid/view/View;

    return-void

    .line 93
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
