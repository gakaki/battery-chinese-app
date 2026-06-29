.class Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$2;
.super Ljava/lang/Object;
.source "WeiXinOAuthService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;


# direct methods
.method constructor <init>(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;)V
    .locals 0

    .line 381
    iput-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$2;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 384
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$2;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;

    iget-object v0, v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$2;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;

    iget-object v1, v1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$pwebview:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$2;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;

    iget-object v2, v2, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$callbackId:Ljava/lang/String;

    const/4 v3, -0x3

    invoke-static {v0, v1, v2, v3}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$200(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V

    return-void
.end method
