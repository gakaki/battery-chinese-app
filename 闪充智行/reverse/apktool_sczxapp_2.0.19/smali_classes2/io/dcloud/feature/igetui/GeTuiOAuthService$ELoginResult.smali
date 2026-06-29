.class Lio/dcloud/feature/igetui/GeTuiOAuthService$ELoginResult;
.super Ljava/lang/Object;
.source "GeTuiOAuthService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/igetui/GeTuiOAuthService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ELoginResult"
.end annotation


# instance fields
.field expiredTime:J

.field public localAppId:Ljava/lang/String;

.field openId:Ljava/lang/String;

.field token:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 450
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/dcloud/feature/igetui/GeTuiOAuthService$1;)V
    .locals 0

    .line 450
    invoke-direct {p0}, Lio/dcloud/feature/igetui/GeTuiOAuthService$ELoginResult;-><init>()V

    return-void
.end method


# virtual methods
.method public getAuthJSON()Lorg/json/JSONObject;
    .locals 3

    .line 459
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 461
    :try_start_0
    const-string v1, "openid"

    iget-object v2, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService$ELoginResult;->openId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 462
    const-string v1, "access_token"

    iget-object v2, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService$ELoginResult;->token:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    .line 464
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    return-object v0
.end method
