.class public Lcom/alibaba/ha/adapter/plugin/factory/PluginFactory;
.super Ljava/lang/Object;
.source "PluginFactory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createPlugin(Lcom/alibaba/ha/adapter/Plugin;)Lcom/alibaba/ha/protocol/AliHaPlugin;
    .locals 1

    .line 34
    sget-object v0, Lcom/alibaba/ha/adapter/plugin/factory/PluginFactory$1;->$SwitchMap$com$alibaba$ha$adapter$Plugin:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_0

    const-string p0, "AliHaAdapter"

    const-string v0, "plugin not exist! "

    .line 71
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    goto :goto_0

    .line 68
    :pswitch_0
    new-instance p0, Lcom/alibaba/ha/adapter/plugin/NetworkMonitorPlugin;

    invoke-direct {p0}, Lcom/alibaba/ha/adapter/plugin/NetworkMonitorPlugin;-><init>()V

    goto :goto_0

    .line 64
    :pswitch_1
    new-instance p0, Lcom/alibaba/ha/adapter/plugin/APMPlugin;

    invoke-direct {p0}, Lcom/alibaba/ha/adapter/plugin/APMPlugin;-><init>()V

    goto :goto_0

    .line 60
    :pswitch_2
    new-instance p0, Lcom/alibaba/ha/adapter/plugin/CrashReporterPlugin;

    invoke-direct {p0}, Lcom/alibaba/ha/adapter/plugin/CrashReporterPlugin;-><init>()V

    goto :goto_0

    .line 56
    :pswitch_3
    new-instance p0, Lcom/alibaba/ha/adapter/plugin/OnLineMonitorPlugin;

    invoke-direct {p0}, Lcom/alibaba/ha/adapter/plugin/OnLineMonitorPlugin;-><init>()V

    goto :goto_0

    .line 52
    :pswitch_4
    new-instance p0, Lcom/alibaba/ha/adapter/plugin/TelescopePlugin;

    invoke-direct {p0}, Lcom/alibaba/ha/adapter/plugin/TelescopePlugin;-><init>()V

    goto :goto_0

    .line 48
    :pswitch_5
    new-instance p0, Lcom/alibaba/ha/adapter/plugin/WatchPlugin;

    invoke-direct {p0}, Lcom/alibaba/ha/adapter/plugin/WatchPlugin;-><init>()V

    goto :goto_0

    .line 44
    :pswitch_6
    new-instance p0, Lcom/alibaba/ha/adapter/plugin/BizErrorPlugin;

    invoke-direct {p0}, Lcom/alibaba/ha/adapter/plugin/BizErrorPlugin;-><init>()V

    goto :goto_0

    .line 40
    :pswitch_7
    new-instance p0, Lcom/alibaba/ha/adapter/plugin/TLogPlugin;

    invoke-direct {p0}, Lcom/alibaba/ha/adapter/plugin/TLogPlugin;-><init>()V

    goto :goto_0

    .line 36
    :pswitch_8
    new-instance p0, Lcom/alibaba/ha/adapter/plugin/UtPlugin;

    invoke-direct {p0}, Lcom/alibaba/ha/adapter/plugin/UtPlugin;-><init>()V

    :goto_0
    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
