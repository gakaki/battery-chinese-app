.class Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$6;
.super Ljava/lang/Object;
.source "WeiXinOAuthService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->getUserInfo(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;


# direct methods
.method constructor <init>(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)V
    .locals 0

    .line 474
    iput-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$6;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 477
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$6;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-virtual {v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->initUserInfo()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 479
    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$6;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-virtual {v1}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->makeResultJSONObject()Lorg/json/JSONObject;

    move-result-object v1

    .line 480
    iget-object v2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$6;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v2, v1, v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$3000(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lorg/json/JSONObject;Z)V

    return-void

    .line 482
    :cond_0
    sget-object v0, Lio/dcloud/common/constant/DOMException;->MSG_UNOAUTH_ERROR:Ljava/lang/String;

    const/16 v1, -0x3eb

    const/16 v2, -0x64

    invoke-static {v2, v0, v1}, Lio/dcloud/common/constant/DOMException;->toJSON(ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    .line 483
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$6;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$3100(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v3

    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$6;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$3200(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Ljava/lang/String;

    move-result-object v4

    sget v6, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    return-void
.end method
