.class public Lcom/mtxny/ibms/HomeBottomFragment5;
.super Lcom/mtxny/ibms/PictureSelectorFragment;
.source "HomeBottomFragment5.java"


# instance fields
.field public ignore:Z

.field imageView:Landroid/widget/ImageView;

.field rl_bindPhone:Landroid/widget/RelativeLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090231
    .end annotation
.end field

.field secureSet:Landroid/widget/RelativeLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090254
    .end annotation
.end field

.field tvPhone:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09032e
    .end annotation
.end field

.field tvVersion:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090336
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;-><init>()V

    const/4 v0, 0x0

    .line 50
    iput-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment5;->ignore:Z

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/HomeBottomFragment5;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getAppVersion()V

    return-void
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/HomeBottomFragment5;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->postPushUnbind()V

    return-void
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/HomeBottomFragment5;Lcom/mtxny/ibms/bean/VersionBean;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment5;->download(Lcom/mtxny/ibms/bean/VersionBean;)V

    return-void
.end method

.method private download(Lcom/mtxny/ibms/bean/VersionBean;)V
    .locals 4

    const v0, 0x7f0f0039

    .line 316
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 317
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/VersionBean;->getData()Lcom/mtxny/ibms/bean/VersionBean$DataBean;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->getVersion()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0f0030

    .line 318
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment5;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f0f0038

    .line 319
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/HomeBottomFragment5;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 320
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/VersionBean;->getData()Lcom/mtxny/ibms/bean/VersionBean$DataBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->getAndroid()Ljava/lang/String;

    move-result-object p1

    .line 321
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-static {v3, p1, v1, v0, v2}, Lcom/mtxny/ibms/appupdate/AppInnerDownLoder;->downLoadApk(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private getAppVersion()V
    .locals 4

    .line 251
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f0f0249

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V

    .line 253
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 254
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 255
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment5$15;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment5$15;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/common/getAppVersion"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private postPushUnbind()V
    .locals 3

    .line 327
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 328
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 329
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 330
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment5$16;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment5$16;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/push/unbind"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method


# virtual methods
.method public initEvents()V
    .locals 2

    .line 229
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment5;->imageView:Landroid/widget/ImageView;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment5$13;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment5$13;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 238
    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment5$14;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment5$14;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V

    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/HomeBottomFragment5;->setOnPictureSelectedListener(Lcom/mtxny/ibms/PictureSelectorFragment$OnPictureSelectedListener;)V

    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 4

    .line 69
    invoke-super {p0, p1}, Lcom/mtxny/ibms/PictureSelectorFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 71
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f0901c7

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment5;->imageView:Landroid/widget/ImageView;

    const v0, 0x7f08012d

    .line 72
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    const-string p1, "key_user_account"

    const-string v0, ""

    .line 74
    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 75
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment5;->tvPhone:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 77
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f090336

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment5;->tvVersion:Landroid/widget/TextView;

    .line 78
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f090091

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 82
    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment5$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment5$1;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string p1, "key_login_identity"

    const/4 v0, 0x0

    .line 91
    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "key_login_company_id"

    .line 92
    invoke-static {v2, v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x2

    if-ne v1, v3, :cond_0

    const/4 v1, 0x1

    if-eq v2, v1, :cond_0

    .line 94
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment5;->secureSet:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 98
    :cond_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v2, 0x7f0901aa

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment5$2;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/HomeBottomFragment5$2;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v2, 0x7f09022e

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment5$3;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/HomeBottomFragment5$3;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment5;->rl_bindPhone:Landroid/widget/RelativeLayout;

    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment5$4;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/HomeBottomFragment5$4;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment5;->secureSet:Landroid/widget/RelativeLayout;

    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment5$5;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/HomeBottomFragment5$5;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result p1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_2

    .line 146
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment5;->rl_bindPhone:Landroid/widget/RelativeLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 149
    :cond_2
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f0901a8

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment5$6;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment5$6;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 159
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f0901a9

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment5$7;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment5$7;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 169
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f09022d

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment5$8;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment5$8;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 177
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f09022b

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment5$9;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment5$9;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 189
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f090230

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment5$10;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment5$10;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 199
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f09022f

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment5$11;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment5$11;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 211
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f09028d

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 212
    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment5$12;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment5$12;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 220
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->initEvents()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 54
    invoke-super {p0, p1}, Lcom/mtxny/ibms/PictureSelectorFragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    const p2, 0x7f0c004b

    const/4 p3, 0x0

    .line 60
    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 61
    invoke-static {p0, p1}, Lbutterknife/ButterKnife;->bind(Ljava/lang/Object;Landroid/view/View;)Lbutterknife/Unbinder;

    .line 62
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-static {p2}, Lcom/mtxny/ibms/util/CommonUtils;->switchLanguage(Landroid/content/Context;)V

    return-object p1
.end method
