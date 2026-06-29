.class public final Lcom/g/gysdk/a/ac;
.super Ljava/lang/Object;


# static fields
.field public static a:J

.field private static final b:Lcom/g/gysdk/a/ac;


# instance fields
.field private c:Landroid/net/ConnectivityManager;

.field private d:Landroid/net/ConnectivityManager$NetworkCallback;

.field private e:Landroid/net/Network;

.field private f:J

.field private g:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/g/gysdk/a/ac;

    invoke-direct {v0}, Lcom/g/gysdk/a/ac;-><init>()V

    sput-object v0, Lcom/g/gysdk/a/ac;->b:Lcom/g/gysdk/a/ac;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/g/gysdk/a/ac;->g:I

    return-void
.end method

.method static synthetic a(Lcom/g/gysdk/a/ac;I)I
    .locals 0

    iput p1, p0, Lcom/g/gysdk/a/ac;->g:I

    return p1
.end method

.method static synthetic a(Lcom/g/gysdk/a/ac;J)J
    .locals 0

    iput-wide p1, p0, Lcom/g/gysdk/a/ac;->f:J

    return-wide p1
.end method

.method static synthetic a(Lcom/g/gysdk/a/ac;Landroid/net/Network;)Landroid/net/Network;
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/ac;->e:Landroid/net/Network;

    return-object p1
.end method

.method public static a()Lcom/g/gysdk/a/ac;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/ac;->b:Lcom/g/gysdk/a/ac;

    return-object v0
.end method

.method private static a(Landroid/net/ConnectivityManager;)Z
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/net/NetworkInfo;->getType()I

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method


# virtual methods
.method public a(Landroid/content/Context;)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/a/ac;->d:Landroid/net/ConnectivityManager$NetworkCallback;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    invoke-static {}, Lcom/getui/gtc/base/GtcProvider;->context()Landroid/content/Context;

    move-result-object p1

    :cond_1
    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    iput-object p1, p0, Lcom/g/gysdk/a/ac;->c:Landroid/net/ConnectivityManager;

    invoke-static {p1}, Lcom/g/gysdk/a/ac;->a(Landroid/net/ConnectivityManager;)Z

    move-result p1

    if-eqz p1, :cond_2

    :goto_0
    return-void

    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 p1, 0x1

    iput p1, p0, Lcom/g/gysdk/a/ac;->g:I

    new-instance p1, Landroid/net/NetworkRequest$Builder;

    invoke-direct {p1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/16 v2, 0xc

    invoke-virtual {p1, v2}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object p1

    new-instance v2, Lcom/g/gysdk/a/ac$1;

    invoke-direct {v2, p0, v0, v1}, Lcom/g/gysdk/a/ac$1;-><init>(Lcom/g/gysdk/a/ac;J)V

    iput-object v2, p0, Lcom/g/gysdk/a/ac;->d:Landroid/net/ConnectivityManager$NetworkCallback;

    iget-object v0, p0, Lcom/g/gysdk/a/ac;->c:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1, v2}, Landroid/net/ConnectivityManager;->requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public b()Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/g/gysdk/a/ac;->g:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/g/gysdk/a/ac;->f:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v1, Lcom/g/gysdk/a/ac;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public c()I
    .locals 1

    iget v0, p0, Lcom/g/gysdk/a/ac;->g:I

    return v0
.end method

.method public d()Landroid/net/Network;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/ac;->e:Landroid/net/Network;

    return-object v0
.end method

.method public e()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/a/ac;->c:Landroid/net/ConnectivityManager;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/a/ac;->d:Landroid/net/ConnectivityManager$NetworkCallback;

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    iput v0, p0, Lcom/g/gysdk/a/ac;->g:I

    iget-object v0, p0, Lcom/g/gysdk/a/ac;->c:Landroid/net/ConnectivityManager;

    iget-object v1, p0, Lcom/g/gysdk/a/ac;->d:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/g/gysdk/a/ac;->d:Landroid/net/ConnectivityManager$NetworkCallback;

    iput-object v0, p0, Lcom/g/gysdk/a/ac;->e:Landroid/net/Network;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
