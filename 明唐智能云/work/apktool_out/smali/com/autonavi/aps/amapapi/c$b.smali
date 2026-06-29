.class final Lcom/autonavi/aps/amapapi/c$b;
.super Lcom/amap/api/col/3l/je;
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

    .line 329
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    invoke-direct {p0}, Lcom/amap/api/col/3l/je;-><init>()V

    const/4 p1, 0x0

    .line 328
    iput p1, p0, Lcom/autonavi/aps/amapapi/c$b;->b:I

    .line 330
    iput p2, p0, Lcom/autonavi/aps/amapapi/c$b;->b:I

    return-void
.end method

.method constructor <init>(Lcom/autonavi/aps/amapapi/c;Landroid/location/Location;)V
    .locals 1

    const/4 v0, 0x1

    .line 334
    invoke-direct {p0, p1, v0}, Lcom/autonavi/aps/amapapi/c$b;-><init>(Lcom/autonavi/aps/amapapi/c;I)V

    .line 335
    iput-object p2, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    return-void
.end method

.method private a()V
    .locals 7

    .line 341
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    if-nez v0, :cond_0

    return-void

    .line 344
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/c;->a(Lcom/autonavi/aps/amapapi/c;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 347
    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 351
    :cond_2
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    invoke-virtual {v0}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    const-string v1, "satellites"

    .line 354
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 356
    :cond_3
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/location/Location;I)Z

    move-result v0

    if-eqz v0, :cond_4

    return-void

    .line 360
    :cond_4
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/i;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/i;

    iget-boolean v0, v0, Lcom/autonavi/aps/amapapi/restruct/i;->s:Z

    if-nez v0, :cond_5

    .line 361
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/i;->f()V

    .line 363
    :cond_5
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/i;->a()Ljava/util/ArrayList;

    move-result-object v0

    .line 364
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v2, v2, Lcom/autonavi/aps/amapapi/c;->c:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/e;->a()Ljava/util/List;

    move-result-object v2

    .line 366
    new-instance v3, Lcom/amap/api/col/3l/jm$a;

    invoke-direct {v3}, Lcom/amap/api/col/3l/jm$a;-><init>()V

    .line 367
    new-instance v4, Lcom/amap/api/col/3l/kr;

    invoke-direct {v4}, Lcom/amap/api/col/3l/kr;-><init>()V

    .line 368
    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    invoke-virtual {v5}, Landroid/location/Location;->getAccuracy()F

    move-result v5

    iput v5, v4, Lcom/amap/api/col/3l/kr;->i:F

    .line 369
    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    invoke-virtual {v5}, Landroid/location/Location;->getAltitude()D

    move-result-wide v5

    iput-wide v5, v4, Lcom/amap/api/col/3l/kr;->f:D

    .line 370
    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    invoke-virtual {v5}, Landroid/location/Location;->getLatitude()D

    move-result-wide v5

    iput-wide v5, v4, Lcom/amap/api/col/3l/kr;->d:D

    .line 371
    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    invoke-virtual {v5}, Landroid/location/Location;->getBearing()F

    move-result v5

    iput v5, v4, Lcom/amap/api/col/3l/kr;->h:F

    .line 372
    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    invoke-virtual {v5}, Landroid/location/Location;->getLongitude()D

    move-result-wide v5

    iput-wide v5, v4, Lcom/amap/api/col/3l/kr;->e:D

    .line 373
    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    invoke-virtual {v5}, Landroid/location/Location;->isFromMockProvider()Z

    move-result v5

    iput-boolean v5, v4, Lcom/amap/api/col/3l/kr;->j:Z

    .line 374
    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    invoke-virtual {v5}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/amap/api/col/3l/kr;->a:Ljava/lang/String;

    .line 375
    iget-object v5, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    invoke-virtual {v5}, Landroid/location/Location;->getSpeed()F

    move-result v5

    iput v5, v4, Lcom/amap/api/col/3l/kr;->g:F

    int-to-byte v1, v1

    .line 376
    iput-byte v1, v4, Lcom/amap/api/col/3l/kr;->l:B

    .line 382
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, v4, Lcom/amap/api/col/3l/kr;->b:J

    .line 383
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    invoke-virtual {v1}, Landroid/location/Location;->getTime()J

    move-result-wide v5

    iput-wide v5, v4, Lcom/amap/api/col/3l/kr;->c:J

    .line 384
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    invoke-virtual {v1}, Landroid/location/Location;->getTime()J

    move-result-wide v5

    iput-wide v5, v4, Lcom/amap/api/col/3l/kr;->k:J

    .line 386
    iput-object v4, v3, Lcom/amap/api/col/3l/jm$a;->a:Lcom/amap/api/col/3l/kr;

    .line 387
    iput-object v0, v3, Lcom/amap/api/col/3l/jm$a;->b:Ljava/util/List;

    .line 389
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/i;->c()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 391
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3l/ks;->a(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, v3, Lcom/amap/api/col/3l/jm$a;->c:J

    .line 394
    :cond_6
    sget-wide v0, Lcom/autonavi/aps/amapapi/restruct/i;->A:J

    iput-wide v0, v3, Lcom/amap/api/col/3l/jm$a;->d:J

    .line 396
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->c:Landroid/location/Location;

    invoke-virtual {v0}, Landroid/location/Location;->getTime()J

    move-result-wide v0

    iput-wide v0, v3, Lcom/amap/api/col/3l/jm$a;->f:J

    .line 398
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3l/fm;->i(Landroid/content/Context;)I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, v3, Lcom/amap/api/col/3l/jm$a;->g:B

    .line 399
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3l/fm;->n(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/amap/api/col/3l/jm$a;->h:Ljava/lang/String;

    .line 400
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->b:Lcom/autonavi/aps/amapapi/restruct/i;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/i;->k()Z

    move-result v0

    iput-boolean v0, v3, Lcom/amap/api/col/3l/jm$a;->e:Z

    .line 401
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, v3, Lcom/amap/api/col/3l/jm$a;->j:Z

    .line 402
    iput-object v2, v3, Lcom/amap/api/col/3l/jm$a;->i:Ljava/util/List;

    .line 407
    invoke-static {v3}, Lcom/amap/api/col/3l/ki;->a(Lcom/amap/api/col/3l/jm$a;)Lcom/amap/api/col/3l/jo;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 420
    :cond_7
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/c;->b(Lcom/autonavi/aps/amapapi/c;)Ljava/util/ArrayList;

    move-result-object v1

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 421
    :try_start_1
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    invoke-static {v2}, Lcom/autonavi/aps/amapapi/c;->b(Lcom/autonavi/aps/amapapi/c;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 422
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/c;->b(Lcom/autonavi/aps/amapapi/c;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x5

    if-lt v0, v2, :cond_8

    .line 423
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/c;->e()V

    .line 425
    :cond_8
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 427
    :try_start_2
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/c;->d()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_0
    move-exception v0

    .line 425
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

    .line 429
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private b()V
    .locals 6

    .line 435
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v0, v0, Lcom/autonavi/aps/amapapi/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 441
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/autonavi/aps/amapapi/c;->a(J)J

    .line 443
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v1, v1, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3l/ig;

    iget-object v1, v1, Lcom/amap/api/col/3l/ig;->f:Lcom/amap/api/col/3l/ja;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/ja;->d()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 444
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v2, v2, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3l/ig;

    iget-object v2, v2, Lcom/amap/api/col/3l/ig;->a:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v2, v2, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3l/ig;

    iget-wide v2, v2, Lcom/amap/api/col/3l/ig;->b:J

    invoke-static {v1, v2, v3}, Lcom/amap/api/col/3l/ht;->a(Ljava/io/File;J)Lcom/amap/api/col/3l/ht;

    move-result-object v0

    .line 446
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 447
    invoke-static {}, Lcom/autonavi/aps/amapapi/c;->f()[B

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-nez v2, :cond_1

    .line 496
    :try_start_1
    invoke-virtual {v0}, Lcom/amap/api/col/3l/ht;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void

    .line 451
    :cond_1
    :try_start_2
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v3, v3, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3l/ig;

    invoke-static {v0, v3, v1, v2}, Lcom/autonavi/aps/amapapi/c;->a(Lcom/amap/api/col/3l/ht;Lcom/amap/api/col/3l/ig;Ljava/util/List;[B)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 453
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    .line 456
    :cond_2
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    iget-object v4, v4, Lcom/autonavi/aps/amapapi/c;->e:Lcom/amap/api/col/3l/ig;

    iget-object v4, v4, Lcom/amap/api/col/3l/ig;->f:Lcom/amap/api/col/3l/ja;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lcom/amap/api/col/3l/ja;->a_(Z)V

    .line 457
    invoke-static {}, Lcom/amap/api/col/3l/ki;->a()[B

    move-result-object v4

    .line 460
    invoke-static {}, Lcom/amap/api/col/3l/fv;->c()[B

    move-result-object v5

    .line 459
    invoke-static {v2, v4, v5}, Lcom/amap/api/col/3l/fn;->b([B[B[B)[B

    move-result-object v4

    .line 462
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/security/a;->a([B)[B

    move-result-object v2

    .line 465
    invoke-static {v2, v4, v3}, Lcom/amap/api/col/3l/ki;->a([B[BLjava/util/List;)[B

    move-result-object v2

    .line 468
    invoke-static {v2}, Lcom/amap/api/col/3l/fv;->b([B)[B

    move-result-object v2

    .line 478
    invoke-static {v2}, Lcom/amap/api/col/3l/ki;->a([B)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 485
    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/c;->a(Lcom/amap/api/col/3l/ht;Ljava/util/List;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    goto :goto_1

    .line 496
    :cond_3
    :goto_0
    :try_start_3
    invoke-virtual {v0}, Lcom/amap/api/col/3l/ht;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    return-void

    :cond_4
    :goto_1
    if-eqz v0, :cond_5

    :try_start_4
    invoke-virtual {v0}, Lcom/amap/api/col/3l/ht;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    return-void

    :catchall_3
    move-exception v1

    :try_start_5
    const-string v2, "leg"

    const-string v3, "uts"

    .line 492
    invoke-static {v1, v2, v3}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    if-eqz v0, :cond_5

    .line 496
    :try_start_6
    invoke-virtual {v0}, Lcom/amap/api/col/3l/ht;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :catchall_4
    :cond_5
    return-void

    :catchall_5
    move-exception v1

    if-eqz v0, :cond_6

    :try_start_7
    invoke-virtual {v0}, Lcom/amap/api/col/3l/ht;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 501
    :catchall_6
    :cond_6
    throw v1
.end method


# virtual methods
.method public final runTask()V
    .locals 2

    .line 506
    iget v0, p0, Lcom/autonavi/aps/amapapi/c$b;->b:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 507
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/c$b;->a()V

    return-void

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 510
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/c$b;->b()V

    return-void

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 512
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$b;->a:Lcom/autonavi/aps/amapapi/c;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/c;->c(Lcom/autonavi/aps/amapapi/c;)V

    :cond_2
    return-void
.end method
