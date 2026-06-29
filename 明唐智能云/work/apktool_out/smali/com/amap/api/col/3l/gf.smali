.class public final Lcom/amap/api/col/3l/gf;
.super Ljava/lang/Object;
.source "AMapLogManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/gf$a;
    }
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/amap/api/col/3l/fu;

.field private c:Z

.field private d:Z

.field private e:Z

.field private f:Z

.field private g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private h:Lcom/amap/api/col/3l/gh;

.field private i:Lcom/amap/api/col/3l/gh;

.field private j:Lcom/amap/api/col/3l/gz$a;

.field private k:Lcom/amap/api/col/3l/gz$a;

.field private l:Landroid/os/Handler;

.field private m:Lcom/amap/api/col/3l/ig;

.field private n:Lcom/amap/api/col/3l/ig;


# direct methods
.method private constructor <init>(Lcom/amap/api/col/3l/fu;)V
    .locals 2

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 36
    iput-boolean v0, p0, Lcom/amap/api/col/3l/gf;->c:Z

    const/4 v1, 0x0

    .line 41
    iput-boolean v1, p0, Lcom/amap/api/col/3l/gf;->d:Z

    .line 46
    iput-boolean v0, p0, Lcom/amap/api/col/3l/gf;->e:Z

    .line 51
    iput-boolean v1, p0, Lcom/amap/api/col/3l/gf;->f:Z

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/gf;->g:Ljava/util/List;

    .line 261
    new-instance v0, Lcom/amap/api/col/3l/gh;

    invoke-direct {v0, v1}, Lcom/amap/api/col/3l/gh;-><init>(B)V

    iput-object v0, p0, Lcom/amap/api/col/3l/gf;->h:Lcom/amap/api/col/3l/gh;

    .line 262
    new-instance v0, Lcom/amap/api/col/3l/gh;

    invoke-direct {v0}, Lcom/amap/api/col/3l/gh;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/gf;->i:Lcom/amap/api/col/3l/gh;

    .line 312
    new-instance v0, Lcom/amap/api/col/3l/gf$1;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3l/gf$1;-><init>(Lcom/amap/api/col/3l/gf;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/gf;->j:Lcom/amap/api/col/3l/gz$a;

    .line 339
    new-instance v0, Lcom/amap/api/col/3l/gf$2;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3l/gf$2;-><init>(Lcom/amap/api/col/3l/gf;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/gf;->k:Lcom/amap/api/col/3l/gz$a;

    const/4 v0, 0x0

    .line 369
    iput-object v0, p0, Lcom/amap/api/col/3l/gf;->l:Landroid/os/Handler;

    .line 384
    iput-object v0, p0, Lcom/amap/api/col/3l/gf;->m:Lcom/amap/api/col/3l/ig;

    .line 385
    iput-object v0, p0, Lcom/amap/api/col/3l/gf;->n:Lcom/amap/api/col/3l/ig;

    .line 75
    iput-object p1, p0, Lcom/amap/api/col/3l/gf;->b:Lcom/amap/api/col/3l/fu;

    return-void
.end method

.method private a(Ljava/lang/String;)J
    .locals 5

    const-string v0, ""

    .line 489
    :try_start_0
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 490
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyyMMdd"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 491
    invoke-virtual {v2, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 493
    iget-object v2, p0, Lcom/amap/api/col/3l/gf;->b:Lcom/amap/api/col/3l/fu;

    invoke-static {v2}, Lcom/amap/api/col/3l/gi;->a(Lcom/amap/api/col/3l/fu;)Lcom/amap/api/col/3l/gi;

    move-result-object v2

    iget-object v3, p0, Lcom/amap/api/col/3l/gf;->a:Landroid/content/Context;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v3, v0, v0, p1}, Lcom/amap/api/col/3l/gi;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method static synthetic a(Lcom/amap/api/col/3l/gf;)Landroid/os/Handler;
    .locals 2

    .line 1372
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->a:Landroid/content/Context;

    if-eqz v0, :cond_2

    if-nez v0, :cond_0

    goto :goto_0

    .line 1376
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->l:Landroid/os/Handler;

    if-nez v0, :cond_1

    .line 1377
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/amap/api/col/3l/gf;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/gf;->l:Landroid/os/Handler;

    .line 1380
    :cond_1
    iget-object p0, p0, Lcom/amap/api/col/3l/gf;->l:Landroid/os/Handler;

    return-object p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static a(Lcom/amap/api/col/3l/fu;)Lcom/amap/api/col/3l/gf;
    .locals 3

    if-eqz p0, :cond_2

    .line 63
    invoke-virtual {p0}, Lcom/amap/api/col/3l/fu;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 67
    :cond_0
    sget-object v0, Lcom/amap/api/col/3l/gf$a;->a:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/amap/api/col/3l/fu;->a()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    .line 68
    sget-object v0, Lcom/amap/api/col/3l/gf$a;->a:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/amap/api/col/3l/fu;->a()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/amap/api/col/3l/gf;

    invoke-direct {v2, p0}, Lcom/amap/api/col/3l/gf;-><init>(Lcom/amap/api/col/3l/fu;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    :cond_1
    sget-object v0, Lcom/amap/api/col/3l/gf$a;->a:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/amap/api/col/3l/fu;->a()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/amap/api/col/3l/gf;

    return-object p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;Lcom/amap/api/col/3l/fu;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    if-eqz p2, :cond_1

    .line 599
    :try_start_0
    invoke-virtual {p2}, Lcom/amap/api/col/3l/fu;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 600
    invoke-virtual {p2}, Lcom/amap/api/col/3l/fu;->a()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/amap/api/col/3l/fq;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    const-string p2, "a"

    .line 603
    :goto_0
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 604
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    .line 605
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 607
    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "EBDEC84EF205FEA2DF0719DEB822869E"

    .line 609
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 611
    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 613
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 615
    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 617
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 619
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method

.method private a(I)V
    .locals 5

    .line 210
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/gf;->b(I)Lcom/amap/api/col/3l/gh;

    move-result-object v0

    .line 212
    invoke-virtual {v0}, Lcom/amap/api/col/3l/gh;->a()Ljava/util/Vector;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3l/ge;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    .line 215
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "[]"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 219
    :cond_0
    iget-object v2, p0, Lcom/amap/api/col/3l/gf;->a:Landroid/content/Context;

    if-nez v2, :cond_1

    return-void

    .line 224
    :cond_1
    iget-object v3, p0, Lcom/amap/api/col/3l/gf;->b:Lcom/amap/api/col/3l/fu;

    invoke-static {p1}, Lcom/amap/api/col/3l/ge;->a(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/gf;->c(I)Lcom/amap/api/col/3l/ig;

    move-result-object p1

    invoke-static {v2, v3, v4, p1, v1}, Lcom/amap/api/col/3l/gz;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Lcom/amap/api/col/3l/ig;Ljava/lang/String;)V

    .line 227
    invoke-virtual {v0}, Lcom/amap/api/col/3l/gh;->b()V

    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/gf;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 1502
    :try_start_0
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 1503
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyyMMdd"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 1504
    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 1506
    iget-object v1, p0, Lcom/amap/api/col/3l/gf;->b:Lcom/amap/api/col/3l/fu;

    invoke-static {v1}, Lcom/amap/api/col/3l/gi;->a(Lcom/amap/api/col/3l/fu;)Lcom/amap/api/col/3l/gi;

    move-result-object v2

    iget-object v3, p0, Lcom/amap/api/col/3l/gf;->a:Landroid/content/Context;

    const-string v4, ""

    const-string v5, ""

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v7, p2

    invoke-virtual/range {v2 .. v7}, Lcom/amap/api/col/3l/gi;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private b(I)Lcom/amap/api/col/3l/gh;
    .locals 1

    .line 265
    sget v0, Lcom/amap/api/col/3l/ge;->b:I

    if-ne p1, v0, :cond_0

    .line 266
    iget-object p1, p0, Lcom/amap/api/col/3l/gf;->i:Lcom/amap/api/col/3l/gh;

    return-object p1

    .line 269
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/gf;->h:Lcom/amap/api/col/3l/gh;

    return-object p1
.end method

.method static synthetic b(Lcom/amap/api/col/3l/gf;)Lcom/amap/api/col/3l/ig;
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/amap/api/col/3l/gf;->c()Lcom/amap/api/col/3l/ig;

    move-result-object p0

    return-object p0
.end method

.method private b(Z)V
    .locals 0

    .line 278
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/gf;->c(Z)V

    .line 279
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/gf;->d(Z)V

    return-void
.end method

.method private b()Z
    .locals 1

    .line 237
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->a:Landroid/content/Context;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private c()Lcom/amap/api/col/3l/ig;
    .locals 1

    .line 441
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->n:Lcom/amap/api/col/3l/ig;

    if-eqz v0, :cond_0

    return-object v0

    .line 445
    :cond_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/gf;->d()Lcom/amap/api/col/3l/ig;

    .line 446
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->n:Lcom/amap/api/col/3l/ig;

    return-object v0
.end method

.method private c(I)Lcom/amap/api/col/3l/ig;
    .locals 1

    .line 394
    sget v0, Lcom/amap/api/col/3l/ge;->b:I

    if-ne p1, v0, :cond_1

    .line 395
    iget-object p1, p0, Lcom/amap/api/col/3l/gf;->n:Lcom/amap/api/col/3l/ig;

    if-nez p1, :cond_0

    .line 396
    invoke-direct {p0}, Lcom/amap/api/col/3l/gf;->c()Lcom/amap/api/col/3l/ig;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/gf;->n:Lcom/amap/api/col/3l/ig;

    .line 398
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/gf;->n:Lcom/amap/api/col/3l/ig;

    return-object p1

    .line 401
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3l/gf;->m:Lcom/amap/api/col/3l/ig;

    if-nez p1, :cond_2

    .line 402
    invoke-direct {p0}, Lcom/amap/api/col/3l/gf;->e()Lcom/amap/api/col/3l/ig;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/gf;->m:Lcom/amap/api/col/3l/ig;

    .line 404
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3l/gf;->m:Lcom/amap/api/col/3l/ig;

    return-object p1
.end method

.method static synthetic c(Lcom/amap/api/col/3l/gf;)V
    .locals 1

    const/4 v0, 0x0

    .line 28
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/gf;->c(Z)V

    return-void
.end method

.method private c(Z)V
    .locals 2

    .line 283
    sget v0, Lcom/amap/api/col/3l/ge;->b:I

    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/gf;->c(I)Lcom/amap/api/col/3l/ig;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 287
    iget-object v1, v0, Lcom/amap/api/col/3l/ig;->f:Lcom/amap/api/col/3l/ja;

    check-cast v1, Lcom/amap/api/col/3l/gg;

    invoke-virtual {v1, p1}, Lcom/amap/api/col/3l/gg;->a(Z)V

    .line 290
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/gf;->a:Landroid/content/Context;

    if-nez p1, :cond_1

    return-void

    .line 294
    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3l/gf;->j:Lcom/amap/api/col/3l/gz$a;

    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gz;->a(Landroid/content/Context;Lcom/amap/api/col/3l/ig;Lcom/amap/api/col/3l/gz$a;)V

    return-void
.end method

.method private d()Lcom/amap/api/col/3l/ig;
    .locals 9

    .line 458
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->a:Landroid/content/Context;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 462
    :cond_0
    new-instance v0, Lcom/amap/api/col/3l/ig;

    invoke-direct {v0}, Lcom/amap/api/col/3l/ig;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/gf;->n:Lcom/amap/api/col/3l/ig;

    .line 464
    invoke-direct {p0}, Lcom/amap/api/col/3l/gf;->h()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3l/ig;->a:Ljava/lang/String;

    .line 465
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->n:Lcom/amap/api/col/3l/ig;

    const-wide/32 v2, 0x1e848000

    iput-wide v2, v0, Lcom/amap/api/col/3l/ig;->b:J

    .line 466
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->n:Lcom/amap/api/col/3l/ig;

    const/16 v2, 0x30d4

    iput v2, v0, Lcom/amap/api/col/3l/ig;->d:I

    .line 467
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->n:Lcom/amap/api/col/3l/ig;

    const-string v2, "1"

    iput-object v2, v0, Lcom/amap/api/col/3l/ig;->c:Ljava/lang/String;

    .line 468
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->n:Lcom/amap/api/col/3l/ig;

    const/4 v2, -0x1

    iput v2, v0, Lcom/amap/api/col/3l/ig;->h:I

    .line 469
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->n:Lcom/amap/api/col/3l/ig;

    const-string v2, "elkey"

    iput-object v2, v0, Lcom/amap/api/col/3l/ig;->i:Ljava/lang/String;

    const-string v0, "error"

    .line 471
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/gf;->a(Ljava/lang/String;)J

    move-result-wide v5

    .line 473
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->n:Lcom/amap/api/col/3l/ig;

    new-instance v8, Lcom/amap/api/col/3l/gg;

    const/4 v3, 0x1

    new-instance v4, Lcom/amap/api/col/3l/jb;

    iget-object v2, p0, Lcom/amap/api/col/3l/gf;->a:Landroid/content/Context;

    iget-boolean v7, p0, Lcom/amap/api/col/3l/gf;->d:Z

    invoke-direct {v4, v2, v7}, Lcom/amap/api/col/3l/jb;-><init>(Landroid/content/Context;Z)V

    const v7, 0x989680

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/amap/api/col/3l/gg;-><init>(ZLcom/amap/api/col/3l/ja;JI)V

    iput-object v8, v0, Lcom/amap/api/col/3l/ig;->f:Lcom/amap/api/col/3l/ja;

    .line 474
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->n:Lcom/amap/api/col/3l/ig;

    iput-object v1, v0, Lcom/amap/api/col/3l/ig;->g:Lcom/amap/api/col/3l/iu;

    .line 475
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->n:Lcom/amap/api/col/3l/ig;

    return-object v0
.end method

.method static synthetic d(Lcom/amap/api/col/3l/gf;)Lcom/amap/api/col/3l/ig;
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/amap/api/col/3l/gf;->e()Lcom/amap/api/col/3l/ig;

    move-result-object p0

    return-object p0
.end method

.method private d(Z)V
    .locals 2

    .line 298
    sget v0, Lcom/amap/api/col/3l/ge;->a:I

    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/gf;->c(I)Lcom/amap/api/col/3l/ig;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 302
    iget-object v1, v0, Lcom/amap/api/col/3l/ig;->f:Lcom/amap/api/col/3l/ja;

    check-cast v1, Lcom/amap/api/col/3l/gg;

    invoke-virtual {v1, p1}, Lcom/amap/api/col/3l/gg;->a(Z)V

    .line 305
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/gf;->a:Landroid/content/Context;

    if-nez p1, :cond_1

    return-void

    .line 309
    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3l/gf;->k:Lcom/amap/api/col/3l/gz$a;

    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gz;->a(Landroid/content/Context;Lcom/amap/api/col/3l/ig;Lcom/amap/api/col/3l/gz$a;)V

    return-void
.end method

.method private e()Lcom/amap/api/col/3l/ig;
    .locals 1

    .line 479
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->m:Lcom/amap/api/col/3l/ig;

    if-eqz v0, :cond_0

    return-object v0

    .line 483
    :cond_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/gf;->f()Lcom/amap/api/col/3l/ig;

    .line 484
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->m:Lcom/amap/api/col/3l/ig;

    return-object v0
.end method

.method static synthetic e(Lcom/amap/api/col/3l/gf;)V
    .locals 1

    const/4 v0, 0x0

    .line 28
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/gf;->d(Z)V

    return-void
.end method

.method private f()Lcom/amap/api/col/3l/ig;
    .locals 9

    .line 517
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->a:Landroid/content/Context;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 521
    :cond_0
    new-instance v0, Lcom/amap/api/col/3l/ig;

    invoke-direct {v0}, Lcom/amap/api/col/3l/ig;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/gf;->m:Lcom/amap/api/col/3l/ig;

    .line 523
    invoke-direct {p0}, Lcom/amap/api/col/3l/gf;->g()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3l/ig;->a:Ljava/lang/String;

    .line 524
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->m:Lcom/amap/api/col/3l/ig;

    const-wide/32 v2, 0x1e848000

    iput-wide v2, v0, Lcom/amap/api/col/3l/ig;->b:J

    .line 525
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->m:Lcom/amap/api/col/3l/ig;

    const/16 v2, 0x30d4

    iput v2, v0, Lcom/amap/api/col/3l/ig;->d:I

    .line 526
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->m:Lcom/amap/api/col/3l/ig;

    const-string v2, "1"

    iput-object v2, v0, Lcom/amap/api/col/3l/ig;->c:Ljava/lang/String;

    .line 527
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->m:Lcom/amap/api/col/3l/ig;

    const/4 v2, -0x1

    iput v2, v0, Lcom/amap/api/col/3l/ig;->h:I

    .line 528
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->m:Lcom/amap/api/col/3l/ig;

    const-string v2, "inlkey"

    iput-object v2, v0, Lcom/amap/api/col/3l/ig;->i:Ljava/lang/String;

    const-string v0, "info"

    .line 531
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/gf;->a(Ljava/lang/String;)J

    move-result-wide v5

    .line 533
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->m:Lcom/amap/api/col/3l/ig;

    new-instance v8, Lcom/amap/api/col/3l/gg;

    iget-boolean v3, p0, Lcom/amap/api/col/3l/gf;->f:Z

    new-instance v4, Lcom/amap/api/col/3l/jb;

    iget-object v2, p0, Lcom/amap/api/col/3l/gf;->a:Landroid/content/Context;

    iget-boolean v7, p0, Lcom/amap/api/col/3l/gf;->d:Z

    invoke-direct {v4, v2, v7}, Lcom/amap/api/col/3l/jb;-><init>(Landroid/content/Context;Z)V

    const v7, 0x1c9c380

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/amap/api/col/3l/gg;-><init>(ZLcom/amap/api/col/3l/ja;JI)V

    iput-object v8, v0, Lcom/amap/api/col/3l/ig;->f:Lcom/amap/api/col/3l/ja;

    .line 534
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->m:Lcom/amap/api/col/3l/ig;

    iput-object v1, v0, Lcom/amap/api/col/3l/ig;->g:Lcom/amap/api/col/3l/iu;

    .line 536
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->m:Lcom/amap/api/col/3l/ig;

    return-object v0
.end method

.method private g()Ljava/lang/String;
    .locals 3

    .line 562
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->a:Landroid/content/Context;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 565
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/gf;->b:Lcom/amap/api/col/3l/fu;

    const-string v2, "CAF9B6B99962BF5C2264824231D7A40C"

    invoke-static {v0, v2, v1}, Lcom/amap/api/col/3l/gf;->a(Landroid/content/Context;Ljava/lang/String;Lcom/amap/api/col/3l/fu;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private h()Ljava/lang/String;
    .locals 3

    .line 575
    iget-object v0, p0, Lcom/amap/api/col/3l/gf;->a:Landroid/content/Context;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 579
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/gf;->b:Lcom/amap/api/col/3l/fu;

    const-string v2, "CB5E100E5A9A3E7F6D1FD97512215282"

    invoke-static {v0, v2, v1}, Lcom/amap/api/col/3l/gf;->a(Landroid/content/Context;Ljava/lang/String;Lcom/amap/api/col/3l/fu;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 194
    invoke-direct {p0}, Lcom/amap/api/col/3l/gf;->b()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 198
    :cond_0
    sget v0, Lcom/amap/api/col/3l/ge;->b:I

    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/gf;->a(I)V

    .line 199
    sget v0, Lcom/amap/api/col/3l/ge;->a:I

    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/gf;->a(I)V

    return-void
.end method

.method public final a(Landroid/content/Context;)V
    .locals 0

    .line 84
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/gf;->a:Landroid/content/Context;

    return-void
.end method

.method public final a(Lcom/amap/api/col/3l/ge;)V
    .locals 7

    .line 143
    invoke-direct {p0}, Lcom/amap/api/col/3l/gf;->b()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/amap/api/col/3l/gf;->c:Z

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 147
    :cond_0
    invoke-static {p1}, Lcom/amap/api/col/3l/ge;->a(Lcom/amap/api/col/3l/ge;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_2

    goto :goto_2

    .line 1245
    :cond_2
    iget-object v2, p0, Lcom/amap/api/col/3l/gf;->g:Ljava/util/List;

    if-eqz v2, :cond_5

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    .line 1249
    :goto_0
    iget-object v3, p0, Lcom/amap/api/col/3l/gf;->g:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 1250
    iget-object v3, p0, Lcom/amap/api/col/3l/gf;->g:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 1254
    invoke-virtual {p1}, Lcom/amap/api/col/3l/ge;->b()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/amap/api/col/3l/gf;->g:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    :goto_1
    const/4 v0, 0x0

    :goto_2
    if-eqz v0, :cond_6

    return-void

    .line 156
    :cond_6
    iget-boolean v0, p0, Lcom/amap/api/col/3l/gf;->e:Z

    if-nez v0, :cond_7

    invoke-virtual {p1}, Lcom/amap/api/col/3l/ge;->a()I

    move-result v0

    sget v2, Lcom/amap/api/col/3l/ge;->a:I

    if-ne v0, v2, :cond_7

    return-void

    .line 161
    :cond_7
    invoke-virtual {p1}, Lcom/amap/api/col/3l/ge;->a()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/gf;->b(I)Lcom/amap/api/col/3l/gh;

    move-result-object v0

    .line 164
    invoke-virtual {p1}, Lcom/amap/api/col/3l/ge;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3l/gh;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 165
    invoke-virtual {v0}, Lcom/amap/api/col/3l/gh;->a()Ljava/util/Vector;

    move-result-object v2

    invoke-static {v2}, Lcom/amap/api/col/3l/ge;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    .line 167
    iget-object v3, p0, Lcom/amap/api/col/3l/gf;->a:Landroid/content/Context;

    if-nez v3, :cond_8

    return-void

    .line 172
    :cond_8
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_a

    const-string v3, "[]"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    goto :goto_3

    .line 177
    :cond_9
    iget-object v3, p0, Lcom/amap/api/col/3l/gf;->a:Landroid/content/Context;

    iget-object v4, p0, Lcom/amap/api/col/3l/gf;->b:Lcom/amap/api/col/3l/fu;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/ge;->c()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/amap/api/col/3l/ge;->a()I

    move-result v6

    invoke-direct {p0, v6}, Lcom/amap/api/col/3l/gf;->c(I)Lcom/amap/api/col/3l/ig;

    move-result-object v6

    invoke-static {v3, v4, v5, v6, v2}, Lcom/amap/api/col/3l/gz;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;Ljava/lang/String;Lcom/amap/api/col/3l/ig;Ljava/lang/String;)V

    .line 180
    invoke-direct {p0, v1}, Lcom/amap/api/col/3l/gf;->b(Z)V

    .line 183
    invoke-virtual {v0}, Lcom/amap/api/col/3l/gh;->b()V

    goto :goto_4

    :cond_a
    :goto_3
    return-void

    .line 187
    :cond_b
    :goto_4
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/gh;->a(Lcom/amap/api/col/3l/ge;)V

    :cond_c
    :goto_5
    return-void
.end method

.method public final a(Z)V
    .locals 1

    .line 129
    invoke-direct {p0}, Lcom/amap/api/col/3l/gf;->b()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 133
    :cond_0
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/gf;->b(Z)V

    return-void
.end method

.method public final a(ZZZZLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZZZ",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 112
    iput-boolean p1, p0, Lcom/amap/api/col/3l/gf;->c:Z

    .line 113
    iput-boolean p2, p0, Lcom/amap/api/col/3l/gf;->d:Z

    .line 114
    iput-boolean p3, p0, Lcom/amap/api/col/3l/gf;->e:Z

    .line 115
    iput-boolean p4, p0, Lcom/amap/api/col/3l/gf;->f:Z

    .line 117
    iput-object p5, p0, Lcom/amap/api/col/3l/gf;->g:Ljava/util/List;

    .line 120
    invoke-direct {p0}, Lcom/amap/api/col/3l/gf;->d()Lcom/amap/api/col/3l/ig;

    .line 121
    invoke-direct {p0}, Lcom/amap/api/col/3l/gf;->f()Lcom/amap/api/col/3l/ig;

    return-void
.end method
