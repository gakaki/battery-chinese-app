.class public Lio/dcloud/feature/weex_text/DCWXTextPlugin;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static initPlugin(Landroid/content/Context;)V
    .locals 4

    :try_start_0
    new-instance p0, Lcom/taobao/weex/ui/SimpleComponentHolder;

    const-class v0, Lio/dcloud/feature/weex_text/DCWXText;

    new-instance v1, Lio/dcloud/feature/weex_text/DCWXText$Creator;

    invoke-direct {v1}, Lio/dcloud/feature/weex_text/DCWXText$Creator;-><init>()V

    invoke-direct {p0, v0, v1}, Lcom/taobao/weex/ui/SimpleComponentHolder;-><init>(Ljava/lang/Class;Lcom/taobao/weex/ui/ComponentCreator;)V

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "u-text"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {p0, v3, v1}, Lcom/taobao/weex/WXSDKEngine;->registerComponent(Lcom/taobao/weex/ui/IFComponentHolder;Z[Ljava/lang/String;)Z

    new-instance p0, Lcom/taobao/weex/ui/SimpleComponentHolder;

    const-class v1, Lio/dcloud/feature/weex_text/DCWXRichText;

    new-instance v2, Lio/dcloud/feature/weex_text/DCWXRichText$Creator;

    invoke-direct {v2}, Lio/dcloud/feature/weex_text/DCWXRichText$Creator;-><init>()V

    invoke-direct {p0, v1, v2}, Lcom/taobao/weex/ui/SimpleComponentHolder;-><init>(Ljava/lang/Class;Lcom/taobao/weex/ui/ComponentCreator;)V

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "u-rich-text"

    aput-object v1, v0, v3

    invoke-static {p0, v3, v0}, Lcom/taobao/weex/WXSDKEngine;->registerComponent(Lcom/taobao/weex/ui/IFComponentHolder;Z[Ljava/lang/String;)Z

    invoke-static {}, Lio/dcloud/feature/weex/WeexInstanceMgr;->self()Lio/dcloud/feature/weex/WeexInstanceMgr;

    move-result-object p0
    :try_end_0
    .catch Lcom/taobao/weex/common/WXException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "text"

    :try_start_1
    const-class v1, Lio/dcloud/feature/weex_text/DCWXText;

    invoke-virtual {p0, v0, v1}, Lio/dcloud/feature/weex/WeexInstanceMgr;->addComponentByName(Ljava/lang/String;Ljava/lang/Class;)V

    invoke-static {}, Lio/dcloud/feature/weex/WeexInstanceMgr;->self()Lio/dcloud/feature/weex/WeexInstanceMgr;

    move-result-object p0
    :try_end_1
    .catch Lcom/taobao/weex/common/WXException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v0, "rich-text"

    :try_start_2
    const-class v1, Lio/dcloud/feature/weex_text/DCWXRichText;

    invoke-virtual {p0, v0, v1}, Lio/dcloud/feature/weex/WeexInstanceMgr;->addComponentByName(Ljava/lang/String;Ljava/lang/Class;)V
    :try_end_2
    .catch Lcom/taobao/weex/common/WXException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
