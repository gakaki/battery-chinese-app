.class public Lio/dcloud/feature/oauth/weixin/WeiXinMediator;
.super Ljava/lang/Object;
.source "WeiXinMediator.java"

# interfaces
.implements Lio/dcloud/ProcessMediator$Logic;


# instance fields
.field private APPID:Ljava/lang/String;

.field private api:Lcom/tencent/mm/opensdk/openapi/IWXAPI;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public exec(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 19
    const-string v0, "WX_APPID"

    invoke-static {v0}, Lio/dcloud/common/adapter/util/AndroidResources;->getMetaValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinMediator;->APPID:Ljava/lang/String;

    const/4 v1, 0x1

    .line 20
    invoke-static {p1, v0, v1}, Lcom/tencent/mm/opensdk/openapi/WXAPIFactory;->createWXAPI(Landroid/content/Context;Ljava/lang/String;Z)Lcom/tencent/mm/opensdk/openapi/IWXAPI;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinMediator;->api:Lcom/tencent/mm/opensdk/openapi/IWXAPI;

    .line 21
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinMediator;->APPID:Ljava/lang/String;

    invoke-interface {p1, v0}, Lcom/tencent/mm/opensdk/openapi/IWXAPI;->registerApp(Ljava/lang/String;)Z

    .line 22
    const-string p1, "req"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    .line 23
    new-instance p2, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;

    invoke-direct {p2}, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;-><init>()V

    .line 24
    invoke-virtual {p2, p1}, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Req;->fromBundle(Landroid/os/Bundle;)V

    .line 26
    iget-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinMediator;->api:Lcom/tencent/mm/opensdk/openapi/IWXAPI;

    invoke-interface {p1, p2}, Lcom/tencent/mm/opensdk/openapi/IWXAPI;->sendReq(Lcom/tencent/mm/opensdk/modelbase/BaseReq;)Z

    return-void
.end method
