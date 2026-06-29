.class Lio/dcloud/feature/igetui/GeTuiOAuthService$2;
.super Ljava/lang/Object;
.source "GeTuiOAuthService.java"

# interfaces
.implements Lcom/g/gysdk/GyCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/igetui/GeTuiOAuthService;->doPreLoginAction(Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/igetui/GeTuiOAuthService;


# direct methods
.method constructor <init>(Lio/dcloud/feature/igetui/GeTuiOAuthService;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService$2;->this$0:Lio/dcloud/feature/igetui/GeTuiOAuthService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailed(Lcom/g/gysdk/GYResponse;)V
    .locals 3

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pre login failure -> "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "oauth-univerify"

    invoke-static {v1, v0}, Lio/dcloud/common/adapter/util/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    iget-object v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService$2;->this$0:Lio/dcloud/feature/igetui/GeTuiOAuthService;

    new-instance v1, Lio/dcloud/feature/igetui/CodeResult;

    iget-object v2, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService$2;->this$0:Lio/dcloud/feature/igetui/GeTuiOAuthService;

    iget-object v2, v2, Lio/dcloud/feature/igetui/GeTuiOAuthService;->appId:Ljava/lang/String;

    invoke-direct {v1, v2, p1}, Lio/dcloud/feature/igetui/CodeResult;-><init>(Ljava/lang/String;Lcom/g/gysdk/GYResponse;)V

    iget-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService$2;->this$0:Lio/dcloud/feature/igetui/GeTuiOAuthService;

    .line 209
    invoke-virtual {v1, p1}, Lio/dcloud/feature/igetui/CodeResult;->obtainErrorJSONObject(Lio/dcloud/feature/igetui/GeTuiOAuthService;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 v1, 0x0

    .line 207
    invoke-static {v0, p1, v1}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->access$100(Lio/dcloud/feature/igetui/GeTuiOAuthService;Lorg/json/JSONObject;Z)V

    return-void
.end method

.method public onSuccess(Lcom/g/gysdk/GYResponse;)V
    .locals 2

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pre login success -> "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "oauth-univerify"

    invoke-static {v0, p1}, Lio/dcloud/common/adapter/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    iget-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService$2;->this$0:Lio/dcloud/feature/igetui/GeTuiOAuthService;

    invoke-virtual {p1}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->makeResultJson()Lorg/json/JSONObject;

    move-result-object p1

    .line 201
    iget-object v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService$2;->this$0:Lio/dcloud/feature/igetui/GeTuiOAuthService;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->access$000(Lio/dcloud/feature/igetui/GeTuiOAuthService;Lorg/json/JSONObject;Z)V

    return-void
.end method
