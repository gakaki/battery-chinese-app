.class public Lcom/g/gysdk/a/z;
.super Landroid/net/GyConnectivityManager;


# instance fields
.field private final a:Landroid/net/ConnectivityManager;


# direct methods
.method constructor <init>(Landroid/net/ConnectivityManager;)V
    .locals 0

    invoke-direct {p0}, Landroid/net/GyConnectivityManager;-><init>()V

    iput-object p1, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    return-void
.end method


# virtual methods
.method public addDefaultNetworkActiveListener(Landroid/net/ConnectivityManager$OnNetworkActiveListener;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->addDefaultNetworkActiveListener(Landroid/net/ConnectivityManager$OnNetworkActiveListener;)V

    return-void
.end method

.method public bindProcessToNetwork(Landroid/net/Network;)Z
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0, p1}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/net/ConnectivityManager;Landroid/net/Network;)Z

    move-result p1

    return p1
.end method

.method public createSocketKeepalive(Landroid/net/Network;Landroid/net/IpSecManager$UdpEncapsulationSocket;Ljava/net/InetAddress;Ljava/net/InetAddress;Ljava/util/concurrent/Executor;Landroid/net/SocketKeepalive$Callback;)Landroid/net/SocketKeepalive;
    .locals 7

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-static/range {v0 .. v6}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m(Landroid/net/ConnectivityManager;Landroid/net/Network;Landroid/net/IpSecManager$UdpEncapsulationSocket;Ljava/net/InetAddress;Ljava/net/InetAddress;Ljava/util/concurrent/Executor;Landroid/net/SocketKeepalive$Callback;)Landroid/net/SocketKeepalive;

    move-result-object p1

    return-object p1
.end method

.method public getActiveNetwork()Landroid/net/Network;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m(Landroid/net/ConnectivityManager;)Landroid/net/Network;

    move-result-object v0

    return-object v0
.end method

.method public getActiveNetworkInfo()Landroid/net/NetworkInfo;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    return-object v0
.end method

.method public getAllNetworkInfo()[Landroid/net/NetworkInfo;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworkInfo()[Landroid/net/NetworkInfo;

    move-result-object v0

    return-object v0
.end method

.method public getAllNetworks()[Landroid/net/Network;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v0

    return-object v0
.end method

.method public getBackgroundDataSetting()Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getBackgroundDataSetting()Z

    move-result v0

    return v0
.end method

.method public getBoundNetworkForProcess()Landroid/net/Network;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/net/ConnectivityManager;)Landroid/net/Network;

    move-result-object v0

    return-object v0
.end method

.method public getConnectionOwnerUid(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;)I
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0, p1, p2, p3}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m(Landroid/net/ConnectivityManager;ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;)I

    move-result p1

    return p1
.end method

.method public getDefaultProxy()Landroid/net/ProxyInfo;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m(Landroid/net/ConnectivityManager;)Landroid/net/ProxyInfo;

    move-result-object v0

    return-object v0
.end method

.method public getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object p1

    return-object p1
.end method

.method public getMobileDataEnabled()Z
    .locals 4

    const/4 v0, 0x1

    :try_start_0
    const-class v1, Landroid/net/ConnectivityManager;

    const-string v2, "getMobileDataEnabled"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    iget-object v2, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return v0
.end method

.method public getMultipathPreference(Landroid/net/Network;)I
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0, p1}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m(Landroid/net/ConnectivityManager;Landroid/net/Network;)I

    move-result p1

    return p1
.end method

.method public getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object p1

    return-object p1
.end method

.method public getNetworkInfo(I)Landroid/net/NetworkInfo;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object p1

    return-object p1
.end method

.method public getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object p1

    return-object p1
.end method

.method public getNetworkPreference()I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getNetworkPreference()I

    move-result v0

    return v0
.end method

.method public getNetworkWatchlistConfigHash()[B
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m(Landroid/net/ConnectivityManager;)[B

    move-result-object v0

    return-object v0
.end method

.method public getRestrictBackgroundStatus()I
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m(Landroid/net/ConnectivityManager;)I

    move-result v0

    return v0
.end method

.method public isActiveNetworkMetered()Z
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->isActiveNetworkMetered()Z

    move-result v0

    return v0
.end method

.method public isDefaultNetworkActive()Z
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->isDefaultNetworkActive()Z

    move-result v0

    return v0
.end method

.method public registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0, p1}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m(Landroid/net/ConnectivityManager;Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method

.method public registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0, p1, p2}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m(Landroid/net/ConnectivityManager;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    return-void
.end method

.method public registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/app/PendingIntent;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0, p1, p2}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m(Landroid/net/ConnectivityManager;Landroid/net/NetworkRequest;Landroid/app/PendingIntent;)V

    return-void
.end method

.method public registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1, p2}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method

.method public registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0, p1, p2, p3}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m(Landroid/net/ConnectivityManager;Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    return-void
.end method

.method public releaseNetworkRequest(Landroid/app/PendingIntent;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0, p1}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m(Landroid/net/ConnectivityManager;Landroid/app/PendingIntent;)V

    return-void
.end method

.method public removeDefaultNetworkActiveListener(Landroid/net/ConnectivityManager$OnNetworkActiveListener;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->removeDefaultNetworkActiveListener(Landroid/net/ConnectivityManager$OnNetworkActiveListener;)V

    return-void
.end method

.method public reportBadNetwork(Landroid/net/Network;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->reportBadNetwork(Landroid/net/Network;)V

    return-void
.end method

.method public reportNetworkConnectivity(Landroid/net/Network;Z)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0, p1, p2}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m(Landroid/net/ConnectivityManager;Landroid/net/Network;Z)V

    return-void
.end method

.method public requestBandwidthUpdate(Landroid/net/Network;)Z
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0, p1}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m(Landroid/net/ConnectivityManager;Landroid/net/Network;)Z

    move-result p1

    return p1
.end method

.method public requestNetwork(Landroid/net/NetworkRequest;Landroid/app/PendingIntent;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0, p1, p2}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/net/ConnectivityManager;Landroid/net/NetworkRequest;Landroid/app/PendingIntent;)V

    return-void
.end method

.method public requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1, p2}, Landroid/net/ConnectivityManager;->requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method

.method public requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;I)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0, p1, p2, p3}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m(Landroid/net/ConnectivityManager;Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;I)V

    return-void
.end method

.method public requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0, p1, p2, p3}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/net/ConnectivityManager;Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    return-void
.end method

.method public requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;I)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0, p1, p2, p3, p4}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m(Landroid/net/ConnectivityManager;Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;I)V

    return-void
.end method

.method public setNetworkPreference(I)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->setNetworkPreference(I)V

    return-void
.end method

.method public unregisterNetworkCallback(Landroid/app/PendingIntent;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-static {v0, p1}, Lcom/g/gysdk/a/z$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/net/ConnectivityManager;Landroid/app/PendingIntent;)V

    return-void
.end method

.method public unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/z;->a:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method
