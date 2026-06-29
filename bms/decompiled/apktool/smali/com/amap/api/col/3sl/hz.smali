.class public abstract Lcom/amap/api/col/3sl/hz;
.super Lcom/amap/api/col/3sl/dc;
.source "AbstractBasicHandler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/amap/api/col/3sl/dc;"
    }
.end annotation


# instance fields
.field protected a:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field protected b:I

.field protected c:Landroid/content/Context;

.field protected d:Ljava/lang/String;

.field protected e:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "TT;)V"
        }
    .end annotation

    .line 51
    invoke-direct {p0}, Lcom/amap/api/col/3sl/dc;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/amap/api/col/3sl/hz;->b:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/hz;->e:Z

    .line 52
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/hz;->a(Landroid/content/Context;Ljava/lang/Object;)V

    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "TT;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/amap/api/col/3sl/hz;->c:Landroid/content/Context;

    iput-object p2, p0, Lcom/amap/api/col/3sl/hz;->a:Ljava/lang/Object;

    const/4 p1, 0x1

    iput p1, p0, Lcom/amap/api/col/3sl/hz;->b:I

    const/16 p1, 0x7530

    .line 63
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/hz;->setSoTimeout(I)V

    .line 64
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/hz;->setConnectionTimeout(I)V

    return-void
.end method

