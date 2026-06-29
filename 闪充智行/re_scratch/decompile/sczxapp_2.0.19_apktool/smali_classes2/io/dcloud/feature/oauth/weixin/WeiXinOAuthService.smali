.class public Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;
.super Lio/dcloud/feature/oauth/BaseOAuthService;
.source "WeiXinOAuthService.java"


# static fields
.field private static final DEFAULT_SCOPE:Ljava/lang/String; = "snsapi_userinfo"

.field private static final DEFAULT_STATE:Ljava/lang/String; = "wechat_sdk_dcloud_weixin_oauth"

.field private static final ERR_MSG_AUTH_DENIED:Ljava/lang/String; = "Authentication failed"

.field private static final ERR_MSG_COMM:Ljava/lang/String; = "General errors"

.field private static final ERR_MSG_SENT_FAILED:Ljava/lang/String; = "Unable to send"

.field private static final ERR_MSG_UNSUPPORT:Ljava/lang/String; = "Unsupport error"

.field private static final ERR_MSG_USER_CANCEL:Ljava/lang/String; = "User canceled"

.field private static final KEY_ACCESS_TOKEN:Ljava/lang/String; = "access_token"

.field private static final KEY_ERRCODE:Ljava/lang/String; = "errcode"

.field private static final KEY_ERRMSG:Ljava/lang/String; = "errmsg"

.field private static final KEY_OPENID:Ljava/lang/String; = "openid"

.field private static final KEY_REFRESH_TOKEN:Ljava/lang/String; = "refresh_token"

.field private static final TAG:Ljava/lang/String; = "WeiXinOAuthService"

.field private static final URL_CHECK_TOKEN:Ljava/lang/String; = "https://api.weixin.qq.com/sns/auth?access_token=%s&openid=%s"

.field private static final URL_GET_ACCESS_TOKEN:Ljava/lang/String; = "https://api.weixin.qq.com/sns/oauth2/access_token?appid=%s&secret=%s&code=%s&grant_type=authorization_code"

.field private static final URL_GET_USERINFO:Ljava/lang/String; = "https://api.weixin.qq.com/sns/userinfo?access_token=%s&openid=%s&lang=zh_CN"

.field private static final URL_REFRESH_TOKEN:Ljava/lang/String; = "https://api.weixin.qq.com/sns/oauth2/refresh_token?appid=%s&grant_type=refresh_token&refresh_token=%s"

.field protected static appId:Ljava/lang/String;

.field protected static appKEY:Ljava/lang/String;

.field protected static appSecret:Ljava/lang/String;

.field protected static redirectUri:Ljava/lang/String;


# instance fields
.field private api:Lcom/tencent/mm/opensdk/openapi/IWXAPI;

.field private isAuth:Z

.field private isLoginReceiver:Z

.field sLoginMessageListener:Lio/dcloud/common/DHInterface/FeatureMessageDispatcher$MessageListener;

