.class public Lcom/mtxny/ibms/Forget_password;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "Forget_password.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/Forget_password$EditTextChangeListener;,
        Lcom/mtxny/ibms/Forget_password$CheckEditForButton;,
        Lcom/mtxny/ibms/Forget_password$MineOnClick;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String;


# instance fields
.field accountET:Landroid/widget/EditText;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09011b
    .end annotation
.end field

.field imgCodeET:Landroid/widget/EditText;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09011d
    .end annotation
.end field

.field ivShowCode:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090182
    .end annotation
.end field

.field private mCountDownSubscription:Lrx/Subscription;

.field private mloginID:I

.field password1:Landroid/widget/EditText;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09011f
    .end annotation
.end field

.field password2:Landroid/widget/EditText;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090120
    .end annotation
.end field

.field phoneET:Landroid/widget/EditText;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09011c
    .end annotation
.end field

.field platformBtn:Landroid/widget/Button;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0900ba
    .end annotation
.end field

.field sendSmsTV:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0901d1
    .end annotation
.end field

.field smsCodeET:Landroid/widget/EditText;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09011e
    .end annotation
.end field

.field tvImgCode:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09032d
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 70
    const-class v0, Lcom/mtxny/ibms/Forget_password;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mtxny/ibms/Forget_password;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    const/4 v0, -0x1

    .line 72
    iput v0, p0, Lcom/mtxny/ibms/Forget_password;->mloginID:I

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/Forget_password;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/mtxny/ibms/Forget_password;->getImgCode()V

    return-void
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/Forget_password;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/mtxny/ibms/Forget_password;->postForgetPwd()V

    return-void
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/Forget_password;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/mtxny/ibms/Forget_password;->getMsgCode()V

    return-void
.end method

.method static synthetic access$302(Lcom/mtxny/ibms/Forget_password;I)I
    .locals 0

    .line 46
    iput p1, p0, Lcom/mtxny/ibms/Forget_password;->mloginID:I

    return p1
.end method

