.class public Lio/dcloud/feature/weex_amap/AMapPluginImpl;
.super Ljava/lang/Object;
.source "AMapPluginImpl.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static initPlugin(Landroid/content/Context;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const-string p0, "map"

    .line 13
    :try_start_0
    const-class v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {p0, v0}, Lio/dcloud/feature/uniapp/UniSDKEngine;->registerUniVContainer(Ljava/lang/String;Ljava/lang/Class;)Z

    const-string v0, "mapSearch"

    .line 14
    const-class v1, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;

    invoke-static {v0, v1}, Lio/dcloud/feature/uniapp/UniSDKEngine;->registerUniModule(Ljava/lang/String;Ljava/lang/Class;)Z

    .line 15
    invoke-static {}, Lio/dcloud/feature/weex/WeexInstanceMgr;->self()Lio/dcloud/feature/weex/WeexInstanceMgr;

    move-result-object v0

    const-class v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-virtual {v0, p0, v1}, Lio/dcloud/feature/weex/WeexInstanceMgr;->addComponentByName(Ljava/lang/String;Ljava/lang/Class;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 17
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
