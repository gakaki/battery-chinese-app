.class public Lcom/amap/api/col/3l/hw;
.super Ljava/lang/Object;
.source "BaseNetManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/hw$a;
    }
.end annotation


# static fields
.field public static a:I = 0x0

.field public static b:Ljava/lang/String; = ""

.field public static c:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static d:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static e:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static f:Lcom/amap/api/col/3l/hw;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-static {}, Lcom/amap/api/col/3l/fk;->e()V

    return-void
.end method

.method protected static a(Lcom/amap/api/col/3l/id;J)I
    .locals 3

    .line 461
    :try_start_0
    invoke-static {p0}, Lcom/amap/api/col/3l/hw;->d(Lcom/amap/api/col/3l/id;)V

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    goto :goto_0

    .line 462
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr v0, p1

    .line 463
    :goto_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getConntectionTimeout()I

    move-result p1

    .line 464
    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getDegradeAbility()Lcom/amap/api/col/3l/id$a;

    move-result-object p2

    sget-object v2, Lcom/amap/api/col/3l/id$a;->d:Lcom/amap/api/col/3l/id$a;

    if-eq p2, v2, :cond_4

    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getDegradeAbility()Lcom/amap/api/col/3l/id$a;

    move-result-object p2

    sget-object v2, Lcom/amap/api/col/3l/id$a;->e:Lcom/amap/api/col/3l/id$a;

    if-ne p2, v2, :cond_1

    goto :goto_2

    :cond_1
    int-to-long p1, p1

    cmp-long v2, v0, p1

    if-gez v2, :cond_3

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x3e8

    cmp-long v2, p1, v0

    if-gez v2, :cond_2

    goto :goto_1

    :cond_2
    long-to-int p0, p1

    return p0

    :cond_3
    :goto_1
    const/16 p1, 0x3e8

    .line 469
    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getConntectionTimeout()I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :cond_4
    :goto_2
    return p1

    :catchall_0
    const/16 p0, 0x1388

    return p0
.end method

.method public static a()Lcom/amap/api/col/3l/hw;
    .locals 1

    .line 67
    sget-object v0, Lcom/amap/api/col/3l/hw;->f:Lcom/amap/api/col/3l/hw;

    if-nez v0, :cond_0

    .line 68
    new-instance v0, Lcom/amap/api/col/3l/hw;

    invoke-direct {v0}, Lcom/amap/api/col/3l/hw;-><init>()V

    sput-object v0, Lcom/amap/api/col/3l/hw;->f:Lcom/amap/api/col/3l/hw;

    .line 70
    :cond_0
    sget-object v0, Lcom/amap/api/col/3l/hw;->f:Lcom/amap/api/col/3l/hw;

    return-object v0
.end method

.method protected static a(Lcom/amap/api/col/3l/id;Z)Lcom/amap/api/col/3l/id$b;
    .locals 2

    .line 349
    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getDegradeAbility()Lcom/amap/api/col/3l/id$a;

    move-result-object v0

    sget-object v1, Lcom/amap/api/col/3l/id$a;->d:Lcom/amap/api/col/3l/id$a;

    if-ne v0, v1, :cond_0

    .line 350
    sget-object p0, Lcom/amap/api/col/3l/id$b;->e:Lcom/amap/api/col/3l/id$b;

    return-object p0

    .line 352
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getDegradeAbility()Lcom/amap/api/col/3l/id$a;

    move-result-object p0

    sget-object v0, Lcom/amap/api/col/3l/id$a;->e:Lcom/amap/api/col/3l/id$a;

    if-ne p0, v0, :cond_1

    .line 353
    sget-object p0, Lcom/amap/api/col/3l/id$b;->b:Lcom/amap/api/col/3l/id$b;

    return-object p0

    :cond_1
    if-eqz p1, :cond_2

    .line 355
    sget-object p0, Lcom/amap/api/col/3l/id$b;->a:Lcom/amap/api/col/3l/id$b;

    return-object p0

    :cond_2
    sget-object p0, Lcom/amap/api/col/3l/id$b;->b:Lcom/amap/api/col/3l/id$b;

    return-object p0
.end method

.method public static a(Lcom/amap/api/col/3l/id;)Lcom/amap/api/col/3l/ie;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fi;
        }
    .end annotation

    .line 294
    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->isHttps()Z

    move-result v0

    invoke-static {p0, v0}, Lcom/amap/api/col/3l/hw;->d(Lcom/amap/api/col/3l/id;Z)Lcom/amap/api/col/3l/ie;

    move-result-object p0

    return-object p0
.end method

