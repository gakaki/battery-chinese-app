.class public Lio/dcloud/feature/igetui/GeTuiOAuthService;
.super Lio/dcloud/feature/oauth/BaseOAuthService;
.source "GeTuiOAuthService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/feature/igetui/GeTuiOAuthService$ELoginResult;,
        Lio/dcloud/feature/igetui/GeTuiOAuthService$UniVerifyReceiver;
    }
.end annotation


# instance fields
.field public HBuilderLauncherFlag:I

.field appId:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mIntent:Landroid/content/Intent;

.field private mReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Lio/dcloud/feature/oauth/BaseOAuthService;-><init>()V

    const/4 v0, 0x1

    .line 56
    iput v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->HBuilderLauncherFlag:I

    return-void
.end method

.method static synthetic access$000(Lio/dcloud/feature/igetui/GeTuiOAuthService;Lorg/json/JSONObject;Z)V
    .locals 0

    .line 43
    invoke-virtual {p0, p1, p2}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->onPreLoginFinished(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method static synthetic access$100(Lio/dcloud/feature/igetui/GeTuiOAuthService;Lorg/json/JSONObject;Z)V
    .locals 0

    .line 43
    invoke-virtual {p0, p1, p2}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->onPreLoginFinished(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method static synthetic access$1002(Lio/dcloud/feature/igetui/GeTuiOAuthService;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 43
    iput-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mLoginCallbackId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$200(Lio/dcloud/feature/igetui/GeTuiOAuthService;Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->doPreLoginAction(Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;)V

    return-void
.end method

.method static synthetic access$300(Lio/dcloud/feature/igetui/GeTuiOAuthService;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->startUniVerifyActivity()V

    return-void
.end method

.method static synthetic access$500(Lio/dcloud/feature/igetui/GeTuiOAuthService;Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->doELoginAction(Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;)V

    return-void
.end method

.method static synthetic access$600(Lio/dcloud/feature/igetui/GeTuiOAuthService;Lcom/g/gysdk/GYResponse;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->onLoginSuccess(Lcom/g/gysdk/GYResponse;)V

    return-void
.end method

.method static synthetic access$700(Lio/dcloud/feature/igetui/GeTuiOAuthService;)Landroid/content/BroadcastReceiver;
    .locals 0

    .line 43
    iget-object p0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mReceiver:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method static synthetic access$800(Lio/dcloud/feature/igetui/GeTuiOAuthService;)Landroid/content/Context;
    .locals 0

    .line 43
    iget-object p0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$902(Lio/dcloud/feature/igetui/GeTuiOAuthService;Lio/dcloud/common/DHInterface/IWebview;)Lio/dcloud/common/DHInterface/IWebview;
    .locals 0

    .line 43
    iput-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    return-object p1
.end method

.method private doELoginAction(Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;)V
    .locals 2

    .line 260
    iget-boolean v0, p1, Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;->threadCheckResult:Z

    if-eqz v0, :cond_1

    .line 262
    invoke-static {}, Lcom/g/gysdk/GYManager;->getInstance()Lcom/g/gysdk/GYManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/g/gysdk/GYManager;->isPreLoginResultValid()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 263
    invoke-direct {p0}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->startUniVerifyActivity()V

    return-void

    .line 265
    :cond_0
    invoke-static {}, Lcom/g/gysdk/GYManager;->getInstance()Lcom/g/gysdk/GYManager;

    move-result-object p1

    new-instance v0, Lio/dcloud/feature/igetui/GeTuiOAuthService$4;

    invoke-direct {v0, p0}, Lio/dcloud/feature/igetui/GeTuiOAuthService$4;-><init>(Lio/dcloud/feature/igetui/GeTuiOAuthService;)V

    const/16 v1, 0x1388

    invoke-virtual {p1, v1, v0}, Lcom/g/gysdk/GYManager;->ePreLogin(ILcom/g/gysdk/GyCallBack;)V

    return-void

    .line 284
    :cond_1
    iget v0, p1, Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;->threadPermissionCode:I

    iget-object p1, p1, Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;->threadPermissionDesc:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->getErrorJsonbject(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 v0, 0x0

    .line 285
    invoke-virtual {p0, p1, v0}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->onLoginFinished(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method private doPreLoginAction(Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;)V
    .locals 2

    .line 187
    iget-boolean v0, p1, Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;->threadCheckResult:Z

    if-eqz v0, :cond_1

    .line 190
    invoke-static {}, Lcom/g/gysdk/GYManager;->getInstance()Lcom/g/gysdk/GYManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/g/gysdk/GYManager;->isPreLoginResultValid()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 191
    invoke-virtual {p0}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->makeResultJson()Lorg/json/JSONObject;

    move-result-object p1

    const/4 v0, 0x1

    .line 192
    invoke-virtual {p0, p1, v0}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->onPreLoginFinished(Lorg/json/JSONObject;Z)V

    return-void

    .line 195
    :cond_0
    invoke-static {}, Lcom/g/gysdk/GYManager;->getInstance()Lcom/g/gysdk/GYManager;

    move-result-object p1

    new-instance v0, Lio/dcloud/feature/igetui/GeTuiOAuthService$2;

    invoke-direct {v0, p0}, Lio/dcloud/feature/igetui/GeTuiOAuthService$2;-><init>(Lio/dcloud/feature/igetui/GeTuiOAuthService;)V

    const/16 v1, 0x1388

    invoke-virtual {p1, v1, v0}, Lcom/g/gysdk/GYManager;->ePreLogin(ILcom/g/gysdk/GyCallBack;)V

    return-void

    .line 216
    :cond_1
    iget v0, p1, Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;->threadPermissionCode:I

    iget-object p1, p1, Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;->threadPermissionDesc:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->getErrorJsonbject(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 v0, 0x0

    .line 217
    invoke-virtual {p0, p1, v0}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->onPreLoginFinished(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method private getRealPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 477
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_0

    return-object v1

    .line 478
    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    if-nez v0, :cond_1

    return-object v1

    .line 479
    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object v0

    if-nez v0, :cond_2

    return-object v1

    .line 482
    :cond_2
    iget-object v1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    instance-of v1, v1, Lio/dcloud/common/adapter/ui/AdaUniWebView;

    if-nez v1, :cond_3

    .line 484
    iget-object v1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->obtainFullUrl()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    .line 486
    :goto_0
    invoke-interface {v0, v1, p1}, Lio/dcloud/common/DHInterface/IApp;->convert2AbsFullPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private initSDK()V
    .locals 3

    .line 79
    iget-object v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "io.dcloud.HBuilder"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 80
    iput v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->HBuilderLauncherFlag:I

    goto :goto_0

    .line 82
    :cond_0
    iput v1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->HBuilderLauncherFlag:I

    .line 85
    :goto_0
    const-string v0, "GY_APP_ID"

    invoke-static {v0}, Lio/dcloud/common/adapter/util/AndroidResources;->getMetaValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->appId:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 88
    const-string v0, ""

    iput-object v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->appId:Ljava/lang/String;

    .line 91
    :cond_1
    invoke-static {}, Lcom/g/gysdk/GYManager;->getInstance()Lcom/g/gysdk/GYManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/g/gysdk/GYManager;->setDebug(Z)V

    .line 93
    invoke-static {}, Lcom/g/gysdk/GYManager;->getInstance()Lcom/g/gysdk/GYManager;

    move-result-object v0

    const-string v1, "HBuilder"

    invoke-virtual {v0, v1}, Lcom/g/gysdk/GYManager;->setChannel(Ljava/lang/String;)V

    .line 94
    invoke-static {}, Lcom/g/gysdk/GYManager;->getInstance()Lcom/g/gysdk/GYManager;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lio/dcloud/feature/igetui/GeTuiOAuthService$1;

    invoke-direct {v2, p0}, Lio/dcloud/feature/igetui/GeTuiOAuthService$1;-><init>(Lio/dcloud/feature/igetui/GeTuiOAuthService;)V

    invoke-virtual {v0, v1, v2}, Lcom/g/gysdk/GYManager;->init(Landroid/content/Context;Lcom/g/gysdk/GyCallBack;)V

    return-void
.end method

.method private isHorizontalScreen(Landroid/content/Context;)Z
    .locals 2

    .line 172
    const-string/jumbo v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Display;->getRotation()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v1, 0x3

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    return v0
.end method

.method private onLoginSuccess(Lcom/g/gysdk/GYResponse;)V
    .locals 11

    .line 300
    const-string v0, "token"

    const-string v1, "pdr"

    .line 0
    const-string v2, "0"

    .line 300
    const-string v3, ""

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 309
    :try_start_0
    invoke-virtual {p1}, Lcom/g/gysdk/GYResponse;->getGyuid()Ljava/lang/String;

    move-result-object v7

    .line 310
    const-string v8, "_deviceId"

    invoke-static {v1, v8}, Lio/dcloud/common/adapter/util/PlatformUtil;->getBundleData(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 311
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 313
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v8, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->HBuilderLauncherFlag:I

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "00"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v7, 0x0

    goto :goto_0

    .line 317
    :cond_0
    :try_start_1
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v9

    .line 318
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-ne v10, v4, :cond_1

    .line 319
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 321
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v10, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->HBuilderLauncherFlag:I

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const/4 v7, 0x1

    .line 325
    :goto_0
    :try_start_2
    new-instance v8, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/g/gysdk/GYResponse;->getMsg()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v8, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 326
    const-string p1, "data"

    invoke-virtual {v8, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 328
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 329
    const-string v8, "expiredTime"

    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v8

    .line 332
    new-instance p1, Lio/dcloud/feature/igetui/GeTuiOAuthService$ELoginResult;

    invoke-direct {p1, v5}, Lio/dcloud/feature/igetui/GeTuiOAuthService$ELoginResult;-><init>(Lio/dcloud/feature/igetui/GeTuiOAuthService$1;)V

    .line 333
    iget-object v10, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->appId:Ljava/lang/String;

    iput-object v10, p1, Lio/dcloud/feature/igetui/GeTuiOAuthService$ELoginResult;->localAppId:Ljava/lang/String;

    .line 334
    iput-object v3, p1, Lio/dcloud/feature/igetui/GeTuiOAuthService$ELoginResult;->token:Ljava/lang/String;

    .line 335
    iput-wide v8, p1, Lio/dcloud/feature/igetui/GeTuiOAuthService$ELoginResult;->expiredTime:J

    .line 336
    iput-object v2, p1, Lio/dcloud/feature/igetui/GeTuiOAuthService$ELoginResult;->openId:Ljava/lang/String;

    .line 338
    invoke-virtual {p1}, Lio/dcloud/feature/igetui/GeTuiOAuthService$ELoginResult;->getAuthJSON()Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->authResult:Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    move-object v2, v3

    const/4 v7, 0x1

    goto :goto_1

    :catch_2
    move-exception p1

    move-object v2, v3

    const/4 v7, 0x0

    .line 342
    :goto_1
    iput-object v5, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->authResult:Lorg/json/JSONObject;

    .line 343
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 347
    :goto_2
    iget-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->authResult:Lorg/json/JSONObject;

    if-eqz p1, :cond_3

    .line 350
    invoke-virtual {p0}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->makeResultJson()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p0, p1, v4}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->onLoginFinished(Lorg/json/JSONObject;Z)V

    if-nez v7, :cond_4

    .line 355
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 357
    :try_start_3
    const-string v4, "openid"

    invoke-virtual {p1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 358
    invoke-virtual {p1, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 359
    const-string v0, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception p1

    .line 361
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    move-object p1, v5

    :goto_3
    if-eqz p1, :cond_4

    .line 367
    const-string v0, "report_uni_verify_GYUID"

    invoke-static {v1, v0}, Lio/dcloud/common/adapter/util/SP;->getBundleData(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 370
    :try_start_4
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_4

    move-object v5, v3

    goto :goto_4

    :catch_4
    move-exception v2

    .line 372
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_4
    if-nez v5, :cond_2

    .line 376
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 379
    :cond_2
    invoke-virtual {v5, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 380
    invoke-virtual {v5}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v0, p1}, Lio/dcloud/common/adapter/util/SP;->setBundleData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 386
    :cond_3
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_error_msg_by_data_format_error:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/16 v0, -0x63

    invoke-virtual {p0, v0, p1}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->getErrorJsonbject(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p0, p1, v6}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->onLoginFinished(Lorg/json/JSONObject;Z)V

    :cond_4
    :goto_5
    return-void
.end method

.method private registerUniVerifyReceiver(Landroid/content/Context;)V
    .locals 3

    .line 504
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 505
    const-string v1, "3rd_party_login_click"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 506
    const-string v1, "login_result"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 507
    const-string/jumbo v1, "user_cancelled"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 508
    const-string v1, "other_login_click"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 509
    const-string v1, "login_page_closed"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 510
    new-instance v1, Lio/dcloud/feature/igetui/GeTuiOAuthService$UniVerifyReceiver;

    iget-object v2, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    invoke-direct {v1, v2, p0}, Lio/dcloud/feature/igetui/GeTuiOAuthService$UniVerifyReceiver;-><init>(Lio/dcloud/common/DHInterface/IWebview;Lio/dcloud/feature/igetui/GeTuiOAuthService;)V

    iput-object v1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 511
    invoke-static {p1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object p1

    iget-object v1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v1, v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method private startUniVerifyActivity()V
    .locals 3

    .line 493
    iget-object v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mIntent:Landroid/content/Intent;

    .line 494
    iget-object v1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object v1

    .line 495
    const-class v2, Lio/dcloud/feature/igetui/UniVerifyActivity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 496
    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 497
    iget-object v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->registerUniVerifyReceiver(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public closeAuthView(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
    .locals 0

    .line 394
    iget-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    if-eqz p1, :cond_0

    .line 395
    iget-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 397
    invoke-static {p1}, Lio/dcloud/common/util/RuningAcitvityUtil;->getTopRuningActivity(Landroid/app/Activity;)Landroid/app/Activity;

    move-result-object p1

    .line 398
    instance-of p2, p1, Lio/dcloud/feature/igetui/UniVerifyActivity;

    if-eqz p2, :cond_0

    .line 399
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method

.method public getCheckBoxState()Z
    .locals 2

    .line 407
    iget-object v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    if-eqz v0, :cond_0

    .line 408
    iget-object v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 410
    invoke-static {v0}, Lio/dcloud/common/util/RuningAcitvityUtil;->getTopRuningActivity(Landroid/app/Activity;)Landroid/app/Activity;

    move-result-object v0

    .line 411
    instance-of v1, v0, Lio/dcloud/feature/igetui/UniVerifyActivity;

    if-eqz v1, :cond_0

    .line 412
    check-cast v0, Lio/dcloud/feature/igetui/UniVerifyActivity;

    invoke-virtual {v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->getPrivacyTermsCheckState()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public init(Landroid/content/Context;)V
    .locals 1

    .line 63
    invoke-super {p0, p1}, Lio/dcloud/feature/oauth/BaseOAuthService;->init(Landroid/content/Context;)V

    .line 64
    iput-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mContext:Landroid/content/Context;

    .line 65
    const-string p1, "univerify"

    iput-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->id:Ljava/lang/String;

    .line 66
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_plugin_description:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->description:Ljava/lang/String;

    const/4 p1, 0x1

    .line 67
    iput-boolean p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->nativeClient:Z

    .line 68
    invoke-direct {p0}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->initSDK()V

    .line 70
    iget-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->appId:Ljava/lang/String;

    .line 71
    invoke-static {}, Lio/dcloud/feature/igetui/PermissionHelper;->getInstance()Lio/dcloud/feature/igetui/PermissionHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/dcloud/feature/igetui/PermissionHelper;->updatePermissionInfo(Ljava/lang/String;)V

    return-void
.end method

.method public initAuthOptions(Lorg/json/JSONObject;)V
    .locals 10

    .line 116
    const-string v0, "iconPath"

    const-string v1, "checkedImage"

    const-string v2, "uncheckedImage"

    const-string v3, "backgroundImage"

    :try_start_0
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    iput-object v4, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mIntent:Landroid/content/Intent;

    .line 122
    const-string v5, "univerifyStyle"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 123
    const-string v5, "fullScreen"

    const/4 v6, 0x0

    if-eqz p1, :cond_5

    .line 124
    :try_start_1
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    .line 126
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->getRealPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v3, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 128
    const-string v3, "icon"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 129
    const-string v8, "path"

    if-eqz v3, :cond_0

    .line 130
    :try_start_2
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {p0, v9}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->getRealPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 133
    :cond_0
    const-string v3, "closeIcon"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 135
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {p0, v9}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->getRealPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 138
    :cond_1
    const-string v3, "privacyTerms"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 140
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->getRealPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 141
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->getRealPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 144
    :cond_2
    const-string v1, "buttons"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 146
    const-string v2, "list"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 148
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v6, v2, :cond_4

    .line 149
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_3

    goto :goto_1

    .line 151
    :cond_3
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->getRealPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 155
    :cond_4
    const-string v0, "uni_verify_style"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move v6, v7

    .line 157
    :cond_5
    iget-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mContext:Landroid/content/Context;

    invoke-direct {p0, p1}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->isHorizontalScreen(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_6

    const/4 v6, 0x1

    .line 160
    :cond_6
    invoke-virtual {v4, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 162
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public login(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
    .locals 0

    .line 422
    invoke-super {p0, p1, p2}, Lio/dcloud/feature/oauth/BaseOAuthService;->login(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V

    .line 423
    iget-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    if-nez p1, :cond_0

    return-void

    .line 425
    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->appId:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, -0x7

    .line 427
    sget-object p2, Lio/dcloud/common/constant/DOMException;->MSG_BUSINESS_PARAMETER_HAS_NOT:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->getErrorJsonbject(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 p2, 0x0

    .line 428
    invoke-virtual {p0, p1, p2}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->onLoginFinished(Lorg/json/JSONObject;Z)V

    return-void

    .line 432
    :cond_1
    iget-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->appId:Ljava/lang/String;

    .line 433
    invoke-static {}, Lio/dcloud/feature/igetui/PermissionHelper;->getInstance()Lio/dcloud/feature/igetui/PermissionHelper;

    move-result-object p2

    invoke-virtual {p2, p1}, Lio/dcloud/feature/igetui/PermissionHelper;->updatePermissionInfo(Ljava/lang/String;)V

    .line 436
    invoke-static {}, Lio/dcloud/feature/igetui/PermissionHelper;->getInstance()Lio/dcloud/feature/igetui/PermissionHelper;

    move-result-object p1

    new-instance p2, Lio/dcloud/feature/igetui/GeTuiOAuthService$5;

    invoke-direct {p2, p0}, Lio/dcloud/feature/igetui/GeTuiOAuthService$5;-><init>(Lio/dcloud/feature/igetui/GeTuiOAuthService;)V

    invoke-virtual {p1, p2}, Lio/dcloud/feature/igetui/PermissionHelper;->doPermissionCheck(Lio/dcloud/feature/igetui/PermissionHelper$IPermissionCheckCallback;)V

    return-void
.end method

.method protected onLoginFinished(Lorg/json/JSONObject;Z)V
    .locals 3

    .line 293
    iget-object v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mLoginWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->mLoginCallbackId:Ljava/lang/String;

    if-eqz p2, :cond_0

    sget p2, Lio/dcloud/common/util/JSUtil;->OK:I

    goto :goto_0

    :cond_0
    sget p2, Lio/dcloud/common/util/JSUtil;->ERROR:I

    :goto_0
    const/4 v2, 0x0

    invoke-static {v0, v1, p1, p2, v2}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONObject;IZ)V

    return-void
.end method

.method public preLogin(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
    .locals 0

    .line 230
    invoke-super {p0, p1, p2}, Lio/dcloud/feature/oauth/BaseOAuthService;->preLogin(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V

    .line 232
    iget-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->appId:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, -0x7

    .line 234
    sget-object p2, Lio/dcloud/common/constant/DOMException;->MSG_BUSINESS_PARAMETER_HAS_NOT:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->getErrorJsonbject(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 p2, 0x0

    .line 235
    invoke-virtual {p0, p1, p2}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->onPreLoginFinished(Lorg/json/JSONObject;Z)V

    return-void

    .line 240
    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService;->appId:Ljava/lang/String;

    .line 241
    invoke-static {}, Lio/dcloud/feature/igetui/PermissionHelper;->getInstance()Lio/dcloud/feature/igetui/PermissionHelper;

    move-result-object p2

    invoke-virtual {p2, p1}, Lio/dcloud/feature/igetui/PermissionHelper;->updatePermissionInfo(Ljava/lang/String;)V

    .line 243
    invoke-static {}, Lio/dcloud/feature/igetui/PermissionHelper;->getInstance()Lio/dcloud/feature/igetui/PermissionHelper;

    move-result-object p1

    new-instance p2, Lio/dcloud/feature/igetui/GeTuiOAuthService$3;

    invoke-direct {p2, p0}, Lio/dcloud/feature/igetui/GeTuiOAuthService$3;-><init>(Lio/dcloud/feature/igetui/GeTuiOAuthService;)V

    invoke-virtual {p1, p2}, Lio/dcloud/feature/igetui/PermissionHelper;->doPermissionCheck(Lio/dcloud/feature/igetui/PermissionHelper$IPermissionCheckCallback;)V

    return-void
.end method
