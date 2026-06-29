.class public Lcom/mtxny/ibms/PasswordChange;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "PasswordChange.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/PasswordChange$EditTextChangeListener;,
        Lcom/mtxny/ibms/PasswordChange$CheckEditForButton;
    }
.end annotation


# instance fields
.field etNewPwd1:Landroid/widget/EditText;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0901fb
    .end annotation
.end field

.field etNewPwd2:Landroid/widget/EditText;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0901fc
    .end annotation
.end field

.field etOldPwd:Landroid/widget/EditText;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0901fa
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/PasswordChange;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/mtxny/ibms/PasswordChange;->postChangePwd()V

    return-void
.end method

.method private postChangePwd()V
    .locals 3

    const v0, 0x7f0f0249

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 293
    invoke-static {p0, v0, v1, v2}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V

    .line 295
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 296
    iget-object v1, p0, Lcom/mtxny/ibms/PasswordChange;->etOldPwd:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "oldpassword"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 297
    iget-object v1, p0, Lcom/mtxny/ibms/PasswordChange;->etNewPwd1:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "newpassword"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    iget-object v1, p0, Lcom/mtxny/ibms/PasswordChange;->etNewPwd2:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "renewpassword"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 301
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    new-instance v1, Lcom/mtxny/ibms/PasswordChange$11;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/PasswordChange$11;-><init>(Lcom/mtxny/ibms/PasswordChange;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/modify/modifyPassword"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8

    .line 46
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c007d

    .line 47
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/PasswordChange;->setContentView(I)V

    .line 48
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/PasswordChange;->addActivity(Landroid/app/Activity;)V

    .line 49
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    const p1, 0x7f09009f

    .line 51
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/PasswordChange;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 52
    new-instance v0, Lcom/mtxny/ibms/PasswordChange$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/PasswordChange$1;-><init>(Lcom/mtxny/ibms/PasswordChange;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090114

    .line 58
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/PasswordChange;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/PasswordChange$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/PasswordChange$2;-><init>(Lcom/mtxny/ibms/PasswordChange;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0901fa

    .line 65
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/PasswordChange;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    const v1, 0x7f0901f4

    .line 66
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/PasswordChange;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 67
    new-instance v2, Lcom/mtxny/ibms/PasswordChange$3;

    invoke-direct {v2, p0, v0, v1}, Lcom/mtxny/ibms/PasswordChange$3;-><init>(Lcom/mtxny/ibms/PasswordChange;Landroid/widget/EditText;Landroid/widget/ImageView;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901fb

    .line 87
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/PasswordChange;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    const v2, 0x7f0901f5

    .line 88
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/PasswordChange;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 89
    new-instance v3, Lcom/mtxny/ibms/PasswordChange$4;

    invoke-direct {v3, p0, v1, v2}, Lcom/mtxny/ibms/PasswordChange$4;-><init>(Lcom/mtxny/ibms/PasswordChange;Landroid/widget/EditText;Landroid/widget/ImageView;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f0901fc

    .line 109
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/PasswordChange;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    const v4, 0x7f0901f6

    .line 110
    invoke-virtual {p0, v4}, Lcom/mtxny/ibms/PasswordChange;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 111
    new-instance v5, Lcom/mtxny/ibms/PasswordChange$5;

    invoke-direct {v5, p0, v3, v4}, Lcom/mtxny/ibms/PasswordChange$5;-><init>(Lcom/mtxny/ibms/PasswordChange;Landroid/widget/EditText;Landroid/widget/ImageView;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v4, 0x7f0901f7

    .line 131
    invoke-virtual {p0, v4}, Lcom/mtxny/ibms/PasswordChange;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 132
    new-instance v5, Lcom/mtxny/ibms/PasswordChange$6;

    invoke-direct {v5, p0}, Lcom/mtxny/ibms/PasswordChange$6;-><init>(Lcom/mtxny/ibms/PasswordChange;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v4, 0x7f0901f8

    .line 140
    invoke-virtual {p0, v4}, Lcom/mtxny/ibms/PasswordChange;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 141
    new-instance v5, Lcom/mtxny/ibms/PasswordChange$7;

    invoke-direct {v5, p0}, Lcom/mtxny/ibms/PasswordChange$7;-><init>(Lcom/mtxny/ibms/PasswordChange;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v4, 0x7f0901f9

    .line 149
    invoke-virtual {p0, v4}, Lcom/mtxny/ibms/PasswordChange;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 150
    new-instance v5, Lcom/mtxny/ibms/PasswordChange$8;

    invoke-direct {v5, p0}, Lcom/mtxny/ibms/PasswordChange$8;-><init>(Lcom/mtxny/ibms/PasswordChange;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/PasswordChange;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    .line 159
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/PasswordChange;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 160
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/PasswordChange;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    const v4, 0x7f0901fd

    .line 162
    invoke-virtual {p0, v4}, Lcom/mtxny/ibms/PasswordChange;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 165
    new-instance v5, Lcom/mtxny/ibms/PasswordChange$CheckEditForButton;

    invoke-direct {v5, p0, v4}, Lcom/mtxny/ibms/PasswordChange$CheckEditForButton;-><init>(Lcom/mtxny/ibms/PasswordChange;Landroid/widget/TextView;)V

    const/4 v6, 0x3

    new-array v6, v6, [Landroid/widget/EditText;

    const/4 v7, 0x0

    aput-object p1, v6, v7

    const/4 p1, 0x1

    aput-object v0, v6, p1

    const/4 p1, 0x2

    aput-object v2, v6, p1

    .line 168
    invoke-virtual {v5, v6}, Lcom/mtxny/ibms/PasswordChange$CheckEditForButton;->addEditText([Landroid/widget/EditText;)V

    .line 171
    new-instance p1, Lcom/mtxny/ibms/PasswordChange$9;

    invoke-direct {p1, p0}, Lcom/mtxny/ibms/PasswordChange$9;-><init>(Lcom/mtxny/ibms/PasswordChange;)V

    invoke-virtual {v5, p1}, Lcom/mtxny/ibms/PasswordChange$CheckEditForButton;->setListener(Lcom/mtxny/ibms/Forget_password$EditTextChangeListener;)V

    .line 183
    new-instance p1, Lcom/mtxny/ibms/PasswordChange$10;

    invoke-direct {p1, p0, v4, v1, v3}, Lcom/mtxny/ibms/PasswordChange$10;-><init>(Lcom/mtxny/ibms/PasswordChange;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