.method private static a(Lcom/amap/api/col/3l/id;Lcom/amap/api/col/3l/id$b;I)Lcom/amap/api/col/3l/ie;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fi;
        }
    .end annotation

    .line 300
    :try_start_0
    invoke-static {p0}, Lcom/amap/api/col/3l/hw;->d(Lcom/amap/api/col/3l/id;)V

    .line 301
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/id;->setDegradeType(Lcom/amap/api/col/3l/id$b;)V

    .line 302
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3l/id;->setReal_max_timeout(I)V

    .line 303
    new-instance p1, Lcom/amap/api/col/3l/ia;

    invoke-direct {p1}, Lcom/amap/api/col/3l/ia;-><init>()V

    .line 304
    invoke-virtual {p1, p0}, Lcom/amap/api/col/3l/ia;->c(Lcom/amap/api/col/3l/id;)Lcom/amap/api/col/3l/ie;

    move-result-object p0
    :try_end_0
    .catch Lcom/amap/api/col/3l/fi; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 309
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 310
    new-instance p0, Lcom/amap/api/col/3l/fi;

    const-string p1, "\u672a\u77e5\u7684\u9519\u8bef"

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/fi;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_0
    move-exception p0

    .line 307
    throw p0
.end method

.method protected static b(Lcom/amap/api/col/3l/id;Z)Lcom/amap/api/col/3l/id$b;
    .locals 1

    .line 359
    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getDegradeAbility()Lcom/amap/api/col/3l/id$a;

    move-result-object p0

    sget-object v0, Lcom/amap/api/col/3l/id$a;->d:Lcom/amap/api/col/3l/id$a;

    if-ne p0, v0, :cond_1

    if-eqz p1, :cond_0

    .line 360
    sget-object p0, Lcom/amap/api/col/3l/id$b;->f:Lcom/amap/api/col/3l/id$b;

    return-object p0

    :cond_0
    sget-object p0, Lcom/amap/api/col/3l/id$b;->g:Lcom/amap/api/col/3l/id$b;

    return-object p0

    :cond_1
    if-eqz p1, :cond_2

    .line 362
    sget-object p0, Lcom/amap/api/col/3l/id$b;->c:Lcom/amap/api/col/3l/id$b;

    return-object p0

    :cond_2
    sget-object p0, Lcom/amap/api/col/3l/id$b;->d:Lcom/amap/api/col/3l/id$b;

    return-object p0
.end method

