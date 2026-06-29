.class public Lcom/mtxny/ibms/Login_Activity;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "Login_Activity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/Login_Activity$EditTextChangeListener;,
        Lcom/mtxny/ibms/Login_Activity$CheckEditForButton;,
        Lcom/mtxny/ibms/Login_Activity$MineOnClick;
    }
.end annotation


# instance fields
.field private final ACCOUNT_PREF:Ljava/lang/String;

.field private final LOGINID_PREF:Ljava/lang/String;

.field private final PASSWORD_PREF:Ljava/lang/String;

.field private final REMEMBER_PWD_PREF:Ljava/lang/String;

.field private final USERMAP:Ljava/lang/String;

.field account_number:Landroid/widget/EditText;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090048
    .end annotation
.end field

.field btn_share:Landroid/widget/Button;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090258
    .end annotation
.end field

.field ck_remember_pwd:Landroid/widget/CheckBox;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0900ce
    .end annotation
.end field

.field iv_more:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09017d
    .end annotation
.end field

.field private mMainOne:Landroid/widget/EditText;

.field private mMainTv:Landroid/widget/TextView;

.field private mMainTwo:Landroid/widget/EditText;

.field private mPopupAdapter:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

.field private mPopupWindow:Landroid/widget/PopupWindow;

.field private mloginID:I

.field password_et:Landroid/widget/EditText;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0901fe
    .end annotation
.end field

.field private popupListView:Landroid/widget/ListView;

.field private popupStringList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field rl_login_user:Landroid/widget/LinearLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090233
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 69
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    const/4 v0, -0x1

    .line 87
    iput v0, p0, Lcom/mtxny/ibms/Login_Activity;->mloginID:I

    const-string v0, "rememberPwd"

    .line 89
    iput-object v0, p0, Lcom/mtxny/ibms/Login_Activity;->REMEMBER_PWD_PREF:Ljava/lang/String;

    const-string v0, "loginId"

    .line 90
    iput-object v0, p0, Lcom/mtxny/ibms/Login_Activity;->LOGINID_PREF:Ljava/lang/String;

    const-string v0, "account"

    .line 91
    iput-object v0, p0, Lcom/mtxny/ibms/Login_Activity;->ACCOUNT_PREF:Ljava/lang/String;

    const-string v0, "password"

    .line 92
    iput-object v0, p0, Lcom/mtxny/ibms/Login_Activity;->PASSWORD_PREF:Ljava/lang/String;

    const-string v0, "usermap"

    .line 93
    iput-object v0, p0, Lcom/mtxny/ibms/Login_Activity;->USERMAP:Ljava/lang/String;

    .line 99
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/Login_Activity;->popupStringList:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/Login_Activity;)V
    .locals 0

    .line 69
    invoke-direct {p0}, Lcom/mtxny/ibms/Login_Activity;->goLogin()V

    return-void
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/Login_Activity;)Ljava/util/ArrayList;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/mtxny/ibms/Login_Activity;->popupStringList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/Login_Activity;)Landroid/widget/PopupWindow;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/mtxny/ibms/Login_Activity;->mPopupWindow:Landroid/widget/PopupWindow;

    return-object p0
.end method

.method static synthetic access$300(Lcom/mtxny/ibms/Login_Activity;)Lcom/mtxny/ibms/adapter/PopupWindowAdapter;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/mtxny/ibms/Login_Activity;->mPopupAdapter:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    return-object p0
.end method

.method static synthetic access$402(Lcom/mtxny/ibms/Login_Activity;I)I
    .locals 0

    .line 69
    iput p1, p0, Lcom/mtxny/ibms/Login_Activity;->mloginID:I

    return p1
.end method

