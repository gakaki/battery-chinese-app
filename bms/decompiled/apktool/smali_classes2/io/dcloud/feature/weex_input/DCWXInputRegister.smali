.class public Lio/dcloud/feature/weex_input/DCWXInputRegister;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static initPlugin(Landroid/content/Context;)V
    .locals 2

    const-string p0, "u-input"

    :try_start_0
    const-class v0, Lcom/taobao/weex/ui/component/DCWXInput;

    invoke-static {p0, v0}, Lcom/taobao/weex/WXSDKEngine;->registerComponent(Ljava/lang/String;Ljava/lang/Class;)Z
    :try_end_0
    .catch Lcom/taobao/weex/common/WXException; {:try_start_0 .. :try_end_0} :catch_0

    const-string p0, "u-textarea"

    :try_start_1
    const-class v0, Lcom/taobao/weex/ui/component/DCTextArea;

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/taobao/weex/WXSDKEngine;->registerComponent(Ljava/lang/String;Ljava/lang/Class;Z)Z

    invoke-static {}, Lio/dcloud/feature/weex/WeexInstanceMgr;->self()Lio/dcloud/feature/weex/WeexInstanceMgr;

    move-result-object p0
    :try_end_1
    .catch Lcom/taobao/weex/common/WXException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v0, "input"

    :try_start_2
    const-class v1, Lcom/taobao/weex/ui/component/DCWXInput;

    invoke-virtual {p0, v0, v1}, Lio/dcloud/feature/weex/WeexInstanceMgr;->addComponentByName(Ljava/lang/String;Ljava/lang/Class;)V

    invoke-static {}, Lio/dcloud/feature/weex/WeexInstanceMgr;->self()Lio/dcloud/feature/weex/WeexInstanceMgr;

    move-result-object p0
    :try_end_2
    .catch Lcom/taobao/weex/common/WXException; {:try_start_2 .. :try_end_2} :catch_0

    const-string v0, "textarea"

    :try_start_3
    const-class v1, Lcom/taobao/weex/ui/component/DCTextArea;

    invoke-virtual {p0, v0, v1}, Lio/dcloud/feature/weex/WeexInstanceMgr;->addComponentByName(Ljava/lang/String;Ljava/lang/Class;)V
    :try_end_3
    .catch Lcom/taobao/weex/common/WXException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
