.class public final Lcom/amap/api/col/3sl/kz;
.super Ljava/lang/Object;
.source "HttpUrlUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/kz$a;,
        Lcom/amap/api/col/3sl/kz$c;,
        Lcom/amap/api/col/3sl/kz$f;,
        Lcom/amap/api/col/3sl/kz$d;,
        Lcom/amap/api/col/3sl/kz$e;,
        Lcom/amap/api/col/3sl/kz$b;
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
            "Lcom/amap/api/col/3sl/la;",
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

.field private h:Lcom/amap/api/col/3sl/kv$a;

.field private i:Lcom/amap/api/col/3sl/kz$d;

.field private j:Ljava/lang/String;

.field private l:Z

.field private m:Ljava/lang/String;

.field private n:Ljava/lang/String;

.field private o:Z

.field private p:Z

.field private q:Ljava/lang/String;

.field private r:Ljava/lang/String;

.field private s:Ljava/lang/String;

.field private u:Lcom/amap/api/col/3sl/kz$f;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>()V
    .locals 3

    .line 198
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/kz;->d:Z

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/amap/api/col/3sl/kz;->e:J

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/amap/api/col/3sl/kz;->f:J

    const-string v1, ""

    iput-object v1, p0, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/kz;->o:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/kz;->p:Z

    iput-object v1, p0, Lcom/amap/api/col/3sl/kz;->q:Ljava/lang/String;

    iput-object v1, p0, Lcom/amap/api/col/3sl/kz;->r:Ljava/lang/String;

    iput-object v1, p0, Lcom/amap/api/col/3sl/kz;->s:Ljava/lang/String;

    .line 1681
    new-instance v0, Lcom/amap/api/col/3sl/kz$f;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/kz$f;-><init>(Lcom/amap/api/col/3sl/kz;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 199
    invoke-static {}, Lcom/amap/api/col/3sl/ii;->e()V

    .line 3097
    :try_start_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    .line 3098
    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "-"

    .line 3099
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/kz;->g:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ht"

    const-string v2, "ic"

    .line 3101
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static a(Ljava/lang/Exception;)I
    .locals 1

    .line 1765
    instance-of v0, p0, Ljavax/net/ssl/SSLHandshakeException;

    if-eqz v0, :cond_0

    const/16 p0, 0x1005

    return p0

    .line 1767
    :cond_0
    instance-of v0, p0, Ljavax/net/ssl/SSLKeyException;

    if-eqz v0, :cond_1

    const/16 p0, 0x1006

    return p0

    .line 1769
    :cond_1
    instance-of v0, p0, Ljavax/net/ssl/SSLProtocolException;

    if-eqz v0, :cond_2

    const/16 p0, 0x1007

    return p0

    .line 1771
    :cond_2
    instance-of v0, p0, Ljavax/net/ssl/SSLPeerUnverifiedException;

    if-eqz v0, :cond_3

    const/16 p0, 0x1008

    return p0

    .line 1774
    :cond_3
    instance-of v0, p0, Ljava/net/ConnectException;

    if-eqz v0, :cond_4

    const/16 p0, 0x17d5

    return p0

    .line 1776
    :cond_4
    instance-of v0, p0, Ljava/net/SocketException;

    if-eqz v0, :cond_5

    const/16 p0, 0x17d6

    return p0

    .line 1778
    :cond_5
    instance-of v0, p0, Lorg/apache/http/conn/ConnectTimeoutException;

    if-eqz v0, :cond_6

    const/16 p0, 0x835

    return p0

    .line 1780
    :cond_6
    instance-of p0, p0, Ljava/net/SocketTimeoutException;

    if-eqz p0, :cond_7

    const/16 p0, 0x836

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method private a(Lcom/amap/api/col/3sl/lc;ZZ)Lcom/amap/api/col/3sl/kz$b;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/amap/api/col/3sl/ig;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "TLS"

    iget-object v3, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 1023
    invoke-virtual/range {p1 .. p1}, Lcom/amap/api/col/3sl/lc;->getDegradeType()Lcom/amap/api/col/3sl/lc$b;

    move-result-object v4

    .line 8886
    iget-object v5, v3, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    iget-object v6, v3, Lcom/amap/api/col/3sl/kz$f;->h:Lcom/amap/api/col/3sl/kz;

    .line 9061
    iget-object v6, v6, Lcom/amap/api/col/3sl/kz;->g:Ljava/lang/String;

    .line 8886
    iput-object v6, v5, Lcom/amap/api/col/3sl/kz$c;->a:Ljava/lang/String;

    .line 8887
    iget-object v5, v3, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    iput-object v4, v5, Lcom/amap/api/col/3sl/kz$c;->b:Lcom/amap/api/col/3sl/lc$b;

    .line 8888
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iput-wide v4, v3, Lcom/amap/api/col/3sl/kz$f;->a:J

    .line 1026
    invoke-virtual/range {p1 .. p1}, Lcom/amap/api/col/3sl/lc;->getRequestHead()Ljava/util/Map;

    move-result-object v3

    if-nez v3, :cond_0

    .line 1029
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    :cond_0
    iget-object v4, v1, Lcom/amap/api/col/3sl/kz;->i:Lcom/amap/api/col/3sl/kz$d;

    iget-object v5, v1, Lcom/amap/api/col/3sl/kz;->n:Ljava/lang/String;

    .line 1033
    invoke-virtual {v4, v5}, Lcom/amap/api/col/3sl/kz$d;->a(Ljava/lang/String;)Lcom/amap/api/col/3sl/kz$e;

    move-result-object v4

    .line 1036
    sget v5, Lcom/amap/api/col/3sl/kv;->a:I

    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    .line 9900
    invoke-static {v6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    .line 9901
    invoke-virtual {v7}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v8

    const-string v9, ""

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eq v5, v11, :cond_3

    const/4 v12, 0x2

    if-eq v5, v12, :cond_1

    move-object v5, v9

    :goto_0
    const/4 v12, 0x1

    goto :goto_2

    .line 9909
    :cond_1
    sget-object v5, Lcom/amap/api/col/3sl/kv;->c:Ljava/util/HashMap;

    if-eqz v5, :cond_2

    .line 9910
    sget-object v5, Lcom/amap/api/col/3sl/kv;->c:Ljava/util/HashMap;

    invoke-virtual {v5, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    goto :goto_1

    :cond_2
    move-object v5, v9

    :goto_1
    const/4 v12, 0x0

    goto :goto_2

    .line 9905
    :cond_3
    sget-object v5, Lcom/amap/api/col/3sl/kv;->b:Ljava/lang/String;

    goto :goto_0

    .line 9918
    :goto_2
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_5

    .line 9921
    invoke-virtual {v2, v10}, Lcom/amap/api/col/3sl/lc;->setHostToIP(Z)V

    .line 9923
    invoke-virtual {v7}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/net/Uri$Builder;->encodedAuthority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v6

    invoke-virtual {v6}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v6

    .line 9924
    invoke-virtual {v6}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v6

    if-eqz v12, :cond_4

    if-eqz v3, :cond_4

    const-string v7, "targetHost"

    .line 9928
    invoke-interface {v3, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v8, v1, Lcom/amap/api/col/3sl/kz;->s:Ljava/lang/String;

    :cond_4
    if-eqz v12, :cond_5

    iget-boolean v7, v1, Lcom/amap/api/col/3sl/kz;->a:Z

    if-eqz v7, :cond_5

    .line 9934
    invoke-virtual {v4, v5}, Lcom/amap/api/col/3sl/kz$e;->a(Ljava/lang/String;)V

    :cond_5
    iput-object v6, v1, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    .line 1037
    new-instance v5, Ljava/net/URL;

    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 1038
    invoke-virtual {v6, v2, v5}, Lcom/amap/api/col/3sl/kz$f;->a(Lcom/amap/api/col/3sl/lc;Ljava/net/URL;)V

    .line 1042
    invoke-virtual {v5}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/amap/api/col/3sl/kz;->c(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-virtual/range {p1 .. p1}, Lcom/amap/api/col/3sl/lc;->isHostToIP()Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-virtual/range {p1 .. p1}, Lcom/amap/api/col/3sl/lc;->getDegradeType()Lcom/amap/api/col/3sl/lc$b;

    move-result-object v5

    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 10881
    iget-object v6, v6, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    iget-object v6, v6, Lcom/amap/api/col/3sl/kz$c;->e:Ljava/lang/String;

    .line 11721
    invoke-direct {v1, v6}, Lcom/amap/api/col/3sl/kz;->b(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_f

    .line 11724
    invoke-virtual {v5}, Lcom/amap/api/col/3sl/lc$b;->b()Z

    move-result v7

    if-eqz v7, :cond_6

    sget-boolean v7, Lcom/amap/api/col/3sl/ii;->g:Z

    if-eqz v7, :cond_6

    goto :goto_3

    .line 11726
    :cond_6
    invoke-virtual {v5}, Lcom/amap/api/col/3sl/lc$b;->c()Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-static {v6}, Lcom/amap/api/col/3sl/ii;->h(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_f

    :goto_3
    :try_start_0
    iget-object v5, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 11893
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    iput-wide v6, v5, Lcom/amap/api/col/3sl/kz$f;->b:J

    iget-object v5, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 12881
    iget-object v5, v5, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    iget-object v5, v5, Lcom/amap/api/col/3sl/kz$c;->e:Ljava/lang/String;

    .line 1046
    invoke-static {v5}, Ljava/net/InetAddress;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v6, "]"

    const-string v7, "["

    if-eqz v5, :cond_c

    .line 1047
    :try_start_1
    array-length v8, v5

    if-lez v8, :cond_c

    aget-object v8, v5, v10

    if-eqz v8, :cond_c

    .line 1048
    invoke-static {}, Lcom/amap/api/col/3sl/ii;->a()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-static {}, Lcom/amap/api/col/3sl/ii;->c()Z

    move-result v8

    if-eqz v8, :cond_7

    const/4 v8, 0x1

    goto :goto_4

    :cond_7
    const/4 v8, 0x0

    :goto_4
    const-string v12, "---canUseIpv6---"

    .line 1049
    invoke-static {v8}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    if-eqz v8, :cond_9

    const/4 v8, 0x0

    .line 1051
    :goto_5
    array-length v12, v5

    if-ge v8, v12, :cond_b

    .line 1052
    aget-object v12, v5, v8

    instance-of v12, v12, Ljava/net/Inet6Address;

    if-eqz v12, :cond_8

    .line 1054
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v8, v5, v8

    invoke-virtual {v8}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_7

    :cond_8
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    :cond_9
    const/4 v8, 0x0

    .line 1059
    :goto_6
    array-length v12, v5

    if-ge v8, v12, :cond_b

    .line 1060
    aget-object v12, v5, v8

    instance-of v13, v12, Ljava/net/Inet4Address;

    if-eqz v13, :cond_a

    .line 1061
    invoke-virtual {v12}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v8

    goto :goto_7

    :cond_a
    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    :cond_b
    move-object v8, v9

    .line 1068
    :goto_7
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_d

    .line 1069
    aget-object v5, v5, v10

    .line 1070
    invoke-virtual {v5}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v8

    .line 1072
    instance-of v5, v5, Ljava/net/Inet6Address;

    if-eqz v5, :cond_d

    .line 1073
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_8

    :cond_c
    move-object v8, v9

    :cond_d
    :goto_8
    iget-object v5, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const-string v12, "---onDNSEnd---ip="

    .line 12899
    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 12900
    iget-object v12, v5, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    invoke-virtual {v8, v7, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v6, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v12, Lcom/amap/api/col/3sl/kz$c;->c:Ljava/lang/String;

    .line 12901
    iget-object v6, v5, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    iget-wide v14, v5, Lcom/amap/api/col/3sl/kz$f;->b:J

    sub-long/2addr v12, v14

    iput-wide v12, v6, Lcom/amap/api/col/3sl/kz$c;->g:J

    .line 1078
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_f

    iget-object v5, v1, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    .line 13697
    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .line 13698
    invoke-virtual {v5}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v6

    .line 13700
    invoke-virtual {v5}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v5

    invoke-virtual {v5, v8}, Landroid/net/Uri$Builder;->encodedAuthority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v5

    iput-object v6, v1, Lcom/amap/api/col/3sl/kz;->n:Ljava/lang/String;

    const-string v7, "host"

    .line 13704
    invoke-interface {v3, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v7, v1, Lcom/amap/api/col/3sl/kz;->a:Z

    if-eqz v7, :cond_e

    .line 13706
    invoke-virtual {v4, v6}, Lcom/amap/api/col/3sl/kz$e;->b(Ljava/lang/String;)V

    .line 13708
    :cond_e
    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v1, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_9

    :catchall_0
    nop

    :cond_f
    :goto_9
    iget-boolean v5, v1, Lcom/amap/api/col/3sl/kz;->a:Z

    if-eqz v5, :cond_10

    iget-object v5, v1, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    .line 1088
    invoke-static {v5}, Lcom/amap/api/col/3sl/in;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v1, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    .line 1091
    :cond_10
    invoke-virtual/range {p1 .. p1}, Lcom/amap/api/col/3sl/lc;->getDegradeType()Lcom/amap/api/col/3sl/lc$b;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 1092
    new-instance v5, Ljava/net/URL;

    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->h:Lcom/amap/api/col/3sl/kv$a;

    const/4 v7, 0x0

    if-eqz v6, :cond_11

    .line 1095
    invoke-interface {v6}, Lcom/amap/api/col/3sl/kv$a;->a()Ljava/net/URLConnection;

    move-result-object v6

    goto :goto_a

    :cond_11
    move-object v6, v7

    :goto_a
    if-nez v6, :cond_13

    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->c:Ljava/net/Proxy;

    if-eqz v6, :cond_12

    .line 1099
    invoke-virtual {v5, v6}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object v6

    goto :goto_b

    .line 1101
    :cond_12
    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v6

    :cond_13
    :goto_b
    iget-boolean v5, v1, Lcom/amap/api/col/3sl/kz;->a:Z

    if-eqz v5, :cond_1a

    :try_start_2
    sget-object v5, Lcom/amap/api/col/3sl/kz;->k:Ljava/lang/ref/SoftReference;

    if-eqz v5, :cond_14

    .line 13955
    invoke-virtual {v5}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_15

    .line 13956
    :cond_14
    new-instance v5, Ljava/lang/ref/SoftReference;

    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v8

    invoke-direct {v5, v8}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    sput-object v5, Lcom/amap/api/col/3sl/kz;->k:Ljava/lang/ref/SoftReference;

    :cond_15
    sget-object v5, Lcom/amap/api/col/3sl/kz;->k:Ljava/lang/ref/SoftReference;

    if-eqz v5, :cond_16

    .line 13959
    invoke-virtual {v5}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljavax/net/ssl/SSLContext;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_c

    :catchall_1
    nop

    :cond_16
    move-object v5, v7

    :goto_c
    if-nez v5, :cond_17

    .line 13966
    :try_start_3
    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v5

    .line 13969
    :cond_17
    invoke-virtual {v5, v7, v7, v7}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    iput-object v5, v1, Lcom/amap/api/col/3sl/kz;->b:Ljavax/net/ssl/SSLContext;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_d

    :catchall_2
    move-exception v0

    const-string v5, "ht"

    const-string v7, "ne"

    .line 13972
    invoke-static {v0, v5, v7}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1107
    :goto_d
    check-cast v6, Ljavax/net/ssl/HttpsURLConnection;

    .line 1108
    sget-boolean v0, Lcom/amap/api/col/3sl/ii$f;->a:Z

    if-eqz v0, :cond_19

    .line 1109
    invoke-direct/range {p0 .. p0}, Lcom/amap/api/col/3sl/kz;->c()Lcom/amap/api/col/3sl/la;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 1111
    move-object v5, v6

    check-cast v5, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v6, v0}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 1112
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/la;->a()V

    goto :goto_e

    .line 1114
    :cond_18
    move-object v0, v6

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    iget-object v0, v1, Lcom/amap/api/col/3sl/kz;->b:Ljavax/net/ssl/SSLContext;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    goto :goto_e

    .line 1117
    :cond_19
    move-object v0, v6

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    iget-object v0, v1, Lcom/amap/api/col/3sl/kz;->b:Ljavax/net/ssl/SSLContext;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 1119
    :goto_e
    move-object v0, v6

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v6, v4}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    goto :goto_f

    .line 1121
    :cond_1a
    check-cast v6, Ljava/net/HttpURLConnection;

    .line 1125
    :goto_f
    sget-object v0, Landroid/os/Build$VERSION;->SDK:Ljava/lang/String;

    if-eqz v0, :cond_1b

    const-string v0, "Connection"

    const-string v4, "close"

    .line 1126
    invoke-virtual {v6, v0, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1128
    :cond_1b
    invoke-virtual/range {p1 .. p1}, Lcom/amap/api/col/3sl/lc;->getReal_max_timeout()I

    move-result v0

    int-to-long v4, v0

    iget-object v0, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 14920
    iget-object v0, v0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    iget-wide v7, v0, Lcom/amap/api/col/3sl/kz$c;->g:J

    const-wide/16 v12, 0x3e8

    .line 1128
    div-long/2addr v7, v12

    sub-long/2addr v4, v7

    long-to-int v0, v4

    move/from16 v2, p3

    .line 1129
    invoke-direct {v1, v3, v6, v2}, Lcom/amap/api/col/3sl/kz;->a(Ljava/util/Map;Ljava/net/HttpURLConnection;Z)V

    .line 1130
    invoke-virtual {v6, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1131
    invoke-virtual {v6, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    if-eqz p2, :cond_1c

    const-string v0, "POST"

    .line 1133
    invoke-virtual {v6, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 1134
    invoke-virtual {v6, v10}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 1135
    invoke-virtual {v6, v11}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 1136
    invoke-virtual {v6, v11}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    goto :goto_10

    :cond_1c
    const-string v0, "GET"

    .line 1138
    invoke-virtual {v6, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 1139
    invoke-virtual {v6, v11}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 1142
    :goto_10
    new-instance v0, Lcom/amap/api/col/3sl/kz$b;

    invoke-direct {v0, v6}, Lcom/amap/api/col/3sl/kz$b;-><init>(Ljava/net/HttpURLConnection;)V

    return-object v0
.end method

.method private a(Lcom/amap/api/col/3sl/kz$b;Z)Lcom/amap/api/col/3sl/ld;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/ig;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v2, "par"

    const-string v3, "ht"

    const-string v4, ""

    const/4 v5, 0x0

    .line 1239
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/ky;->a()V

    move-object/from16 v0, p1

    .line 1241
    iget-object v0, v0, Lcom/amap/api/col/3sl/kz$b;->a:Ljava/net/HttpURLConnection;

    .line 1246
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v6

    .line 1248
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v7

    const/4 v8, 0x2

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v6, :cond_8

    const-string v11, "gsid"

    .line 1252
    invoke-interface {v6, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    if-eqz v11, :cond_0

    .line 1253
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v12

    if-lez v12, :cond_0

    .line 1254
    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    move-object v4, v11

    :cond_0
    iget-object v11, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 1256
    invoke-static {v6}, Lcom/amap/api/col/3sl/kz;->b(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v12

    .line 14955
    iget-object v11, v11, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    iput-object v12, v11, Lcom/amap/api/col/3sl/kz$c;->k:Ljava/lang/String;
    :try_end_0
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_0 .. :try_end_0} :catch_b
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_9
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    :try_start_1
    iget-object v11, v1, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    .line 1259
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_8

    iget-boolean v11, v1, Lcom/amap/api/col/3sl/kz;->o:Z

    if-eqz v11, :cond_2

    const-string v11, "sc"

    .line 1262
    invoke-interface {v6, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 1264
    invoke-direct {v1, v6, v10}, Lcom/amap/api/col/3sl/kz;->a(Ljava/util/Map;Z)Z

    move-result v11

    const/4 v12, 0x1

    goto :goto_0

    :cond_1
    iget-object v11, v1, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    .line 1267
    invoke-static {v11}, Lcom/amap/api/col/3sl/ii;->e(Ljava/lang/String;)V

    const/4 v11, 0x0

    const/4 v12, 0x0

    goto :goto_0

    .line 1271
    :cond_2
    invoke-direct {v1, v6, v9}, Lcom/amap/api/col/3sl/kz;->a(Ljava/util/Map;Z)Z

    move-result v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v12, 0x2

    :goto_0
    if-eqz v11, :cond_7

    :try_start_2
    iget-object v13, v1, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    const-string v14, "loc"

    .line 1274
    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5

    iget-object v13, v1, Lcom/amap/api/col/3sl/kz;->s:Ljava/lang/String;

    .line 1277
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_3

    .line 1278
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v13

    invoke-virtual {v13}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v13

    :cond_3
    iget-object v14, v1, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    if-ne v12, v8, :cond_4

    const/4 v12, 0x1

    goto :goto_1

    :cond_4
    const/4 v12, 0x0

    :goto_1
    iget-object v15, v1, Lcom/amap/api/col/3sl/kz;->n:Ljava/lang/String;

    .line 1280
    invoke-static {v14, v12, v13, v13, v15}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_5
    iget-object v13, v1, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    if-ne v12, v8, :cond_6

    const/4 v12, 0x1

    goto :goto_2

    :cond_6
    const/4 v12, 0x0

    .line 1282
    :goto_2
    invoke-static {v13, v12}, Lcom/amap/api/col/3sl/ii;->b(Ljava/lang/String;Z)V

    goto :goto_3

    :catchall_0
    nop

    goto :goto_3

    :cond_7
    if-ne v12, v9, :cond_9

    iget-object v12, v1, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    .line 1287
    invoke-static {v10, v12}, Lcom/amap/api/col/3sl/ky;->a(ZLjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_1
    nop

    :cond_8
    const/4 v11, 0x0

    :cond_9
    :goto_3
    const/16 v12, 0xc8

    if-ne v7, v12, :cond_d

    .line 1310
    :try_start_3
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_3
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_3 .. :try_end_3} :catch_b
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_a
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_9
    .catchall {:try_start_3 .. :try_end_3} :catchall_9

    :try_start_4
    iget-object v12, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 15945
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    iput-wide v13, v12, Lcom/amap/api/col/3sl/kz$f;->b:J

    .line 1312
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v12
    :try_end_4
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_4 .. :try_end_4} :catch_8
    .catch Ljava/net/SocketTimeoutException; {:try_start_4 .. :try_end_4} :catch_7
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_6
    .catchall {:try_start_4 .. :try_end_4} :catchall_8

    .line 1313
    :try_start_5
    new-instance v13, Ljava/io/PushbackInputStream;

    invoke-direct {v13, v12, v8}, Ljava/io/PushbackInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_5
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Ljava/net/SocketTimeoutException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    :try_start_6
    new-array v8, v8, [B

    .line 1316
    invoke-virtual {v13, v8}, Ljava/io/PushbackInputStream;->read([B)I

    .line 1317
    invoke-virtual {v13, v8}, Ljava/io/PushbackInputStream;->unread([B)V

    aget-byte v14, v8, v10

    const/16 v15, 0x1f

    if-ne v14, v15, :cond_a

    aget-byte v8, v8, v9

    const/16 v9, -0x75

    if-ne v8, v9, :cond_a

    if-nez p2, :cond_a

    .line 1330
    new-instance v8, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v8, v13}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v5, v8

    goto :goto_4

    :cond_a
    move-object v5, v13

    :goto_4
    const/16 v8, 0x400

    new-array v8, v8, [B

    .line 1338
    :goto_5
    invoke-virtual {v5, v8}, Ljava/io/InputStream;->read([B)I

    move-result v9

    const/4 v14, -0x1

    if-eq v9, v14, :cond_b

    .line 1339
    invoke-virtual {v7, v8, v10, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_5

    :cond_b
    iget-object v8, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 1341
    invoke-virtual {v8}, Lcom/amap/api/col/3sl/kz$f;->c()V

    .line 1346
    invoke-static {}, Lcom/amap/api/col/3sl/jx;->c()V

    .line 1347
    new-instance v8, Lcom/amap/api/col/3sl/ld;

    invoke-direct {v8}, Lcom/amap/api/col/3sl/ld;-><init>()V

    .line 1348
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v9

    iput-object v9, v8, Lcom/amap/api/col/3sl/ld;->a:[B

    .line 1349
    iput-object v6, v8, Lcom/amap/api/col/3sl/ld;->b:Ljava/util/Map;

    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->g:Ljava/lang/String;

    .line 1350
    iput-object v6, v8, Lcom/amap/api/col/3sl/ld;->c:Ljava/lang/String;

    .line 1351
    iput-object v4, v8, Lcom/amap/api/col/3sl/ld;->d:Ljava/lang/String;

    .line 1352
    iput-boolean v11, v8, Lcom/amap/api/col/3sl/ld;->e:Z

    .line 1353
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    invoke-static {v0, v8}, Lcom/amap/api/col/3sl/ky;->a(Ljava/net/URL;Lcom/amap/api/col/3sl/ld;)V

    iget-object v0, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 1356
    iget-object v6, v8, Lcom/amap/api/col/3sl/ld;->a:[B

    array-length v6, v6

    int-to-long v9, v6

    invoke-virtual {v0, v9, v10}, Lcom/amap/api/col/3sl/kz$f;->a(J)V
    :try_end_6
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .line 1375
    :try_start_7
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_6

    :catchall_2
    move-exception v0

    move-object v4, v0

    .line 1377
    invoke-static {v4, v3, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_6
    if-eqz v12, :cond_c

    .line 1384
    :try_start_8
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception v0

    move-object v4, v0

    .line 1386
    invoke-static {v4, v3, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1393
    :cond_c
    :goto_7
    :try_start_9
    invoke-virtual {v13}, Ljava/io/PushbackInputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_8

    :catchall_4
    move-exception v0

    move-object v4, v0

    .line 1395
    invoke-static {v4, v3, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1402
    :goto_8
    :try_start_a
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_9

    :catchall_5
    move-exception v0

    move-object v4, v0

    .line 1404
    invoke-static {v4, v3, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_9
    return-object v8

    :catchall_6
    move-exception v0

    move-object v4, v0

    move-object v6, v5

    goto :goto_a

    :catch_0
    move-exception v0

    move-object v6, v5

    goto :goto_b

    :catch_1
    move-exception v0

    move-object v4, v5

    goto :goto_c

    :catch_2
    move-exception v0

    move-object v4, v5

    goto :goto_d

    :catchall_7
    move-exception v0

    move-object v4, v0

    move-object v6, v5

    move-object v13, v6

    goto :goto_a

    :catch_3
    move-exception v0

    move-object v6, v5

    move-object v13, v6

    goto :goto_b

    :catch_4
    move-exception v0

    move-object v4, v5

    move-object v13, v4

    goto :goto_c

    :catch_5
    move-exception v0

    move-object v4, v5

    move-object v13, v4

    goto :goto_d

    :catchall_8
    move-exception v0

    move-object v4, v0

    move-object v6, v5

    move-object v12, v6

    move-object v13, v12

    :goto_a
    move-object v5, v7

    goto/16 :goto_12

    :catch_6
    move-exception v0

    move-object v6, v5

    move-object v12, v6

    move-object v13, v12

    :goto_b
    move-object v5, v7

    goto/16 :goto_e

    :catch_7
    move-exception v0

    move-object v4, v5

    move-object v12, v4

    move-object v13, v12

    :goto_c
    move-object v5, v7

    goto/16 :goto_f

    :catch_8
    move-exception v0

    move-object v4, v5

    move-object v12, v4

    move-object v13, v12

    :goto_d
    move-object v5, v7

    goto/16 :goto_10

    .line 1296
    :cond_d
    :try_start_b
    new-instance v8, Lcom/amap/api/col/3sl/ig;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u7f51\u7edc\u5f02\u5e38\u539f\u56e0\uff1a"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1297
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " \u7f51\u7edc\u5f02\u5e38\u72b6\u6001\u7801\uff1a"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "  "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v1, Lcom/amap/api/col/3sl/kz;->g:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v10, v1, Lcom/amap/api/col/3sl/kz;->g:Ljava/lang/String;

    invoke-direct {v8, v9, v4, v10}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1301
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/amap/api/col/3sl/ig;->a(Ljava/lang/String;)V

    .line 1302
    invoke-virtual {v8, v6}, Lcom/amap/api/col/3sl/ig;->a(Ljava/util/Map;)V

    iget-object v0, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 1303
    invoke-virtual {v0, v7}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object v0, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/16 v6, 0xa

    .line 1304
    invoke-virtual {v0, v6}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 1305
    invoke-virtual {v8}, Lcom/amap/api/col/3sl/ig;->h()I

    .line 1306
    throw v8
    :try_end_b
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_b .. :try_end_b} :catch_b
    .catch Ljava/net/SocketTimeoutException; {:try_start_b .. :try_end_b} :catch_a
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_9
    .catchall {:try_start_b .. :try_end_b} :catchall_9

    :catchall_9
    move-exception v0

    move-object v4, v0

    move-object v6, v5

    move-object v12, v6

    move-object v13, v12

    goto :goto_12

    :catch_9
    move-exception v0

    move-object v6, v5

    move-object v12, v6

    move-object v13, v12

    .line 1363
    :goto_e
    :try_start_c
    instance-of v7, v0, Ljava/io/InterruptedIOException;

    if-eqz v7, :cond_f

    .line 1364
    new-instance v7, Lcom/amap/api/col/3sl/ig;

    const-string v8, "IO \u64cd\u4f5c\u5f02\u5e38 - IOException"

    iget-object v9, v1, Lcom/amap/api/col/3sl/kz;->g:Ljava/lang/String;

    invoke-direct {v7, v8, v4, v9}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1365
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_e

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v4, "thread interrupted"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1366
    invoke-virtual {v7}, Lcom/amap/api/col/3sl/ig;->j()V

    .line 1368
    :cond_e
    throw v7

    .line 1370
    :cond_f
    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_a

    :catchall_a
    move-exception v0

    goto :goto_11

    :catch_a
    move-exception v0

    move-object v4, v5

    move-object v12, v4

    move-object v13, v12

    .line 1361
    :goto_f
    :try_start_d
    throw v0

    :catch_b
    move-exception v0

    move-object v4, v5

    move-object v12, v4

    move-object v13, v12

    .line 1359
    :goto_10
    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_b

    :catchall_b
    move-exception v0

    move-object v6, v4

    :goto_11
    move-object v4, v0

    :goto_12
    if-eqz v5, :cond_10

    .line 1375
    :try_start_e
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_c

    goto :goto_13

    :catchall_c
    move-exception v0

    move-object v5, v0

    .line 1377
    invoke-static {v5, v3, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    :goto_13
    if-eqz v12, :cond_11

    .line 1384
    :try_start_f
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_d

    goto :goto_14

    :catchall_d
    move-exception v0

    move-object v5, v0

    .line 1386
    invoke-static {v5, v3, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    :goto_14
    if-eqz v13, :cond_12

    .line 1393
    :try_start_10
    invoke-virtual {v13}, Ljava/io/PushbackInputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_e

    goto :goto_15

    :catchall_e
    move-exception v0

    move-object v5, v0

    .line 1395
    invoke-static {v5, v3, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    :goto_15
    if-eqz v6, :cond_13

    .line 1402
    :try_start_11
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_f

    goto :goto_16

    :catchall_f
    move-exception v0

    move-object v5, v0

    .line 1404
    invoke-static {v5, v3, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1408
    :cond_13
    :goto_16
    goto :goto_18

    :goto_17
    throw v4

    :goto_18
    goto :goto_17
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/kz;)Ljava/lang/String;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/amap/api/col/3sl/kz;->n:Ljava/lang/String;

    return-object p0
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 149
    invoke-static {}, Lcom/amap/apis/utils/core/api/AMapUtilCoreApi;->getNetProxy()Lcom/amap/apis/utils/core/api/NetProxy;

    move-result-object v0

    if-nez v0, :cond_0

    return-object p0

    :cond_0
    const/4 v1, 0x0

    .line 155
    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 157
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    move-object v2, v1

    :goto_0
    if-nez v2, :cond_1

    return-object p0

    .line 163
    :cond_1
    invoke-virtual {v2}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v3

    .line 164
    invoke-virtual {v2}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v4

    .line 165
    invoke-interface {v0, v3, v4}, Lcom/amap/apis/utils/core/api/NetProxy;->onHostProxy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 166
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    return-object p0

    :cond_2
    const-string v3, ":"

    .line 171
    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 173
    array-length v4, v3

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-ne v4, v5, :cond_3

    const/4 v0, 0x1

    .line 175
    :try_start_1
    aget-object v0, v3, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 177
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    .line 179
    :goto_1
    aget-object v3, v3, v6

    move v6, v0

    move-object v0, v3

    .line 184
    :cond_3
    :try_start_2
    new-instance v3, Ljava/net/URL;

    invoke-virtual {v2}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v4

    if-eqz v6, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v2}, Ljava/net/URL;->getPort()I

    move-result v6

    .line 185
    :goto_2
    invoke-virtual {v2}, Ljava/net/URL;->getFile()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v4, v0, v6, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move-object v1, v3

    goto :goto_3

    :catch_2
    move-exception v0

    .line 187
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_3
    if-nez v1, :cond_5

    return-object p0

    .line 194
    :cond_5
    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 2221
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 2223
    sget-object v1, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    if-eqz v1, :cond_0

    .line 2224
    sget-object v1, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/amap/api/col/3sl/iu;->a(Landroid/content/Context;)Ljava/lang/String;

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

    .line 2226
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

    .line 223
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 226
    :cond_0
    sget-object v0, Lcom/amap/api/col/3sl/kv;->e:Ljava/util/HashMap;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    .line 228
    sget-object v0, Lcom/amap/api/col/3sl/kv;->e:Ljava/util/HashMap;

    invoke-interface {p1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    goto :goto_0

    .line 231
    :cond_1
    sget-object p1, Lcom/amap/api/col/3sl/kv;->e:Ljava/util/HashMap;

    :cond_2
    :goto_0
    if-eqz p1, :cond_c

    .line 235
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    if-gtz v0, :cond_3

    goto/16 :goto_3

    :cond_3
    const-string v0, "?"

    .line 241
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_7

    .line 243
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 244
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 245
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

    .line 246
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 247
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_5

    const-string v4, ""

    .line 251
    :cond_5
    invoke-static {v5}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 253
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

    .line 255
    invoke-interface {v2, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_6
    move-object p1, v2

    .line 262
    :cond_7
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v2

    if-nez v2, :cond_8

    return-object p0

    .line 266
    :cond_8
    invoke-static {p1}, Lcom/amap/api/col/3sl/kz;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    .line 267
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 269
    invoke-virtual {v2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-ltz v1, :cond_9

    .line 271
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "&"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_a

    .line 272
    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_2

    .line 275
    :cond_9
    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_a
    :goto_2
    if-eqz p1, :cond_b

    .line 279
    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 281
    :cond_b
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_c
    :goto_3
    return-object p0
.end method

.method private static a(Ljava/net/HttpURLConnection;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 1158
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    const-string v1, "gsid"

    .line 1164
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_2

    .line 1165
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_2

    const/4 v1, 0x0

    .line 1166
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_2
    return-object v0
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

    .line 1654
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1655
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

    .line 1656
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1657
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_0

    const-string v1, ""

    .line 1661
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_1

    const-string v3, "&"

    .line 1662
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1664
    :cond_1
    invoke-static {v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "="

    .line 1665
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1666
    invoke-static {v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1669
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private a(Ljava/util/Map;Ljava/net/HttpURLConnection;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/net/HttpURLConnection;",
            "Z)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 1491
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

    .line 1492
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p2, v1, v2}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1495
    :cond_0
    sget-object p1, Lcom/amap/api/col/3sl/kv;->d:Ljava/util/HashMap;

    if-eqz p1, :cond_1

    .line 1496
    sget-object p1, Lcom/amap/api/col/3sl/kv;->d:Ljava/util/HashMap;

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

    .line 1497
    sget-object v1, Lcom/amap/api/col/3sl/kv;->d:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_1
    const-string p1, ""

    if-eqz p3, :cond_3

    :try_start_1
    iget-object p3, p0, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    const-string v0, "/v3/iasdkauth"

    .line 1500
    invoke-virtual {p3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_3

    iget-object p3, p0, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    .line 1504
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_3

    iget-object p3, p0, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    .line 1505
    invoke-static {p3}, Lcom/amap/api/col/3sl/ii;->d(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_3

    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/amap/api/col/3sl/kz;->o:Z

    iget-object p3, p0, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    .line 1507
    invoke-static {p3}, Lcom/amap/api/col/3sl/ii;->f(Ljava/lang/String;)Lcom/amap/api/col/3sl/ii$g;

    move-result-object p3

    const-string v0, "lct"

    .line 1508
    iget-wide v1, p3, Lcom/amap/api/col/3sl/ii$g;->a:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "lct-info"

    .line 1509
    iget-object p3, p3, Lcom/amap/api/col/3sl/ii$g;->b:Ljava/lang/String;

    invoke-virtual {p2, v0, p3}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p3, p0, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    .line 1511
    invoke-static {p3}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v0, "aks"

    .line 1512
    invoke-static {p3}, Lcom/amap/api/col/3sl/ii;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, v0, p3}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p3, p0, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    .line 1514
    invoke-static {p3}, Lcom/amap/api/col/3sl/ii;->b(Ljava/lang/String;)Lcom/amap/api/col/3sl/it;

    move-result-object p3

    if-eqz p3, :cond_2

    iget-object p3, p0, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    .line 1515
    invoke-static {p3}, Lcom/amap/api/col/3sl/ii;->b(Ljava/lang/String;)Lcom/amap/api/col/3sl/it;

    move-result-object p3

    invoke-virtual {p3}, Lcom/amap/api/col/3sl/it;->b()Ljava/lang/String;

    move-result-object p3

    goto :goto_2

    :cond_2
    move-object p3, p1

    :goto_2
    const-string v0, "lct-args"

    iget-object v1, p0, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    .line 1517
    invoke-static {p3, v1}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, v0, p3}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const-string p3, "csid"

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz;->g:Ljava/lang/String;

    .line 1522
    invoke-virtual {p2, p3, v0}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p3, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 16881
    iget-object p3, p3, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    iget-object p3, p3, Lcom/amap/api/col/3sl/kz$c;->e:Ljava/lang/String;

    .line 1523
    invoke-direct {p0, p3}, Lcom/amap/api/col/3sl/kz;->b(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_7

    iget-object p3, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 16910
    iget-object v0, p3, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    iget-object v0, v0, Lcom/amap/api/col/3sl/kz$c;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_3

    .line 16913
    :cond_4
    iget-object p1, p3, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    iget-object p1, p1, Lcom/amap/api/col/3sl/kz$c;->c:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const-string v0, "YXBtX25ldHdvcmtf"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/kr;->a([B[B)[B

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/im;->b([B)Ljava/lang/String;

    move-result-object p1

    .line 16914
    iget-object p3, p3, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    iget-object p3, p3, Lcom/amap/api/col/3sl/kz$c;->c:Ljava/lang/String;

    .line 1525
    :goto_3
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_5

    const-string p3, "sip"

    .line 1526
    invoke-virtual {p2, p3, p1}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1529
    :cond_5
    sget-boolean p1, Lcom/amap/api/col/3sl/ii;->j:Z

    if-eqz p1, :cond_6

    .line 1530
    invoke-static {}, Lcom/amap/api/col/3sl/ii;->g()Lcom/amap/api/col/3sl/kz$c;

    move-result-object p1

    if-eqz p1, :cond_6

    const-string p3, "nls"

    .line 1532
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/kz$c;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p3, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 17052
    iput-object p1, p3, Lcom/amap/api/col/3sl/kz$f;->e:Lcom/amap/api/col/3sl/kz$c;

    .line 1536
    :cond_6
    invoke-static {}, Lcom/amap/api/col/3sl/ii;->f()Lcom/amap/api/col/3sl/kz$a;

    move-result-object p1

    if-eqz p1, :cond_7

    const-string p3, "nlf"

    .line 1538
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/kz$a;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 18047
    iput-object p1, p2, Lcom/amap/api/col/3sl/kz$f;->d:Lcom/amap/api/col/3sl/kz$a;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_7
    return-void

    :catchall_0
    move-exception p1

    const-string p2, "ht"

    const-string p3, "adh"

    .line 1543
    invoke-static {p1, p2, p3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/kz;Ljava/lang/String;)Z
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/kz;->b(Ljava/lang/String;)Z

    move-result p0

    return p0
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

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "sc"

    .line 1444
    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_2

    .line 1445
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_2

    .line 1446
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1447
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 1448
    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_0

    goto :goto_0

    .line 1452
    :cond_0
    invoke-virtual {v3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1453
    array-length v3, v0

    if-le v3, v5, :cond_2

    const-string v3, "1"

    .line 1454
    aget-object v0, v0, v5

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :goto_0
    if-eqz p2, :cond_1

    .line 1467
    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 1468
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_2

    .line 1469
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_2

    .line 1470
    invoke-static {p1}, Lcom/amap/api/col/3sl/ii;->a(Ljava/util/List;)J

    move-result-wide p1

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    .line 1471
    invoke-static {v0, p1, p2}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;J)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v2, p1

    goto :goto_1

    :cond_1
    const/4 v2, 0x1

    nop

    :catchall_0
    :cond_2
    :goto_1
    return v2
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

    .line 1420
    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_1

    .line 1421
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_1

    const/4 v2, 0x0

    .line 1422
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 1423
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 1424
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    :goto_0
    move-object v1, p0

    goto :goto_1

    .line 1427
    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 1428
    array-length v0, p0

    const/4 v3, 0x1

    if-le v0, v3, :cond_1

    .line 1429
    aget-object p0, p0, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_1
    :goto_1
    return-object v1
.end method

.method public static b()V
    .locals 0

    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/kz;)Z
    .locals 0

    .line 61
    iget-boolean p0, p0, Lcom/amap/api/col/3sl/kz;->p:Z

    return p0
.end method

.method private b(Ljava/lang/String;)Z
    .locals 2

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/kz;->l:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz;->n:Ljava/lang/String;

    .line 1740
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz;->n:Ljava/lang/String;

    const-string v1, "rest"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz;->n:Ljava/lang/String;

    const-string v1, "apilocate"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1741
    :cond_0
    invoke-static {p1}, Lcom/amap/api/col/3sl/kz;->c(Ljava/lang/String;)Z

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

.method private c()Lcom/amap/api/col/3sl/la;
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/kz;->t:Ljava/lang/ref/SoftReference;

    if-eqz v1, :cond_0

    .line 983
    invoke-virtual {v1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1

    .line 984
    :cond_0
    new-instance v1, Ljava/lang/ref/SoftReference;

    new-instance v2, Lcom/amap/api/col/3sl/la;

    sget-object v3, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    iget-object v4, p0, Lcom/amap/api/col/3sl/kz;->b:Ljavax/net/ssl/SSLContext;

    invoke-direct {v2, v3, v4}, Lcom/amap/api/col/3sl/la;-><init>(Landroid/content/Context;Ljavax/net/ssl/SSLContext;)V

    invoke-direct {v1, v2}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/amap/api/col/3sl/kz;->t:Ljava/lang/ref/SoftReference;

    :cond_1
    sget-object v1, Lcom/amap/api/col/3sl/kz;->k:Ljava/lang/ref/SoftReference;

    if-eqz v1, :cond_2

    sget-object v1, Lcom/amap/api/col/3sl/kz;->t:Ljava/lang/ref/SoftReference;

    .line 987
    invoke-virtual {v1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3sl/la;

    goto :goto_0

    :cond_2
    move-object v1, v0

    :goto_0
    if-nez v1, :cond_3

    .line 991
    new-instance v1, Lcom/amap/api/col/3sl/la;

    sget-object v2, Lcom/amap/api/col/3sl/ii;->c:Landroid/content/Context;

    iget-object v3, p0, Lcom/amap/api/col/3sl/kz;->b:Ljavax/net/ssl/SSLContext;

    invoke-direct {v1, v2, v3}, Lcom/amap/api/col/3sl/la;-><init>(Landroid/content/Context;Ljavax/net/ssl/SSLContext;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    return-object v1

    :catchall_0
    move-exception v1

    const-string v2, "ht"

    const-string v3, "gsf"

    .line 995
    invoke-static {v1, v2, v3}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static c(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "rest"

    .line 1745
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

.method private d(Lcom/amap/api/col/3sl/lc;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/ig;
        }
    .end annotation

    .line 107
    new-instance v0, Lcom/amap/api/col/3sl/kz$d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/kz$d;-><init>(B)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/kz;->i:Lcom/amap/api/col/3sl/kz$d;

    .line 110
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->isIPV6Request()Z

    move-result v0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/kz;->p:Z

    .line 111
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->getProxy()Ljava/net/Proxy;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/kz;->c:Ljava/net/Proxy;

    .line 112
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->getUrlConnectionImpl()Lcom/amap/api/col/3sl/kv$a;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/kz;->h:Lcom/amap/api/col/3sl/kv$a;

    .line 113
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->isBinary()Z

    move-result v0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/kz;->l:Z

    .line 114
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->parseSdkNameFromRequest()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    .line 115
    invoke-static {}, Lcom/amap/api/col/3sl/in;->a()Lcom/amap/api/col/3sl/in;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->isHttps()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/in;->b(Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/kz;->a:Z

    .line 116
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->getDegradeType()Lcom/amap/api/col/3sl/lc$b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/lc$b;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->b()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->a()Ljava/lang/String;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    .line 118
    invoke-static {v0}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    iget-object v1, p0, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    .line 120
    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/ky;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    const-string v1, "restrictionURLTest: "

    .line 2752
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 2753
    invoke-static {}, Lcom/amap/api/col/3sl/lf;->a()Lcom/amap/api/col/3sl/lf;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/amap/api/col/3sl/lf;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 122
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->getIPDNSName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/kz;->n:Ljava/lang/String;

    const-string v0, "loc"

    iget-object v1, p0, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    .line 123
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 124
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->a()Ljava/lang/String;

    move-result-object v0

    .line 125
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->b()Ljava/lang/String;

    move-result-object p1

    .line 126
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 129
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/kz;->r:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    .line 133
    :cond_1
    :goto_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    :try_start_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/kz;->n:Ljava/lang/String;

    .line 136
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->n:Ljava/lang/String;

    iput-object p1, p0, Lcom/amap/api/col/3sl/kz;->q:Ljava/lang/String;

    return-void

    .line 140
    :cond_2
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/kz;->q:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_3
    return-void

    :cond_4
    const-string p1, "restriction hit: "

    .line 2754
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 2755
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    const-string v0, "\u9650\u5236\u8bbf\u95ee\u7684\u63a5\u53e3"

    invoke-direct {p1, v0}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method final a(Lcom/amap/api/col/3sl/lc;)Ljava/util/Map;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/col/3sl/lc;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/ig;
        }
    .end annotation

    const-string v0, "mgr"

    const-string v1, "hth"

    const-string v2, "\u672a\u77e5\u7684\u9519\u8bef"

    const-string v3, "IO \u64cd\u4f5c\u5f02\u5e38 - IOException"

    const/4 v4, 0x2

    const/4 v5, 0x6

    const/4 v6, 0x7

    const/16 v7, 0x9

    const/4 v8, 0x0

    .line 480
    :try_start_0
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/kz;->d(Lcom/amap/api/col/3sl/lc;)V

    iget-object v9, p0, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    .line 481
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->getParams()Ljava/util/Map;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    const/4 v9, 0x0

    .line 484
    invoke-direct {p0, p1, v9, v9}, Lcom/amap/api/col/3sl/kz;->a(Lcom/amap/api/col/3sl/lc;ZZ)Lcom/amap/api/col/3sl/kz$b;

    move-result-object p1

    .line 485
    iget-object p1, p1, Lcom/amap/api/col/3sl/kz$b;->a:Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/net/ConnectException; {:try_start_0 .. :try_end_0} :catch_13
    .catch Ljavax/net/ssl/SSLException; {:try_start_0 .. :try_end_0} :catch_12
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_0 .. :try_end_0} :catch_11
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_10
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_f
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_e
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_d
    .catch Ljava/io/InterruptedIOException; {:try_start_0 .. :try_end_0} :catch_c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_b
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_0 .. :try_end_0} :catch_a
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget-object v10, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 4925
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    iput-wide v11, v10, Lcom/amap/api/col/3sl/kz$f;->b:J

    .line 487
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->connect()V

    iget-object v10, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 488
    invoke-virtual {v10}, Lcom/amap/api/col/3sl/kz$f;->a()V

    .line 489
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v10

    const/16 v11, 0x190

    if-ge v10, v11, :cond_2

    .line 500
    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    :goto_0
    const/16 v11, 0x32

    if-ge v9, v11, :cond_0

    .line 504
    invoke-virtual {p1, v9}, Ljava/net/HttpURLConnection;->getHeaderFieldKey(I)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_0

    .line 510
    invoke-virtual {p1, v11}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 511
    invoke-virtual {v11}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_0
    iget-object v9, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 513
    invoke-virtual {v9, v8}, Lcom/amap/api/col/3sl/kz$f;->a(Lcom/amap/api/col/3sl/ld;)V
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
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p1, :cond_1

    .line 573
    :try_start_2
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 575
    invoke-static {p1, v1, v0}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 580
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/kz$f;->d()V

    return-object v10

    :cond_2
    :try_start_3
    iget-object v8, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 492
    invoke-virtual {v8, v10}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object v8, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/16 v9, 0xa

    .line 493
    invoke-virtual {v8, v9}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 494
    new-instance v8, Lcom/amap/api/col/3sl/ig;

    const-string v9, "http\u8bfb\u53d6header\u5931\u8d25"

    invoke-direct {v8, v9}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    .line 495
    invoke-virtual {v8, v10}, Lcom/amap/api/col/3sl/ig;->a(I)V

    .line 496
    throw v8
    :try_end_3
    .catch Ljava/net/ConnectException; {:try_start_3 .. :try_end_3} :catch_9
    .catch Ljavax/net/ssl/SSLException; {:try_start_3 .. :try_end_3} :catch_8
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_3 .. :try_end_3} :catch_7
    .catch Ljava/net/MalformedURLException; {:try_start_3 .. :try_end_3} :catch_6
    .catch Ljava/net/UnknownHostException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/net/SocketException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/io/InterruptedIOException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v3

    move-object v8, p1

    goto :goto_2

    :catch_0
    move-exception v2

    move-object v8, p1

    goto :goto_3

    :catch_1
    move-object v8, p1

    goto :goto_4

    :catch_2
    move-object v8, p1

    goto :goto_5

    :catch_3
    move-exception v2

    move-object v8, p1

    goto :goto_6

    :catch_4
    move-exception v2

    move-object v8, p1

    goto :goto_7

    :catch_5
    move-object v8, p1

    goto/16 :goto_8

    :catch_6
    move-object v8, p1

    goto/16 :goto_9

    :catch_7
    move-exception v2

    move-object v8, p1

    goto/16 :goto_a

    :catch_8
    move-exception v2

    move-object v8, p1

    goto/16 :goto_b

    :catch_9
    move-exception v2

    move-object v8, p1

    goto/16 :goto_c

    :catchall_2
    move-exception v3

    :goto_2
    :try_start_4
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 558
    invoke-virtual {p1, v7}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 559
    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V

    .line 560
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    invoke-direct {p1, v2}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_a
    move-exception v2

    :goto_3
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 555
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/ig;->g()I

    move-result v3

    invoke-virtual {p1, v3}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 556
    throw v2

    :catch_b
    :goto_4
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 552
    invoke-virtual {p1, v6}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 553
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    invoke-direct {p1, v3}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_c
    :goto_5
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/16 v3, 0x1bbd

    .line 548
    invoke-virtual {p1, v3}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 549
    invoke-virtual {p1, v6}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 550
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    invoke-direct {p1, v2}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_d
    move-exception v2

    :goto_6
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 544
    invoke-static {v2}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 545
    invoke-virtual {p1, v4}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 546
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    const-string v2, "socket \u8fde\u63a5\u8d85\u65f6 - SocketTimeoutException"

    invoke-direct {p1, v2}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_e
    move-exception v2

    :goto_7
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 540
    invoke-static {v2}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 541
    invoke-virtual {p1, v5}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 542
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    const-string v2, "socket \u8fde\u63a5\u5f02\u5e38 - SocketException"

    invoke-direct {p1, v2}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_f
    :goto_8
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 537
    invoke-virtual {p1, v7}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 538
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    const-string v2, "\u672a\u77e5\u4e3b\u673a - UnKnowHostException"

    invoke-direct {p1, v2}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_10
    :goto_9
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/16 v2, 0x8

    .line 534
    invoke-virtual {p1, v2}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 535
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    const-string v2, "url\u5f02\u5e38 - MalformedURLException"

    invoke-direct {p1, v2}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_11
    move-exception v2

    .line 529
    :goto_a
    invoke-virtual {v2}, Lorg/apache/http/conn/ConnectTimeoutException;->printStackTrace()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 530
    invoke-static {v2}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 531
    invoke-virtual {p1, v4}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 532
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    invoke-direct {p1, v3}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_12
    move-exception v2

    .line 523
    :goto_b
    invoke-virtual {v2}, Ljavax/net/ssl/SSLException;->printStackTrace()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 524
    invoke-static {v2}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/4 v2, 0x4

    .line 525
    invoke-virtual {p1, v2}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 526
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    invoke-direct {p1, v3}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_13
    move-exception v2

    :goto_c
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 519
    invoke-static {v2}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 520
    invoke-virtual {p1, v5}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 521
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    const-string v2, "http\u8fde\u63a5\u5931\u8d25 - ConnectionException"

    invoke-direct {p1, v2}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :catchall_3
    move-exception p1

    if-eqz v8, :cond_3

    .line 573
    :try_start_5
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_d

    :catchall_4
    move-exception v2

    .line 575
    invoke-static {v2, v1, v0}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_d
    iget-object v0, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 580
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/kz$f;->d()V

    .line 581
    goto :goto_f

    :goto_e
    throw p1

    :goto_f
    goto :goto_e
.end method

.method final a()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/kz;->d:Z

    return-void
.end method

.method final a(J)V
    .locals 0

    iput-wide p1, p0, Lcom/amap/api/col/3sl/kz;->f:J

    return-void
.end method

.method final a(Lcom/amap/api/col/3sl/lc;Lcom/amap/api/col/3sl/kx$a;)V
    .locals 19

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    const-string v3, "mdr"

    const-string v4, "ht"

    if-nez v2, :cond_0

    return-void

    .line 303
    :cond_0
    :try_start_0
    invoke-direct/range {p0 .. p1}, Lcom/amap/api/col/3sl/kz;->d(Lcom/amap/api/col/3sl/lc;)V

    iget-object v9, v1, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    .line 305
    invoke-virtual/range {p1 .. p1}, Lcom/amap/api/col/3sl/lc;->getParams()Ljava/util/Map;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v1, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    .line 309
    invoke-virtual/range {p1 .. p1}, Lcom/amap/api/col/3sl/lc;->getEntityBytes()[B

    move-result-object v9
    :try_end_0
    .catch Ljava/net/ConnectException; {:try_start_0 .. :try_end_0} :catch_5a
    .catch Ljavax/net/ssl/SSLException; {:try_start_0 .. :try_end_0} :catch_58
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_0 .. :try_end_0} :catch_56
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_54
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_52
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_50
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_4e
    .catch Ljava/io/InterruptedIOException; {:try_start_0 .. :try_end_0} :catch_4c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4a
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_0 .. :try_end_0} :catch_48
    .catchall {:try_start_0 .. :try_end_0} :catchall_c

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v9, :cond_1

    .line 310
    :try_start_1
    array-length v12, v9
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
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-lez v12, :cond_1

    move-object/from16 v12, p1

    const/4 v13, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x0

    goto/16 :goto_23

    :catch_0
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x0

    goto/16 :goto_26

    :catch_1
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x0

    goto/16 :goto_29

    :catch_2
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x0

    goto/16 :goto_2c

    :catch_3
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x0

    goto/16 :goto_2f

    :catch_4
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x0

    goto/16 :goto_32

    :catch_5
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x0

    goto/16 :goto_35

    :catch_6
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x0

    goto/16 :goto_38

    :catch_7
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x0

    goto/16 :goto_3b

    :catch_8
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x0

    goto/16 :goto_3e

    :catch_9
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x0

    goto/16 :goto_41

    :cond_1
    move-object/from16 v12, p1

    const/4 v13, 0x0

    .line 313
    :goto_0
    :try_start_2
    invoke-direct {v1, v12, v13, v11}, Lcom/amap/api/col/3sl/kz;->a(Lcom/amap/api/col/3sl/lc;ZZ)Lcom/amap/api/col/3sl/kz$b;

    move-result-object v12

    .line 314
    iget-object v12, v12, Lcom/amap/api/col/3sl/kz$b;->a:Ljava/net/HttpURLConnection;
    :try_end_2
    .catch Ljava/net/ConnectException; {:try_start_2 .. :try_end_2} :catch_5a
    .catch Ljavax/net/ssl/SSLException; {:try_start_2 .. :try_end_2} :catch_58
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_2 .. :try_end_2} :catch_56
    .catch Ljava/net/MalformedURLException; {:try_start_2 .. :try_end_2} :catch_54
    .catch Ljava/net/UnknownHostException; {:try_start_2 .. :try_end_2} :catch_52
    .catch Ljava/net/SocketException; {:try_start_2 .. :try_end_2} :catch_50
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_4e
    .catch Ljava/io/InterruptedIOException; {:try_start_2 .. :try_end_2} :catch_4c
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_4a
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_2 .. :try_end_2} :catch_48
    .catchall {:try_start_2 .. :try_end_2} :catchall_c

    .line 316
    :try_start_3
    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "bytes="

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v5, v1, Lcom/amap/api/col/3sl/kz;->f:J

    invoke-virtual {v14, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "-"

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "RANGE"

    .line 317
    invoke-virtual {v12, v6, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v5, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 3925
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    iput-wide v7, v5, Lcom/amap/api/col/3sl/kz$f;->b:J

    .line 319
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->connect()V

    iget-object v5, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 320
    invoke-virtual {v5}, Lcom/amap/api/col/3sl/kz$f;->a()V
    :try_end_3
    .catch Ljava/net/ConnectException; {:try_start_3 .. :try_end_3} :catch_46
    .catch Ljavax/net/ssl/SSLException; {:try_start_3 .. :try_end_3} :catch_45
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_3 .. :try_end_3} :catch_44
    .catch Ljava/net/MalformedURLException; {:try_start_3 .. :try_end_3} :catch_43
    .catch Ljava/net/UnknownHostException; {:try_start_3 .. :try_end_3} :catch_42
    .catch Ljava/net/SocketException; {:try_start_3 .. :try_end_3} :catch_41
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_40
    .catch Ljava/io/InterruptedIOException; {:try_start_3 .. :try_end_3} :catch_3f
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3e
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_3 .. :try_end_3} :catch_3d
    .catchall {:try_start_3 .. :try_end_3} :catchall_b

    if-eqz v13, :cond_2

    :try_start_4
    iget-object v5, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 3935
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    iput-wide v7, v5, Lcom/amap/api/col/3sl/kz$f;->b:J

    .line 324
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    .line 325
    new-instance v7, Ljava/io/DataOutputStream;

    invoke-direct {v7, v5}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_4
    .catch Ljava/net/ConnectException; {:try_start_4 .. :try_end_4} :catch_1d
    .catch Ljavax/net/ssl/SSLException; {:try_start_4 .. :try_end_4} :catch_1c
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_4 .. :try_end_4} :catch_1b
    .catch Ljava/net/MalformedURLException; {:try_start_4 .. :try_end_4} :catch_1a
    .catch Ljava/net/UnknownHostException; {:try_start_4 .. :try_end_4} :catch_19
    .catch Ljava/net/SocketException; {:try_start_4 .. :try_end_4} :catch_18
    .catch Ljava/net/SocketTimeoutException; {:try_start_4 .. :try_end_4} :catch_17
    .catch Ljava/io/InterruptedIOException; {:try_start_4 .. :try_end_4} :catch_16
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_15
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_4 .. :try_end_4} :catch_14
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 326
    :try_start_5
    invoke-virtual {v7, v9}, Ljava/io/DataOutputStream;->write([B)V

    .line 327
    invoke-virtual {v7}, Ljava/io/DataOutputStream;->close()V

    .line 328
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V

    iget-object v5, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 329
    invoke-virtual {v5}, Lcom/amap/api/col/3sl/kz$f;->b()V
    :try_end_5
    .catch Ljava/net/ConnectException; {:try_start_5 .. :try_end_5} :catch_13
    .catch Ljavax/net/ssl/SSLException; {:try_start_5 .. :try_end_5} :catch_12
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_5 .. :try_end_5} :catch_11
    .catch Ljava/net/MalformedURLException; {:try_start_5 .. :try_end_5} :catch_10
    .catch Ljava/net/UnknownHostException; {:try_start_5 .. :try_end_5} :catch_f
    .catch Ljava/net/SocketException; {:try_start_5 .. :try_end_5} :catch_e
    .catch Ljava/net/SocketTimeoutException; {:try_start_5 .. :try_end_5} :catch_d
    .catch Ljava/io/InterruptedIOException; {:try_start_5 .. :try_end_5} :catch_c
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_b
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_5 .. :try_end_5} :catch_a
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto/16 :goto_c

    :catchall_1
    move-exception v0

    move-object v5, v0

    goto :goto_1

    :catch_a
    move-exception v0

    move-object v5, v0

    goto :goto_2

    :catch_b
    move-exception v0

    move-object v5, v0

    goto :goto_3

    :catch_c
    move-exception v0

    move-object v5, v0

    goto :goto_4

    :catch_d
    move-exception v0

    move-object v5, v0

    goto :goto_5

    :catch_e
    move-exception v0

    move-object v5, v0

    goto :goto_6

    :catch_f
    move-exception v0

    move-object v5, v0

    goto :goto_7

    :catch_10
    move-exception v0

    move-object v5, v0

    goto :goto_8

    :catch_11
    move-exception v0

    move-object v5, v0

    goto :goto_9

    :catch_12
    move-exception v0

    move-object v5, v0

    goto :goto_a

    :catch_13
    move-exception v0

    move-object v5, v0

    goto :goto_b

    :catchall_2
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    :goto_1
    const/4 v8, 0x0

    goto/16 :goto_23

    :catch_14
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    :goto_2
    const/4 v8, 0x0

    goto/16 :goto_26

    :catch_15
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    :goto_3
    const/4 v8, 0x0

    goto/16 :goto_29

    :catch_16
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    :goto_4
    const/4 v8, 0x0

    goto/16 :goto_2c

    :catch_17
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    :goto_5
    const/4 v8, 0x0

    goto/16 :goto_2f

    :catch_18
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    :goto_6
    const/4 v8, 0x0

    goto/16 :goto_32

    :catch_19
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    :goto_7
    const/4 v8, 0x0

    goto/16 :goto_35

    :catch_1a
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    :goto_8
    const/4 v8, 0x0

    goto/16 :goto_38

    :catch_1b
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    :goto_9
    const/4 v8, 0x0

    goto/16 :goto_3b

    :catch_1c
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    :goto_a
    const/4 v8, 0x0

    goto/16 :goto_3e

    :catch_1d
    move-exception v0

    move-object v5, v0

    const/4 v7, 0x0

    :goto_b
    const/4 v8, 0x0

    goto/16 :goto_41

    :cond_2
    const/4 v7, 0x0

    .line 332
    :goto_c
    :try_start_6
    invoke-static {v12}, Lcom/amap/api/col/3sl/kz;->a(Ljava/net/HttpURLConnection;)Ljava/lang/String;

    move-result-object v5

    .line 333
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8
    :try_end_6
    .catch Ljava/net/ConnectException; {:try_start_6 .. :try_end_6} :catch_3c
    .catch Ljavax/net/ssl/SSLException; {:try_start_6 .. :try_end_6} :catch_3b
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_6 .. :try_end_6} :catch_3a
    .catch Ljava/net/MalformedURLException; {:try_start_6 .. :try_end_6} :catch_39
    .catch Ljava/net/UnknownHostException; {:try_start_6 .. :try_end_6} :catch_38
    .catch Ljava/net/SocketException; {:try_start_6 .. :try_end_6} :catch_37
    .catch Ljava/net/SocketTimeoutException; {:try_start_6 .. :try_end_6} :catch_36
    .catch Ljava/io/InterruptedIOException; {:try_start_6 .. :try_end_6} :catch_35
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_34
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_6 .. :try_end_6} :catch_33
    .catchall {:try_start_6 .. :try_end_6} :catchall_a

    const/16 v9, 0xc8

    if-eq v8, v9, :cond_3

    const/4 v9, 0x1

    goto :goto_d

    :cond_3
    const/4 v9, 0x0

    :goto_d
    const/16 v13, 0xce

    if-eq v8, v13, :cond_4

    goto :goto_e

    :cond_4
    const/4 v10, 0x0

    :goto_e
    and-int/2addr v9, v10

    if-eqz v9, :cond_7

    :try_start_7
    iget-object v9, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 335
    invoke-virtual {v9, v8}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object v9, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/16 v10, 0xa

    .line 336
    invoke-virtual {v9, v10}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 337
    new-instance v9, Lcom/amap/api/col/3sl/ig;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "\u7f51\u7edc\u5f02\u5e38\u539f\u56e0\uff1a"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 338
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " \u7f51\u7edc\u5f02\u5e38\u72b6\u6001\u7801\uff1a"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iget-object v10, v1, Lcom/amap/api/col/3sl/kz;->g:Ljava/lang/String;

    invoke-direct {v9, v8, v5, v10}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    invoke-interface {v2, v9}, Lcom/amap/api/col/3sl/kx$a;->onException(Ljava/lang/Throwable;)V
    :try_end_7
    .catch Ljava/net/ConnectException; {:try_start_7 .. :try_end_7} :catch_13
    .catch Ljavax/net/ssl/SSLException; {:try_start_7 .. :try_end_7} :catch_12
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_7 .. :try_end_7} :catch_11
    .catch Ljava/net/MalformedURLException; {:try_start_7 .. :try_end_7} :catch_10
    .catch Ljava/net/UnknownHostException; {:try_start_7 .. :try_end_7} :catch_f
    .catch Ljava/net/SocketException; {:try_start_7 .. :try_end_7} :catch_e
    .catch Ljava/net/SocketTimeoutException; {:try_start_7 .. :try_end_7} :catch_d
    .catch Ljava/io/InterruptedIOException; {:try_start_7 .. :try_end_7} :catch_c
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_b
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_7 .. :try_end_7} :catch_a
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    if-eqz v12, :cond_5

    .line 440
    :try_start_8
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_f

    :catchall_3
    move-exception v0

    move-object v2, v0

    .line 443
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_f
    if-eqz v7, :cond_6

    .line 450
    :try_start_9
    invoke-virtual {v7}, Ljava/io/DataOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_11

    :catchall_4
    move-exception v0

    move-object v2, v0

    .line 452
    :goto_10
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_11
    iget-object v2, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 456
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/kz$f;->d()V

    return-void

    :cond_7
    :try_start_a
    iget-object v5, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 3945
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    iput-wide v8, v5, Lcom/amap/api/col/3sl/kz$f;->b:J

    .line 345
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5
    :try_end_a
    .catch Ljava/net/ConnectException; {:try_start_a .. :try_end_a} :catch_3c
    .catch Ljavax/net/ssl/SSLException; {:try_start_a .. :try_end_a} :catch_3b
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_a .. :try_end_a} :catch_3a
    .catch Ljava/net/MalformedURLException; {:try_start_a .. :try_end_a} :catch_39
    .catch Ljava/net/UnknownHostException; {:try_start_a .. :try_end_a} :catch_38
    .catch Ljava/net/SocketException; {:try_start_a .. :try_end_a} :catch_37
    .catch Ljava/net/SocketTimeoutException; {:try_start_a .. :try_end_a} :catch_36
    .catch Ljava/io/InterruptedIOException; {:try_start_a .. :try_end_a} :catch_35
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_34
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_a .. :try_end_a} :catch_33
    .catchall {:try_start_a .. :try_end_a} :catchall_a

    const/16 v8, 0x400

    :try_start_b
    new-array v9, v8, [B

    const/4 v10, 0x0

    .line 349
    :goto_12
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v13

    if-nez v13, :cond_a

    iget-boolean v13, v1, Lcom/amap/api/col/3sl/kz;->d:Z

    if-nez v13, :cond_a

    invoke-virtual {v5, v9, v11, v8}, Ljava/io/InputStream;->read([BII)I

    move-result v13

    if-lez v13, :cond_a

    iget-wide v14, v1, Lcom/amap/api/col/3sl/kz;->e:J
    :try_end_b
    .catch Ljava/net/ConnectException; {:try_start_b .. :try_end_b} :catch_32
    .catch Ljavax/net/ssl/SSLException; {:try_start_b .. :try_end_b} :catch_31
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_b .. :try_end_b} :catch_30
    .catch Ljava/net/MalformedURLException; {:try_start_b .. :try_end_b} :catch_2f
    .catch Ljava/net/UnknownHostException; {:try_start_b .. :try_end_b} :catch_2e
    .catch Ljava/net/SocketException; {:try_start_b .. :try_end_b} :catch_2d
    .catch Ljava/net/SocketTimeoutException; {:try_start_b .. :try_end_b} :catch_2c
    .catch Ljava/io/InterruptedIOException; {:try_start_b .. :try_end_b} :catch_2b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_2a
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_b .. :try_end_b} :catch_29
    .catchall {:try_start_b .. :try_end_b} :catchall_9

    const-wide/16 v16, -0x1

    cmp-long v18, v14, v16

    if-eqz v18, :cond_8

    move-object/from16 v17, v7

    :try_start_c
    iget-wide v6, v1, Lcom/amap/api/col/3sl/kz;->f:J

    cmp-long v18, v6, v14

    if-gez v18, :cond_b

    goto :goto_13

    :cond_8
    move-object/from16 v17, v7

    :goto_13
    if-ne v13, v8, :cond_9

    iget-wide v6, v1, Lcom/amap/api/col/3sl/kz;->f:J

    .line 353
    invoke-interface {v2, v9, v6, v7}, Lcom/amap/api/col/3sl/kx$a;->onDownload([BJ)V

    goto :goto_14

    .line 355
    :cond_9
    new-array v6, v13, [B

    .line 356
    invoke-static {v9, v11, v6, v11, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-wide v14, v1, Lcom/amap/api/col/3sl/kz;->f:J

    .line 357
    invoke-interface {v2, v6, v14, v15}, Lcom/amap/api/col/3sl/kx$a;->onDownload([BJ)V

    :goto_14
    iget-wide v6, v1, Lcom/amap/api/col/3sl/kz;->f:J

    int-to-long v14, v13

    add-long/2addr v6, v14

    iput-wide v6, v1, Lcom/amap/api/col/3sl/kz;->f:J

    add-int/2addr v10, v13

    move-object/from16 v7, v17

    goto :goto_12

    :cond_a
    move-object/from16 v17, v7

    :cond_b
    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    int-to-long v7, v10

    .line 362
    invoke-virtual {v6, v7, v8}, Lcom/amap/api/col/3sl/kz$f;->a(J)V

    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 363
    invoke-virtual {v6}, Lcom/amap/api/col/3sl/kz$f;->c()V

    iget-boolean v6, v1, Lcom/amap/api/col/3sl/kz;->d:Z

    if-eqz v6, :cond_c

    .line 368
    invoke-interface/range {p2 .. p2}, Lcom/amap/api/col/3sl/kx$a;->onStop()V

    goto :goto_15

    .line 370
    :cond_c
    invoke-interface/range {p2 .. p2}, Lcom/amap/api/col/3sl/kx$a;->onFinish()V

    :goto_15
    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/4 v7, 0x0

    .line 372
    invoke-virtual {v6, v7}, Lcom/amap/api/col/3sl/kz$f;->a(Lcom/amap/api/col/3sl/ld;)V
    :try_end_c
    .catch Ljava/net/ConnectException; {:try_start_c .. :try_end_c} :catch_28
    .catch Ljavax/net/ssl/SSLException; {:try_start_c .. :try_end_c} :catch_27
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_c .. :try_end_c} :catch_26
    .catch Ljava/net/MalformedURLException; {:try_start_c .. :try_end_c} :catch_25
    .catch Ljava/net/UnknownHostException; {:try_start_c .. :try_end_c} :catch_24
    .catch Ljava/net/SocketException; {:try_start_c .. :try_end_c} :catch_23
    .catch Ljava/net/SocketTimeoutException; {:try_start_c .. :try_end_c} :catch_22
    .catch Ljava/io/InterruptedIOException; {:try_start_c .. :try_end_c} :catch_21
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_20
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_c .. :try_end_c} :catch_1f
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    if-eqz v5, :cond_d

    .line 426
    :try_start_d
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_1e
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_16

    :catchall_5
    move-exception v0

    move-object v2, v0

    .line 433
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_16

    :catch_1e
    move-exception v0

    move-object v2, v0

    .line 429
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    :goto_16
    if-eqz v12, :cond_e

    .line 440
    :try_start_e
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    goto :goto_17

    :catchall_6
    move-exception v0

    move-object v2, v0

    .line 443
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    :goto_17
    if-eqz v17, :cond_6

    .line 450
    :try_start_f
    invoke-virtual/range {v17 .. v17}, Ljava/io/DataOutputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    goto/16 :goto_11

    :catchall_7
    move-exception v0

    move-object v2, v0

    goto/16 :goto_10

    :catchall_8
    move-exception v0

    move-object v8, v5

    move-object/from16 v7, v17

    goto :goto_18

    :catch_1f
    move-exception v0

    move-object v8, v5

    move-object/from16 v7, v17

    goto :goto_19

    :catch_20
    move-exception v0

    move-object v8, v5

    move-object/from16 v7, v17

    goto :goto_1a

    :catch_21
    move-exception v0

    move-object v8, v5

    move-object/from16 v7, v17

    goto :goto_1b

    :catch_22
    move-exception v0

    move-object v8, v5

    move-object/from16 v7, v17

    goto :goto_1c

    :catch_23
    move-exception v0

    move-object v8, v5

    move-object/from16 v7, v17

    goto :goto_1d

    :catch_24
    move-exception v0

    move-object v8, v5

    move-object/from16 v7, v17

    goto/16 :goto_1e

    :catch_25
    move-exception v0

    move-object v8, v5

    move-object/from16 v7, v17

    goto/16 :goto_1f

    :catch_26
    move-exception v0

    move-object v8, v5

    move-object/from16 v7, v17

    goto/16 :goto_20

    :catch_27
    move-exception v0

    move-object v8, v5

    move-object/from16 v7, v17

    goto/16 :goto_21

    :catch_28
    move-exception v0

    move-object v8, v5

    move-object/from16 v7, v17

    goto/16 :goto_22

    :catchall_9
    move-exception v0

    move-object/from16 v17, v7

    move-object v8, v5

    :goto_18
    move-object v5, v0

    goto/16 :goto_23

    :catch_29
    move-exception v0

    move-object/from16 v17, v7

    move-object v8, v5

    :goto_19
    move-object v5, v0

    goto/16 :goto_26

    :catch_2a
    move-exception v0

    move-object/from16 v17, v7

    move-object v8, v5

    :goto_1a
    move-object v5, v0

    goto/16 :goto_29

    :catch_2b
    move-exception v0

    move-object/from16 v17, v7

    move-object v8, v5

    :goto_1b
    move-object v5, v0

    goto/16 :goto_2c

    :catch_2c
    move-exception v0

    move-object/from16 v17, v7

    move-object v8, v5

    :goto_1c
    move-object v5, v0

    goto/16 :goto_2f

    :catch_2d
    move-exception v0

    move-object/from16 v17, v7

    move-object v8, v5

    :goto_1d
    move-object v5, v0

    goto/16 :goto_32

    :catch_2e
    move-exception v0

    move-object/from16 v17, v7

    move-object v8, v5

    :goto_1e
    move-object v5, v0

    goto/16 :goto_35

    :catch_2f
    move-exception v0

    move-object/from16 v17, v7

    move-object v8, v5

    :goto_1f
    move-object v5, v0

    goto/16 :goto_38

    :catch_30
    move-exception v0

    move-object/from16 v17, v7

    move-object v8, v5

    :goto_20
    move-object v5, v0

    goto/16 :goto_3b

    :catch_31
    move-exception v0

    move-object/from16 v17, v7

    move-object v8, v5

    :goto_21
    move-object v5, v0

    goto/16 :goto_3e

    :catch_32
    move-exception v0

    move-object/from16 v17, v7

    move-object v8, v5

    :goto_22
    move-object v5, v0

    goto/16 :goto_41

    :catchall_a
    move-exception v0

    move-object/from16 v17, v7

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object/from16 v7, v17

    goto/16 :goto_23

    :catch_33
    move-exception v0

    move-object/from16 v17, v7

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object/from16 v7, v17

    goto/16 :goto_26

    :catch_34
    move-exception v0

    move-object/from16 v17, v7

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object/from16 v7, v17

    goto/16 :goto_29

    :catch_35
    move-exception v0

    move-object/from16 v17, v7

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object/from16 v7, v17

    goto/16 :goto_2c

    :catch_36
    move-exception v0

    move-object/from16 v17, v7

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object/from16 v7, v17

    goto/16 :goto_2f

    :catch_37
    move-exception v0

    move-object/from16 v17, v7

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object/from16 v7, v17

    goto/16 :goto_32

    :catch_38
    move-exception v0

    move-object/from16 v17, v7

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object/from16 v7, v17

    goto/16 :goto_35

    :catch_39
    move-exception v0

    move-object/from16 v17, v7

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object/from16 v7, v17

    goto/16 :goto_38

    :catch_3a
    move-exception v0

    move-object/from16 v17, v7

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object/from16 v7, v17

    goto/16 :goto_3b

    :catch_3b
    move-exception v0

    move-object/from16 v17, v7

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object/from16 v7, v17

    goto/16 :goto_3e

    :catch_3c
    move-exception v0

    move-object/from16 v17, v7

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object/from16 v7, v17

    goto/16 :goto_41

    :catchall_b
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    goto :goto_23

    :catch_3d
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    goto/16 :goto_26

    :catch_3e
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    goto/16 :goto_29

    :catch_3f
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    goto/16 :goto_2c

    :catch_40
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    goto/16 :goto_2f

    :catch_41
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    goto/16 :goto_32

    :catch_42
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    goto/16 :goto_35

    :catch_43
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    goto/16 :goto_38

    :catch_44
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    goto/16 :goto_3b

    :catch_45
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    goto/16 :goto_3e

    :catch_46
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    goto/16 :goto_41

    :catchall_c
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object v12, v8

    :goto_23
    :try_start_10
    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/16 v9, 0x9

    .line 413
    invoke-virtual {v6, v9}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 414
    invoke-interface {v2, v5}, Lcom/amap/api/col/3sl/kx$a;->onException(Ljava/lang/Throwable;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2e

    if-eqz v8, :cond_f

    .line 426
    :try_start_11
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_47
    .catchall {:try_start_11 .. :try_end_11} :catchall_d

    goto :goto_24

    :catchall_d
    move-exception v0

    move-object v2, v0

    .line 433
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_24

    :catch_47
    move-exception v0

    move-object v2, v0

    .line 429
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    :goto_24
    if-eqz v12, :cond_10

    .line 440
    :try_start_12
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_e

    goto :goto_25

    :catchall_e
    move-exception v0

    move-object v2, v0

    .line 443
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    :goto_25
    if-eqz v7, :cond_6

    .line 450
    :try_start_13
    invoke-virtual {v7}, Ljava/io/DataOutputStream;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_f

    goto/16 :goto_11

    :catchall_f
    move-exception v0

    move-object v2, v0

    goto/16 :goto_10

    :catch_48
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object v12, v8

    :goto_26
    :try_start_14
    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 410
    invoke-virtual {v5}, Lcom/amap/api/col/3sl/ig;->g()I

    move-result v9

    invoke-virtual {v6, v9}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 411
    invoke-interface {v2, v5}, Lcom/amap/api/col/3sl/kx$a;->onException(Ljava/lang/Throwable;)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_2e

    if-eqz v8, :cond_11

    .line 426
    :try_start_15
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_49
    .catchall {:try_start_15 .. :try_end_15} :catchall_10

    goto :goto_27

    :catchall_10
    move-exception v0

    move-object v2, v0

    .line 433
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_27

    :catch_49
    move-exception v0

    move-object v2, v0

    .line 429
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    :goto_27
    if-eqz v12, :cond_12

    .line 440
    :try_start_16
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_11

    goto :goto_28

    :catchall_11
    move-exception v0

    move-object v2, v0

    .line 443
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    :goto_28
    if-eqz v7, :cond_6

    .line 450
    :try_start_17
    invoke-virtual {v7}, Ljava/io/DataOutputStream;->close()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_12

    goto/16 :goto_11

    :catchall_12
    move-exception v0

    move-object v2, v0

    goto/16 :goto_10

    :catch_4a
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object v12, v8

    :goto_29
    :try_start_18
    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/4 v9, 0x7

    .line 407
    invoke-virtual {v6, v9}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 408
    invoke-interface {v2, v5}, Lcom/amap/api/col/3sl/kx$a;->onException(Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_2e

    if-eqz v8, :cond_13

    .line 426
    :try_start_19
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_19} :catch_4b
    .catchall {:try_start_19 .. :try_end_19} :catchall_13

    goto :goto_2a

    :catchall_13
    move-exception v0

    move-object v2, v0

    .line 433
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2a

    :catch_4b
    move-exception v0

    move-object v2, v0

    .line 429
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_13
    :goto_2a
    if-eqz v12, :cond_14

    .line 440
    :try_start_1a
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_14

    goto :goto_2b

    :catchall_14
    move-exception v0

    move-object v2, v0

    .line 443
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_14
    :goto_2b
    if-eqz v7, :cond_6

    .line 450
    :try_start_1b
    invoke-virtual {v7}, Ljava/io/DataOutputStream;->close()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_15

    goto/16 :goto_11

    :catchall_15
    move-exception v0

    move-object v2, v0

    goto/16 :goto_10

    :catch_4c
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object v12, v8

    :goto_2c
    :try_start_1c
    iget-object v9, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/16 v10, 0x1bbd

    .line 403
    invoke-virtual {v9, v10}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object v9, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/4 v6, 0x7

    .line 404
    invoke-virtual {v9, v6}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 405
    invoke-interface {v2, v5}, Lcom/amap/api/col/3sl/kx$a;->onException(Ljava/lang/Throwable;)V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_2e

    if-eqz v8, :cond_15

    .line 426
    :try_start_1d
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_1d} :catch_4d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_16

    goto :goto_2d

    :catchall_16
    move-exception v0

    move-object v2, v0

    .line 433
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2d

    :catch_4d
    move-exception v0

    move-object v2, v0

    .line 429
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_15
    :goto_2d
    if-eqz v12, :cond_16

    .line 440
    :try_start_1e
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_17

    goto :goto_2e

    :catchall_17
    move-exception v0

    move-object v2, v0

    .line 443
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_16
    :goto_2e
    if-eqz v7, :cond_6

    .line 450
    :try_start_1f
    invoke-virtual {v7}, Ljava/io/DataOutputStream;->close()V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_18

    goto/16 :goto_11

    :catchall_18
    move-exception v0

    move-object v2, v0

    goto/16 :goto_10

    :catch_4e
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object v12, v8

    :goto_2f
    :try_start_20
    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 399
    invoke-static {v5}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result v9

    invoke-virtual {v6, v9}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/4 v9, 0x2

    .line 400
    invoke-virtual {v6, v9}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 401
    invoke-interface {v2, v5}, Lcom/amap/api/col/3sl/kx$a;->onException(Ljava/lang/Throwable;)V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_2e

    if-eqz v8, :cond_17

    .line 426
    :try_start_21
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_21} :catch_4f
    .catchall {:try_start_21 .. :try_end_21} :catchall_19

    goto :goto_30

    :catchall_19
    move-exception v0

    move-object v2, v0

    .line 433
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_30

    :catch_4f
    move-exception v0

    move-object v2, v0

    .line 429
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_17
    :goto_30
    if-eqz v12, :cond_18

    .line 440
    :try_start_22
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_1a

    goto :goto_31

    :catchall_1a
    move-exception v0

    move-object v2, v0

    .line 443
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_18
    :goto_31
    if-eqz v7, :cond_6

    .line 450
    :try_start_23
    invoke-virtual {v7}, Ljava/io/DataOutputStream;->close()V
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_1b

    goto/16 :goto_11

    :catchall_1b
    move-exception v0

    move-object v2, v0

    goto/16 :goto_10

    :catch_50
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object v12, v8

    :goto_32
    :try_start_24
    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 395
    invoke-static {v5}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result v9

    invoke-virtual {v6, v9}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/4 v9, 0x6

    .line 396
    invoke-virtual {v6, v9}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 397
    invoke-interface {v2, v5}, Lcom/amap/api/col/3sl/kx$a;->onException(Ljava/lang/Throwable;)V
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_2e

    if-eqz v8, :cond_19

    .line 426
    :try_start_25
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_25} :catch_51
    .catchall {:try_start_25 .. :try_end_25} :catchall_1c

    goto :goto_33

    :catchall_1c
    move-exception v0

    move-object v2, v0

    .line 433
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_33

    :catch_51
    move-exception v0

    move-object v2, v0

    .line 429
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_19
    :goto_33
    if-eqz v12, :cond_1a

    .line 440
    :try_start_26
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_1d

    goto :goto_34

    :catchall_1d
    move-exception v0

    move-object v2, v0

    .line 443
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1a
    :goto_34
    if-eqz v7, :cond_6

    .line 450
    :try_start_27
    invoke-virtual {v7}, Ljava/io/DataOutputStream;->close()V
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_1e

    goto/16 :goto_11

    :catchall_1e
    move-exception v0

    move-object v2, v0

    goto/16 :goto_10

    :catch_52
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object v12, v8

    :goto_35
    :try_start_28
    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/4 v9, 0x5

    .line 392
    invoke-virtual {v6, v9}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 393
    invoke-interface {v2, v5}, Lcom/amap/api/col/3sl/kx$a;->onException(Ljava/lang/Throwable;)V
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_2e

    if-eqz v8, :cond_1b

    .line 426
    :try_start_29
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_29} :catch_53
    .catchall {:try_start_29 .. :try_end_29} :catchall_1f

    goto :goto_36

    :catchall_1f
    move-exception v0

    move-object v2, v0

    .line 433
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_36

    :catch_53
    move-exception v0

    move-object v2, v0

    .line 429
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1b
    :goto_36
    if-eqz v12, :cond_1c

    .line 440
    :try_start_2a
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_20

    goto :goto_37

    :catchall_20
    move-exception v0

    move-object v2, v0

    .line 443
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1c
    :goto_37
    if-eqz v7, :cond_6

    .line 450
    :try_start_2b
    invoke-virtual {v7}, Ljava/io/DataOutputStream;->close()V
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_21

    goto/16 :goto_11

    :catchall_21
    move-exception v0

    move-object v2, v0

    goto/16 :goto_10

    :catch_54
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object v12, v8

    :goto_38
    :try_start_2c
    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/16 v9, 0x8

    .line 389
    invoke-virtual {v6, v9}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 390
    invoke-interface {v2, v5}, Lcom/amap/api/col/3sl/kx$a;->onException(Ljava/lang/Throwable;)V
    :try_end_2c
    .catchall {:try_start_2c .. :try_end_2c} :catchall_2e

    if-eqz v8, :cond_1d

    .line 426
    :try_start_2d
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_2d} :catch_55
    .catchall {:try_start_2d .. :try_end_2d} :catchall_22

    goto :goto_39

    :catchall_22
    move-exception v0

    move-object v2, v0

    .line 433
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_39

    :catch_55
    move-exception v0

    move-object v2, v0

    .line 429
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1d
    :goto_39
    if-eqz v12, :cond_1e

    .line 440
    :try_start_2e
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2e
    .catchall {:try_start_2e .. :try_end_2e} :catchall_23

    goto :goto_3a

    :catchall_23
    move-exception v0

    move-object v2, v0

    .line 443
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1e
    :goto_3a
    if-eqz v7, :cond_6

    .line 450
    :try_start_2f
    invoke-virtual {v7}, Ljava/io/DataOutputStream;->close()V
    :try_end_2f
    .catchall {:try_start_2f .. :try_end_2f} :catchall_24

    goto/16 :goto_11

    :catchall_24
    move-exception v0

    move-object v2, v0

    goto/16 :goto_10

    :catch_56
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object v12, v8

    .line 384
    :goto_3b
    :try_start_30
    invoke-virtual {v5}, Lorg/apache/http/conn/ConnectTimeoutException;->printStackTrace()V

    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 385
    invoke-static {v5}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result v9

    invoke-virtual {v6, v9}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/4 v9, 0x2

    .line 386
    invoke-virtual {v6, v9}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 387
    invoke-interface {v2, v5}, Lcom/amap/api/col/3sl/kx$a;->onException(Ljava/lang/Throwable;)V
    :try_end_30
    .catchall {:try_start_30 .. :try_end_30} :catchall_2e

    if-eqz v8, :cond_1f

    .line 426
    :try_start_31
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_31} :catch_57
    .catchall {:try_start_31 .. :try_end_31} :catchall_25

    goto :goto_3c

    :catchall_25
    move-exception v0

    move-object v2, v0

    .line 433
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3c

    :catch_57
    move-exception v0

    move-object v2, v0

    .line 429
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1f
    :goto_3c
    if-eqz v12, :cond_20

    .line 440
    :try_start_32
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_32
    .catchall {:try_start_32 .. :try_end_32} :catchall_26

    goto :goto_3d

    :catchall_26
    move-exception v0

    move-object v2, v0

    .line 443
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_20
    :goto_3d
    if-eqz v7, :cond_6

    .line 450
    :try_start_33
    invoke-virtual {v7}, Ljava/io/DataOutputStream;->close()V
    :try_end_33
    .catchall {:try_start_33 .. :try_end_33} :catchall_27

    goto/16 :goto_11

    :catchall_27
    move-exception v0

    move-object v2, v0

    goto/16 :goto_10

    :catch_58
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object v12, v8

    .line 378
    :goto_3e
    :try_start_34
    invoke-virtual {v5}, Ljavax/net/ssl/SSLException;->printStackTrace()V

    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 379
    invoke-static {v5}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result v9

    invoke-virtual {v6, v9}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/4 v9, 0x4

    .line 380
    invoke-virtual {v6, v9}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 381
    invoke-interface {v2, v5}, Lcom/amap/api/col/3sl/kx$a;->onException(Ljava/lang/Throwable;)V
    :try_end_34
    .catchall {:try_start_34 .. :try_end_34} :catchall_2e

    if-eqz v8, :cond_21

    .line 426
    :try_start_35
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_35
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_35} :catch_59
    .catchall {:try_start_35 .. :try_end_35} :catchall_28

    goto :goto_3f

    :catchall_28
    move-exception v0

    move-object v2, v0

    .line 433
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3f

    :catch_59
    move-exception v0

    move-object v2, v0

    .line 429
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_21
    :goto_3f
    if-eqz v12, :cond_22

    .line 440
    :try_start_36
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_36
    .catchall {:try_start_36 .. :try_end_36} :catchall_29

    goto :goto_40

    :catchall_29
    move-exception v0

    move-object v2, v0

    .line 443
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_22
    :goto_40
    if-eqz v7, :cond_6

    .line 450
    :try_start_37
    invoke-virtual {v7}, Ljava/io/DataOutputStream;->close()V
    :try_end_37
    .catchall {:try_start_37 .. :try_end_37} :catchall_2a

    goto/16 :goto_11

    :catchall_2a
    move-exception v0

    move-object v2, v0

    goto/16 :goto_10

    :catch_5a
    move-exception v0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v7

    move-object v12, v8

    :goto_41
    :try_start_38
    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 374
    invoke-static {v5}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result v9

    invoke-virtual {v6, v9}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object v6, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/4 v9, 0x6

    .line 375
    invoke-virtual {v6, v9}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 376
    invoke-interface {v2, v5}, Lcom/amap/api/col/3sl/kx$a;->onException(Ljava/lang/Throwable;)V
    :try_end_38
    .catchall {:try_start_38 .. :try_end_38} :catchall_2e

    if-eqz v8, :cond_23

    .line 426
    :try_start_39
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_39} :catch_5b
    .catchall {:try_start_39 .. :try_end_39} :catchall_2b

    goto :goto_42

    :catchall_2b
    move-exception v0

    move-object v2, v0

    .line 433
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_42

    :catch_5b
    move-exception v0

    move-object v2, v0

    .line 429
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_23
    :goto_42
    if-eqz v12, :cond_24

    .line 440
    :try_start_3a
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_3a
    .catchall {:try_start_3a .. :try_end_3a} :catchall_2c

    goto :goto_43

    :catchall_2c
    move-exception v0

    move-object v2, v0

    .line 443
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_24
    :goto_43
    if-eqz v7, :cond_6

    .line 450
    :try_start_3b
    invoke-virtual {v7}, Ljava/io/DataOutputStream;->close()V
    :try_end_3b
    .catchall {:try_start_3b .. :try_end_3b} :catchall_2d

    goto/16 :goto_11

    :catchall_2d
    move-exception v0

    move-object v2, v0

    goto/16 :goto_10

    :catchall_2e
    move-exception v0

    move-object v2, v0

    if-eqz v8, :cond_25

    .line 426
    :try_start_3c
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_3c} :catch_5c
    .catchall {:try_start_3c .. :try_end_3c} :catchall_2f

    goto :goto_44

    :catchall_2f
    move-exception v0

    move-object v5, v0

    .line 433
    invoke-static {v5, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_44

    :catch_5c
    move-exception v0

    move-object v5, v0

    .line 429
    invoke-static {v5, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_25
    :goto_44
    if-eqz v12, :cond_26

    .line 440
    :try_start_3d
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_3d
    .catchall {:try_start_3d .. :try_end_3d} :catchall_30

    goto :goto_45

    :catchall_30
    move-exception v0

    move-object v5, v0

    .line 443
    invoke-static {v5, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_26
    :goto_45
    if-eqz v7, :cond_27

    .line 450
    :try_start_3e
    invoke-virtual {v7}, Ljava/io/DataOutputStream;->close()V
    :try_end_3e
    .catchall {:try_start_3e .. :try_end_3e} :catchall_31

    goto :goto_46

    :catchall_31
    move-exception v0

    move-object v5, v0

    .line 452
    invoke-static {v5, v4, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_27
    :goto_46
    iget-object v3, v1, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 456
    invoke-virtual {v3}, Lcom/amap/api/col/3sl/kz$f;->d()V

    .line 457
    goto :goto_48

    :goto_47
    throw v2

    :goto_48
    goto :goto_47
.end method

.method final b(Lcom/amap/api/col/3sl/lc;)Lcom/amap/api/col/3sl/ld;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/ig;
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

    .line 595
    :try_start_0
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/kz;->d(Lcom/amap/api/col/3sl/lc;)V

    iget-object v9, p0, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    .line 596
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->getParams()Ljava/util/Map;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    iget-object v10, p0, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    .line 599
    invoke-static {v9, v10}, Lcom/amap/api/col/3sl/ky;->b(Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3sl/ld;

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
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v9, :cond_0

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 683
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/kz$f;->d()V

    return-object v9

    :cond_0
    const/4 v9, 0x0

    const/4 v10, 0x1

    .line 604
    :try_start_1
    invoke-direct {p0, p1, v9, v10}, Lcom/amap/api/col/3sl/kz;->a(Lcom/amap/api/col/3sl/lc;ZZ)Lcom/amap/api/col/3sl/kz$b;

    move-result-object v9

    .line 605
    iget-object v8, v9, Lcom/amap/api/col/3sl/kz$b;->a:Ljava/net/HttpURLConnection;

    iget-object v10, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 5925
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    iput-wide v11, v10, Lcom/amap/api/col/3sl/kz$f;->b:J

    .line 607
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->connect()V

    iget-object v10, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 608
    invoke-virtual {v10}, Lcom/amap/api/col/3sl/kz$f;->a()V

    .line 609
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->isIgnoreGZip()Z

    move-result p1

    invoke-direct {p0, v9, p1}, Lcom/amap/api/col/3sl/kz;->a(Lcom/amap/api/col/3sl/kz$b;Z)Lcom/amap/api/col/3sl/ld;

    move-result-object p1

    iget-object v9, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 610
    invoke-virtual {v9, p1}, Lcom/amap/api/col/3sl/kz$f;->a(Lcom/amap/api/col/3sl/ld;)V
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
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v8, :cond_1

    .line 676
    :try_start_2
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 678
    invoke-static {v2, v1, v0}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 683
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/kz$f;->d()V

    return-object p1

    :catchall_1
    move-exception p1

    .line 661
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 662
    invoke-virtual {p1, v7}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 663
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    invoke-direct {p1, v2}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_0
    move-exception p1

    .line 651
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/ig;->i()Z

    move-result v2

    if-nez v2, :cond_2

    .line 655
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/ig;->g()I

    move-result v2

    const/16 v3, 0xa

    if-eq v2, v3, :cond_2

    iget-object v2, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 656
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/ig;->f()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 659
    :cond_2
    throw p1

    :catch_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 647
    invoke-virtual {p1, v6}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 648
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    invoke-direct {p1, v3}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/16 v3, 0x1bbd

    .line 643
    invoke-virtual {p1, v3}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 644
    invoke-virtual {p1, v6}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 645
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    invoke-direct {p1, v2}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_3
    move-exception p1

    iget-object v2, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 639
    invoke-static {p1}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 640
    invoke-virtual {p1, v4}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 641
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    const-string v2, "socket \u8fde\u63a5\u8d85\u65f6 - SocketTimeoutException"

    invoke-direct {p1, v2}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_4
    move-exception p1

    iget-object v2, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 635
    invoke-static {p1}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 636
    invoke-virtual {p1, v5}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 637
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    const-string v2, "socket \u8fde\u63a5\u5f02\u5e38 - SocketException"

    invoke-direct {p1, v2}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_5
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 632
    invoke-virtual {p1, v7}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 633
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    const-string v2, "\u672a\u77e5\u4e3b\u673a - UnKnowHostException"

    invoke-direct {p1, v2}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_6
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/16 v2, 0x8

    .line 629
    invoke-virtual {p1, v2}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 630
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    const-string v2, "url\u5f02\u5e38 - MalformedURLException"

    invoke-direct {p1, v2}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_7
    move-exception p1

    .line 624
    invoke-virtual {p1}, Lorg/apache/http/conn/ConnectTimeoutException;->printStackTrace()V

    iget-object v2, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 625
    invoke-static {p1}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 626
    invoke-virtual {p1, v4}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 627
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    invoke-direct {p1, v3}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_8
    move-exception p1

    .line 618
    invoke-virtual {p1}, Ljavax/net/ssl/SSLException;->printStackTrace()V

    iget-object v2, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 619
    invoke-static {p1}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/4 v2, 0x4

    .line 620
    invoke-virtual {p1, v2}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 621
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    invoke-direct {p1, v3}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_9
    move-exception p1

    iget-object v2, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 614
    invoke-static {p1}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 615
    invoke-virtual {p1, v5}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 616
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    const-string v2, "http\u8fde\u63a5\u5931\u8d25 - ConnectionException"

    invoke-direct {p1, v2}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz v8, :cond_3

    .line 676
    :try_start_4
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v2

    .line 678
    invoke-static {v2, v1, v0}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 683
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/kz$f;->d()V

    .line 684
    throw p1
.end method

.method final b(J)V
    .locals 0

    iput-wide p1, p0, Lcom/amap/api/col/3sl/kz;->e:J

    return-void
.end method

.method final c(Lcom/amap/api/col/3sl/lc;)Lcom/amap/api/col/3sl/ld;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/ig;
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

    .line 759
    :try_start_0
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/kz;->d(Lcom/amap/api/col/3sl/lc;)V

    iget-object v8, p0, Lcom/amap/api/col/3sl/kz;->m:Ljava/lang/String;

    iget-object v9, p0, Lcom/amap/api/col/3sl/kz;->j:Ljava/lang/String;

    .line 761
    invoke-static {v8, v9}, Lcom/amap/api/col/3sl/ky;->b(Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3sl/ld;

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
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_0 .. :try_end_0} :catch_a
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    if-eqz v8, :cond_0

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 874
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/kz$f;->d()V

    return-object v8

    :cond_0
    const/4 v8, 0x1

    .line 767
    :try_start_1
    invoke-direct {p0, p1, v8, v8}, Lcom/amap/api/col/3sl/kz;->a(Lcom/amap/api/col/3sl/lc;ZZ)Lcom/amap/api/col/3sl/kz$b;

    move-result-object v8

    .line 768
    iget-object v9, v8, Lcom/amap/api/col/3sl/kz$b;->a:Ljava/net/HttpURLConnection;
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
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_1 .. :try_end_1} :catch_a
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    :try_start_2
    iget-object v10, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 6925
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    iput-wide v11, v10, Lcom/amap/api/col/3sl/kz$f;->b:J

    .line 770
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->connect()V

    iget-object v10, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 771
    invoke-virtual {v10}, Lcom/amap/api/col/3sl/kz$f;->a()V

    .line 7199
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->getEntityBytes()[B

    move-result-object v10

    if-eqz v10, :cond_1

    .line 7200
    array-length v11, v10

    if-nez v11, :cond_4

    .line 7201
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->getParams()Ljava/util/Map;

    move-result-object v11

    .line 7202
    sget-object v12, Lcom/amap/api/col/3sl/kv;->e:Ljava/util/HashMap;

    if-eqz v12, :cond_3

    if-eqz v11, :cond_2

    .line 7204
    sget-object v12, Lcom/amap/api/col/3sl/kv;->e:Ljava/util/HashMap;

    invoke-interface {v11, v12}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    goto :goto_0

    .line 7206
    :cond_2
    sget-object v11, Lcom/amap/api/col/3sl/kv;->e:Ljava/util/HashMap;

    .line 7209
    :cond_3
    :goto_0
    invoke-static {v11}, Lcom/amap/api/col/3sl/kz;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v11

    .line 7211
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_4

    .line 7212
    invoke-static {v11}, Lcom/amap/api/col/3sl/iu;->a(Ljava/lang/String;)[B

    move-result-object v10

    :cond_4
    if-eqz v10, :cond_8

    .line 773
    array-length v11, v10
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
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    if-lez v11, :cond_8

    :try_start_3
    iget-object v11, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 7935
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    iput-wide v12, v11, Lcom/amap/api/col/3sl/kz$f;->b:J

    .line 778
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v11
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 779
    :try_start_4
    new-instance v12, Ljava/io/DataOutputStream;

    invoke-direct {v12, v11}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 780
    :try_start_5
    invoke-virtual {v12, v10}, Ljava/io/DataOutputStream;->write([B)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 784
    :try_start_6
    invoke-virtual {v12}, Ljava/io/DataOutputStream;->close()V

    if-eqz v11, :cond_5

    .line 787
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V

    :cond_5
    iget-object v7, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 789
    invoke-virtual {v7}, Lcom/amap/api/col/3sl/kz$f;->b()V

    goto :goto_2

    :catchall_0
    move-exception p1

    move-object v7, v12

    goto :goto_1

    :catchall_1
    move-exception p1

    goto :goto_1

    :catchall_2
    move-exception p1

    move-object v11, v7

    :goto_1
    if-eqz v7, :cond_6

    .line 784
    invoke-virtual {v7}, Ljava/io/DataOutputStream;->close()V

    :cond_6
    if-eqz v11, :cond_7

    .line 787
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V

    :cond_7
    iget-object v7, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 789
    invoke-virtual {v7}, Lcom/amap/api/col/3sl/kz$f;->b()V

    .line 790
    throw p1

    .line 792
    :cond_8
    :goto_2
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->isIgnoreGZip()Z

    move-result p1

    invoke-direct {p0, v8, p1}, Lcom/amap/api/col/3sl/kz;->a(Lcom/amap/api/col/3sl/kz$b;Z)Lcom/amap/api/col/3sl/ld;

    move-result-object p1

    iget-object v7, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 793
    invoke-virtual {v7, p1}, Lcom/amap/api/col/3sl/kz$f;->a(Lcom/amap/api/col/3sl/ld;)V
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
    .catch Lcom/amap/api/col/3sl/ig; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    if-eqz v9, :cond_9

    .line 868
    :try_start_7
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    .line 870
    invoke-static {v0, v3, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    :goto_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 874
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/kz$f;->d()V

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

    .line 852
    :goto_4
    :try_start_8
    invoke-static {p1, v3, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/16 v1, 0x9

    .line 853
    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 854
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    invoke-direct {p1, v0}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_a
    move-exception p1

    .line 841
    :goto_5
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/ig;->i()Z

    move-result v0

    if-nez v0, :cond_a

    .line 845
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/ig;->g()I

    move-result v0

    const/16 v1, 0xa

    if-eq v0, v1, :cond_a

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 846
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/ig;->g()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 849
    :cond_a
    invoke-static {p1, v3, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 850
    throw p1

    :catch_b
    move-exception p1

    .line 835
    :goto_6
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 836
    invoke-virtual {p1, v6}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 837
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    invoke-direct {p1, v1}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_c
    :goto_7
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/16 v1, 0x1bbd

    .line 831
    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 832
    invoke-virtual {p1, v6}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 833
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    invoke-direct {p1, v0}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_d
    move-exception p1

    .line 826
    :goto_8
    invoke-virtual {p1}, Ljava/net/SocketTimeoutException;->printStackTrace()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 827
    invoke-static {p1}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 828
    invoke-virtual {p1, v4}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 829
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    const-string v0, "socket \u8fde\u63a5\u8d85\u65f6 - SocketTimeoutException"

    invoke-direct {p1, v0}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_e
    move-exception p1

    .line 821
    :goto_9
    invoke-virtual {p1}, Ljava/net/SocketException;->printStackTrace()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 822
    invoke-static {p1}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 823
    invoke-virtual {p1, v5}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 824
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    const-string v0, "socket \u8fde\u63a5\u5f02\u5e38 - SocketException"

    invoke-direct {p1, v0}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_f
    move-exception p1

    .line 817
    :goto_a
    invoke-virtual {p1}, Ljava/net/UnknownHostException;->printStackTrace()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/4 v0, 0x5

    .line 818
    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 819
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    const-string v0, "\u672a\u77e5\u4e3b\u673a - UnKnowHostException"

    invoke-direct {p1, v0}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_10
    move-exception p1

    .line 813
    :goto_b
    invoke-virtual {p1}, Ljava/net/MalformedURLException;->printStackTrace()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/16 v0, 0x8

    .line 814
    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 815
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    const-string v0, "url\u5f02\u5e38 - MalformedURLException"

    invoke-direct {p1, v0}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_11
    move-exception p1

    .line 808
    :goto_c
    invoke-virtual {p1}, Lorg/apache/http/conn/ConnectTimeoutException;->printStackTrace()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 809
    invoke-static {p1}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 810
    invoke-virtual {p1, v4}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 811
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    invoke-direct {p1, v1}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_12
    move-exception p1

    .line 803
    :goto_d
    invoke-virtual {p1}, Ljava/net/ConnectException;->printStackTrace()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 804
    invoke-static {p1}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 805
    invoke-virtual {p1, v5}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 806
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    const-string v0, "http\u8fde\u63a5\u5931\u8d25 - ConnectionException"

    invoke-direct {p1, v0}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_13
    move-exception p1

    .line 797
    :goto_e
    invoke-virtual {p1}, Ljavax/net/ssl/SSLException;->printStackTrace()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 798
    invoke-static {p1}, Lcom/amap/api/col/3sl/kz;->a(Ljava/lang/Exception;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/kz$f;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    const/4 v0, 0x4

    .line 799
    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/kz$f;->a(I)V

    .line 800
    new-instance p1, Lcom/amap/api/col/3sl/ig;

    invoke-direct {p1, v1}, Lcom/amap/api/col/3sl/ig;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    :catchall_6
    move-exception p1

    if-eqz v7, :cond_b

    .line 868
    :try_start_9
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    goto :goto_f

    :catchall_7
    move-exception v0

    .line 870
    invoke-static {v0, v3, v2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    :goto_f
    iget-object v0, p0, Lcom/amap/api/col/3sl/kz;->u:Lcom/amap/api/col/3sl/kz$f;

    .line 874
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/kz$f;->d()V

    .line 875
    throw p1
.end method