.method static synthetic access$400(Lcom/mtxny/ibms/Forget_password;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/mtxny/ibms/Forget_password;->countAuthCode()V

    return-void
.end method

.method static synthetic access$500(Lcom/mtxny/ibms/Forget_password;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/mtxny/ibms/Forget_password;->cancelCountDownGetMsgCode()V

    return-void
.end method

.method private cancelCountDownGetMsgCode()V
    .locals 2

    .line 626
    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password;->mCountDownSubscription:Lrx/Subscription;

    if-eqz v0, :cond_1

    .line 627
    invoke-interface {v0}, Lrx/Subscription;->isUnsubscribed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 628
    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password;->mCountDownSubscription:Lrx/Subscription;

    invoke-interface {v0}, Lrx/Subscription;->unsubscribe()V

    :cond_0
    const/4 v0, 0x0

    .line 630
    iput-object v0, p0, Lcom/mtxny/ibms/Forget_password;->mCountDownSubscription:Lrx/Subscription;

    .line 632
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password;->sendSmsTV:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 633
    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password;->sendSmsTV:Landroid/widget/TextView;

    const v1, 0x7f0f0081

    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Forget_password;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 634
    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password;->sendSmsTV:Landroid/widget/TextView;

    const v1, 0x7f08016a

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    return-void
.end method

.method private countAuthCode()V
    .locals 4

    .line 606
    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password;->sendSmsTV:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 607
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Lrx/android/schedulers/AndroidSchedulers;->mainThread()Lrx/Scheduler;

    move-result-object v1

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Lrx/Observable;->interval(JLjava/util/concurrent/TimeUnit;Lrx/Scheduler;)Lrx/Observable;

    move-result-object v0

    new-instance v1, Lcom/mtxny/ibms/Forget_password$16;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/Forget_password$16;-><init>(Lcom/mtxny/ibms/Forget_password;)V

    .line 608
    invoke-virtual {v0, v1}, Lrx/Observable;->subscribe(Lrx/functions/Action1;)Lrx/Subscription;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Forget_password;->mCountDownSubscription:Lrx/Subscription;

    return-void
.end method

.method private getImgCode()V
    .locals 3

    .line 578
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v0

    .line 579
    iget-object v1, p0, Lcom/mtxny/ibms/Forget_password;->phoneET:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "phone"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 580
    new-instance v1, Lcom/mtxny/ibms/Forget_password$15;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/Forget_password$15;-><init>(Lcom/mtxny/ibms/Forget_password;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/forgetPwd/getImgCode"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpGet(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private getMsgCode()V
    .locals 3

    const v0, 0x7f0f0249

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 546
    invoke-static {p0, v0, v1, v2}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V

    .line 548
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v0

    .line 549
    iget-object v1, p0, Lcom/mtxny/ibms/Forget_password;->phoneET:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "phone"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 550
    iget-object v1, p0, Lcom/mtxny/ibms/Forget_password;->imgCodeET:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "code"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 551
    iget-object v1, p0, Lcom/mtxny/ibms/Forget_password;->accountET:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "username"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 553
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 554
    iget-object v1, p0, Lcom/mtxny/ibms/Forget_password;->smsCodeET:Landroid/widget/EditText;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 555
    new-instance v1, Lcom/mtxny/ibms/Forget_password$14;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/Forget_password$14;-><init>(Lcom/mtxny/ibms/Forget_password;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/forgetPwd/sendForgetCode"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private postForgetPwd()V
    .locals 3

    const v0, 0x7f0f0249

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 640
    invoke-static {p0, v0, v1, v2}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V

    .line 642
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v0

    .line 644
    iget-object v1, p0, Lcom/mtxny/ibms/Forget_password;->phoneET:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "phone"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 645
    iget-object v1, p0, Lcom/mtxny/ibms/Forget_password;->accountET:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "username"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 646
    iget-object v1, p0, Lcom/mtxny/ibms/Forget_password;->smsCodeET:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "sms_code"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 647
    iget-object v1, p0, Lcom/mtxny/ibms/Forget_password;->password1:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "password"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 648
    iget-object v1, p0, Lcom/mtxny/ibms/Forget_password;->password2:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "repassword"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 649
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 651
    new-instance v1, Lcom/mtxny/ibms/Forget_password$17;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/Forget_password$17;-><init>(Lcom/mtxny/ibms/Forget_password;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/forgetPwd/forgetPwd"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 9

    .line 76
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0043

    .line 77
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Forget_password;->setContentView(I)V

    .line 79
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/Forget_password;->addActivity(Landroid/app/Activity;)V

    .line 80
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    const p1, 0x7f09009c

    .line 82
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 83
    new-instance v0, Lcom/mtxny/ibms/Forget_password$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Forget_password$1;-><init>(Lcom/mtxny/ibms/Forget_password;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090114

    .line 93
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/Forget_password$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Forget_password$2;-><init>(Lcom/mtxny/ibms/Forget_password;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900ba

    .line 101
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 102
    new-instance v1, Lcom/mtxny/ibms/Forget_password$3;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/Forget_password$3;-><init>(Lcom/mtxny/ibms/Forget_password;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090147

    .line 110
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 111
    new-instance v2, Lcom/mtxny/ibms/Forget_password$4;

    invoke-direct {v2, p0, v1}, Lcom/mtxny/ibms/Forget_password$4;-><init>(Lcom/mtxny/ibms/Forget_password;Landroid/widget/ImageView;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f09011f

    .line 131
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    .line 132
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 133
    new-instance v4, Lcom/mtxny/ibms/Forget_password$5;

    invoke-direct {v4, p0, v3, v1}, Lcom/mtxny/ibms/Forget_password$5;-><init>(Lcom/mtxny/ibms/Forget_password;Landroid/widget/EditText;Landroid/widget/ImageView;)V

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 152
    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password;->phoneET:Landroid/widget/EditText;

    new-instance v1, Lcom/mtxny/ibms/Forget_password$6;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/Forget_password$6;-><init>(Lcom/mtxny/ibms/Forget_password;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    const v0, 0x7f09013a

    .line 171
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 172
    new-instance v3, Lcom/mtxny/ibms/Forget_password$7;

    invoke-direct {v3, p0, v1}, Lcom/mtxny/ibms/Forget_password$7;-><init>(Lcom/mtxny/ibms/Forget_password;Landroid/widget/ImageView;)V

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f090120

    .line 192
    invoke-virtual {p0, v3}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    .line 193
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 194
    new-instance v5, Lcom/mtxny/ibms/Forget_password$8;

    invoke-direct {v5, p0, v4, v1}, Lcom/mtxny/ibms/Forget_password$8;-><init>(Lcom/mtxny/ibms/Forget_password;Landroid/widget/EditText;Landroid/widget/ImageView;)V

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 214
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 215
    invoke-virtual {p1}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    const p1, 0x7f09011b

    .line 216
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    const v0, 0x7f09011c

    .line 217
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    const v1, 0x7f09011d

    .line 218
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    const v4, 0x7f09011e

    .line 219
    invoke-virtual {p0, v4}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    .line 220
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    .line 221
    invoke-virtual {p0, v3}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    const v5, 0x7f09027b

    .line 224
    invoke-virtual {p0, v5}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 228
    new-instance v6, Lcom/mtxny/ibms/Forget_password$CheckEditForButton;

    invoke-direct {v6, p0, v5}, Lcom/mtxny/ibms/Forget_password$CheckEditForButton;-><init>(Lcom/mtxny/ibms/Forget_password;Landroid/widget/TextView;)V

    const/4 v7, 0x6

    new-array v7, v7, [Landroid/widget/EditText;

    const/4 v8, 0x0

    aput-object p1, v7, v8

    const/4 p1, 0x1

    aput-object v0, v7, p1

    const/4 p1, 0x2

    aput-object v1, v7, p1

    const/4 p1, 0x3

    aput-object v4, v7, p1

    const/4 p1, 0x4

    aput-object v2, v7, p1

    const/4 p1, 0x5

    aput-object v3, v7, p1

    .line 231
    invoke-virtual {v6, v7}, Lcom/mtxny/ibms/Forget_password$CheckEditForButton;->addEditText([Landroid/widget/EditText;)V

    .line 234
    new-instance p1, Lcom/mtxny/ibms/Forget_password$9;

    invoke-direct {p1, p0, v5}, Lcom/mtxny/ibms/Forget_password$9;-><init>(Lcom/mtxny/ibms/Forget_password;Landroid/widget/TextView;)V

    invoke-virtual {v6, p1}, Lcom/mtxny/ibms/Forget_password$CheckEditForButton;->setListener(Lcom/mtxny/ibms/Forget_password$EditTextChangeListener;)V

    .line 250
    new-instance p1, Lcom/mtxny/ibms/Forget_password$10;

    invoke-direct {p1, p0, v5, v2, v3}, Lcom/mtxny/ibms/Forget_password$10;-><init>(Lcom/mtxny/ibms/Forget_password;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0901d1

    .line 321
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 322
    new-instance v0, Lcom/mtxny/ibms/Forget_password$11;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Forget_password$11;-><init>(Lcom/mtxny/ibms/Forget_password;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090182

    .line 350
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 351
    new-instance v0, Lcom/mtxny/ibms/Forget_password$12;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Forget_password$12;-><init>(Lcom/mtxny/ibms/Forget_password;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 362
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password;->tvImgCode:Landroid/widget/TextView;

    new-instance v0, Lcom/mtxny/ibms/Forget_password$13;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Forget_password$13;-><init>(Lcom/mtxny/ibms/Forget_password;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public show()V
    .locals 7

    .line 379
    invoke-virtual {p0}, Lcom/mtxny/ibms/Forget_password;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0066

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 381
    new-instance v1, Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    invoke-direct {v1, p0}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;-><init>(Landroid/content/Context;)V

    .line 382
    invoke-virtual {v1, v0}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->setContentView(Landroid/view/View;)V

    .line 386
    invoke-virtual {v1}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>()V

    invoke-virtual {v2, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 389
    invoke-virtual {v1}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->show()V

    const v2, 0x7f09035b

    .line 391
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f09035c

    .line 392
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const v4, 0x7f09035d

    .line 393
    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    const v5, 0x7f09035e

    .line 394
    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    const v6, 0x7f09035f

    .line 395
    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/16 v6, 0x8

    .line 397
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 398
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 400
    new-instance v0, Lcom/mtxny/ibms/Forget_password$MineOnClick;

    invoke-direct {v0, p0, v1}, Lcom/mtxny/ibms/Forget_password$MineOnClick;-><init>(Lcom/mtxny/ibms/Forget_password;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 401
    new-instance v0, Lcom/mtxny/ibms/Forget_password$MineOnClick;

    invoke-direct {v0, p0, v1}, Lcom/mtxny/ibms/Forget_password$MineOnClick;-><init>(Lcom/mtxny/ibms/Forget_password;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 402
    new-instance v0, Lcom/mtxny/ibms/Forget_password$MineOnClick;

    invoke-direct {v0, p0, v1}, Lcom/mtxny/ibms/Forget_password$MineOnClick;-><init>(Lcom/mtxny/ibms/Forget_password;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