.method private b(Lcom/amap/api/col/3sl/ld;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/col/3sl/ld;",
            ")TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/hy;
        }
    .end annotation

    .line 185
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/hz;->a(Lcom/amap/api/col/3sl/ld;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private b([B)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/hy;
        }
    .end annotation

    .line 181
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/hz;->a([B)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private e()Ljava/lang/Object;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/hy;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget v2, p0, Lcom/amap/api/col/3sl/hz;->b:I

    if-ge v1, v2, :cond_7

    :try_start_0
    iget-object v2, p0, Lcom/amap/api/col/3sl/hz;->c:Landroid/content/Context;

    .line 124
    invoke-static {v2}, Lcom/amap/api/col/3sl/is;->a(Landroid/content/Context;)Ljava/net/Proxy;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/amap/api/col/3sl/hz;->setProxy(Ljava/net/Proxy;)V

    iget-boolean v2, p0, Lcom/amap/api/col/3sl/hz;->e:Z

    if-eqz v2, :cond_0

    .line 126
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/hz;->makeHttpRequestNeedHeader()Lcom/amap/api/col/3sl/ld;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/amap/api/col/3sl/hz;->b(Lcom/amap/api/col/3sl/ld;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_1

    .line 128
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/hz;->makeHttpRequest()[B

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/amap/api/col/3sl/hz;->b([B)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    iget v1, p0, Lcom/amap/api/col/3sl/hz;->b:I
    :try_end_0
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/amap/api/col/3sl/hy; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 173
    :catchall_0
    new-instance v0, Lcom/amap/api/col/3sl/hy;

    const-string v1, "\u672a\u77e5\u9519\u8bef"

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/hy;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception v2

    add-int/lit8 v1, v1, 0x1

    iget v3, p0, Lcom/amap/api/col/3sl/hz;->b:I

    if-ge v1, v3, :cond_1

    goto :goto_0

    .line 170
    :cond_1
    new-instance v0, Lcom/amap/api/col/3sl/hy;

    invoke-virtual {v2}, Lcom/amap/api/col/3sl/hy;->a()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/hy;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_1
    move-exception v2

    add-int/lit8 v1, v1, 0x1

    iget v3, p0, Lcom/amap/api/col/3sl/hz;->b:I

    const-string v4, "\u670d\u52a1\u5668\u8fde\u63a5\u5931\u8d25 - UnknownServiceException"

    const-string v5, "socket \u8fde\u63a5\u5f02\u5e38 - SocketException"

    const-string v6, "http\u6216socket\u8fde\u63a5\u5931\u8d25 - ConnectionException"

    const-string v7, "http\u8fde\u63a5\u5931\u8d25 - ConnectionException"

    if-ge v1, v3, :cond_4

    const-wide/16 v8, 0x3e8

    .line 135
    :try_start_1
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_0

    .line 138
    :catch_2
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/ig;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 137
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 140
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/ig;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 139
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 142
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/ig;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    .line 146
    :cond_2
    new-instance v0, Lcom/amap/api/col/3sl/hy;

    invoke-virtual {v2}, Lcom/amap/api/col/3sl/ig;->a()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/hy;-><init>(Ljava/lang/String;)V

    throw v0

    .line 143
    :cond_3
    :goto_2
    new-instance v0, Lcom/amap/api/col/3sl/hy;

    invoke-direct {v0, v6}, Lcom/amap/api/col/3sl/hy;-><init>(Ljava/lang/String;)V

    throw v0

    .line 151
    :cond_4
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/ig;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 150
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 153
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/ig;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 152
    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "\u672a\u77e5\u7684\u9519\u8bef"

    .line 155
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/ig;->a()Ljava/lang/String;

    move-result-object v1

    .line 154
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 157
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/ig;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 156
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_3

    .line 161
    :cond_5
    new-instance v0, Lcom/amap/api/col/3sl/hy;

    invoke-virtual {v2}, Lcom/amap/api/col/3sl/ig;->a()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/hy;-><init>(Ljava/lang/String;)V

    throw v0

    .line 158
    :cond_6
    :goto_3
    new-instance v0, Lcom/amap/api/col/3sl/hy;

    invoke-direct {v0, v6}, Lcom/amap/api/col/3sl/hy;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7
    return-object v0
.end method


# virtual methods
.method protected a(Lcom/amap/api/col/3sl/ld;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/col/3sl/ld;",
            ")TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/hy;
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method protected abstract a(Ljava/lang/String;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/hy;
        }
    .end annotation
.end method

.method protected a([B)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/hy;
        }
    .end annotation

    const/4 v0, 0x0

    .line 82
    :try_start_0
    new-instance v1, Ljava/lang/String;

    const-string v2, "utf-8"

    invoke-direct {v1, p1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 84
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    move-object v1, v0

    :goto_0
    if-eqz v1, :cond_1

    const-string p1, ""

    .line 86
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    .line 93
    :cond_0
    invoke-static {v1}, Lcom/amap/api/col/3sl/ib;->a(Ljava/lang/String;)V

    .line 94
    invoke-virtual {p0, v1}, Lcom/amap/api/col/3sl/hz;->a(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_1
    return-object v0
.end method

.method protected abstract c()Ljava/lang/String;
.end method

.method public final d()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/hy;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/hz;->a:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 108
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/hz;->e()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Lcom/amap/api/col/3sl/hy; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 110
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 111
    throw v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getRequestHead()Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 196
    invoke-static {}, Lcom/amap/api/col/3sl/dy;->a()Lcom/amap/api/col/3sl/it;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 200
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/it;->b()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 203
    :goto_0
    new-instance v1, Ljava/util/Hashtable;

    const/16 v2, 0x10

    invoke-direct {v1, v2}, Ljava/util/Hashtable;-><init>(I)V

    const-string v2, "User-Agent"

    .line 204
    sget-object v3, Lcom/amap/api/col/3sl/x;->c:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Accept-Encoding"

    const-string v3, "gzip"

    .line 205
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    const-string v4, "3dmap"

    aput-object v4, v3, v0

    const-string v0, "platform=Android&sdkversion=%s&product=%s"

    invoke-static {v2, v0, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "platinfo"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/amap/api/col/3sl/hz;->c:Landroid/content/Context;

    .line 211
    invoke-static {v0}, Lcom/amap/api/col/3sl/ik;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "X-INFO"

    .line 209
    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/amap/api/col/3sl/hz;->c:Landroid/content/Context;

    .line 212
    invoke-static {v0}, Lcom/amap/api/col/3sl/ih;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "key"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "logversion"

    const-string v2, "2.1"

    .line 213
    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method
