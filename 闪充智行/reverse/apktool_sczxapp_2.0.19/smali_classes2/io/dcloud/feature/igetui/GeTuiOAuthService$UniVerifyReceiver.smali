.class Lio/dcloud/feature/igetui/GeTuiOAuthService$UniVerifyReceiver;
.super Landroid/content/BroadcastReceiver;
.source "GeTuiOAuthService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/igetui/GeTuiOAuthService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "UniVerifyReceiver"
.end annotation


# instance fields
.field private final mServiceWeakRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lio/dcloud/feature/igetui/GeTuiOAuthService;",
            ">;"
        }
    .end annotation
.end field

.field private final mWebViewWeakRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lio/dcloud/common/DHInterface/IWebview;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lio/dcloud/common/DHInterface/IWebview;Lio/dcloud/feature/igetui/GeTuiOAuthService;)V
    .locals 1

    .line 522
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 523
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService$UniVerifyReceiver;->mWebViewWeakRef:Ljava/lang/ref/WeakReference;

    .line 524
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService$UniVerifyReceiver;->mServiceWeakRef:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 7

    if-eqz p2, :cond_7

    .line 529
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 530
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 531
    iget-object v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService$UniVerifyReceiver;->mWebViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lio/dcloud/common/DHInterface/IWebview;

    .line 532
    iget-object v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService$UniVerifyReceiver;->mServiceWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/dcloud/feature/igetui/GeTuiOAuthService;

    .line 533
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const-string v3, "3rd_party_login_click"

    const/4 v4, 0x0

    const/4 v5, -0x1

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string/jumbo v2, "user_cancelled"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v5, 0x4

    goto :goto_0

    :sswitch_1
    const-string v2, "other_login_click"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v5, 0x3

    goto :goto_0

    :sswitch_2
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v5, 0x2

    goto :goto_0

    :sswitch_3
    const-string v2, "login_result"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v5, 0x1

    goto :goto_0

    :sswitch_4
    const-string v2, "login_page_closed"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v5, 0x0

    :goto_0
    packed-switch v5, :pswitch_data_0

    goto/16 :goto_1

    .line 547
    :pswitch_0
    new-instance p1, Lio/dcloud/feature/igetui/CodeResult;

    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object p2

    invoke-virtual {p2}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object p2

    sget v1, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_error_msg_by_user_close:I

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/16 v1, 0x7533

    invoke-direct {p1, v1, p2}, Lio/dcloud/feature/igetui/CodeResult;-><init>(ILjava/lang/String;)V

    invoke-virtual {p1, v0}, Lio/dcloud/feature/igetui/CodeResult;->obtainErrorJSONObject(Lio/dcloud/feature/igetui/GeTuiOAuthService;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v0, p1, v4}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->onLoginFinished(Lorg/json/JSONObject;Z)V

    return-void

    .line 550
    :pswitch_1
    new-instance p1, Lio/dcloud/feature/igetui/CodeResult;

    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object p2

    invoke-virtual {p2}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object p2

    sget v1, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_error_msg_by_other_login:I

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/16 v1, 0x7532

    invoke-direct {p1, v1, p2}, Lio/dcloud/feature/igetui/CodeResult;-><init>(ILjava/lang/String;)V

    invoke-virtual {p1, v0}, Lio/dcloud/feature/igetui/CodeResult;->obtainErrorJSONObject(Lio/dcloud/feature/igetui/GeTuiOAuthService;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v0, p1, v4}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->onLoginFinished(Lorg/json/JSONObject;Z)V

    return-void

    .line 535
    :pswitch_2
    invoke-virtual {p2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 536
    sget v4, Lio/dcloud/common/util/JSUtil;->OK:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-string v3, ""

    invoke-static/range {v1 .. v6}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    return-void

    .line 539
    :pswitch_3
    const-string p1, "gy_response"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/g/gysdk/GYResponse;

    .line 540
    invoke-virtual {p1}, Lcom/g/gysdk/GYResponse;->isSuccess()Z

    move-result p2

    if-eqz p2, :cond_6

    .line 541
    invoke-static {v0, p1}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->access$600(Lio/dcloud/feature/igetui/GeTuiOAuthService;Lcom/g/gysdk/GYResponse;)V

    return-void

    .line 543
    :cond_6
    new-instance p2, Lio/dcloud/feature/igetui/CodeResult;

    iget-object v1, v0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->appId:Ljava/lang/String;

    invoke-direct {p2, v1, p1}, Lio/dcloud/feature/igetui/CodeResult;-><init>(Ljava/lang/String;Lcom/g/gysdk/GYResponse;)V

    invoke-virtual {p2, v0}, Lio/dcloud/feature/igetui/CodeResult;->obtainErrorJSONObject(Lio/dcloud/feature/igetui/GeTuiOAuthService;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v0, p1, v4}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->onLoginFinished(Lorg/json/JSONObject;Z)V

    return-void

    .line 553
    :pswitch_4
    invoke-static {v0}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->access$800(Lio/dcloud/feature/igetui/GeTuiOAuthService;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object p1

    invoke-static {v0}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->access$700(Lio/dcloud/feature/igetui/GeTuiOAuthService;)Landroid/content/BroadcastReceiver;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 p1, 0x0

    .line 555
    invoke-static {v0, p1}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->access$902(Lio/dcloud/feature/igetui/GeTuiOAuthService;Lio/dcloud/common/DHInterface/IWebview;)Lio/dcloud/common/DHInterface/IWebview;

    .line 556
    invoke-static {v0, p1}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->access$1002(Lio/dcloud/feature/igetui/GeTuiOAuthService;Ljava/lang/String;)Ljava/lang/String;

    :cond_7
    :goto_1
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x5fd73aba -> :sswitch_4
        -0xbc7a24d -> :sswitch_3
        0x8c7ed3f -> :sswitch_2
        0x408fea83 -> :sswitch_1
        0x79d00ddd -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
