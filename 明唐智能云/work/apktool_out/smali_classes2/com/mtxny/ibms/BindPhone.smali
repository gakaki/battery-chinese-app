.class public Lcom/mtxny/ibms/BindPhone;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "BindPhone.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/BindPhone$CheckEditForButton;
    }
.end annotation


# instance fields
.field et_bind_phone:Landroid/widget/EditText;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090108
    .end annotation
.end field

.field et_login_pwd:Landroid/widget/EditText;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090109
    .end annotation
.end field

.field flBack:Landroid/widget/FrameLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090114
    .end annotation
.end field

.field iv_del_phone:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090173
    .end annotation
.end field

.field iv_del_pwd:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090174
    .end annotation
.end field

.field iv_pwd_eye:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090181
    .end annotation
.end field

.field tv_submit:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090352
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    return-void
.end method

.method private doBindPhone()V
    .locals 3

    .line 127
    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone;->et_bind_phone:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone;->et_login_pwd:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 129
    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone;->et_bind_phone:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone;->et_bind_phone:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1[3-9]\\d{9}"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const v0, 0x7f0f0249

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 134
    invoke-static {p0, v0, v1, v2}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V

    .line 136
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 138
    iget-object v1, p0, Lcom/mtxny/ibms/BindPhone;->et_bind_phone:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "phone"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    iget-object v1, p0, Lcom/mtxny/ibms/BindPhone;->et_login_pwd:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "password"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 142
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    new-instance v1, Lcom/mtxny/ibms/BindPhone$2;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/BindPhone$2;-><init>(Lcom/mtxny/ibms/BindPhone;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/modify/editPhone"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    goto :goto_1

    :cond_1
    :goto_0
    const v0, 0x7f0f02d7

    .line 130
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/BindPhone;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 168
    :cond_2
    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone;->et_bind_phone:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    const v0, 0x7f0f0315

    .line 169
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/BindPhone;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 170
    :cond_3
    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone;->et_login_pwd:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    const v0, 0x7f0f02d8

    .line 171
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/BindPhone;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;Ljava/lang/String;)V

    :cond_4
    :goto_1
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 64
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0051

    .line 65
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/BindPhone;->setContentView(I)V

    .line 66
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/BindPhone;->addActivity(Landroid/app/Activity;)V

    .line 67
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    const-string p1, "key_login_bind_phone"

    const-string v0, ""

    .line 69
    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 70
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 71
    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone;->et_bind_phone:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 72
    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone;->et_bind_phone:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    .line 76
    :cond_0
    new-instance p1, Lcom/mtxny/ibms/BindPhone$CheckEditForButton;

    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone;->tv_submit:Landroid/widget/TextView;

    invoke-direct {p1, p0, v0}, Lcom/mtxny/ibms/BindPhone$CheckEditForButton;-><init>(Lcom/mtxny/ibms/BindPhone;Landroid/widget/TextView;)V

    const/4 v0, 0x2

    new-array v0, v0, [Landroid/widget/EditText;

    const/4 v1, 0x0

    .line 78
    iget-object v2, p0, Lcom/mtxny/ibms/BindPhone;->et_bind_phone:Landroid/widget/EditText;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/mtxny/ibms/BindPhone;->et_login_pwd:Landroid/widget/EditText;

    aput-object v2, v0, v1

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/BindPhone$CheckEditForButton;->addEditText([Landroid/widget/EditText;)V

    .line 80
    new-instance v0, Lcom/mtxny/ibms/BindPhone$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/BindPhone$1;-><init>(Lcom/mtxny/ibms/BindPhone;)V

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/BindPhone$CheckEditForButton;->setListener(Lcom/mtxny/ibms/Login_Activity$EditTextChangeListener;)V

    return-void
.end method

.method public onViewClick(Landroid/view/View;)V
    .locals 1
    .annotation runtime Lbutterknife/OnClick;
        value = {
            0x7f090174,
            0x7f090173,
            0x7f090181,
            0x7f090352,
            0x7f090114
        }
    .end annotation

    .line 94
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v0, ""

    sparse-switch p1, :sswitch_data_0

    goto :goto_1

    .line 117
    :sswitch_0
    invoke-direct {p0}, Lcom/mtxny/ibms/BindPhone;->doBindPhone()V

    goto :goto_1

    .line 102
    :sswitch_1
    iget-object p1, p0, Lcom/mtxny/ibms/BindPhone;->et_login_pwd:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getTransformationMethod()Landroid/text/method/TransformationMethod;

    move-result-object p1

    .line 103
    invoke-static {}, Landroid/text/method/HideReturnsTransformationMethod;->getInstance()Landroid/text/method/HideReturnsTransformationMethod;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 104
    iget-object p1, p0, Lcom/mtxny/ibms/BindPhone;->et_login_pwd:Landroid/widget/EditText;

    invoke-static {}, Landroid/text/method/PasswordTransformationMethod;->getInstance()Landroid/text/method/PasswordTransformationMethod;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 105
    iget-object p1, p0, Lcom/mtxny/ibms/BindPhone;->iv_pwd_eye:Landroid/widget/ImageView;

    const v0, 0x7f080138

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 107
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/BindPhone;->et_login_pwd:Landroid/widget/EditText;

    invoke-static {}, Landroid/text/method/HideReturnsTransformationMethod;->getInstance()Landroid/text/method/HideReturnsTransformationMethod;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 108
    iget-object p1, p0, Lcom/mtxny/ibms/BindPhone;->iv_pwd_eye:Landroid/widget/ImageView;

    const v0, 0x7f080128

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 111
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/BindPhone;->et_login_pwd:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 113
    invoke-interface {p1}, Landroid/text/Spannable;->length()I

    move-result v0

    invoke-static {p1, v0}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    goto :goto_1

    .line 99
    :sswitch_2
    iget-object p1, p0, Lcom/mtxny/ibms/BindPhone;->et_login_pwd:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 96
    :sswitch_3
    iget-object p1, p0, Lcom/mtxny/ibms/BindPhone;->et_bind_phone:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 120
    :sswitch_4
    invoke-virtual {p0}, Lcom/mtxny/ibms/BindPhone;->finish()V

    :cond_1
    :goto_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f090114 -> :sswitch_4
        0x7f090173 -> :sswitch_3
        0x7f090174 -> :sswitch_2
        0x7f090181 -> :sswitch_1
        0x7f090352 -> :sswitch_0
    .end sparse-switch
.end method
