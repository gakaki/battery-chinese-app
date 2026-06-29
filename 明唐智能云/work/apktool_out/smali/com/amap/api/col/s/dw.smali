.class public final Lcom/amap/api/col/s/dw;
.super Ljava/lang/Object;
.source "HttpUrlUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/s/dw$a;,
        Lcom/amap/api/col/s/dw$c;,
        Lcom/amap/api/col/s/dw$f;,
        Lcom/amap/api/col/s/dw$d;,
        Lcom/amap/api/col/s/dw$e;,
        Lcom/amap/api/col/s/dw$b;
    }
.end annotation


# static fields
.field private static k:Ljava/lang/ref/SoftReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/SoftReference<",
            "Ljavax/net/ssl/SSLContext;",
            ">;"
        }
    .end annotation
.end field

.field private static t:Ljava/lang/ref/SoftReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/SoftReference<",
            "Lcom/amap/api/col/s/dx;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:Z

.field private b:Ljavax/net/ssl/SSLContext;

.field private c:Ljava/net/Proxy;

.field private volatile d:Z

.field private e:J

.field private f:J

.field private g:Ljava/lang/String;

.field private h:Lcom/amap/api/col/s/dt$a;

.field private i:Lcom/amap/api/col/s/dw$d;

.field private j:Ljava/lang/String;

.field private l:Z

.field private m:Ljava/lang/String;

.field private n:Ljava/lang/String;

.field private o:Z

.field private p:Z

.field private q:Ljava/lang/String;

.field private r:Ljava/lang/String;

.field private s:Ljava/lang/String;

