.class Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;
.super Ljava/lang/Object;
.source "WeiXinOAuthService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->loginInUIThread(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

.field final synthetic val$callbackId:Ljava/lang/String;

.field final synthetic val$option:Lorg/json/JSONObject;

.field final synthetic val$pwebview:Lio/dcloud/common/DHInterface/IWebview;


# direct methods
.method constructor <init>(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 331
    iput-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iput-object p2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$pwebview:Lio/dcloud/common/DHInterface/IWebview;

    iput-object p3, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$option:Lorg/json/JSONObject;

    iput-object p4, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$callbackId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 334
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$pwebview:Lio/dcloud/common/DHInterface/IWebview;

    if-eqz v0, :cond_5

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$pwebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 338
    :cond_0
    new-instance v0, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;

    invoke-direct {v0}, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;-><init>()V

    .line 339
    const-string v1, "snsapi_userinfo"

    iput-object v1, v0, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;->scope:Ljava/lang/String;

    .line 340
    const-string/jumbo v1, "wechat_sdk_dcloud_weixin_oauth"

    iput-object v1, v0, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;->state:Ljava/lang/String;

    .line 341
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;->transaction:Ljava/lang/String;

    .line 342
    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$option:Lorg/json/JSONObject;

    if-eqz v1, :cond_1

    .line 343
    const-string v2, "scope"

    iget-object v3, v0, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;->scope:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;->scope:Ljava/lang/String;

    .line 344
    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$option:Lorg/json/JSONObject;

    const-string v2, "state"

    iget-object v3, v0, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;->state:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;->state:Ljava/lang/String;

    .line 346
    :cond_1
    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$pwebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object v1

    instance-of v1, v1, Lio/dcloud/common/DHInterface/IActivityHandler;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$pwebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object v1

    check-cast v1, Lio/dcloud/common/DHInterface/IActivityHandler;

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IActivityHandler;->isMultiProcessMode()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 347
    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iget-object v2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$pwebview:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v3, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$callbackId:Ljava/lang/String;

    invoke-static {v1, v0, v2, v3}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$2700(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V

    return-void

    .line 350
    :cond_2
    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v1}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$2800(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lcom/tencent/mm/opensdk/openapi/IWXAPI;

    move-result-object v1

    const/4 v2, 0x1

    if-nez v1, :cond_3

    .line 351
    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iget-object v3, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$pwebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v3}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object v3

    sget-object v4, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->appId:Ljava/lang/String;

    invoke-static {v3, v4, v2}, Lcom/tencent/mm/opensdk/openapi/WXAPIFactory;->createWXAPI(Landroid/content/Context;Ljava/lang/String;Z)Lcom/tencent/mm/opensdk/openapi/IWXAPI;

    move-result-object v3

    invoke-static {v1, v3}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$2802(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lcom/tencent/mm/opensdk/openapi/IWXAPI;)Lcom/tencent/mm/opensdk/openapi/IWXAPI;

    .line 352
    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v1}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$2800(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lcom/tencent/mm/opensdk/openapi/IWXAPI;

    move-result-object v1

    sget-object v3, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->appId:Ljava/lang/String;

    invoke-interface {v1, v3}, Lcom/tencent/mm/opensdk/openapi/IWXAPI;->registerApp(Ljava/lang/String;)Z

    .line 354
    :cond_3
    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v1}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$2800(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lcom/tencent/mm/opensdk/openapi/IWXAPI;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/tencent/mm/opensdk/openapi/IWXAPI;->sendReq(Lcom/tencent/mm/opensdk/modelbase/BaseReq;)Z

    move-result v0

    .line 355
    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$pwebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v1

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IFrameView;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object v1

    .line 356
    new-instance v3, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$1;

    invoke-direct {v3, p0, v1}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$1;-><init>(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;Lio/dcloud/common/DHInterface/IApp;)V

    sget-object v4, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onResume:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    invoke-interface {v1, v3, v4}, Lio/dcloud/common/DHInterface/IApp;->registerSysEventListener(Lio/dcloud/common/DHInterface/ISysEventListener;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;)V

    if-eqz v0, :cond_4

    .line 374
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$pwebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$2900(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 375
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v0, v2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$302(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Z)Z

    .line 377
    sget-object v0, Lio/dcloud/common/DHInterface/FeatureMessageDispatcher;->sFeatureMessage:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iget-object v1, v1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->sLoginMessageListener:Lio/dcloud/common/DHInterface/FeatureMessageDispatcher$MessageListener;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 378
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iget-object v0, v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->sLoginMessageListener:Lio/dcloud/common/DHInterface/FeatureMessageDispatcher$MessageListener;

    invoke-static {v0}, Lio/dcloud/common/DHInterface/FeatureMessageDispatcher;->registerListener(Lio/dcloud/common/DHInterface/FeatureMessageDispatcher$MessageListener;)V

    return-void

    .line 381
    :cond_4
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$pwebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->obtainWindowView()Landroid/view/ViewGroup;

    move-result-object v0

    new-instance v1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$2;

    invoke-direct {v1, p0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$2;-><init>(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/ViewGroup;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5
    :goto_0
    return-void
.end method
