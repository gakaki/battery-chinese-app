.class Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$5;
.super Ljava/lang/Object;
.source "WeiXinOAuthService.java"

# interfaces
.implements Lio/dcloud/common/DHInterface/ISysEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->startWeiXinMediator(Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

.field final synthetic val$callbackId:Ljava/lang/String;

.field final synthetic val$pwebview:Lio/dcloud/common/DHInterface/IWebview;


# direct methods
.method constructor <init>(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 418
    iput-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$5;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iput-object p2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$5;->val$pwebview:Lio/dcloud/common/DHInterface/IWebview;

    iput-object p3, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$5;->val$callbackId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onExecute(Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;Ljava/lang/Object;)Z
    .locals 3

    .line 421
    check-cast p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    .line 422
    aget-object v1, p2, v0

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    .line 423
    aget-object v2, p2, v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    const/4 v2, 0x2

    .line 425
    aget-object p2, p2, v2

    check-cast p2, Landroid/content/Intent;

    .line 427
    sget-object v2, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onActivityResult:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    if-ne p1, v2, :cond_2

    const/16 p1, 0x3e8

    if-ne v1, p1, :cond_2

    .line 428
    const-string p1, "result"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-nez p1, :cond_0

    .line 430
    iget-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$5;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iget-object p2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$5;->val$pwebview:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$5;->val$callbackId:Ljava/lang/String;

    const/4 v2, -0x2

    invoke-static {p1, p2, v1, v2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$200(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V

    goto :goto_0

    .line 432
    :cond_0
    const-string p2, "style"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 433
    const-string v1, "BaseResp"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 434
    new-instance p2, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Resp;

    invoke-direct {p2}, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Resp;-><init>()V

    .line 435
    invoke-virtual {p2, p1}, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Resp;->fromBundle(Landroid/os/Bundle;)V

    .line 436
    iget-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$5;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iget-object p1, p1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->sLoginMessageListener:Lio/dcloud/common/DHInterface/FeatureMessageDispatcher$MessageListener;

    invoke-interface {p1, p2}, Lio/dcloud/common/DHInterface/FeatureMessageDispatcher$MessageListener;->onReceiver(Ljava/lang/Object;)V

    goto :goto_0

    .line 437
    :cond_1
    const-string v1, "BaseReq"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 438
    new-instance p2, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;

    invoke-direct {p2}, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;-><init>()V

    .line 439
    invoke-virtual {p2, p1}, Lcom/tencent/mm/opensdk/modelbase/BaseReq;->fromBundle(Landroid/os/Bundle;)V

    .line 440
    iget-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$5;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iget-object p1, p1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->sLoginMessageListener:Lio/dcloud/common/DHInterface/FeatureMessageDispatcher$MessageListener;

    invoke-interface {p1, p2}, Lio/dcloud/common/DHInterface/FeatureMessageDispatcher$MessageListener;->onReceiver(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return v0
.end method