.method protected static b(Lcom/amap/api/col/3l/id;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fi;
        }
    .end annotation

    .line 373
    invoke-static {p0}, Lcom/amap/api/col/3l/hw;->d(Lcom/amap/api/col/3l/id;)V

    .line 375
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getIPV6URL()Ljava/lang/String;

    move-result-object v0

    .line 376
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 379
    :cond_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    .line 380
    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getIPDNSName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 382
    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getIPDNSName()Ljava/lang/String;

    move-result-object v0

    .line 384
    :cond_1
    invoke-static {v0}, Lcom/amap/api/col/3l/fk;->g(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    const/4 p0, 0x1

    return p0
.end method

.method protected static c(Lcom/amap/api/col/3l/id;Z)I
    .locals 4

    .line 435
    :try_start_0
    invoke-static {p0}, Lcom/amap/api/col/3l/hw;->d(Lcom/amap/api/col/3l/id;)V

    .line 436
    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getConntectionTimeout()I

    move-result v0

    .line 437
    sget v1, Lcom/amap/api/col/3l/fk;->e:I

    .line 438
    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getDegradeAbility()Lcom/amap/api/col/3l/id$a;

    move-result-object v2

    sget-object v3, Lcom/amap/api/col/3l/id$a;->d:Lcom/amap/api/col/3l/id$a;

    if-eq v2, v3, :cond_2

    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getDegradeAbility()Lcom/amap/api/col/3l/id$a;

    move-result-object p0

    sget-object v2, Lcom/amap/api/col/3l/id$a;->e:Lcom/amap/api/col/3l/id$a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p0, v2, :cond_0

    goto :goto_0

    :cond_0
    if-ge v0, v1, :cond_1

    return v0

    :cond_1
    if-eqz p1, :cond_2

    return v1

    :cond_2
    :goto_0
    return v0

    :catchall_0
    const/16 p0, 0x1388

    return p0
.end method

.method protected static c(Lcom/amap/api/col/3l/id;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fi;
        }
    .end annotation

    .line 397
    invoke-static {p0}, Lcom/amap/api/col/3l/hw;->d(Lcom/amap/api/col/3l/id;)V

    const/4 v0, 0x1

    .line 400
    :try_start_0
    invoke-static {p0}, Lcom/amap/api/col/3l/hw;->b(Lcom/amap/api/col/3l/id;)Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 405
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getIPV6URL()Ljava/lang/String;

    move-result-object v1

    .line 406
    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getURL()Ljava/lang/String;

    move-result-object v2

    .line 409
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    return v2

    .line 413
    :cond_1
    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getDegradeAbility()Lcom/amap/api/col/3l/id$a;

    move-result-object p0

    sget-object v1, Lcom/amap/api/col/3l/id$a;->e:Lcom/amap/api/col/3l/id$a;

    if-ne p0, v1, :cond_2

    return v2

    .line 417
    :cond_2
    sget-boolean p0, Lcom/amap/api/col/3l/fk;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_3

    return v2

    :catchall_0
    :cond_3
    return v0
.end method

.method private static d(Lcom/amap/api/col/3l/id;Z)Lcom/amap/api/col/3l/ie;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fi;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 252
    invoke-static {p0}, Lcom/amap/api/col/3l/hw;->d(Lcom/amap/api/col/3l/id;)V

    if-eqz p1, :cond_0

    .line 253
    sget-object p1, Lcom/amap/api/col/3l/id$c;->b:Lcom/amap/api/col/3l/id$c;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/amap/api/col/3l/id$c;->a:Lcom/amap/api/col/3l/id$c;

    :goto_0
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/id;->setHttpProtocol(Lcom/amap/api/col/3l/id$c;)V

    const/4 p1, 0x0

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 257
    invoke-static {p0}, Lcom/amap/api/col/3l/hw;->b(Lcom/amap/api/col/3l/id;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 258
    invoke-static {p0}, Lcom/amap/api/col/3l/hw;->c(Lcom/amap/api/col/3l/id;)Z

    move-result v3

    .line 260
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 261
    invoke-static {p0, v3}, Lcom/amap/api/col/3l/hw;->a(Lcom/amap/api/col/3l/id;Z)Lcom/amap/api/col/3l/id$b;

    move-result-object v4

    invoke-static {p0, v3}, Lcom/amap/api/col/3l/hw;->c(Lcom/amap/api/col/3l/id;Z)I

    move-result v5

    invoke-static {p0, v4, v5}, Lcom/amap/api/col/3l/hw;->a(Lcom/amap/api/col/3l/id;Lcom/amap/api/col/3l/id$b;I)Lcom/amap/api/col/3l/ie;

    move-result-object p1
    :try_end_0
    .catch Lcom/amap/api/col/3l/fi; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v2

    const/4 v4, 0x1

    .line 265
    invoke-virtual {v2}, Lcom/amap/api/col/3l/fi;->f()I

    move-result v5

    const/16 v6, 0x15

    if-ne v5, v6, :cond_2

    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getDegradeAbility()Lcom/amap/api/col/3l/id$a;

    move-result-object v5

    sget-object v6, Lcom/amap/api/col/3l/id$a;->b:Lcom/amap/api/col/3l/id$a;

    if-eq v5, v6, :cond_1

    goto :goto_1

    .line 267
    :cond_1
    throw v2

    :cond_2
    :goto_1
    if-eqz v3, :cond_3

    const/4 v2, 0x1

    goto :goto_2

    .line 271
    :cond_3
    throw v2

    :cond_4
    :goto_2
    if-eqz p1, :cond_6

    .line 276
    iget-object v3, p1, Lcom/amap/api/col/3l/ie;->a:[B

    if-eqz v3, :cond_6

    iget-object v3, p1, Lcom/amap/api/col/3l/ie;->a:[B

    array-length v3, v3

    if-gtz v3, :cond_5

    goto :goto_3

    :cond_5
    return-object p1

    .line 278
    :cond_6
    :goto_3
    :try_start_1
    invoke-static {p0, v2}, Lcom/amap/api/col/3l/hw;->b(Lcom/amap/api/col/3l/id;Z)Lcom/amap/api/col/3l/id$b;

    move-result-object p1

    invoke-static {p0, v0, v1}, Lcom/amap/api/col/3l/hw;->a(Lcom/amap/api/col/3l/id;J)I

    move-result v0

    invoke-static {p0, p1, v0}, Lcom/amap/api/col/3l/hw;->a(Lcom/amap/api/col/3l/id;Lcom/amap/api/col/3l/id$b;I)Lcom/amap/api/col/3l/ie;

    move-result-object p0
    :try_end_1
    .catch Lcom/amap/api/col/3l/fi; {:try_start_1 .. :try_end_1} :catch_1

    return-object p0

    :catch_1
    move-exception p0

    .line 281
    throw p0
.end method

.method protected static d(Lcom/amap/api/col/3l/id;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fi;
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 484
    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getURL()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/amap/api/col/3l/id;->getURL()Ljava/lang/String;

    move-result-object p0

    const-string v0, ""

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    return-void

    .line 485
    :cond_0
    new-instance p0, Lcom/amap/api/col/3l/fi;

    const-string v0, "request url is empty"

    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/fi;-><init>(Ljava/lang/String;)V

    throw p0

    .line 482
    :cond_1
    new-instance p0, Lcom/amap/api/col/3l/fi;

    const-string v0, "requeust is null"

    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/fi;-><init>(Ljava/lang/String;)V

    throw p0
.end method
