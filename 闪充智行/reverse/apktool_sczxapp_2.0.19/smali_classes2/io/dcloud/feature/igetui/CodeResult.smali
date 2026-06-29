.class public Lio/dcloud/feature/igetui/CodeResult;
.super Ljava/lang/Object;
.source "CodeResult.java"


# instance fields
.field public appid:Ljava/lang/String;

.field private errCode:Ljava/lang/String;

.field public gyUid:Ljava/lang/String;

.field private metadata:Lorg/json/JSONObject;

.field private statusCode:I

.field public statusMessage:Ljava/lang/String;

.field private subMsg:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    const-string v0, ""

    iput-object v0, p0, Lio/dcloud/feature/igetui/CodeResult;->errCode:Ljava/lang/String;

    .line 45
    iput-object v0, p0, Lio/dcloud/feature/igetui/CodeResult;->subMsg:Ljava/lang/String;

    .line 49
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/igetui/CodeResult;->metadata:Lorg/json/JSONObject;

    .line 62
    invoke-direct {p0, p1, p2}, Lio/dcloud/feature/igetui/CodeResult;->init(ILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/g/gysdk/GYResponse;)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    const-string v0, ""

    iput-object v0, p0, Lio/dcloud/feature/igetui/CodeResult;->errCode:Ljava/lang/String;

    .line 45
    iput-object v0, p0, Lio/dcloud/feature/igetui/CodeResult;->subMsg:Ljava/lang/String;

    .line 49
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/igetui/CodeResult;->metadata:Lorg/json/JSONObject;

    .line 53
    invoke-virtual {p2}, Lcom/g/gysdk/GYResponse;->getGyuid()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/feature/igetui/CodeResult;->gyUid:Ljava/lang/String;

    .line 54
    iput-object p1, p0, Lio/dcloud/feature/igetui/CodeResult;->appid:Ljava/lang/String;

    .line 55
    invoke-virtual {p2}, Lcom/g/gysdk/GYResponse;->getCode()I

    move-result p1

    .line 56
    invoke-virtual {p2}, Lcom/g/gysdk/GYResponse;->getMsg()Ljava/lang/String;

    move-result-object p2

    .line 57
    invoke-direct {p0, p1, p2}, Lio/dcloud/feature/igetui/CodeResult;->init(ILjava/lang/String;)V

    return-void
.end method

.method private doCustomErrorCode(ILjava/lang/String;)V
    .locals 1

    .line 80
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 82
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    const/4 v0, 0x0

    .line 85
    :goto_0
    iput p1, p0, Lio/dcloud/feature/igetui/CodeResult;->statusCode:I

    if-nez v0, :cond_0

    .line 89
    iput-object p2, p0, Lio/dcloud/feature/igetui/CodeResult;->statusMessage:Ljava/lang/String;

    goto/16 :goto_3

    .line 93
    :cond_0
    const-string p2, "errorCode"

    invoke-virtual {v0, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lio/dcloud/feature/igetui/CodeResult;->errCode:Ljava/lang/String;

    packed-switch p1, :pswitch_data_0

    goto :goto_1

    .line 110
    :pswitch_0
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_error_msg_by_onekeylogin_error:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/igetui/CodeResult;->subMsg:Ljava/lang/String;

    goto :goto_1

    .line 107
    :pswitch_1
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_error_msg_by_prelogin_error:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/igetui/CodeResult;->subMsg:Ljava/lang/String;

    goto :goto_1

    .line 104
    :pswitch_2
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_error_msg_by_other_error:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/igetui/CodeResult;->subMsg:Ljava/lang/String;

    goto :goto_1

    .line 101
    :pswitch_3
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_error_msg_by_user_close:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/igetui/CodeResult;->subMsg:Ljava/lang/String;

    goto :goto_1

    .line 98
    :pswitch_4
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_error_msg_by_other_login:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/igetui/CodeResult;->subMsg:Ljava/lang/String;

    .line 115
    :goto_1
    :try_start_1
    const-string p1, "metadata"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/igetui/CodeResult;->metadata:Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    .line 117
    :catch_1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    iput-object p1, p0, Lio/dcloud/feature/igetui/CodeResult;->metadata:Lorg/json/JSONObject;

    .line 119
    :goto_2
    iget-object p1, p0, Lio/dcloud/feature/igetui/CodeResult;->subMsg:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 120
    const-string p1, "errorDesc"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/igetui/CodeResult;->subMsg:Ljava/lang/String;

    .line 123
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lio/dcloud/feature/igetui/CodeResult;->errCode:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lio/dcloud/feature/igetui/CodeResult;->subMsg:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/igetui/CodeResult;->statusMessage:Ljava/lang/String;

    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7532
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private init(ILjava/lang/String;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2}, Lio/dcloud/feature/igetui/CodeResult;->doCustomErrorCode(ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public obtainErrorJSONObject(Lio/dcloud/feature/igetui/GeTuiOAuthService;)Lorg/json/JSONObject;
    .locals 2

    .line 138
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 139
    iget-object v1, p1, Lio/dcloud/feature/igetui/GeTuiOAuthService;->appId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, -0x7

    .line 140
    sget-object v1, Lio/dcloud/common/constant/DOMException;->MSG_BUSINESS_PARAMETER_HAS_NOT:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->getErrorJsonbject(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    .line 145
    :cond_0
    :try_start_0
    const-string p1, "appid"

    iget-object v1, p0, Lio/dcloud/feature/igetui/CodeResult;->appid:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 146
    const-string p1, "code"

    iget v1, p0, Lio/dcloud/feature/igetui/CodeResult;->statusCode:I

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 147
    const-string p1, "message"

    iget-object v1, p0, Lio/dcloud/feature/igetui/CodeResult;->statusMessage:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 148
    const-string p1, "metadata"

    iget-object v1, p0, Lio/dcloud/feature/igetui/CodeResult;->metadata:Lorg/json/JSONObject;

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 149
    const-string p1, "uid"

    iget-object v1, p0, Lio/dcloud/feature/igetui/CodeResult;->gyUid:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 151
    :catch_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    return-object p1
.end method
