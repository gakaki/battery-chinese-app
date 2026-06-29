.class public Lcom/mtxny/ibms/SplashActivity;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "SplashActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    return-void
.end method


# virtual methods
.method public getLoginType()V
    .locals 3

    .line 111
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 113
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 114
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    new-instance v1, Lcom/mtxny/ibms/SplashActivity$1;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/SplashActivity$1;-><init>(Lcom/mtxny/ibms/SplashActivity;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/device/getLoginType"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 52
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c001d

    .line 54
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/SplashActivity;->setContentView(I)V

    .line 55
    invoke-static {p0}, Lcom/mtxny/ibms/util/StatusBarUtil;->immersive(Landroid/app/Activity;)V

    .line 56
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 57
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/SplashActivity;->addActivity(Landroid/app/Activity;)V

    .line 58
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    const p1, 0x7f090162

    .line 60
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/SplashActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 61
    invoke-static {p0}, Lcom/mtxny/ibms/util/CommonUtils;->getScreenHeight(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p0}, Lcom/mtxny/ibms/util/CommonUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3c23d70a    # 0.01f

    add-float/2addr v1, v2

    div-float/2addr v0, v1

    float-to-double v0, v0

    const-wide v2, 0x3ffccccccccccccdL    # 1.8

    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    const v0, 0x7f08008b

    goto :goto_0

    :cond_0
    const v0, 0x7f08008c

    .line 62
    :goto_0
    invoke-static {p1, v0}, Lcom/mtxny/ibms/image/ViewAdapter;->setImageResId(Landroid/widget/ImageView;I)V

    .line 69
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->isLogined()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 70
    invoke-virtual {p0}, Lcom/mtxny/ibms/SplashActivity;->getLoginType()V

    goto :goto_1

    .line 80
    :cond_1
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/mtxny/ibms/Login_Activity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 81
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/SplashActivity;->startActivity(Landroid/content/Intent;)V

    .line 82
    invoke-virtual {p0}, Lcom/mtxny/ibms/SplashActivity;->finish()V

    :goto_1
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 91
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onDestroy()V

    .line 92
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public onReceiveSynStatusEvent(Lcom/mtxny/ibms/bean/BaseResponse;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "============"

    const-string v1, "\u7edf\u4e00\u5904\u7406-200 sid\u5931\u6548\u8df3\u8f6c\u767b\u5f55"

    .line 98
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 100
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/BaseResponse;->getCode()Ljava/lang/String;

    move-result-object p1

    const-string v0, "-200"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 101
    sget-object p1, Lcom/mtxny/ibms/BaseApplication;->instance:Lcom/mtxny/ibms/BaseApplication;

    invoke-virtual {p1}, Lcom/mtxny/ibms/BaseApplication;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0f024c

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    .line 102
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->postPushUnbind()V

    .line 103
    invoke-static {p0}, Lcom/mtxny/ibms/util/CommonUtils;->logoutToLogin(Landroid/content/Context;)V

    .line 104
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
