.class Lcom/autonavi/base/ae/gmap/NetworkProxyManager$1;
.super Ljava/lang/Object;
.source "NetworkProxyManager.java"

# interfaces
.implements Lcom/autonavi/base/amap/mapcore/maploader/NetworkState$NetworkChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/autonavi/base/ae/gmap/NetworkProxyManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/autonavi/base/ae/gmap/NetworkProxyManager;


# direct methods
.method constructor <init>(Lcom/autonavi/base/ae/gmap/NetworkProxyManager;)V
    .locals 0

    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager$1;->this$0:Lcom/autonavi/base/ae/gmap/NetworkProxyManager;

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public networkStateChanged(Landroid/content/Context;)V
    .locals 2

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager$1;->this$0:Lcom/autonavi/base/ae/gmap/NetworkProxyManager;

    .line 43
    invoke-static {p1}, Lcom/autonavi/base/amap/mapcore/maploader/NetworkState;->isNetworkConnected(Landroid/content/Context;)Z

    move-result p1

    invoke-static {v0, p1}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->access$002(Lcom/autonavi/base/ae/gmap/NetworkProxyManager;Z)Z

    iget-object p1, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager$1;->this$0:Lcom/autonavi/base/ae/gmap/NetworkProxyManager;

    .line 44
    invoke-static {p1}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->access$100(Lcom/autonavi/base/ae/gmap/NetworkProxyManager;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 45
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/NetworkProxyManager$1;->this$0:Lcom/autonavi/base/ae/gmap/NetworkProxyManager;

    invoke-static {v1}, Lcom/autonavi/base/ae/gmap/NetworkProxyManager;->access$000(Lcom/autonavi/base/ae/gmap/NetworkProxyManager;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setNetStatus(Z)V

    goto :goto_0

    :cond_0
    return-void
.end method
