.class Lcom/g/gysdk/a/aa;
.super Lcom/g/gysdk/a/z;


# instance fields
.field private final a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/net/ConnectivityManager$NetworkCallback;",
            "Landroid/net/ConnectivityManager$NetworkCallback;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/net/ConnectivityManager;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/g/gysdk/a/z;-><init>(Landroid/net/ConnectivityManager;)V

    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/g/gysdk/a/aa;->a:Ljava/util/Map;

    return-void
.end method

.method private a(Landroid/net/ConnectivityManager$NetworkCallback;)Landroid/net/ConnectivityManager$NetworkCallback;
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    new-instance v2, Lcom/g/gysdk/a/aa$1;

    invoke-direct {v2, p0, v0, v1, p1}, Lcom/g/gysdk/a/aa$1;-><init>(Lcom/g/gysdk/a/aa;JLandroid/net/ConnectivityManager$NetworkCallback;)V

    return-object v2
.end method

.method private a(Landroid/net/ConnectivityManager$NetworkCallback;Z)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/a/aa;->a:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/g/gysdk/a/ac;->a()Lcom/g/gysdk/a/ac;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ac;->d()Landroid/net/Network;

    move-result-object v1

    invoke-virtual {v0}, Lcom/g/gysdk/a/ac;->c()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    if-eqz v1, :cond_2

    if-eqz p2, :cond_1

    invoke-virtual {p0, v1}, Lcom/g/gysdk/a/aa;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result p2

    if-eqz p2, :cond_2

    :cond_1
    invoke-virtual {p1, v1}, Landroid/net/ConnectivityManager$NetworkCallback;->onAvailable(Landroid/net/Network;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    :goto_0
    return-void

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method a()V
    .locals 3

    iget-object v0, p0, Lcom/g/gysdk/a/aa;->a:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager$NetworkCallback;

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/g/gysdk/a/aa;->a(Landroid/net/ConnectivityManager$NetworkCallback;Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/g/gysdk/a/aa;->requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;I)V

    return-void
.end method

.method public requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;I)V
    .locals 2

    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/a/aa;->a:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/a/aa;->a:Ljava/util/Map;

    invoke-direct {p0, p2}, Lcom/g/gysdk/a/aa;->a(Landroid/net/ConnectivityManager$NetworkCallback;)Landroid/net/ConnectivityManager$NetworkCallback;

    move-result-object v1

    invoke-interface {v0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p2, 0x1

    invoke-direct {p0, v1, p2}, Lcom/g/gysdk/a/aa;->a(Landroid/net/ConnectivityManager$NetworkCallback;Z)V

    move-object p2, v1

    :cond_0
    if-lez p3, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    invoke-super {p0, p1, p2, p3}, Lcom/g/gysdk/a/z;->requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;I)V

    return-void

    :cond_1
    invoke-super {p0, p1, p2}, Lcom/g/gysdk/a/z;->requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method

.method public unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/a/aa;->a:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager$NetworkCallback;

    if-eqz v0, :cond_0

    move-object p1, v0

    :cond_0
    invoke-super {p0, p1}, Lcom/g/gysdk/a/z;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method
