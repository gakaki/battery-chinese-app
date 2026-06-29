.class public Lcom/mtxny/ibms/NotificationSettings;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "NotificationSettings.java"


# instance fields
.field private pushSwitchBean:Lcom/mtxny/ibms/bean/PushSwitchBean;

.field tvNotificationsettings:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0901e7
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/NotificationSettings;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/mtxny/ibms/NotificationSettings;->setPushSwitch()V

    return-void
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/NotificationSettings;Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/NotificationSettings;->setPushStatus(Ljava/lang/String;)V

    return-void
.end method

.method private getPushSwitch()V
    .locals 3

    .line 75
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 76
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 77
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    new-instance v1, Lcom/mtxny/ibms/NotificationSettings$4;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/NotificationSettings$4;-><init>(Lcom/mtxny/ibms/NotificationSettings;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/user/getPushSwitch"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private setPushStatus(Ljava/lang/String;)V
    .locals 1

    .line 92
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 94
    :try_start_0
    const-class v0, Lcom/mtxny/ibms/bean/PushSwitchBean;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/PushSwitchBean;

    iput-object p1, p0, Lcom/mtxny/ibms/NotificationSettings;->pushSwitchBean:Lcom/mtxny/ibms/bean/PushSwitchBean;

    if-nez p1, :cond_0

    const p1, 0x7f0f0243

    .line 96
    invoke-static {p0, p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void

    .line 99
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/PushSwitchBean;->getResult()Ljava/lang/String;

    move-result-object p1

    const-string v0, "1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 100
    iget-object p1, p0, Lcom/mtxny/ibms/NotificationSettings;->tvNotificationsettings:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/mtxny/ibms/NotificationSettings;->pushSwitchBean:Lcom/mtxny/ibms/bean/PushSwitchBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/PushSwitchBean;->getData()Lcom/mtxny/ibms/bean/PushSwitchBean$DataBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/PushSwitchBean$DataBean;->getPush_switch()I

    move-result v0

    if-nez v0, :cond_1

    const v0, 0x7f0800f6

    goto :goto_0

    :cond_1
    const v0, 0x7f0800f8

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_1

    .line 103
    :cond_2
    iget-object p1, p0, Lcom/mtxny/ibms/NotificationSettings;->pushSwitchBean:Lcom/mtxny/ibms/bean/PushSwitchBean;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/PushSwitchBean;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 106
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method private setPushSwitch()V
    .locals 4

    .line 113
    iget-object v0, p0, Lcom/mtxny/ibms/NotificationSettings;->pushSwitchBean:Lcom/mtxny/ibms/bean/PushSwitchBean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/PushSwitchBean;->getData()Lcom/mtxny/ibms/bean/PushSwitchBean$DataBean;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 114
    iget-object v0, p0, Lcom/mtxny/ibms/NotificationSettings;->pushSwitchBean:Lcom/mtxny/ibms/bean/PushSwitchBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/PushSwitchBean;->getData()Lcom/mtxny/ibms/bean/PushSwitchBean$DataBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/PushSwitchBean$DataBean;->getPush_switch()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 115
    :goto_0
    iget-object v0, p0, Lcom/mtxny/ibms/NotificationSettings;->pushSwitchBean:Lcom/mtxny/ibms/bean/PushSwitchBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/PushSwitchBean;->getData()Lcom/mtxny/ibms/bean/PushSwitchBean$DataBean;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/bean/PushSwitchBean$DataBean;->setPush_switch(I)V

    :cond_1
    const v0, 0x7f0f0249

    const/4 v3, 0x0

    .line 117
    invoke-static {p0, v0, v1, v3}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V

    .line 119
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 120
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "push_switch"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 122
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "token"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    new-instance v1, Lcom/mtxny/ibms/NotificationSettings$5;

    invoke-direct {v1, p0, v2}, Lcom/mtxny/ibms/NotificationSettings$5;-><init>(Lcom/mtxny/ibms/NotificationSettings;I)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/user/setPushSwitch"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 38
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c007c

    .line 39
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/NotificationSettings;->setContentView(I)V

    .line 40
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/NotificationSettings;->addActivity(Landroid/app/Activity;)V

    .line 41
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    const p1, 0x7f0901e7

    .line 43
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/NotificationSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 45
    new-instance v0, Lcom/mtxny/ibms/NotificationSettings$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/NotificationSettings$1;-><init>(Lcom/mtxny/ibms/NotificationSettings;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090114

    .line 51
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/NotificationSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/NotificationSettings$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/NotificationSettings$2;-><init>(Lcom/mtxny/ibms/NotificationSettings;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900a0

    .line 58
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/NotificationSettings;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 59
    new-instance v0, Lcom/mtxny/ibms/NotificationSettings$3;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/NotificationSettings$3;-><init>(Lcom/mtxny/ibms/NotificationSettings;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 69
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onResume()V

    .line 70
    invoke-direct {p0}, Lcom/mtxny/ibms/NotificationSettings;->getPushSwitch()V

    return-void
.end method