.field private u:Lcom/amap/api/col/s/dw$f;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>()V
    .locals 3

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 70
    iput-boolean v0, p0, Lcom/amap/api/col/s/dw;->d:Z

    const-wide/16 v1, -0x1

    .line 73
    iput-wide v1, p0, Lcom/amap/api/col/s/dw;->e:J

    const-wide/16 v1, 0x0

    .line 75
    iput-wide v1, p0, Lcom/amap/api/col/s/dw;->f:J

    const-string v1, ""

    .line 83
    iput-object v1, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    .line 88
    iput-boolean v0, p0, Lcom/amap/api/col/s/dw;->o:Z

    .line 89
    iput-boolean v0, p0, Lcom/amap/api/col/s/dw;->p:Z

    .line 90
    iput-object v1, p0, Lcom/amap/api/col/s/dw;->q:Ljava/lang/String;

    .line 91
    iput-object v1, p0, Lcom/amap/api/col/s/dw;->r:Ljava/lang/String;

    .line 826
    iput-object v1, p0, Lcom/amap/api/col/s/dw;->s:Ljava/lang/String;

    .line 1625
    new-instance v0, Lcom/amap/api/col/s/dw$f;

    invoke-direct {v0, p0}, Lcom/amap/api/col/s/dw$f;-><init>(Lcom/amap/api/col/s/dw;)V

    iput-object v0, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    .line 143
    invoke-static {}, Lcom/amap/api/col/s/bx;->d()V

    .line 3095
    :try_start_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    .line 3096
    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "-"

    .line 3097
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/s/dw;->g:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ht"

    const-string v2, "ic"

    .line 3099
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static a(Ljava/lang/Exception;)I
    .locals 1

    .line 1699
    instance-of v0, p0, Ljavax/net/ssl/SSLHandshakeException;

    if-eqz v0, :cond_0

    const/16 p0, 0x1005

    return p0

    .line 1701
    :cond_0
    instance-of v0, p0, Ljavax/net/ssl/SSLKeyException;

    if-eqz v0, :cond_1

    const/16 p0, 0x1006

    return p0

    .line 1703
    :cond_1
    instance-of v0, p0, Ljavax/net/ssl/SSLProtocolException;

    if-eqz v0, :cond_2

    const/16 p0, 0x1007

    return p0

    .line 1705
    :cond_2
    instance-of v0, p0, Ljavax/net/ssl/SSLPeerUnverifiedException;

    if-eqz v0, :cond_3

    const/16 p0, 0x1008

    return p0

    .line 1708
    :cond_3
    instance-of v0, p0, Ljava/net/ConnectException;

    if-eqz v0, :cond_4

    const/16 p0, 0x17d5

    return p0

    .line 1710
    :cond_4
    instance-of v0, p0, Ljava/net/SocketException;

    if-eqz v0, :cond_5

    const/16 p0, 0x17d6

    return p0

    .line 1712
    :cond_5
    instance-of v0, p0, Lorg/apache/http/conn/ConnectTimeoutException;

    if-eqz v0, :cond_6

    const/16 p0, 0x835

    return p0

    .line 1714
    :cond_6
    instance-of p0, p0, Ljava/net/SocketTimeoutException;

    if-eqz p0, :cond_7

    const/16 p0, 0x836

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method private a(Lcom/amap/api/col/s/dz;Z)Lcom/amap/api/col/s/dw$b;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/amap/api/col/s/bv;
        }
    .end annotation

    move-object v1, p0

    const-string v0, "TLS"

    .line 967
    iget-object v2, v1, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->t()Lcom/amap/api/col/s/dz$b;

    move-result-object v3

    .line 8820
    iget-object v4, v2, Lcom/amap/api/col/s/dw$f;->c:Lcom/amap/api/col/s/dw$c;

    iget-object v5, v2, Lcom/amap/api/col/s/dw$f;->h:Lcom/amap/api/col/s/dw;

    .line 9059
    iget-object v5, v5, Lcom/amap/api/col/s/dw;->g:Ljava/lang/String;

    .line 8820
    iput-object v5, v4, Lcom/amap/api/col/s/dw$c;->a:Ljava/lang/String;

    .line 8821
    iget-object v4, v2, Lcom/amap/api/col/s/dw$f;->c:Lcom/amap/api/col/s/dw$c;

    iput-object v3, v4, Lcom/amap/api/col/s/dw$c;->b:Lcom/amap/api/col/s/dz$b;

    .line 8822
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, v2, Lcom/amap/api/col/s/dw$f;->a:J

    .line 970
    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->g()Ljava/util/Map;

    move-result-object v2

    if-nez v2, :cond_0

    .line 973
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 977
    :cond_0
    iget-object v3, v1, Lcom/amap/api/col/s/dw;->i:Lcom/amap/api/col/s/dw$d;

    iget-object v4, v1, Lcom/amap/api/col/s/dw;->n:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/amap/api/col/s/dw$d;->a(Ljava/lang/String;)Lcom/amap/api/col/s/dw$e;

    move-result-object v3

    .line 980
    sget v4, Lcom/amap/api/col/s/dt;->a:I

    iget-object v5, v1, Lcom/amap/api/col/s/dw;->m:Ljava/lang/String;

    .line 9844
    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    .line 9845
    invoke-virtual {v6}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v7

    const-string v8, ""

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eq v4, v10, :cond_3

    const/4 v11, 0x2

    if-eq v4, v11, :cond_1

    move-object v4, v8

    :goto_0
    const/4 v11, 0x1

    goto :goto_2

    .line 9853
    :cond_1
    sget-object v4, Lcom/amap/api/col/s/dt;->c:Ljava/util/HashMap;

    if-eqz v4, :cond_2

    .line 9854
    sget-object v4, Lcom/amap/api/col/s/dt;->c:Ljava/util/HashMap;

    invoke-virtual {v4, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_1

    :cond_2
    move-object v4, v8

    :goto_1
    const/4 v11, 0x0

    goto :goto_2

    .line 9849
    :cond_3
    sget-object v4, Lcom/amap/api/col/s/dt;->b:Ljava/lang/String;

    goto :goto_0

    .line 9862
    :goto_2
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_5

    .line 9865
    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->v()V

    .line 9867
    invoke-virtual {v6}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/net/Uri$Builder;->encodedAuthority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v5

    .line 9868
    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    if-eqz v11, :cond_4

    if-eqz v2, :cond_4

    const-string v6, "targetHost"

    .line 9872
    invoke-interface {v2, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9873
    iput-object v7, v1, Lcom/amap/api/col/s/dw;->s:Ljava/lang/String;

    :cond_4
    if-eqz v11, :cond_5

    .line 9877
    iget-boolean v6, v1, Lcom/amap/api/col/s/dw;->a:Z

    if-eqz v6, :cond_5

    .line 9878
    invoke-virtual {v3, v4}, Lcom/amap/api/col/s/dw$e;->a(Ljava/lang/String;)V

    .line 980
    :cond_5
    iput-object v5, v1, Lcom/amap/api/col/s/dw;->m:Ljava/lang/String;

    .line 981
    new-instance v4, Ljava/net/URL;

    iget-object v5, v1, Lcom/amap/api/col/s/dw;->m:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 982
    iget-object v5, v1, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    move-object v6, p1

    invoke-virtual {v5, p1, v4}, Lcom/amap/api/col/s/dw$f;->a(Lcom/amap/api/col/s/dz;Ljava/net/URL;)V

    .line 986
    invoke-virtual {v4}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/amap/api/col/s/dw;->b(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->b_()Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->t()Lcom/amap/api/col/s/dz$b;

    move-result-object v4

    iget-object v5, v1, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    .line 10815
    iget-object v5, v5, Lcom/amap/api/col/s/dw$f;->c:Lcom/amap/api/col/s/dw$c;

    iget-object v5, v5, Lcom/amap/api/col/s/dw$c;->e:Ljava/lang/String;

    .line 11665
    invoke-direct {p0, v5}, Lcom/amap/api/col/s/dw;->a(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 11668
    invoke-virtual {v4}, Lcom/amap/api/col/s/dz$b;->b()Z

    move-result v7

    if-eqz v7, :cond_6

    sget-boolean v7, Lcom/amap/api/col/s/bx;->g:Z

    if-eqz v7, :cond_6

    :goto_3
    const/4 v4, 0x1

    goto :goto_4

    .line 11670
    :cond_6
    invoke-virtual {v4}, Lcom/amap/api/col/s/dz$b;->c()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-static {v5}, Lcom/amap/api/col/s/bx;->h(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_3

    :cond_7
    const/4 v4, 0x0

    :goto_4
    if-eqz v4, :cond_10

    .line 988
    :try_start_0
    iget-object v4, v1, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    .line 11827
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    iput-wide v11, v4, Lcom/amap/api/col/s/dw$f;->b:J

    .line 990
    iget-object v4, v1, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    .line 12815
    iget-object v4, v4, Lcom/amap/api/col/s/dw$f;->c:Lcom/amap/api/col/s/dw$c;

    iget-object v4, v4, Lcom/amap/api/col/s/dw$c;->e:Ljava/lang/String;

    .line 990
    invoke-static {v4}, Ljava/net/InetAddress;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v5, "]"

    const-string v7, "["

    if-eqz v4, :cond_d

    .line 991
    :try_start_1
    array-length v11, v4

    if-lez v11, :cond_d

    aget-object v11, v4, v9

    if-eqz v11, :cond_d

    .line 992
    invoke-static {}, Lcom/amap/api/col/s/bx;->a()Z

    move-result v11

    if-eqz v11, :cond_8

    invoke-static {}, Lcom/amap/api/col/s/bx;->b()Z

    move-result v11

    if-eqz v11, :cond_8

    const/4 v11, 0x1

    goto :goto_5

    :cond_8
    const/4 v11, 0x0

    :goto_5
    const-string v12, "---canUseIpv6---"

    .line 993
    invoke-static {v11}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    if-eqz v11, :cond_a

    const/4 v11, 0x0

    .line 995
    :goto_6
    array-length v12, v4

    if-ge v11, v12, :cond_c

    .line 996
    aget-object v12, v4, v11

    instance-of v12, v12, Ljava/net/Inet6Address;

    if-eqz v12, :cond_9

    .line 998
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v11, v4, v11

    invoke-virtual {v11}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_8

    :cond_9
    add-int/lit8 v11, v11, 0x1

    goto :goto_6

    :cond_a
    const/4 v11, 0x0

    .line 1003
    :goto_7
    array-length v12, v4

    if-ge v11, v12, :cond_c

    .line 1004
    aget-object v12, v4, v11

    instance-of v12, v12, Ljava/net/Inet4Address;

    if-eqz v12, :cond_b

    .line 1005
    aget-object v11, v4, v11

    invoke-virtual {v11}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v11

    goto :goto_8

    :cond_b
    add-int/lit8 v11, v11, 0x1

    goto :goto_7

    :cond_c
    move-object v11, v8

    .line 1012
    :goto_8
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_e

    .line 1013
    aget-object v4, v4, v9

    .line 1014
    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v11

    .line 1016
    instance-of v4, v4, Ljava/net/Inet6Address;

    if-eqz v4, :cond_e

    .line 1017
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_9

    :cond_d
    move-object v11, v8

    .line 1021
    :cond_e
    :goto_9
    iget-object v4, v1, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    const-string v12, "---onDNSEnd---ip="

    .line 12833
    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 12834
    iget-object v12, v4, Lcom/amap/api/col/s/dw$f;->c:Lcom/amap/api/col/s/dw$c;

    invoke-virtual {v11, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v5, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v12, Lcom/amap/api/col/s/dw$c;->c:Ljava/lang/String;

    .line 12835
    iget-object v5, v4, Lcom/amap/api/col/s/dw$f;->c:Lcom/amap/api/col/s/dw$c;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    iget-wide v12, v4, Lcom/amap/api/col/s/dw$f;->b:J

    sub-long/2addr v7, v12

    iput-wide v7, v5, Lcom/amap/api/col/s/dw$c;->g:J

    .line 1022
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_10

    .line 1023
    iget-object v4, v1, Lcom/amap/api/col/s/dw;->m:Ljava/lang/String;

    .line 13641
    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 13642
    invoke-virtual {v4}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v5

    .line 13644
    invoke-virtual {v4}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v4

    invoke-virtual {v4, v11}, Landroid/net/Uri$Builder;->encodedAuthority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v4

    .line 13646
    iput-object v5, v1, Lcom/amap/api/col/s/dw;->n:Ljava/lang/String;

    const-string v7, "host"

    .line 13648
    invoke-interface {v2, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 13649
    iget-boolean v7, v1, Lcom/amap/api/col/s/dw;->a:Z

    if-eqz v7, :cond_f

    .line 13650
    invoke-virtual {v3, v5}, Lcom/amap/api/col/s/dw$e;->b(Ljava/lang/String;)V

    .line 13652
    :cond_f
    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1023
    iput-object v4, v1, Lcom/amap/api/col/s/dw;->m:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_a

    :catchall_0
    nop

    .line 1031
    :cond_10
    :goto_a
    iget-boolean v4, v1, Lcom/amap/api/col/s/dw;->a:Z

    if-eqz v4, :cond_11

    .line 1032
    iget-object v4, v1, Lcom/amap/api/col/s/dw;->m:Ljava/lang/String;

    invoke-static {v4}, Lcom/amap/api/col/s/cc;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lcom/amap/api/col/s/dw;->m:Ljava/lang/String;

    .line 1035
    :cond_11
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u662f\u5426\u964d\u7ea7="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->t()Lcom/amap/api/col/s/dz$b;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, "-\u6700\u7ec8url="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/amap/api/col/s/dw;->m:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1036
    new-instance v4, Ljava/net/URL;

    iget-object v5, v1, Lcom/amap/api/col/s/dw;->m:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1038
    iget-object v5, v1, Lcom/amap/api/col/s/dw;->h:Lcom/amap/api/col/s/dt$a;

    const/4 v7, 0x0

    if-eqz v5, :cond_12

    .line 1039
    invoke-interface {v5}, Lcom/amap/api/col/s/dt$a;->a()Ljava/net/URLConnection;

    move-result-object v5

    goto :goto_b

    :cond_12
    move-object v5, v7

    :goto_b
    if-nez v5, :cond_14

    .line 1042
    iget-object v5, v1, Lcom/amap/api/col/s/dw;->c:Ljava/net/Proxy;

    if-eqz v5, :cond_13

    .line 1043
    invoke-virtual {v4, v5}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object v5

    goto :goto_c

    .line 1045
    :cond_13
    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v5

    .line 1049
    :cond_14
    :goto_c
    iget-boolean v4, v1, Lcom/amap/api/col/s/dw;->a:Z

    if-eqz v4, :cond_1b

    .line 13899
    :try_start_2
    sget-object v4, Lcom/amap/api/col/s/dw;->k:Ljava/lang/ref/SoftReference;

    if-eqz v4, :cond_15

    sget-object v4, Lcom/amap/api/col/s/dw;->k:Ljava/lang/ref/SoftReference;

    invoke-virtual {v4}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_16

    .line 13900
    :cond_15
    new-instance v4, Ljava/lang/ref/SoftReference;

    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v8

    invoke-direct {v4, v8}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    sput-object v4, Lcom/amap/api/col/s/dw;->k:Ljava/lang/ref/SoftReference;

    .line 13902
    :cond_16
    sget-object v4, Lcom/amap/api/col/s/dw;->k:Ljava/lang/ref/SoftReference;

    if-eqz v4, :cond_17

    .line 13903
    sget-object v4, Lcom/amap/api/col/s/dw;->k:Ljava/lang/ref/SoftReference;

    invoke-virtual {v4}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljavax/net/ssl/SSLContext;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_d

    :catchall_1
    :cond_17
    move-object v4, v7

    :goto_d
    if-nez v4, :cond_18

    .line 13910
    :try_start_3
    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v4

    .line 13913
    :cond_18
    invoke-virtual {v4, v7, v7, v7}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 13914
    iput-object v4, v1, Lcom/amap/api/col/s/dw;->b:Ljavax/net/ssl/SSLContext;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_e

    :catchall_2
    move-exception v0

    const-string v4, "ht"

    const-string v7, "ne"

    .line 13916
    invoke-static {v0, v4, v7}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1051
    :goto_e
    check-cast v5, Ljavax/net/ssl/HttpsURLConnection;

    .line 1052
    sget-boolean v0, Lcom/amap/api/col/s/bx$f;->a:Z

    if-eqz v0, :cond_1a

    .line 1053
    invoke-direct {p0}, Lcom/amap/api/col/s/dw;->b()Lcom/amap/api/col/s/dx;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 1055
    move-object v4, v5

    check-cast v4, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v4, v0}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 1056
    invoke-virtual {v0}, Lcom/amap/api/col/s/dx;->a()V

    goto :goto_f

    .line 1058
    :cond_19
    move-object v0, v5

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    iget-object v4, v1, Lcom/amap/api/col/s/dw;->b:Ljavax/net/ssl/SSLContext;

    invoke-virtual {v4}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    goto :goto_f

    .line 1061
    :cond_1a
    move-object v0, v5

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    iget-object v4, v1, Lcom/amap/api/col/s/dw;->b:Ljavax/net/ssl/SSLContext;

    invoke-virtual {v4}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 1063
    :goto_f
    move-object v0, v5

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, v3}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    goto :goto_10

    .line 1065
    :cond_1b
    check-cast v5, Ljava/net/HttpURLConnection;

    .line 1069
    :goto_10
    sget-object v0, Landroid/os/Build$VERSION;->SDK:Ljava/lang/String;

    if-eqz v0, :cond_1c

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0xd

    if-le v0, v3, :cond_1c

    const-string v0, "Connection"

    const-string v3, "close"

    .line 1070
    invoke-virtual {v5, v0, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1072
    :cond_1c
    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->u()I

    move-result v0

    int-to-long v3, v0

    iget-object v0, v1, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    .line 14854
    iget-object v0, v0, Lcom/amap/api/col/s/dw$f;->c:Lcom/amap/api/col/s/dw$c;

    iget-wide v6, v0, Lcom/amap/api/col/s/dw$c;->g:J

    const-wide/16 v11, 0x3e8

    .line 1072
    div-long/2addr v6, v11

    sub-long/2addr v3, v6

    long-to-int v0, v3

    .line 1073
    invoke-direct {p0, v2, v5}, Lcom/amap/api/col/s/dw;->a(Ljava/util/Map;Ljava/net/HttpURLConnection;)V

    .line 1074
    invoke-virtual {v5, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1075
    invoke-virtual {v5, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    if-eqz p2, :cond_1d

    const-string v0, "POST"

    .line 1077
    invoke-virtual {v5, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 1078
    invoke-virtual {v5, v9}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 1079
    invoke-virtual {v5, v10}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 1080
    invoke-virtual {v5, v10}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    goto :goto_11

    :cond_1d
    const-string v0, "GET"

    .line 1082
    invoke-virtual {v5, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 1083
    invoke-virtual {v5, v10}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 1086
    :goto_11
    new-instance v0, Lcom/amap/api/col/s/dw$b;

    invoke-direct {v0, v5}, Lcom/amap/api/col/s/dw$b;-><init>(Ljava/net/HttpURLConnection;)V

    return-object v0
.end method

.method private a(Lcom/amap/api/col/s/dw$b;)Lcom/amap/api/col/s/ea;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/s/bv;,
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "par"

    const-string v1, "ht"

    const-string v2, ""

    const/4 v3, 0x0

    .line 1183
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/s/dv;->a()V

    .line 1185
    iget-object p1, p1, Lcom/amap/api/col/s/dw$b;->a:Ljava/net/HttpURLConnection;

    .line 1190
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v4

    .line 1192
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v4, :cond_8

    const-string v9, "gsid"

    .line 1196
    invoke-interface {v4, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    if-eqz v9, :cond_0

    .line 1197
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    if-lez v10, :cond_0

    .line 1198
    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    move-object v2, v9

    .line 1200
    :cond_0
    iget-object v9, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-static {v4}, Lcom/amap/api/col/s/dw;->b(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v10

    .line 14889
    iget-object v9, v9, Lcom/amap/api/col/s/dw$f;->c:Lcom/amap/api/col/s/dw$c;

    iput-object v10, v9, Lcom/amap/api/col/s/dw$c;->k:Ljava/lang/String;
    :try_end_0
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_0 .. :try_end_0} :catch_b
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_9
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    .line 1203
    :try_start_1
    iget-object v9, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_8

    .line 1205
    iget-boolean v9, p0, Lcom/amap/api/col/s/dw;->o:Z

    if-eqz v9, :cond_2

    const-string v9, "sc"

    .line 1206
    invoke-interface {v4, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 1208
    invoke-direct {p0, v4, v8}, Lcom/amap/api/col/s/dw;->a(Ljava/util/Map;Z)Z

    move-result v9

    const/4 v10, 0x1

    goto :goto_0

    .line 1211
    :cond_1
    iget-object v9, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    invoke-static {v9}, Lcom/amap/api/col/s/bx;->e(Ljava/lang/String;)V

    const/4 v9, 0x0

    const/4 v10, 0x0

    goto :goto_0

    .line 1215
    :cond_2
    invoke-direct {p0, v4, v7}, Lcom/amap/api/col/s/dw;->a(Ljava/util/Map;Z)Z

    move-result v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v10, 0x2

    :goto_0
    if-eqz v9, :cond_7

    .line 1218
    :try_start_2
    iget-object v11, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    const-string v12, "loc"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5

    .line 1220
    iget-object v11, p0, Lcom/amap/api/col/s/dw;->s:Ljava/lang/String;

    .line 1221
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_3

    .line 1222
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v11

    invoke-virtual {v11}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v11

    .line 1224
    :cond_3
    iget-object v12, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    if-ne v10, v6, :cond_4

    const/4 v10, 0x1

    goto :goto_1

    :cond_4
    const/4 v10, 0x0

    :goto_1
    iget-object v13, p0, Lcom/amap/api/col/s/dw;->n:Ljava/lang/String;

    invoke-static {v12, v10, v11, v11, v13}, Lcom/amap/api/col/s/bx;->a(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 1226
    :cond_5
    iget-object v11, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    if-ne v10, v6, :cond_6

    const/4 v10, 0x1

    goto :goto_2

    :cond_6
    const/4 v10, 0x0

    :goto_2
    invoke-static {v11, v10}, Lcom/amap/api/col/s/bx;->b(Ljava/lang/String;Z)V

    goto :goto_3

    :catchall_0
    nop

    goto :goto_3

    :cond_7
    if-ne v10, v7, :cond_9

    .line 1231
    iget-object v10, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    invoke-static {v8, v10}, Lcom/amap/api/col/s/dv;->a(ZLjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_1
    :cond_8
    const/4 v9, 0x0

    :cond_9
    :goto_3
    const/16 v10, 0xc8

    if-ne v5, v10, :cond_d

    .line 1254
    :try_start_3
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_3
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_3 .. :try_end_3} :catch_b
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_a
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_9
    .catchall {:try_start_3 .. :try_end_3} :catchall_9

    .line 1255
    :try_start_4
    iget-object v10, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    .line 15879
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    iput-wide v11, v10, Lcom/amap/api/col/s/dw$f;->b:J

    .line 1256
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v10
    :try_end_4
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_4 .. :try_end_4} :catch_8
    .catch Ljava/net/SocketTimeoutException; {:try_start_4 .. :try_end_4} :catch_7
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_6
    .catchall {:try_start_4 .. :try_end_4} :catchall_8

    .line 1257
    :try_start_5
    new-instance v11, Ljava/io/PushbackInputStream;

    invoke-direct {v11, v10, v6}, Ljava/io/PushbackInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_5
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Ljava/net/SocketTimeoutException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    :try_start_6
    new-array v6, v6, [B

    .line 1260
    invoke-virtual {v11, v6}, Ljava/io/PushbackInputStream;->read([B)I

    .line 1261
    invoke-virtual {v11, v6}, Ljava/io/PushbackInputStream;->unread([B)V

    .line 1273
    aget-byte v12, v6, v8

    const/16 v13, 0x1f

    if-ne v12, v13, :cond_a

    aget-byte v6, v6, v7

    const/16 v7, -0x75

    if-ne v6, v7, :cond_a

    .line 1274
    new-instance v6, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v6, v11}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v3, v6

    goto :goto_4

    :cond_a
    move-object v3, v11

    :goto_4
    const/16 v6, 0x400

    new-array v6, v6, [B

    .line 1282
    :goto_5
    invoke-virtual {v3, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    const/4 v12, -0x1

    if-eq v7, v12, :cond_b

    .line 1283
    invoke-virtual {v5, v6, v8, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_5

    .line 1285
    :cond_b
    iget-object v6, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {v6}, Lcom/amap/api/col/s/dw$f;->c()V

    .line 1290
    invoke-static {}, Lcom/amap/api/col/s/df;->b()V

    .line 1291
    new-instance v6, Lcom/amap/api/col/s/ea;

    invoke-direct {v6}, Lcom/amap/api/col/s/ea;-><init>()V

    .line 1292
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v7

    iput-object v7, v6, Lcom/amap/api/col/s/ea;->a:[B

    .line 1293
    iput-object v4, v6, Lcom/amap/api/col/s/ea;->b:Ljava/util/Map;

    .line 1294
    iget-object v4, p0, Lcom/amap/api/col/s/dw;->g:Ljava/lang/String;

    iput-object v4, v6, Lcom/amap/api/col/s/ea;->c:Ljava/lang/String;

    .line 1295
    iput-object v2, v6, Lcom/amap/api/col/s/ea;->d:Ljava/lang/String;

    .line 1296
    iput-boolean v9, v6, Lcom/amap/api/col/s/ea;->e:Z

    .line 1297
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object p1

    invoke-static {p1, v6}, Lcom/amap/api/col/s/dv;->a(Ljava/net/URL;Lcom/amap/api/col/s/ea;)V

    .line 1300
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    iget-object v4, v6, Lcom/amap/api/col/s/ea;->a:[B

    array-length v4, v4

    int-to-long v7, v4

    invoke-virtual {p1, v7, v8}, Lcom/amap/api/col/s/dw$f;->a(J)V
    :try_end_6
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .line 1319
    :try_start_7
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_6

    :catchall_2
    move-exception p1

    .line 1321
    invoke-static {p1, v1, v0}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_6
    if-eqz v10, :cond_c

    .line 1328
    :try_start_8
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception p1

    .line 1330
    invoke-static {p1, v1, v0}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1337
    :cond_c
    :goto_7
    :try_start_9
    invoke-virtual {v11}, Ljava/io/PushbackInputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_8

    :catchall_4
    move-exception p1

    .line 1339
    invoke-static {p1, v1, v0}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1346
    :goto_8
    :try_start_a
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_9

    :catchall_5
    move-exception p1

    .line 1348
    invoke-static {p1, v1, v0}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_9
    return-object v6

    :catchall_6
    move-exception p1

    move-object v4, v3

    goto :goto_a

    :catch_0
    move-exception p1

    move-object v4, v3

    goto :goto_b

    :catch_1
    move-exception p1

    move-object v2, v3

    goto :goto_c

    :catch_2
    move-exception p1

    move-object v2, v3

    goto :goto_d

    :catchall_7
    move-exception p1

    move-object v4, v3

    move-object v11, v4

    goto :goto_a

    :catch_3
    move-exception p1

    move-object v4, v3

    move-object v11, v4

    goto :goto_b

    :catch_4
    move-exception p1

    move-object v2, v3

    move-object v11, v2

    goto :goto_c

    :catch_5
    move-exception p1

    move-object v2, v3

    move-object v11, v2

    goto :goto_d

    :catchall_8
    move-exception p1

    move-object v4, v3

    move-object v10, v4

    move-object v11, v10

    :goto_a
    move-object v3, v5

    goto/16 :goto_11

    :catch_6
    move-exception p1

    move-object v4, v3

    move-object v10, v4

    move-object v11, v10

    :goto_b
    move-object v3, v5

    goto/16 :goto_e

    :catch_7
    move-exception p1

    move-object v2, v3

    move-object v10, v2

    move-object v11, v10

    :goto_c
    move-object v3, v5

    goto/16 :goto_f

    :catch_8
    move-exception p1

    move-object v2, v3

    move-object v10, v2

    move-object v11, v10

    :goto_d
    move-object v3, v5

    goto/16 :goto_10

    .line 1240
    :cond_d
    :try_start_b
    new-instance v6, Lcom/amap/api/col/s/bv;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u7f51\u7edc\u5f02\u5e38\u539f\u56e0\uff1a"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1241
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " \u7f51\u7edc\u5f02\u5e38\u72b6\u6001\u7801\uff1a"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "  "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/amap/api/col/s/dw;->g:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/amap/api/col/s/dw;->g:Ljava/lang/String;

    invoke-direct {v6, v7, v2, v8}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1245
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Lcom/amap/api/col/s/bv;->a(Ljava/lang/String;)V

    .line 1246
    invoke-virtual {v6, v4}, Lcom/amap/api/col/s/bv;->a(Ljava/util/Map;)V

    .line 1247
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1, v5}, Lcom/amap/api/col/s/dw$f;->b(I)V

    .line 1248
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    const/16 v4, 0xa

    invoke-virtual {p1, v4}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 1249
    invoke-virtual {v6}, Lcom/amap/api/col/s/bv;->h()I

    .line 1250
    throw v6
    :try_end_b
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_b .. :try_end_b} :catch_b
    .catch Ljava/net/SocketTimeoutException; {:try_start_b .. :try_end_b} :catch_a
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_9
    .catchall {:try_start_b .. :try_end_b} :catchall_9

    :catchall_9
    move-exception p1

    move-object v4, v3

    move-object v10, v4

    move-object v11, v10

    goto :goto_11

    :catch_9
    move-exception p1

    move-object v4, v3

    move-object v10, v4

    move-object v11, v10

    .line 1307
    :goto_e
    :try_start_c
    instance-of v5, p1, Ljava/io/InterruptedIOException;

    if-eqz v5, :cond_f

    .line 1308
    new-instance v5, Lcom/amap/api/col/s/bv;

    const-string v6, "IO \u64cd\u4f5c\u5f02\u5e38 - IOException"

    iget-object v7, p0, Lcom/amap/api/col/s/dw;->g:Ljava/lang/String;

    invoke-direct {v5, v6, v2, v7}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1309
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_e

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v2, "thread interrupted"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e

    .line 1310
    invoke-virtual {v5}, Lcom/amap/api/col/s/bv;->j()V

    .line 1312
    :cond_e
    throw v5

    .line 1314
    :cond_f
    throw p1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_a

    :catchall_a
    move-exception p1

    goto :goto_11

    :catch_a
    move-exception p1

    move-object v2, v3

    move-object v10, v2

    move-object v11, v10

    .line 1305
    :goto_f
    :try_start_d
    throw p1

    :catch_b
    move-exception p1

    move-object v2, v3

    move-object v10, v2

    move-object v11, v10

    .line 1303
    :goto_10
    throw p1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_b

    :catchall_b
    move-exception p1

    move-object v4, v2

    :goto_11
    if-eqz v3, :cond_10

    .line 1319
    :try_start_e
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_c

    goto :goto_12

    :catchall_c
    move-exception v2

    .line 1321
    invoke-static {v2, v1, v0}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    :goto_12
    if-eqz v10, :cond_11

    .line 1328
    :try_start_f
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_d

    goto :goto_13

    :catchall_d
    move-exception v2

    .line 1330
    invoke-static {v2, v1, v0}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    :goto_13
    if-eqz v11, :cond_12

    .line 1337
    :try_start_10
    invoke-virtual {v11}, Ljava/io/PushbackInputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_e

    goto :goto_14

    :catchall_e
    move-exception v2

    .line 1339
    invoke-static {v2, v1, v0}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    :goto_14
    if-eqz v4, :cond_13

    .line 1346
    :try_start_11
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_f

    goto :goto_15

    :catchall_f
    move-exception v2

    .line 1348
    invoke-static {v2, v1, v0}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1352
    :cond_13
    :goto_15
    throw p1
.end method

.method static synthetic a(Lcom/amap/api/col/s/dw;)Ljava/lang/String;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/amap/api/col/s/dw;->n:Ljava/lang/String;

    return-object p0
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 2155
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 2157
    sget-object v1, Lcom/amap/api/col/s/bx;->c:Landroid/content/Context;

    if-eqz v1, :cond_0

    .line 2158
    sget-object v1, Lcom/amap/api/col/s/bx;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/amap/api/col/s/ci;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 p0, 0x1

    aput-object p1, v2, p0

    const/4 p0, 0x2

    aput-object v0, v2, p0

    const/4 p0, 0x3

    aput-object v1, v2, p0

    const-string p0, "platform=Android&sdkversion=%s&product=%s&manufacture=%s&abitype=%s"

    .line 2160
    invoke-static {p0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static a(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 167
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 170
    :cond_0
    sget-object v0, Lcom/amap/api/col/s/dt;->e:Ljava/util/HashMap;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    .line 172
    sget-object v0, Lcom/amap/api/col/s/dt;->e:Ljava/util/HashMap;

    invoke-interface {p1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    goto :goto_0

    .line 175
    :cond_1
    sget-object p1, Lcom/amap/api/col/s/dt;->e:Ljava/util/HashMap;

    :cond_2
    :goto_0
    if-eqz p1, :cond_c

    .line 179
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    if-gtz v0, :cond_3

    goto/16 :goto_3

    :cond_3
    const-string v0, "?"

    .line 185
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_7

    .line 187
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 188
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 189
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 190
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 191
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_5

    const-string v4, ""

    .line 195
    :cond_5
    invoke-static {v5}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 197
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, ".*[\\?\\&]"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "=.*"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_4

    .line 199
    invoke-interface {v2, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_6
    move-object p1, v2

    .line 206
    :cond_7
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v2

    if-nez v2, :cond_8

    return-object p0

    .line 210
    :cond_8
    invoke-static {p1}, Lcom/amap/api/col/s/dw;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    .line 211
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 213
    invoke-virtual {v2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-ltz v1, :cond_9

    .line 215
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "&"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_a

    .line 216
    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_2

    .line 219
    :cond_9
    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_a
    :goto_2
    if-eqz p1, :cond_b

    .line 223
    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 225
    :cond_b
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_c
    :goto_3
    return-object p0
.end method

.method static a(Ljava/util/Map;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p0, :cond_3

    .line 1598
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1599
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1600
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1601
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_0

    const-string v1, ""

    .line 1605
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_1

    const-string v3, "&"

    .line 1606
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1608
    :cond_1
    invoke-static {v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "="

    .line 1609
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1610
    invoke-static {v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1613
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public static a()V
    .locals 0

    return-void
.end method

.method private a(Ljava/util/Map;Ljava/net/HttpURLConnection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/net/HttpURLConnection;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 1435
    :try_start_0
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1436
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p2, v1, v2}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1439
    :cond_0
    sget-object p1, Lcom/amap/api/col/s/dt;->d:Ljava/util/HashMap;

    if-eqz p1, :cond_1

    .line 1440
    sget-object p1, Lcom/amap/api/col/s/dt;->d:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1441
    sget-object v1, Lcom/amap/api/col/s/dt;->d:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1444
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->m:Ljava/lang/String;

    const-string v0, "/v3/iasdkauth"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, ""

    if-nez p1, :cond_3

    .line 1448
    :try_start_1
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 1449
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    invoke-static {p1}, Lcom/amap/api/col/s/bx;->d(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    .line 1450
    iput-boolean p1, p0, Lcom/amap/api/col/s/dw;->o:Z

    .line 1451
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    invoke-static {p1}, Lcom/amap/api/col/s/bx;->f(Ljava/lang/String;)Lcom/amap/api/col/s/bx$g;

    move-result-object p1

    const-string v1, "lct"

    .line 1452
    iget-wide v2, p1, Lcom/amap/api/col/s/bx$g;->a:J

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "lct-info"

    .line 1453
    iget-object p1, p1, Lcom/amap/api/col/s/bx$g;->b:Ljava/lang/String;

    invoke-virtual {p2, v1, p1}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1455
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    invoke-static {p1}, Lcom/amap/api/col/s/bx;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "aks"

    .line 1456
    invoke-static {p1}, Lcom/amap/api/col/s/bx;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v1, p1}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1458
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    invoke-static {p1}, Lcom/amap/api/col/s/bx;->b(Ljava/lang/String;)Lcom/amap/api/col/s/ch;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 1459
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    invoke-static {p1}, Lcom/amap/api/col/s/bx;->b(Ljava/lang/String;)Lcom/amap/api/col/s/ch;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/col/s/ch;->c()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_2
    move-object p1, v0

    :goto_2
    const-string v1, "lct-args"

    .line 1461
    iget-object v2, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    invoke-static {p1, v2}, Lcom/amap/api/col/s/dw;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v1, p1}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const-string p1, "csid"

    .line 1466
    iget-object v1, p0, Lcom/amap/api/col/s/dw;->g:Ljava/lang/String;

    invoke-virtual {p2, p1, v1}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1467
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    .line 16815
    iget-object p1, p1, Lcom/amap/api/col/s/dw$f;->c:Lcom/amap/api/col/s/dw$c;

    iget-object p1, p1, Lcom/amap/api/col/s/dw$c;->e:Ljava/lang/String;

    .line 1467
    invoke-direct {p0, p1}, Lcom/amap/api/col/s/dw;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1468
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    .line 16844
    iget-object v1, p1, Lcom/amap/api/col/s/dw$f;->c:Lcom/amap/api/col/s/dw$c;

    iget-object v1, v1, Lcom/amap/api/col/s/dw$c;->c:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_3

    .line 16847
    :cond_4
    iget-object v0, p1, Lcom/amap/api/col/s/dw$f;->c:Lcom/amap/api/col/s/dw$c;

    iget-object v0, v0, Lcom/amap/api/col/s/dw$c;->c:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    const-string v1, "YXBtX25ldHdvcmtf"

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/s/dp;->a([B[B)[B

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/s/cb;->b([B)Ljava/lang/String;

    move-result-object v0

    .line 16848
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u4e0a\u62a5\u672c\u6b21\u8bf7\u6c42serverIp:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/amap/api/col/s/dw$f;->c:Lcom/amap/api/col/s/dw$c;

    iget-object p1, p1, Lcom/amap/api/col/s/dw$c;->c:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u52a0\u5bc6\u540e\uff1a"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1469
    :goto_3
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_5

    const-string p1, "sip"

    .line 1470
    invoke-virtual {p2, p1, v0}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1473
    :cond_5
    sget-boolean p1, Lcom/amap/api/col/s/bx;->j:Z

    if-eqz p1, :cond_6

    .line 1474
    invoke-static {}, Lcom/amap/api/col/s/bx;->f()Lcom/amap/api/col/s/dw$c;

    move-result-object p1

    if-eqz p1, :cond_6

    const-string v0, "nls"

    .line 1476
    invoke-virtual {p1}, Lcom/amap/api/col/s/dw$c;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1477
    iget-object v0, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    .line 16986
    iput-object p1, v0, Lcom/amap/api/col/s/dw$f;->e:Lcom/amap/api/col/s/dw$c;

    .line 1480
    :cond_6
    invoke-static {}, Lcom/amap/api/col/s/bx;->e()Lcom/amap/api/col/s/dw$a;

    move-result-object p1

    if-eqz p1, :cond_7

    const-string v0, "nlf"

    .line 1482
    invoke-virtual {p1}, Lcom/amap/api/col/s/dw$a;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1483
    iget-object p2, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    .line 17981
    iput-object p1, p2, Lcom/amap/api/col/s/dw$f;->d:Lcom/amap/api/col/s/dw$a;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_7
    return-void

    :catchall_0
    move-exception p1

    const-string p2, "ht"

    const-string v0, "adh"

    .line 1487
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/s/dw;Ljava/lang/String;)Z
    .locals 0

    .line 59
    invoke-direct {p0, p1}, Lcom/amap/api/col/s/dw;->a(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private a(Ljava/lang/String;)Z
    .locals 2

    .line 1684
    iget-boolean v0, p0, Lcom/amap/api/col/s/dw;->l:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/s/dw;->n:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/s/dw;->n:Ljava/lang/String;

    const-string v1, "rest"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/s/dw;->n:Ljava/lang/String;

    const-string v1, "apilocate"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1685
    :cond_0
    invoke-static {p1}, Lcom/amap/api/col/s/dw;->b(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method private a(Ljava/util/Map;Z)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;Z)Z"
        }
    .end annotation

    const-string v0, "#"

    const-string v1, "lct"

    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_0
    const-string v4, "sc"

    .line 1388
    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    if-eqz v4, :cond_1

    .line 1389
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_1

    .line 1390
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1391
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 1392
    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    :goto_0
    const/4 v0, 0x1

    goto :goto_1

    .line 1396
    :cond_0
    invoke-virtual {v4, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1397
    array-length v4, v0

    if-le v4, v2, :cond_1

    const-string v4, "1"

    .line 1398
    aget-object v0, v0, v2

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_1
    if-nez v0, :cond_2

    return v3

    :cond_2
    if-eqz p2, :cond_4

    .line 1411
    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 1412
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_3

    .line 1413
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_3

    .line 1414
    invoke-static {p1}, Lcom/amap/api/col/s/bx;->a(Ljava/util/List;)J

    move-result-wide p1

    .line 1415
    iget-object v0, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Lcom/amap/api/col/s/bx;->a(Ljava/lang/String;J)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v2, p1

    goto :goto_2

    :catchall_0
    :cond_3
    const/4 v2, 0x0

    :cond_4
    :goto_2
    return v2
.end method

.method private b()Lcom/amap/api/col/s/dx;
    .locals 5

    const/4 v0, 0x0

    .line 927
    :try_start_0
    sget-object v1, Lcom/amap/api/col/s/dw;->t:Ljava/lang/ref/SoftReference;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/amap/api/col/s/dw;->t:Ljava/lang/ref/SoftReference;

    invoke-virtual {v1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1

    .line 928
    :cond_0
    new-instance v1, Ljava/lang/ref/SoftReference;

    new-instance v2, Lcom/amap/api/col/s/dx;

    sget-object v3, Lcom/amap/api/col/s/bx;->c:Landroid/content/Context;

    iget-object v4, p0, Lcom/amap/api/col/s/dw;->b:Ljavax/net/ssl/SSLContext;

    invoke-direct {v2, v3, v4}, Lcom/amap/api/col/s/dx;-><init>(Landroid/content/Context;Ljavax/net/ssl/SSLContext;)V

    invoke-direct {v1, v2}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/amap/api/col/s/dw;->t:Ljava/lang/ref/SoftReference;

    .line 930
    :cond_1
    sget-object v1, Lcom/amap/api/col/s/dw;->k:Ljava/lang/ref/SoftReference;

    if-eqz v1, :cond_2

    .line 931
    sget-object v1, Lcom/amap/api/col/s/dw;->t:Ljava/lang/ref/SoftReference;

    invoke-virtual {v1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/s/dx;

    goto :goto_0

    :cond_2
    move-object v1, v0

    :goto_0
    if-nez v1, :cond_3

    .line 935
    new-instance v1, Lcom/amap/api/col/s/dx;

    sget-object v2, Lcom/amap/api/col/s/bx;->c:Landroid/content/Context;

    iget-object v3, p0, Lcom/amap/api/col/s/dw;->b:Ljavax/net/ssl/SSLContext;

    invoke-direct {v1, v2, v3}, Lcom/amap/api/col/s/dx;-><init>(Landroid/content/Context;Ljavax/net/ssl/SSLContext;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    return-object v1

    :catchall_0
    move-exception v1

    const-string v2, "ht"

    const-string v3, "gsf"

    .line 939
    invoke-static {v1, v2, v3}, Lcom/amap/api/col/s/df;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static b(Ljava/util/Map;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string v0, "#"

    const-string v1, ""

    :try_start_0
    const-string v2, "sc"

    .line 1364
    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_1

    .line 1365
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_1

    const/4 v2, 0x0

    .line 1366
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 1367
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 1368
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    :goto_0
    move-object v1, p0

    goto :goto_1

    .line 1371
    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 1372
    array-length v0, p0

    const/4 v3, 0x1

    if-le v0, v3, :cond_1

    .line 1373
    aget-object p0, p0, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_1
    :goto_1
    return-object v1
.end method

.method static synthetic b(Lcom/amap/api/col/s/dw;)Z
    .locals 0

    .line 59
    iget-boolean p0, p0, Lcom/amap/api/col/s/dw;->p:Z

    return p0
.end method

.method private static b(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "rest"

    .line 1689
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "apilocate"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private c(Lcom/amap/api/col/s/dz;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/s/bv;
        }
    .end annotation

    .line 104
    new-instance v0, Lcom/amap/api/col/s/dw$d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/amap/api/col/s/dw$d;-><init>(B)V

    iput-object v0, p0, Lcom/amap/api/col/s/dw;->i:Lcom/amap/api/col/s/dw$d;

    .line 107
    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->x()Z

    move-result v0

    iput-boolean v0, p0, Lcom/amap/api/col/s/dw;->p:Z

    .line 108
    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->n()Ljava/net/Proxy;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/s/dw;->c:Ljava/net/Proxy;

    .line 109
    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->s()Lcom/amap/api/col/s/dt$a;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/s/dw;->h:Lcom/amap/api/col/s/dt$a;

    .line 110
    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->p()Z

    move-result v0

    iput-boolean v0, p0, Lcom/amap/api/col/s/dw;->l:Z

    .line 111
    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->y()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    .line 112
    invoke-static {}, Lcom/amap/api/col/s/cc;->a()Lcom/amap/api/col/s/cc;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->r()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/s/cc;->b(Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/amap/api/col/s/dw;->a:Z

    .line 113
    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->t()Lcom/amap/api/col/s/dz$b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/s/dz$b;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->l()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->k()Ljava/lang/String;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/amap/api/col/s/dw;->m:Ljava/lang/String;

    .line 115
    iget-object v1, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/amap/api/col/s/dv;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/s/dw;->m:Ljava/lang/String;

    .line 116
    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->i()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/s/dw;->n:Ljava/lang/String;

    .line 117
    iget-object v0, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    const-string v1, "loc"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 118
    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->k()Ljava/lang/String;

    move-result-object v0

    .line 119
    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->l()Ljava/lang/String;

    move-result-object p1

    .line 120
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 123
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/s/dw;->r:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    .line 127
    :cond_1
    :goto_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 130
    :try_start_1
    iget-object v0, p0, Lcom/amap/api/col/s/dw;->n:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 132
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->n:Ljava/lang/String;

    iput-object p1, p0, Lcom/amap/api/col/s/dw;->q:Ljava/lang/String;

    return-void

    .line 134
    :cond_2
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/s/dw;->q:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_3
    return-void
.end method


# virtual methods
.method final a(Lcom/amap/api/col/s/dz;)Lcom/amap/api/col/s/ea;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/s/bv;
        }
    .end annotation

    const-string v0, "mgr"

    const-string v1, "ht"

    const-string v2, "\u672a\u77e5\u7684\u9519\u8bef"

    const-string v3, "IO \u64cd\u4f5c\u5f02\u5e38 - IOException"

    const/4 v4, 0x2

    const/4 v5, 0x6

    const/4 v6, 0x7

    const/16 v7, 0x9

    const/4 v8, 0x0

    .line 539
    :try_start_0
    invoke-direct {p0, p1}, Lcom/amap/api/col/s/dw;->c(Lcom/amap/api/col/s/dz;)V

    .line 540
    iget-object v9, p0, Lcom/amap/api/col/s/dw;->m:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->f()Ljava/util/Map;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/amap/api/col/s/dw;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/amap/api/col/s/dw;->m:Ljava/lang/String;

    .line 543
    iget-object v10, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    invoke-static {v9, v10}, Lcom/amap/api/col/s/dv;->b(Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/s/ea;

    move-result-object v9
    :try_end_0
    .catch Ljava/net/ConnectException; {:try_start_0 .. :try_end_0} :catch_9
    .catch Ljavax/net/ssl/SSLException; {:try_start_0 .. :try_end_0} :catch_8
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/InterruptedIOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/amap/api/col/s/bv; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v9, :cond_0

    .line 627
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1}, Lcom/amap/api/col/s/dw$f;->d()V

    return-object v9

    :cond_0
    const/4 v9, 0x0

    .line 548
    :try_start_1
    invoke-direct {p0, p1, v9}, Lcom/amap/api/col/s/dw;->a(Lcom/amap/api/col/s/dz;Z)Lcom/amap/api/col/s/dw$b;

    move-result-object p1

    .line 549
    iget-object v8, p1, Lcom/amap/api/col/s/dw$b;->a:Ljava/net/HttpURLConnection;

    .line 550
    iget-object v9, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    .line 5859
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    iput-wide v10, v9, Lcom/amap/api/col/s/dw$f;->b:J

    .line 551
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->connect()V

    .line 552
    iget-object v9, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {v9}, Lcom/amap/api/col/s/dw$f;->a()V

    .line 553
    invoke-direct {p0, p1}, Lcom/amap/api/col/s/dw;->a(Lcom/amap/api/col/s/dw$b;)Lcom/amap/api/col/s/ea;

    move-result-object p1

    .line 554
    iget-object v9, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {v9, p1}, Lcom/amap/api/col/s/dw$f;->a(Lcom/amap/api/col/s/ea;)V
    :try_end_1
    .catch Ljava/net/ConnectException; {:try_start_1 .. :try_end_1} :catch_9
    .catch Ljavax/net/ssl/SSLException; {:try_start_1 .. :try_end_1} :catch_8
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_1 .. :try_end_1} :catch_7
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_6
    .catch Ljava/net/UnknownHostException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/net/SocketException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/io/InterruptedIOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lcom/amap/api/col/s/bv; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v8, :cond_1

    .line 620
    :try_start_2
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 622
    invoke-static {v2, v1, v0}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 627
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {v0}, Lcom/amap/api/col/s/dw$f;->d()V

    return-object p1

    :catchall_1
    move-exception p1

    .line 605
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 606
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1, v7}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 607
    new-instance p1, Lcom/amap/api/col/s/bv;

    invoke-direct {p1, v2}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_0
    move-exception p1

    .line 595
    invoke-virtual {p1}, Lcom/amap/api/col/s/bv;->i()Z

    move-result v2

    if-nez v2, :cond_2

    .line 599
    invoke-virtual {p1}, Lcom/amap/api/col/s/bv;->g()I

    move-result v2

    const/16 v3, 0xa

    if-eq v2, v3, :cond_2

    .line 600
    iget-object v2, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1}, Lcom/amap/api/col/s/bv;->f()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 603
    :cond_2
    throw p1

    .line 591
    :catch_1
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1, v6}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 592
    new-instance p1, Lcom/amap/api/col/s/bv;

    invoke-direct {p1, v3}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    .line 587
    :catch_2
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    const/16 v3, 0x1bbd

    invoke-virtual {p1, v3}, Lcom/amap/api/col/s/dw$f;->b(I)V

    .line 588
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1, v6}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 589
    new-instance p1, Lcom/amap/api/col/s/bv;

    invoke-direct {p1, v2}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_3
    move-exception p1

    .line 583
    iget-object v2, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-static {p1}, Lcom/amap/api/col/s/dw;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/amap/api/col/s/dw$f;->b(I)V

    .line 584
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1, v4}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 585
    new-instance p1, Lcom/amap/api/col/s/bv;

    const-string v2, "socket \u8fde\u63a5\u8d85\u65f6 - SocketTimeoutException"

    invoke-direct {p1, v2}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_4
    move-exception p1

    .line 579
    iget-object v2, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-static {p1}, Lcom/amap/api/col/s/dw;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/amap/api/col/s/dw$f;->b(I)V

    .line 580
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1, v5}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 581
    new-instance p1, Lcom/amap/api/col/s/bv;

    const-string v2, "socket \u8fde\u63a5\u5f02\u5e38 - SocketException"

    invoke-direct {p1, v2}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    .line 576
    :catch_5
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1, v7}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 577
    new-instance p1, Lcom/amap/api/col/s/bv;

    const-string v2, "\u672a\u77e5\u4e3b\u673a - UnKnowHostException"

    invoke-direct {p1, v2}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    .line 573
    :catch_6
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 574
    new-instance p1, Lcom/amap/api/col/s/bv;

    const-string v2, "url\u5f02\u5e38 - MalformedURLException"

    invoke-direct {p1, v2}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_7
    move-exception p1

    .line 568
    invoke-virtual {p1}, Lorg/apache/http/conn/ConnectTimeoutException;->printStackTrace()V

    .line 569
    iget-object v2, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-static {p1}, Lcom/amap/api/col/s/dw;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/amap/api/col/s/dw$f;->b(I)V

    .line 570
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1, v4}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 571
    new-instance p1, Lcom/amap/api/col/s/bv;

    invoke-direct {p1, v3}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_8
    move-exception p1

    .line 562
    invoke-virtual {p1}, Ljavax/net/ssl/SSLException;->printStackTrace()V

    .line 563
    iget-object v2, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-static {p1}, Lcom/amap/api/col/s/dw;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/amap/api/col/s/dw$f;->b(I)V

    .line 564
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    const/4 v2, 0x4

    invoke-virtual {p1, v2}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 565
    new-instance p1, Lcom/amap/api/col/s/bv;

    invoke-direct {p1, v3}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_9
    move-exception p1

    .line 558
    iget-object v2, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-static {p1}, Lcom/amap/api/col/s/dw;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/amap/api/col/s/dw$f;->b(I)V

    .line 559
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1, v5}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 560
    new-instance p1, Lcom/amap/api/col/s/bv;

    const-string v2, "http\u8fde\u63a5\u5931\u8d25 - ConnectionException"

    invoke-direct {p1, v2}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz v8, :cond_3

    .line 620
    :try_start_4
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v2

    .line 622
    invoke-static {v2, v1, v0}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 627
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {v0}, Lcom/amap/api/col/s/dw$f;->d()V

    .line 628
    throw p1
.end method

.method final b(Lcom/amap/api/col/s/dz;)Lcom/amap/api/col/s/ea;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/s/bv;
        }
    .end annotation

    const-string v0, "\u672a\u77e5\u7684\u9519\u8bef"

    const-string v1, "IO \u64cd\u4f5c\u5f02\u5e38 - IOException"

    const-string v2, "mPt"

    const-string v3, "ht"

    const/4 v4, 0x2

    const/4 v5, 0x6

    const/4 v6, 0x7

    const/4 v7, 0x0

    .line 703
    :try_start_0
    invoke-direct {p0, p1}, Lcom/amap/api/col/s/dw;->c(Lcom/amap/api/col/s/dz;)V

    .line 705
    iget-object v8, p0, Lcom/amap/api/col/s/dw;->m:Ljava/lang/String;

    iget-object v9, p0, Lcom/amap/api/col/s/dw;->j:Ljava/lang/String;

    invoke-static {v8, v9}, Lcom/amap/api/col/s/dv;->b(Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/s/ea;

    move-result-object v8
    :try_end_0
    .catch Ljavax/net/ssl/SSLException; {:try_start_0 .. :try_end_0} :catch_13
    .catch Ljava/net/ConnectException; {:try_start_0 .. :try_end_0} :catch_12
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_0 .. :try_end_0} :catch_11
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_10
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_f
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_e
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_d
    .catch Ljava/io/InterruptedIOException; {:try_start_0 .. :try_end_0} :catch_c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_b
    .catch Lcom/amap/api/col/s/bv; {:try_start_0 .. :try_end_0} :catch_a
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    if-eqz v8, :cond_0

    .line 818
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1}, Lcom/amap/api/col/s/dw$f;->d()V

    return-object v8

    :cond_0
    const/4 v8, 0x1

    .line 711
    :try_start_1
    invoke-direct {p0, p1, v8}, Lcom/amap/api/col/s/dw;->a(Lcom/amap/api/col/s/dz;Z)Lcom/amap/api/col/s/dw$b;

    move-result-object v8

    .line 712
    iget-object v9, v8, Lcom/amap/api/col/s/dw$b;->a:Ljava/net/HttpURLConnection;
    :try_end_1
    .catch Ljavax/net/ssl/SSLException; {:try_start_1 .. :try_end_1} :catch_13
    .catch Ljava/net/ConnectException; {:try_start_1 .. :try_end_1} :catch_12
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_1 .. :try_end_1} :catch_11
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_10
    .catch Ljava/net/UnknownHostException; {:try_start_1 .. :try_end_1} :catch_f
    .catch Ljava/net/SocketException; {:try_start_1 .. :try_end_1} :catch_e
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_d
    .catch Ljava/io/InterruptedIOException; {:try_start_1 .. :try_end_1} :catch_c
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_b
    .catch Lcom/amap/api/col/s/bv; {:try_start_1 .. :try_end_1} :catch_a
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 713
    :try_start_2
    iget-object v10, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    .line 6859
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    iput-wide v11, v10, Lcom/amap/api/col/s/dw$f;->b:J

    .line 714
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->connect()V

    .line 715
    iget-object v10, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {v10}, Lcom/amap/api/col/s/dw$f;->a()V

    .line 7199
    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->h()[B

    move-result-object v10

    if-eqz v10, :cond_1

    .line 7200
    array-length v11, v10

    if-nez v11, :cond_4

    .line 7201
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/col/s/dz;->f()Ljava/util/Map;

    move-result-object p1

    .line 7202
    sget-object v11, Lcom/amap/api/col/s/dt;->e:Ljava/util/HashMap;

    if-eqz v11, :cond_3

    if-eqz p1, :cond_2

    .line 7204
    sget-object v11, Lcom/amap/api/col/s/dt;->e:Ljava/util/HashMap;

    invoke-interface {p1, v11}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    goto :goto_0

    .line 7206
    :cond_2
    sget-object p1, Lcom/amap/api/col/s/dt;->e:Ljava/util/HashMap;

    .line 7209
    :cond_3
    :goto_0
    invoke-static {p1}, Lcom/amap/api/col/s/dw;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    .line 7211
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_4

    .line 7212
    invoke-static {p1}, Lcom/amap/api/col/s/ci;->a(Ljava/lang/String;)[B

    move-result-object v10

    :cond_4
    if-eqz v10, :cond_8

    .line 717
    array-length p1, v10
    :try_end_2
    .catch Ljavax/net/ssl/SSLException; {:try_start_2 .. :try_end_2} :catch_9
    .catch Ljava/net/ConnectException; {:try_start_2 .. :try_end_2} :catch_8
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_2 .. :try_end_2} :catch_7
    .catch Ljava/net/MalformedURLException; {:try_start_2 .. :try_end_2} :catch_6
    .catch Ljava/net/UnknownHostException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/net/SocketException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/io/InterruptedIOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Lcom/amap/api/col/s/bv; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    if-lez p1, :cond_8

    .line 721
    :try_start_3
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    .line 7869
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    iput-wide v11, p1, Lcom/amap/api/col/s/dw$f;->b:J

    .line 722
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 723
    :try_start_4
    new-instance v11, Ljava/io/DataOutputStream;

    invoke-direct {v11, p1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 724
    :try_start_5
    invoke-virtual {v11, v10}, Ljava/io/DataOutputStream;->write([B)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 728
    :try_start_6
    invoke-virtual {v11}, Ljava/io/DataOutputStream;->close()V

    if-eqz p1, :cond_5

    .line 731
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 733
    :cond_5
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1}, Lcom/amap/api/col/s/dw$f;->b()V

    goto :goto_2

    :catchall_0
    move-exception v7

    goto :goto_1

    :catchall_1
    move-exception v8

    move-object v11, v7

    move-object v7, v8

    goto :goto_1

    :catchall_2
    move-exception p1

    move-object v11, v7

    move-object v7, p1

    move-object p1, v11

    :goto_1
    if-eqz v11, :cond_6

    .line 728
    invoke-virtual {v11}, Ljava/io/DataOutputStream;->close()V

    :cond_6
    if-eqz p1, :cond_7

    .line 731
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 733
    :cond_7
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1}, Lcom/amap/api/col/s/dw$f;->b()V

    .line 734
    throw v7

    .line 736
    :cond_8
    :goto_2
    invoke-direct {p0, v8}, Lcom/amap/api/col/s/dw;->a(Lcom/amap/api/col/s/dw$b;)Lcom/amap/api/col/s/ea;

    move-result-object p1

    .line 737
    iget-object v7, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {v7, p1}, Lcom/amap/api/col/s/dw$f;->a(Lcom/amap/api/col/s/ea;)V
    :try_end_6
    .catch Ljavax/net/ssl/SSLException; {:try_start_6 .. :try_end_6} :catch_9
    .catch Ljava/net/ConnectException; {:try_start_6 .. :try_end_6} :catch_8
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_6 .. :try_end_6} :catch_7
    .catch Ljava/net/MalformedURLException; {:try_start_6 .. :try_end_6} :catch_6
    .catch Ljava/net/UnknownHostException; {:try_start_6 .. :try_end_6} :catch_5
    .catch Ljava/net/SocketException; {:try_start_6 .. :try_end_6} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_6 .. :try_end_6} :catch_3
    .catch Ljava/io/InterruptedIOException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Lcom/amap/api/col/s/bv; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    if-eqz v9, :cond_9

    .line 812
    :try_start_7
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    .line 814
    invoke-static {v0, v3, v2}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 818
    :cond_9
    :goto_3
    iget-object v0, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {v0}, Lcom/amap/api/col/s/dw$f;->d()V

    return-object p1

    :catchall_4
    move-exception p1

    move-object v7, v9

    goto :goto_4

    :catch_0
    move-exception p1

    move-object v7, v9

    goto :goto_5

    :catch_1
    move-exception p1

    move-object v7, v9

    goto :goto_6

    :catch_2
    move-object v7, v9

    goto :goto_7

    :catch_3
    move-exception p1

    move-object v7, v9

    goto :goto_8

    :catch_4
    move-exception p1

    move-object v7, v9

    goto/16 :goto_9

    :catch_5
    move-exception p1

    move-object v7, v9

    goto/16 :goto_a

    :catch_6
    move-exception p1

    move-object v7, v9

    goto/16 :goto_b

    :catch_7
    move-exception p1

    move-object v7, v9

    goto/16 :goto_c

    :catch_8
    move-exception p1

    move-object v7, v9

    goto/16 :goto_d

    :catch_9
    move-exception p1

    move-object v7, v9

    goto/16 :goto_e

    :catchall_5
    move-exception p1

    .line 796
    :goto_4
    :try_start_8
    invoke-static {p1, v3, v2}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 797
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    const/16 v1, 0x9

    invoke-virtual {p1, v1}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 798
    new-instance p1, Lcom/amap/api/col/s/bv;

    invoke-direct {p1, v0}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_a
    move-exception p1

    .line 785
    :goto_5
    invoke-virtual {p1}, Lcom/amap/api/col/s/bv;->i()Z

    move-result v0

    if-nez v0, :cond_a

    .line 789
    invoke-virtual {p1}, Lcom/amap/api/col/s/bv;->g()I

    move-result v0

    const/16 v1, 0xa

    if-eq v0, v1, :cond_a

    .line 790
    iget-object v0, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1}, Lcom/amap/api/col/s/bv;->g()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 793
    :cond_a
    invoke-static {p1, v3, v2}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 794
    throw p1

    :catch_b
    move-exception p1

    .line 779
    :goto_6
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 780
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1, v6}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 781
    new-instance p1, Lcom/amap/api/col/s/bv;

    invoke-direct {p1, v1}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    .line 775
    :catch_c
    :goto_7
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    const/16 v1, 0x1bbd

    invoke-virtual {p1, v1}, Lcom/amap/api/col/s/dw$f;->b(I)V

    .line 776
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1, v6}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 777
    new-instance p1, Lcom/amap/api/col/s/bv;

    invoke-direct {p1, v0}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_d
    move-exception p1

    .line 770
    :goto_8
    invoke-virtual {p1}, Ljava/net/SocketTimeoutException;->printStackTrace()V

    .line 771
    iget-object v0, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-static {p1}, Lcom/amap/api/col/s/dw;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/s/dw$f;->b(I)V

    .line 772
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1, v4}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 773
    new-instance p1, Lcom/amap/api/col/s/bv;

    const-string v0, "socket \u8fde\u63a5\u8d85\u65f6 - SocketTimeoutException"

    invoke-direct {p1, v0}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_e
    move-exception p1

    .line 765
    :goto_9
    invoke-virtual {p1}, Ljava/net/SocketException;->printStackTrace()V

    .line 766
    iget-object v0, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-static {p1}, Lcom/amap/api/col/s/dw;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/s/dw$f;->b(I)V

    .line 767
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1, v5}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 768
    new-instance p1, Lcom/amap/api/col/s/bv;

    const-string v0, "socket \u8fde\u63a5\u5f02\u5e38 - SocketException"

    invoke-direct {p1, v0}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_f
    move-exception p1

    .line 761
    :goto_a
    invoke-virtual {p1}, Ljava/net/UnknownHostException;->printStackTrace()V

    .line 762
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 763
    new-instance p1, Lcom/amap/api/col/s/bv;

    const-string v0, "\u672a\u77e5\u4e3b\u673a - UnKnowHostException"

    invoke-direct {p1, v0}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_10
    move-exception p1

    .line 757
    :goto_b
    invoke-virtual {p1}, Ljava/net/MalformedURLException;->printStackTrace()V

    .line 758
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 759
    new-instance p1, Lcom/amap/api/col/s/bv;

    const-string v0, "url\u5f02\u5e38 - MalformedURLException"

    invoke-direct {p1, v0}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_11
    move-exception p1

    .line 752
    :goto_c
    invoke-virtual {p1}, Lorg/apache/http/conn/ConnectTimeoutException;->printStackTrace()V

    .line 753
    iget-object v0, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-static {p1}, Lcom/amap/api/col/s/dw;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/s/dw$f;->b(I)V

    .line 754
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1, v4}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 755
    new-instance p1, Lcom/amap/api/col/s/bv;

    invoke-direct {p1, v1}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_12
    move-exception p1

    .line 747
    :goto_d
    invoke-virtual {p1}, Ljava/net/ConnectException;->printStackTrace()V

    .line 748
    iget-object v0, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-static {p1}, Lcom/amap/api/col/s/dw;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/s/dw$f;->b(I)V

    .line 749
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {p1, v5}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 750
    new-instance p1, Lcom/amap/api/col/s/bv;

    const-string v0, "http\u8fde\u63a5\u5931\u8d25 - ConnectionException"

    invoke-direct {p1, v0}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_13
    move-exception p1

    .line 741
    :goto_e
    invoke-virtual {p1}, Ljavax/net/ssl/SSLException;->printStackTrace()V

    .line 742
    iget-object v0, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-static {p1}, Lcom/amap/api/col/s/dw;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/s/dw$f;->b(I)V

    .line 743
    iget-object p1, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/amap/api/col/s/dw$f;->a(I)V

    .line 744
    new-instance p1, Lcom/amap/api/col/s/bv;

    invoke-direct {p1, v1}, Lcom/amap/api/col/s/bv;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    :catchall_6
    move-exception p1

    if-eqz v7, :cond_b

    .line 812
    :try_start_9
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    goto :goto_f

    :catchall_7
    move-exception v0

    .line 814
    invoke-static {v0, v3, v2}, Lcom/amap/api/col/s/dc;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 818
    :cond_b
    :goto_f
    iget-object v0, p0, Lcom/amap/api/col/s/dw;->u:Lcom/amap/api/col/s/dw$f;

    invoke-virtual {v0}, Lcom/amap/api/col/s/dw$f;->d()V

    .line 819
    throw p1
.end method
