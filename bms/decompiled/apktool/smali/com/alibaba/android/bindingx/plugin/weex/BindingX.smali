.class public Lcom/alibaba/android/bindingx/plugin/weex/BindingX;
.super Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static register()V
    .locals 2

    const-string v0, "expressionBinding"

    const-class v1, Lcom/alibaba/android/bindingx/plugin/weex/WXExpressionBindingModule;

    invoke-static {v0, v1}, Lcom/taobao/weex/WXSDKEngine;->registerModule(Ljava/lang/String;Ljava/lang/Class;)Z

    const-string v0, "binding"

    const-class v1, Lcom/alibaba/android/bindingx/plugin/weex/WXBindingXModule;

    invoke-static {v0, v1}, Lcom/taobao/weex/WXSDKEngine;->registerModule(Ljava/lang/String;Ljava/lang/Class;)Z

    const-string v0, "bindingx"

    const-class v1, Lcom/alibaba/android/bindingx/plugin/weex/WXBindingXModule;

    invoke-static {v0, v1}, Lcom/taobao/weex/WXSDKEngine;->registerModule(Ljava/lang/String;Ljava/lang/Class;)Z

    return-void
.end method