.method private goLogin()V
    .locals 3

    const v0, 0x7f0f0249

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 614
    invoke-static {p0, v0, v1, v2}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V

    .line 616
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 618
    iget-object v1, p0, Lcom/mtxny/ibms/Login_Activity;->account_number:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "username"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 619
    iget-object v1, p0, Lcom/mtxny/ibms/Login_Activity;->password_et:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "password"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 620
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCellphoneKey()Ljava/lang/String;

    move-result-object v1

    const-string v2, "loginDevice"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "loginDeviceType"

    const-string v2, "1"

    .line 621
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 623
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 624
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 625
    new-instance v1, Lcom/mtxny/ibms/Login_Activity$17;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/Login_Activity$17;-><init>(Lcom/mtxny/ibms/Login_Activity;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/login"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private initPopupWindow()V
    .locals 5

    .line 365
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c007e

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 366
    new-instance v1, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    iget-object v2, p0, Lcom/mtxny/ibms/Login_Activity;->popupStringList:Ljava/util/ArrayList;

    invoke-direct {v1, p0, v2}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    iput-object v1, p0, Lcom/mtxny/ibms/Login_Activity;->mPopupAdapter:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    .line 367
    new-instance v2, Lcom/mtxny/ibms/Login_Activity$14;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/Login_Activity$14;-><init>(Lcom/mtxny/ibms/Login_Activity;)V

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->setDismissListener(Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDismissListener;)V

    .line 374
    iget-object v1, p0, Lcom/mtxny/ibms/Login_Activity;->mPopupAdapter:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    new-instance v2, Lcom/mtxny/ibms/Login_Activity$15;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/Login_Activity$15;-><init>(Lcom/mtxny/ibms/Login_Activity;)V

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->setDelitemListener(Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDelitemListener;)V

    const v1, 0x7f0901c4

    .line 386
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    iput-object v1, p0, Lcom/mtxny/ibms/Login_Activity;->popupListView:Landroid/widget/ListView;

    .line 387
    iget-object v2, p0, Lcom/mtxny/ibms/Login_Activity;->mPopupAdapter:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 388
    iget-object v1, p0, Lcom/mtxny/ibms/Login_Activity;->popupListView:Landroid/widget/ListView;

    new-instance v2, Lcom/mtxny/ibms/Login_Activity$16;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/Login_Activity$16;-><init>(Lcom/mtxny/ibms/Login_Activity;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 405
    invoke-static {p0}, Lcom/mtxny/ibms/util/CommonUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result v1

    const/16 v2, 0x3c

    invoke-static {v2, p0}, Lcom/mtxny/ibms/util/CommonUtils;->dp2px(ILandroid/content/Context;)I

    move-result v2

    sub-int/2addr v1, v2

    .line 415
    new-instance v2, Landroid/widget/PopupWindow;

    const/4 v3, 0x1

    const/4 v4, -0x2

    invoke-direct {v2, v0, v1, v4, v3}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    iput-object v2, p0, Lcom/mtxny/ibms/Login_Activity;->mPopupWindow:Landroid/widget/PopupWindow;

    .line 417
    invoke-virtual {v2, v3}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 418
    iget-object v1, p0, Lcom/mtxny/ibms/Login_Activity;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v1, v0}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 419
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    return-void
.end method

.method private initPopupWindowData()V
    .locals 3

    const-string v0, "usermap"

    .line 424
    invoke-static {v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->getMap(Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v0

    .line 425
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 427
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 428
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 429
    iget-object v2, p0, Lcom/mtxny/ibms/Login_Activity;->popupStringList:Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public getLoginType()V
    .locals 3

    .line 713
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 715
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 716
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 718
    new-instance v1, Lcom/mtxny/ibms/Login_Activity$18;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/Login_Activity$18;-><init>(Lcom/mtxny/ibms/Login_Activity;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/device/getLoginType"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public gotoScan()V
    .locals 4

    .line 704
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/mtxny/ibms/Login_Activity;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/mtxny/ibms/zxingnew/ScanActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 705
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "type"

    const-string v3, "login"

    .line 706
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 707
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 708
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Login_Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 610
    invoke-virtual {p0}, Lcom/mtxny/ibms/Login_Activity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 103
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    .line 106
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->isLogined()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 107
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/mtxny/ibms/HomeBottom;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 108
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Login_Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_0
    const p1, 0x7f0c0065

    .line 112
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Login_Activity;->setContentView(I)V

    .line 114
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 115
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->isRegistered(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 116
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 117
    :cond_1
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/Login_Activity;->addActivity(Landroid/app/Activity;)V

    const/4 p1, 0x0

    const-string v0, "rememberPwd"

    .line 122
    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->getBoolean(Ljava/lang/String;Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const v1, 0x7f0901c2

    const/4 v2, 0x1

    if-eqz v0, :cond_5

    const-string v0, "account"

    const-string v3, ""

    .line 124
    invoke-static {v0, v3}, Lcom/mtxny/ibms/util/PreferenceUtil;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 125
    iget-object v4, p0, Lcom/mtxny/ibms/Login_Activity;->account_number:Landroid/widget/EditText;

    invoke-static {v0, v3}, Lcom/mtxny/ibms/util/PreferenceUtil;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    const-string v0, "password"

    .line 127
    invoke-static {v0, v3}, Lcom/mtxny/ibms/util/PreferenceUtil;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 128
    iget-object v4, p0, Lcom/mtxny/ibms/Login_Activity;->password_et:Landroid/widget/EditText;

    invoke-static {v0, v3}, Lcom/mtxny/ibms/util/PreferenceUtil;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 152
    :cond_3
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity;->account_number:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity;->password_et:Landroid/widget/EditText;

    .line 153
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 154
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v3, 0x7f08015f

    invoke-virtual {v0, v3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 156
    :cond_4
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity;->ck_remember_pwd:Landroid/widget/CheckBox;

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_0

    .line 158
    :cond_5
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity;->ck_remember_pwd:Landroid/widget/CheckBox;

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 161
    :goto_0
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity;->ck_remember_pwd:Landroid/widget/CheckBox;

    new-instance v3, Lcom/mtxny/ibms/Login_Activity$1;

    invoke-direct {v3, p0}, Lcom/mtxny/ibms/Login_Activity$1;-><init>(Lcom/mtxny/ibms/Login_Activity;)V

    invoke-virtual {v0, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v0, 0x7f090150

    .line 172
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 173
    new-instance v3, Lcom/mtxny/ibms/Login_Activity$2;

    invoke-direct {v3, p0, v0}, Lcom/mtxny/ibms/Login_Activity$2;-><init>(Lcom/mtxny/ibms/Login_Activity;Landroid/widget/ImageView;)V

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 191
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->isZH_CN()Z

    move-result v3

    if-eqz v3, :cond_6

    const v3, 0x7f0800c1

    .line 192
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    :cond_6
    const v3, 0x7f0800c2

    .line 194
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 198
    :goto_1
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity;->btn_share:Landroid/widget/Button;

    new-instance v3, Lcom/mtxny/ibms/Login_Activity$3;

    invoke-direct {v3, p0}, Lcom/mtxny/ibms/Login_Activity$3;-><init>(Lcom/mtxny/ibms/Login_Activity;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090299

    .line 205
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 206
    new-instance v3, Lcom/mtxny/ibms/Login_Activity$4;

    invoke-direct {v3, p0}, Lcom/mtxny/ibms/Login_Activity$4;-><init>(Lcom/mtxny/ibms/Login_Activity;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09029a

    .line 216
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 217
    new-instance v3, Lcom/mtxny/ibms/Login_Activity$5;

    invoke-direct {v3, p0}, Lcom/mtxny/ibms/Login_Activity$5;-><init>(Lcom/mtxny/ibms/Login_Activity;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090142

    .line 227
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 228
    new-instance v3, Lcom/mtxny/ibms/Login_Activity$6;

    invoke-direct {v3, p0}, Lcom/mtxny/ibms/Login_Activity$6;-><init>(Lcom/mtxny/ibms/Login_Activity;)V

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090177

    .line 237
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 238
    new-instance v3, Lcom/mtxny/ibms/Login_Activity$7;

    invoke-direct {v3, p0}, Lcom/mtxny/ibms/Login_Activity$7;-><init>(Lcom/mtxny/ibms/Login_Activity;)V

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09034d

    .line 255
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v3, 0x7f0f02e8

    .line 256
    invoke-virtual {p0, v3}, Lcom/mtxny/ibms/Login_Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    .line 257
    invoke-virtual {p0}, Lcom/mtxny/ibms/Login_Activity;->getBaseContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/mtxny/ibms/util/CommonUtils;->getVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, p1

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 258
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0901fe

    .line 260
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    const v4, 0x7f090148

    .line 261
    invoke-virtual {p0, v4}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 262
    new-instance v5, Lcom/mtxny/ibms/Login_Activity$8;

    invoke-direct {v5, p0, v3, v4}, Lcom/mtxny/ibms/Login_Activity$8;-><init>(Lcom/mtxny/ibms/Login_Activity;Landroid/widget/EditText;Landroid/widget/ImageView;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v4, 0x7f090143

    .line 281
    invoke-virtual {p0, v4}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 282
    new-instance v5, Lcom/mtxny/ibms/Login_Activity$9;

    invoke-direct {v5, p0, v3}, Lcom/mtxny/ibms/Login_Activity$9;-><init>(Lcom/mtxny/ibms/Login_Activity;Landroid/widget/EditText;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f09011a

    .line 289
    invoke-virtual {p0, v3}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 290
    new-instance v4, Lcom/mtxny/ibms/Login_Activity$10;

    invoke-direct {v4, p0}, Lcom/mtxny/ibms/Login_Activity$10;-><init>(Lcom/mtxny/ibms/Login_Activity;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 299
    iget-object v3, p0, Lcom/mtxny/ibms/Login_Activity;->btn_share:Landroid/widget/Button;

    invoke-virtual {v3}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    const v3, 0x7f090048

    .line 300
    invoke-virtual {p0, v3}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    .line 301
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 302
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 305
    new-instance v5, Lcom/mtxny/ibms/Login_Activity$CheckEditForButton;

    invoke-direct {v5, p0, v4}, Lcom/mtxny/ibms/Login_Activity$CheckEditForButton;-><init>(Lcom/mtxny/ibms/Login_Activity;Landroid/widget/TextView;)V

    const/4 v6, 0x2

    new-array v6, v6, [Landroid/widget/EditText;

    aput-object v3, v6, p1

    aput-object v0, v6, v2

    .line 308
    invoke-virtual {v5, v6}, Lcom/mtxny/ibms/Login_Activity$CheckEditForButton;->addEditText([Landroid/widget/EditText;)V

    .line 311
    new-instance p1, Lcom/mtxny/ibms/Login_Activity$11;

    invoke-direct {p1, p0, v4}, Lcom/mtxny/ibms/Login_Activity$11;-><init>(Lcom/mtxny/ibms/Login_Activity;Landroid/widget/TextView;)V

    invoke-virtual {v5, p1}, Lcom/mtxny/ibms/Login_Activity$CheckEditForButton;->setListener(Lcom/mtxny/ibms/Login_Activity$EditTextChangeListener;)V

    .line 326
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 327
    new-instance v0, Lcom/mtxny/ibms/Login_Activity$12;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Login_Activity$12;-><init>(Lcom/mtxny/ibms/Login_Activity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 336
    invoke-direct {p0}, Lcom/mtxny/ibms/Login_Activity;->initPopupWindowData()V

    .line 337
    invoke-direct {p0}, Lcom/mtxny/ibms/Login_Activity;->initPopupWindow()V

    .line 338
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity;->iv_more:Landroid/widget/ImageView;

    new-instance v0, Lcom/mtxny/ibms/Login_Activity$13;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Login_Activity$13;-><init>(Lcom/mtxny/ibms/Login_Activity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 684
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onDestroy()V

    .line 685
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public onReceiveSynStatusEvent(Lcom/mtxny/ibms/bean/ScanResultBean;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    if-eqz p1, :cond_1

    .line 691
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ScanResultBean;->getType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    .line 692
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ScanResultBean;->getResult()Ljava/lang/String;

    move-result-object p1

    .line 693
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xc

    if-ne v0, v1, :cond_0

    .line 694
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity;->account_number:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 695
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity;->account_number:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    goto :goto_0

    :cond_0
    const p1, 0x7f0f02da

    .line 697
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Login_Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public show()V
    .locals 7

    .line 449
    invoke-virtual {p0}, Lcom/mtxny/ibms/Login_Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0066

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 451
    new-instance v1, Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    invoke-direct {v1, p0}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;-><init>(Landroid/content/Context;)V

    .line 452
    invoke-virtual {v1, v0}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->setContentView(Landroid/view/View;)V

    .line 455
    invoke-virtual {v1}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>()V

    invoke-virtual {v2, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 458
    invoke-virtual {v1}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->show()V

    const v2, 0x7f09035b

    .line 460
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f09035c

    .line 461
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const v4, 0x7f09035d

    .line 462
    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    const v5, 0x7f09035e

    .line 463
    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    const v6, 0x7f09035f

    .line 464
    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 465
    new-instance v6, Lcom/mtxny/ibms/Login_Activity$MineOnClick;

    invoke-direct {v6, p0, v1}, Lcom/mtxny/ibms/Login_Activity$MineOnClick;-><init>(Lcom/mtxny/ibms/Login_Activity;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 466
    new-instance v2, Lcom/mtxny/ibms/Login_Activity$MineOnClick;

    invoke-direct {v2, p0, v1}, Lcom/mtxny/ibms/Login_Activity$MineOnClick;-><init>(Lcom/mtxny/ibms/Login_Activity;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 467
    new-instance v2, Lcom/mtxny/ibms/Login_Activity$MineOnClick;

    invoke-direct {v2, p0, v1}, Lcom/mtxny/ibms/Login_Activity$MineOnClick;-><init>(Lcom/mtxny/ibms/Login_Activity;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 468
    new-instance v2, Lcom/mtxny/ibms/Login_Activity$MineOnClick;

    invoke-direct {v2, p0, v1}, Lcom/mtxny/ibms/Login_Activity$MineOnClick;-><init>(Lcom/mtxny/ibms/Login_Activity;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 469
    new-instance v2, Lcom/mtxny/ibms/Login_Activity$MineOnClick;

    invoke-direct {v2, p0, v1}, Lcom/mtxny/ibms/Login_Activity$MineOnClick;-><init>(Lcom/mtxny/ibms/Login_Activity;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
