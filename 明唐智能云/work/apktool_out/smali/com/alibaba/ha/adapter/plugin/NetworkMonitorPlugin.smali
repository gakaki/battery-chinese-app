.class public Lcom/alibaba/ha/adapter/plugin/NetworkMonitorPlugin;
.super Ljava/lang/Object;
.source "NetworkMonitorPlugin.java"

# interfaces
.implements Lcom/alibaba/ha/protocol/AliHaPlugin;


# instance fields
.field public mRsaPublishKey:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 18
    sget-object v0, Lcom/alibaba/ha/adapter/Plugin;->networkmonitor:Lcom/alibaba/ha/adapter/Plugin;

    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setRsaPublishKey(Ljava/lang/String;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/alibaba/ha/adapter/plugin/NetworkMonitorPlugin;->mRsaPublishKey:Ljava/lang/String;

    return-void
.end method

.method public start(Lcom/alibaba/ha/protocol/AliHaParam;)V
    .locals 9

    .line 27
    iget-object v0, p1, Lcom/alibaba/ha/protocol/AliHaParam;->context:Landroid/content/Context;

    .line 28
    iget-object v3, p1, Lcom/alibaba/ha/protocol/AliHaParam;->appId:Ljava/lang/String;

    .line 29
    iget-object v4, p1, Lcom/alibaba/ha/protocol/AliHaParam;->appKey:Ljava/lang/String;

    .line 30
    iget-object v5, p1, Lcom/alibaba/ha/protocol/AliHaParam;->appVersion:Ljava/lang/String;

    .line 31
    iget-object v6, p1, Lcom/alibaba/ha/protocol/AliHaParam;->channel:Ljava/lang/String;

    .line 32
    iget-object v7, p1, Lcom/alibaba/ha/protocol/AliHaParam;->userNick:Ljava/lang/String;

    const-string p1, "AliHaAdapter"

    if-eqz v0, :cond_1

    if-eqz v3, :cond_1

    if-eqz v4, :cond_1

    if-eqz v5, :cond_1

    .line 34
    iget-object v1, p0, Lcom/alibaba/ha/adapter/plugin/NetworkMonitorPlugin;->mRsaPublishKey:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 41
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/alibaba/sdk/android/networkmonitor/NetworkMonitorManager;->getInstance()Lcom/alibaba/sdk/android/networkmonitor/NetworkMonitorManager;

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v8, p0, Lcom/alibaba/ha/adapter/plugin/NetworkMonitorPlugin;->mRsaPublishKey:Ljava/lang/String;

    invoke-virtual/range {v1 .. v8}, Lcom/alibaba/sdk/android/networkmonitor/NetworkMonitorManager;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "init networkmonitor failed. "

    .line 44
    invoke-static {p1, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void

    :cond_1
    :goto_1
    const-string v0, "param is unlegal, networkmonitor plugin start failure "

    .line 35
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