.field wxMediator:Lio/dcloud/common/DHInterface/ISysEventListener;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 41
    invoke-direct {p0}, Lio/dcloud/feature/oauth/BaseOAuthService;-><init>()V

    const/4 v0, 0x0

    .line 66
    iput-boolean v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->isLoginReceiver:Z

    .line 107
    new-instance v1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    invoke-direct {v1, p0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;-><init>(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)V

    iput-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->sLoginMessageListener:Lio/dcloud/common/DHInterface/FeatureMessageDispatcher$MessageListener;

    .line 240
    iput-boolean v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->isAuth:Z

    return-void
.end method

.method static synthetic access$000(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lio/dcloud/common/DHInterface/IWebview;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    return-object p0
.end method

.method static synthetic access$100(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Ljava/lang/String;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLoginCallbackId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1000(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Ljava/lang/String;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mAuthCallbackId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1100(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 41
    invoke-virtual {p0, p1}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->getToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lio/dcloud/common/DHInterface/IWebview;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    return-object p0
.end method

.method static synthetic access$1300(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Ljava/lang/String;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLoginCallbackId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1400(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lio/dcloud/common/DHInterface/IWebview;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    return-object p0
.end method

.method static synthetic access$1500(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Ljava/lang/String;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLoginCallbackId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1600(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-virtual {p0, p1, p2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->saveValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1700(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-virtual {p0, p1, p2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->saveValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1800(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lio/dcloud/common/DHInterface/IWebview;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    return-object p0
.end method

.method static synthetic access$1900(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Ljava/lang/String;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLoginCallbackId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2, p3}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->onLoginCallBack(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$2000(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lio/dcloud/common/DHInterface/IWebview;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    return-object p0
.end method

.method static synthetic access$2100(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Ljava/lang/String;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLoginCallbackId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2200(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lorg/json/JSONObject;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLoginOptions:Lorg/json/JSONObject;

    return-object p0
.end method

.method static synthetic access$2300(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2, p3}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->loginInThread(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$2400(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lio/dcloud/common/DHInterface/IWebview;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mAuthWebview:Lio/dcloud/common/DHInterface/IWebview;

    return-object p0
.end method

.method static synthetic access$2500(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Ljava/lang/String;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mAuthCallbackId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2600(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lorg/json/JSONObject;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mAuthOptions:Lorg/json/JSONObject;

    return-object p0
.end method

.method static synthetic access$2700(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2, p3}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->startWeiXinMediator(Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2800(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lcom/tencent/mm/opensdk/openapi/IWXAPI;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->api:Lcom/tencent/mm/opensdk/openapi/IWXAPI;

    return-object p0
.end method

.method static synthetic access$2802(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lcom/tencent/mm/opensdk/openapi/IWXAPI;)Lcom/tencent/mm/opensdk/openapi/IWXAPI;
    .locals 0

    .line 41
    iput-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->api:Lcom/tencent/mm/opensdk/openapi/IWXAPI;

    return-object p1
.end method

.method static synthetic access$2900(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Landroid/content/Context;)Z
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->hasWXEntryActivity(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->isLoginReceiver:Z

    return p0
.end method

.method static synthetic access$3000(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lorg/json/JSONObject;Z)V
    .locals 0

    .line 41
    invoke-virtual {p0, p1, p2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->onGetUserInfoFinished(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method static synthetic access$302(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Z)Z
    .locals 0

    .line 41
    iput-boolean p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->isLoginReceiver:Z

    return p1
.end method

.method static synthetic access$3100(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lio/dcloud/common/DHInterface/IWebview;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mGetUserInfoWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    return-object p0
.end method

.method static synthetic access$3200(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Ljava/lang/String;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mGetUserInfoCallbackId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->isAuth:Z

    return p0
.end method

.method static synthetic access$402(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Z)Z
    .locals 0

    .line 41
    iput-boolean p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->isAuth:Z

    return p1
.end method

.method static synthetic access$500(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lorg/json/JSONObject;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mAuthOptions:Lorg/json/JSONObject;

    return-object p0
.end method

.method static synthetic access$600(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lorg/json/JSONObject;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mAuthOptions:Lorg/json/JSONObject;

    return-object p0
.end method

.method static synthetic access$700(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lio/dcloud/common/DHInterface/IWebview;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mAuthWebview:Lio/dcloud/common/DHInterface/IWebview;

    return-object p0
.end method

.method static synthetic access$800(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Ljava/lang/String;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mAuthCallbackId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$900(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lio/dcloud/common/DHInterface/IWebview;
    .locals 0

    .line 41
    iget-object p0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mAuthWebview:Lio/dcloud/common/DHInterface/IWebview;

    return-object p0
.end method

.method private hasWXEntryActivity(Landroid/content/Context;)Z
    .locals 1

    .line 522
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".wxapi.WXEntryActivity"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 524
    :try_start_0
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method private loginInThread(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 8

    .line 268
    const-string v0, "WeiXinOAuthService"

    const-string v1, "isLoginReceiver = false"

    invoke-static {v0, v1}, Lio/dcloud/common/adapter/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 269
    iput-boolean v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->isLoginReceiver:Z

    .line 270
    const-string v1, "authResult"

    invoke-virtual {p0, v1}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 271
    invoke-static {v2}, Lio/dcloud/common/util/JSONUtil;->createJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 272
    iget-boolean v3, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->isAuth:Z

    if-nez v3, :cond_5

    if-eqz v2, :cond_5

    .line 273
    const-string v3, "access_token"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 275
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "openid"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Object;

    aput-object v3, v6, v0

    const/4 v3, 0x1

    aput-object v4, v6, v3

    const-string v4, "https://api.weixin.qq.com/sns/auth?access_token=%s&openid=%s"

    invoke-static {v4, v6}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0x3a98

    .line 276
    invoke-static {v4, v6}, Lio/dcloud/common/util/NetTool;->httpGet(Ljava/lang/String;I)[B

    move-result-object v4

    const/4 v6, -0x1

    if-eqz v4, :cond_4

    .line 278
    new-instance v7, Ljava/lang/String;

    invoke-direct {v7, v4}, Ljava/lang/String;-><init>([B)V

    .line 279
    invoke-static {v7}, Lio/dcloud/common/util/JSONUtil;->createJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 281
    const-string v7, "errcode"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_0

    .line 283
    invoke-virtual {p0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->initUserInfo()Z

    .line 284
    invoke-direct {p0, p1, p2, v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->onLoginCallBack(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V

    return-void

    .line 288
    :cond_0
    invoke-virtual {p0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->removeToken()V

    .line 290
    const-string v4, "refresh_token"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 292
    new-array v4, v5, [Ljava/lang/Object;

    sget-object v5, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->appId:Ljava/lang/String;

    aput-object v5, v4, v0

    aput-object v2, v4, v3

    const-string v2, "https://api.weixin.qq.com/sns/oauth2/refresh_token?appid=%s&grant_type=refresh_token&refresh_token=%s"

    invoke-static {v2, v4}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 293
    invoke-virtual {p0, v2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->refreshToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 295
    invoke-static {v2}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 297
    invoke-static {v2}, Lio/dcloud/common/util/JSONUtil;->createJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    goto :goto_0

    .line 299
    :cond_1
    invoke-direct {p0, p1, p2, v6}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->onLoginCallBack(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V

    const/4 v3, 0x0

    .line 308
    :goto_0
    invoke-static {v3}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 309
    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    .line 312
    :cond_2
    invoke-virtual {p0, v1, v2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->saveValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    invoke-virtual {p0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->initUserInfo()Z

    .line 314
    invoke-direct {p0, p1, p2, v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->onLoginCallBack(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V

    return-void

    .line 318
    :cond_3
    invoke-direct {p0, p1, p2, v6}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->onLoginCallBack(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V

    goto :goto_1

    .line 323
    :cond_4
    invoke-direct {p0, p1, p2, v6}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->onLoginCallBack(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V

    .line 327
    :cond_5
    :goto_1
    invoke-direct {p0, p1, p2, p3}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->loginInUIThread(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method private loginInUIThread(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    .line 331
    new-instance v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;

    invoke-direct {v0, p0, p1, p3, p2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;-><init>(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-static {v0}, Lio/dcloud/common/adapter/util/MessageHandler;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method private onLoginCallBack(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V
    .locals 8

    const/4 v0, 0x0

    .line 196
    const-string v1, "send"

    if-nez p3, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, -0x4

    if-ne p3, v2, :cond_2

    .line 199
    const-string v1, "Authentication failed"

    :cond_1
    :goto_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_2
    const/4 v2, -0x1

    if-ne p3, v2, :cond_3

    .line 201
    const-string v1, "General errors"

    goto :goto_0

    :cond_3
    const/4 v2, -0x3

    if-ne p3, v2, :cond_4

    .line 203
    const-string v1, "Unable to send"

    goto :goto_0

    :cond_4
    const/4 v2, -0x5

    if-ne p3, v2, :cond_5

    .line 205
    const-string v1, "Unsupport error"

    goto :goto_0

    :cond_5
    const/4 v2, -0x2

    if-ne p3, v2, :cond_1

    .line 207
    sget-object p3, Lio/dcloud/common/constant/DOMException;->MSG_USER_CANCEL:Ljava/lang/String;

    invoke-virtual {p0, v2, p3}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->getErrorJsonbject(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p3

    invoke-virtual {p0, p3, v0, p1, p2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->onLoginFinished(Lorg/json/JSONObject;ZLio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V

    return-void

    :goto_1
    if-eqz v2, :cond_6

    .line 211
    invoke-virtual {p0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->makeResultJSONObject()Lorg/json/JSONObject;

    move-result-object p3

    sget v1, Lio/dcloud/common/util/JSUtil;->OK:I

    invoke-static {p1, p2, p3, v1, v0}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONObject;IZ)V

    return-void

    :cond_6
    const/16 v0, -0x64

    .line 213
    invoke-static {v0, v1, p3}, Lio/dcloud/common/constant/DOMException;->toJSON(ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 214
    sget v5, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v2, p1

    move-object v3, p2

    invoke-static/range {v2 .. v7}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    return-void
.end method

.method private reFreshTokenAndSave(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method private startWeiXinMediator(Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V
    .locals 3

    .line 407
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 408
    const-class v1, Lio/dcloud/feature/oauth/weixin/WeiXinMediator;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "__class__"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 409
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 410
    invoke-virtual {p1, v1}, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;->toBundle(Landroid/os/Bundle;)V

    .line 411
    const-string v2, "req"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 412
    const-string v1, "transaction"

    iget-object p1, p1, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;->transaction:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 413
    invoke-interface {p2}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object p1

    const-class v1, Lio/dcloud/ProcessMediator;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 414
    invoke-interface {p2}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object p1

    const/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 415
    invoke-interface {p2}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 417
    iget-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->wxMediator:Lio/dcloud/common/DHInterface/ISysEventListener;

    if-nez p1, :cond_0

    .line 418
    new-instance p1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$5;

    invoke-direct {p1, p0, p2, p3}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$5;-><init>(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V

    iput-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->wxMediator:Lio/dcloud/common/DHInterface/ISysEventListener;

    .line 448
    invoke-interface {p2}, Lio/dcloud/common/DHInterface/IWebview;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object p1

    iget-object p2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->wxMediator:Lio/dcloud/common/DHInterface/ISysEventListener;

    sget-object p3, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onActivityResult:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    invoke-interface {p1, p2, p3}, Lio/dcloud/common/DHInterface/IApp;->registerSysEventListener(Lio/dcloud/common/DHInterface/ISysEventListener;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public authorize(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
    .locals 11

    .line 243
    invoke-super {p0, p1, p2}, Lio/dcloud/feature/oauth/BaseOAuthService;->authorize(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V

    .line 245
    sget-object p2, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->appId:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    const-string/jumbo v3, "{code:%d,message:\'%s\'}"

    if-eqz p2, :cond_0

    const/4 p2, -0x7

    .line 246
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    sget-object v4, Lio/dcloud/common/constant/DOMException;->MSG_BUSINESS_PARAMETER_HAS_NOT:Ljava/lang/String;

    invoke-static {v4}, Lio/dcloud/common/constant/DOMException;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p2, v2, v1

    aput-object v4, v2, v0

    invoke-static {v3, v2}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 247
    iget-object v6, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mAuthCallbackId:Ljava/lang/String;

    sget v8, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v9, 0x1

    const/4 v10, 0x0

    move-object v5, p1

    invoke-static/range {v5 .. v10}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    return-void

    :cond_0
    move-object v5, p1

    .line 250
    invoke-interface {v5}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "com.tencent.mm"

    invoke-static {p1, p2}, Lio/dcloud/common/adapter/util/PlatformUtil;->isAppInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, -0x8

    .line 251
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object p2, Lio/dcloud/common/constant/DOMException;->MSG_CLIENT_UNINSTALLED:Ljava/lang/String;

    invoke-static {p2}, Lio/dcloud/common/constant/DOMException;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    aput-object p2, v2, v0

    invoke-static {v3, v2}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 252
    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mAuthCallbackId:Ljava/lang/String;

    sget v3, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v4, 0x1

    move-object v0, v5

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    return-void

    .line 255
    :cond_1
    invoke-static {}, Lio/dcloud/common/util/ThreadPool;->self()Lio/dcloud/common/util/ThreadPool;

    move-result-object p1

    new-instance p2, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$3;

    invoke-direct {p2, p0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$3;-><init>(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)V

    invoke-virtual {p1, p2}, Lio/dcloud/common/util/ThreadPool;->addThreadTask(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getUserInfo(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
    .locals 0

    .line 469
    invoke-super {p0, p1, p2}, Lio/dcloud/feature/oauth/BaseOAuthService;->getUserInfo(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V

    .line 470
    iget-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mGetUserInfoWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    iget-object p2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mGetUserInfoCallbackId:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->hasGeneralError(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 473
    :cond_0
    invoke-static {}, Lio/dcloud/common/util/ThreadPool;->self()Lio/dcloud/common/util/ThreadPool;

    move-result-object p1

    new-instance p2, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$6;

    invoke-direct {p2, p0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$6;-><init>(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)V

    invoke-virtual {p1, p2}, Lio/dcloud/common/util/ThreadPool;->addThreadTask(Ljava/lang/Runnable;)V

    return-void
.end method

.method public hasFullConfigData()Z
    .locals 1

    .line 74
    sget-object v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->appId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->appSecret:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public init(Landroid/content/Context;)V
    .locals 2

    .line 97
    invoke-super {p0, p1}, Lio/dcloud/feature/oauth/BaseOAuthService;->init(Landroid/content/Context;)V

    .line 98
    const-string/jumbo v0, "weixin"

    iput-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->id:Ljava/lang/String;

    .line 100
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object v0

    .line 101
    invoke-virtual {v0}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 102
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/dcloud/feature/oauth/weixin/R$string;->dcloud_feature_oauth_weixin_plugin_description:I

    .line 103
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->description:Ljava/lang/String;

    .line 104
    const-string v0, "com.tencent.mm"

    invoke-static {p1, v0}, Lio/dcloud/common/adapter/util/PlatformUtil;->isAppInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->nativeClient:Z

    return-void
.end method

.method public initAuthOptions(Lorg/json/JSONObject;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 81
    const-string v0, "appid"

    sget-object v1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->appId:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->appId:Ljava/lang/String;

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "initAuthOptions: appId"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->appId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WeiXinOAuthService"

    invoke-static {v1, v0}, Lio/dcloud/common/adapter/util/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    const-string v0, "appsecret"

    sget-object v1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->appSecret:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->appSecret:Ljava/lang/String;

    .line 84
    const-string v0, "redirect_uri"

    sget-object v1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->redirectUri:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->redirectUri:Ljava/lang/String;

    .line 85
    const-string v0, "appkey"

    sget-object v1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->appKEY:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->appKEY:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public initMetaData()V
    .locals 1

    .line 91
    const-string v0, "WX_APPID"

    invoke-static {v0}, Lio/dcloud/common/adapter/util/AndroidResources;->getMetaValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->appId:Ljava/lang/String;

    .line 92
    const-string v0, "WX_SECRET"

    invoke-static {v0}, Lio/dcloud/common/adapter/util/AndroidResources;->getMetaValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->appSecret:Ljava/lang/String;

    return-void
.end method

.method initUserInfo()Z
    .locals 5

    .line 506
    const-string v0, "authResult"

    invoke-virtual {p0, v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 507
    invoke-static {v0}, Lio/dcloud/common/util/JSONUtil;->createJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->authResult:Lorg/json/JSONObject;

    .line 508
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->authResult:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->authResult:Lorg/json/JSONObject;

    const-string v2, "access_token"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 509
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->authResult:Lorg/json/JSONObject;

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    iget-object v2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->authResult:Lorg/json/JSONObject;

    const-string v3, "openid"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v1

    const/4 v0, 0x1

    aput-object v2, v3, v0

    const-string v2, "https://api.weixin.qq.com/sns/userinfo?access_token=%s&openid=%s&lang=zh_CN"

    invoke-static {v2, v3}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 510
    invoke-virtual {p0, v2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->getUserInfo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 511
    invoke-static {v2}, Lio/dcloud/common/util/JSONUtil;->createJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 512
    const-string v4, "errcode"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 513
    const-string/jumbo v1, "userInfo"

    invoke-virtual {p0, v1, v2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->saveValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 514
    iput-object v3, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->userInfo:Lorg/json/JSONObject;

    return v0

    :cond_0
    return v1
.end method

.method public login(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
    .locals 8

    .line 219
    invoke-super {p0, p1, p2}, Lio/dcloud/feature/oauth/BaseOAuthService;->login(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V

    .line 220
    iget-object p2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLoginCallbackId:Ljava/lang/String;

    invoke-virtual {p0, p2, v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->hasGeneralError(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 224
    :cond_0
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "com.tencent.mm"

    invoke-static {p2, v0}, Lio/dcloud/common/adapter/util/PlatformUtil;->isAppInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1

    const/4 p2, -0x8

    .line 225
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    sget-object v0, Lio/dcloud/common/constant/DOMException;->MSG_CLIENT_UNINSTALLED:Ljava/lang/String;

    invoke-static {v0}, Lio/dcloud/common/constant/DOMException;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const/4 p2, 0x1

    aput-object v0, v1, p2

    const-string/jumbo p2, "{code:%d,message:\'%s\'}"

    invoke-static {p2, v1}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 226
    iget-object v3, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLoginCallbackId:Ljava/lang/String;

    sget v5, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v2, p1

    invoke-static/range {v2 .. v7}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    return-void

    .line 230
    :cond_1
    invoke-static {}, Lio/dcloud/common/util/ThreadPool;->self()Lio/dcloud/common/util/ThreadPool;

    move-result-object p1

    new-instance p2, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$2;

    invoke-direct {p2, p0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$2;-><init>(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)V

    invoke-virtual {p1, p2}, Lio/dcloud/common/util/ThreadPool;->addThreadTask(Ljava/lang/Runnable;)V

    return-void
.end method

.method public logout(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
    .locals 1

    .line 456
    invoke-super {p0, p1, p2}, Lio/dcloud/feature/oauth/BaseOAuthService;->logout(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V

    .line 457
    iget-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLogoutWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    iget-object p2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLogoutCallbackId:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->hasGeneralError(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 460
    :cond_0
    invoke-virtual {p0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->removeToken()V

    const/4 p1, 0x0

    .line 461
    iput-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->userInfo:Lorg/json/JSONObject;

    .line 462
    iput-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->authResult:Lorg/json/JSONObject;

    .line 463
    invoke-virtual {p0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->makeResultJSONObject()Lorg/json/JSONObject;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p0, p2, v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->onLogoutFinished(Lorg/json/JSONObject;Z)V

    .line 464
    iput-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->api:Lcom/tencent/mm/opensdk/openapi/IWXAPI;

    return-void
.end method

.method public makeResultJSONObject()Lorg/json/JSONObject;
    .locals 4

    .line 492
    const-string v0, "state"

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 494
    :try_start_0
    const-string v2, "authResult"

    iget-object v3, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->authResult:Lorg/json/JSONObject;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 495
    const-string/jumbo v2, "userInfo"

    iget-object v3, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->userInfo:Lorg/json/JSONObject;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 496
    invoke-virtual {p0, v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 497
    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v0

    .line 499
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    return-object v1
.end method

.method protected onLoginFinished(Lorg/json/JSONObject;ZLio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 394
    sget p2, Lio/dcloud/common/util/JSUtil;->OK:I

    goto :goto_0

    :cond_0
    sget p2, Lio/dcloud/common/util/JSUtil;->ERROR:I

    :goto_0
    const/4 v0, 0x0

    .line 393
    invoke-static {p3, p4, p1, p2, v0}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONObject;IZ)V

    .line 395
    iget-boolean p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->isAuth:Z

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    .line 396
    iput-object p2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mAuthWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 397
    iput-object p2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mAuthCallbackId:Ljava/lang/String;

    return-void

    .line 399
    :cond_1
    iput-object p2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLoginCallbackId:Ljava/lang/String;

    .line 400
    iput-object p2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    return-void
.end method
