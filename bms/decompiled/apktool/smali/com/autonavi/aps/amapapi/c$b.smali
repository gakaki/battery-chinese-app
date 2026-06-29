.class final Lcom/autonavi/aps/amapapi/c$b;
.super Lcom/amap/api/col/3sl/me;
.source "CollectionManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/autonavi/aps/amapapi/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/autonavi/aps/amapapi/c;

.field private b:I

.field private c:Landroid/location/Location;


# direct methods
.method constructor <init>(Lcom/autonavi/aps/amapapi/c;I)V
    .locals 0

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 330
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    iput p2, p0, Lcom/autonavi/aps/amapapi/c$b;->b:I

    return-void
.end method

.method constructor <init>(Lcom/autonavi/aps/amapapi/c;Landroid/location/Location;)V
    .locals 1

    const/4 v0, 0x1

    .line 335
    invoke-direct {p0, p1, v0}, Lcom/autonavi/aps/amapapi/c$b;-><init>(Lcom/autonavi/aps/amapapi/c;I)V

    iput-object p2, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    return-void
.end method

.method private a()V
    .locals 7

    .line 341
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 345
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/c;->a(Lcom/autonavi/aps/amapapi/c;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 348
    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 349
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    return-void

    :cond_2
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    .line 352
    invoke-virtual {v0}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_3

    const-string v1, "satellites"

    .line 355
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    .line 357
    invoke-static {v1, v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Landroid/location/Location;I)Z

    move-result v1

    if-eqz v1, :cond_4

    return-void

    :cond_4
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 361
    iget-object v1, v1, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/k;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v1, v1, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/k;

    iget-boolean v1, v1, Lcom/autonavi/aps/amapapi/restruct/k;->s:Z

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 362
    iget-object v1, v1, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/k;

    invoke-virtual {v1}, Lcom/autonavi/aps/amapapi/restruct/k;->f()V

    :cond_5
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 364
    iget-object v1, v1, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/k;

    invoke-virtual {v1}, Lcom/autonavi/aps/amapapi/restruct/k;->a()Ljava/util/ArrayList;

    move-result-object v1

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 365
    iget-object v2, v2, Lcom/autonavi/aps/amapapi/c;->c:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/e;->a()Ljava/util/List;

    move-result-object v2

    .line 367
    new-instance v3, Lcom/amap/api/col/3sl/mm$a;

    invoke-direct {v3}, Lcom/amap/api/col/3sl/mm$a;-><init>()V

    .line 368
    new-instance v4, Lcom/amap/api/col/3sl/nr;

    invoke-direct {v4}, Lcom/amap/api/col/3sl/nr;-><init>()V

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    .line 369
    invoke-virtual {v5}, Landroid/location/Location;->getAccuracy()F

    move-result v5

    iput v5, v4, Lcom/amap/api/col/3sl/nr;->i:F

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    .line 370
    invoke-virtual {v5}, Landroid/location/Location;->getAltitude()D

    move-result-wide v5

    iput-wide v5, v4, Lcom/amap/api/col/3sl/nr;->f:D

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    .line 371
    invoke-virtual {v5}, Landroid/location/Location;->getLatitude()D

    move-result-wide v5

    iput-wide v5, v4, Lcom/amap/api/col/3sl/nr;->d:D

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    .line 372
    invoke-virtual {v5}, Landroid/location/Location;->getBearing()F

    move-result v5

    iput v5, v4, Lcom/amap/api/col/3sl/nr;->h:F

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    .line 373
    invoke-virtual {v5}, Landroid/location/Location;->getLongitude()D

    move-result-wide v5

    iput-wide v5, v4, Lcom/amap/api/col/3sl/nr;->e:D

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    .line 374
    invoke-virtual {v5}, Landroid/location/Location;->isFromMockProvider()Z

    move-result v5

    iput-boolean v5, v4, Lcom/amap/api/col/3sl/nr;->j:Z

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    .line 375
    invoke-virtual {v5}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/amap/api/col/3sl/nr;->a:Ljava/lang/String;

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    .line 376
    invoke-virtual {v5}, Landroid/location/Location;->getSpeed()F

    move-result v5

    iput v5, v4, Lcom/amap/api/col/3sl/nr;->g:F

    int-to-byte v0, v0

    .line 377
    iput-byte v0, v4, Lcom/amap/api/col/3sl/nr;->l:B

    .line 383
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, v4, Lcom/amap/api/col/3sl/nr;->b:J

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    .line 384
    invoke-virtual {v0}, Landroid/location/Location;->getTime()J

    move-result-wide v5

    iput-wide v5, v4, Lcom/amap/api/col/3sl/nr;->c:J

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    .line 385
    invoke-virtual {v0}, Landroid/location/Location;->getTime()J

    move-result-wide v5

    iput-wide v5, v4, Lcom/amap/api/col/3sl/nr;->k:J

    .line 387
    iput-object v4, v3, Lcom/amap/api/col/3sl/mm$a;->a:Lcom/amap/api/col/3sl/nr;

    .line 388
    iput-object v1, v3, Lcom/amap/api/col/3sl/mm$a;->b:Ljava/util/List;

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 390
    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/k;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/k;->c()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 392
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/h;->a(Landroid/net/wifi/WifiInfo;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/ns;->a(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, v3, Lcom/amap/api/col/3sl/mm$a;->c:J

    .line 395
    :cond_6
    sget-wide v0, Lcom/autonavi/aps/amapapi/restruct/k;->z:J

    iput-wide v0, v3, Lcom/amap/api/col/3sl/mm$a;->d:J

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    .line 397
    invoke-virtual {v0}, Landroid/location/Location;->getTime()J

    move-result-wide v0

    iput-wide v0, v3, Lcom/amap/api/col/3sl/mm$a;->f:J

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 399
    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3sl/il;->i(Landroid/content/Context;)I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, v3, Lcom/amap/api/col/3sl/mm$a;->g:B

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 400
    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3sl/il;->n(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/amap/api/col/3sl/mm$a;->h:Ljava/lang/String;

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 401
    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/k;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/k;->l()Z

    move-result v0

    iput-boolean v0, v3, Lcom/amap/api/col/3sl/mm$a;->e:Z

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 402
    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, v3, Lcom/amap/api/col/3sl/mm$a;->j:Z

    .line 403
    iput-object v2, v3, Lcom/amap/api/col/3sl/mm$a;->i:Ljava/util/List;

    .line 408
    invoke-static {v3}, Lcom/amap/api/col/3sl/ni;->a(Lcom/amap/api/col/3sl/mm$a;)Lcom/amap/api/col/3sl/mo;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 421
    invoke-static {v1}, Lcom/autonavi/aps/amapapi/c;->b(Lcom/autonavi/aps/amapapi/c;)Ljava/util/ArrayList;

    move-result-object v1

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 422
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/c;->b(Lcom/autonavi/aps/amapapi/c;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 423
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/c;->b(Lcom/autonavi/aps/amapapi/c;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x5

    if-lt v0, v2, :cond_8

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 424
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/c;->e()V

    .line 426
    :cond_8
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 428
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/c;->d()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_0
    move-exception v0

    .line 426
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    const-string v1, "cl"

    const-string v2, "coll"

    .line 430
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private b()V
    .locals 6

    .line 435
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 436
    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 437
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 442
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/autonavi/aps/amapapi/c;->a(J)J

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 444
    iget-object v1, v1, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3sl/lg;

    iget-object v1, v1, Lcom/amap/api/col/3sl/lg;->f:Lcom/amap/api/col/3sl/ma;

    invoke-virtual {v1}, Lcom/amap/api/col/3sl/ma;->d()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 445
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v2, v2, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3sl/lg;

    iget-object v2, v2, Lcom/amap/api/col/3sl/lg;->a:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v2, v2, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3sl/lg;

    iget-wide v2, v2, Lcom/amap/api/col/3sl/lg;->b:J

    invoke-static {v1, v2, v3}, Lcom/amap/api/col/3sl/ks;->a(Ljava/io/File;J)Lcom/amap/api/col/3sl/ks;

    move-result-object v0

    .line 447
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 448
    invoke-static {}, Lcom/autonavi/aps/amapapi/c;->f()[B

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-nez v2, :cond_1

    .line 497
    :try_start_1
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ks;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void

    :cond_1
    :try_start_2
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 452
    iget-object v3, v3, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3sl/lg;

    invoke-static {v0, v3, v1, v2}, Lcom/autonavi/aps/amapapi/c;->a(Lcom/amap/api/col/3sl/ks;Lcom/amap/api/col/3sl/lg;Ljava/util/List;[B)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 454
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    :cond_2
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 457
    iget-object v4, v4, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3sl/lg;

    iget-object v4, v4, Lcom/amap/api/col/3sl/lg;->f:Lcom/amap/api/col/3sl/ma;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lcom/amap/api/col/3sl/ma;->a_(Z)V

    .line 458
    invoke-static {}, Lcom/amap/api/col/3sl/ni;->a()[B

    move-result-object v4

    .line 461
    invoke-static {}, Lcom/amap/api/col/3sl/iu;->c()[B

    move-result-object v5

    .line 460
    invoke-static {v2, v4, v5}, Lcom/amap/api/col/3sl/im;->b([B[B[B)[B

    move-result-object v4

    .line 463
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/security/a;->a([B)[B

    move-result-object v2

    .line 466
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3sl/ni;->a([B[BLjava/util/List;)[B

    move-result-object v2

    .line 469
    invoke-static {v2}, Lcom/amap/api/col/3sl/iu;->b([B)[B

    move-result-object v2

    .line 479
    invoke-static {v2}, Lcom/amap/api/col/3sl/ni;->a([B)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 486
    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/c;->a(Lcom/amap/api/col/3sl/ks;Ljava/util/List;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    goto :goto_1

    .line 497
    :cond_3
    :goto_0
    :try_start_3
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ks;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    return-void

    :cond_4
    :goto_1
    if-eqz v0, :cond_5

    :try_start_4
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ks;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    return-void

    :catchall_3
    move-exception v1

    :try_start_5
    const-string v2, "leg"

    const-string v3, "uts"

    .line 493
    invoke-static {v1, v2, v3}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    if-eqz v0, :cond_5

    .line 497
    :try_start_6
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ks;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :catchall_4
    :cond_5
    return-void

    :catchall_5
    move-exception v1

    if-eqz v0, :cond_6

    :try_start_7
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ks;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 502
    :catchall_6
    :cond_6
    throw v1
.end method


# virtual methods
.method public final runTask()V
    .locals 2

    iget v0, p0, Lcom/autonavi/aps/amapapi/c$b;->b:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 508
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/c$b;->a()V

    return-void

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 511
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/c$b;->b()V

    return-void

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    .line 513
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/c;->c(Lcom/autonavi/aps/amapapi/c;)V

    :cond_2
    return-void
.end method
