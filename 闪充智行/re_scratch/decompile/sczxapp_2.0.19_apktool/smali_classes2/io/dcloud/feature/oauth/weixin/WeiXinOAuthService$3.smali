.class Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$3;
.super Ljava/lang/Object;
.source "WeiXinOAuthService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->authorize(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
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

    .line 255
    iput-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$3;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 258
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$3;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$402(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Z)Z

    .line 259
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$3;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$2400(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$3;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$2500(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$3;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v3}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$2600(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$2300(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method
