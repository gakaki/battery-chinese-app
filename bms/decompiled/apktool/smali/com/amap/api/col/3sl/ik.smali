.class public final Lcom/amap/api/col/3sl/ik;
.super Ljava/lang/Object;
.source "ClientInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/ik$a;
    }
.end annotation


# direct methods
.method public static a()Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    .line 59
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    .line 62
    invoke-static {}, Lcom/amap/api/col/3sl/ih;->a()Z

    move-result v2

    if-nez v2, :cond_0

    const-string v1, "0"

    .line 66
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    .line 68
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v4, v2, -0x2

    const/4 v5, 0x0

    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    const-string v2, "CI"

    const-string v3, "TS"

    .line 71
    invoke-static {v1, v2, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-object v0
.end method

.method public static a(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 83
    :try_start_0
    new-instance v0, Lcom/amap/api/col/3sl/ik$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/ik$a;-><init>(B)V

    .line 85
    invoke-static {p0}, Lcom/amap/api/col/3sl/ih;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 86
    iput-object v1, v0, Lcom/amap/api/col/3sl/ik$a;->d:Ljava/lang/String;

    .line 89
    invoke-static {p0}, Lcom/amap/api/col/3sl/ih;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 90
    iput-object p0, v0, Lcom/amap/api/col/3sl/ik$a;->i:Ljava/lang/String;

    .line 92
    invoke-static {v0}, Lcom/amap/api/col/3sl/ik;->a(Lcom/amap/api/col/3sl/ik$a;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const-string v0, "CI"

    const-string v1, "IX"

    .line 94
    invoke-static {p0, v0, v1}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, ":"

    .line 39
    :try_start_0
    invoke-static {p0}, Lcom/amap/api/col/3sl/ih;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 42
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x3

    const/4 v2, 0x0

    invoke-virtual {p1, v2, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/amap/api/col/3sl/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string p1, "CI"

    const-string p2, "Sco"

    .line 46
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static a(Lcom/amap/api/col/3sl/ik$a;)Ljava/lang/String;
    .locals 0

    .line 225
    invoke-static {p0}, Lcom/amap/api/col/3sl/ik;->b(Lcom/amap/api/col/3sl/ik$a;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/amap/api/col/3sl/im;->b([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V
    .locals 2

    .line 369
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 370
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    const/16 v1, 0xff

    if-le v0, v1, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    .line 376
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    int-to-byte v0, v0

    .line 378
    :goto_0
    invoke-static {p1}, Lcom/amap/api/col/3sl/iu;->a(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/amap/api/col/3sl/iu;->a(Ljava/io/ByteArrayOutputStream;B[B)V

    return-void

    :cond_1
    const/4 p1, 0x0

    new-array v0, p1, [B

    .line 380
    invoke-static {p0, p1, v0}, Lcom/amap/api/col/3sl/iu;->a(Ljava/io/ByteArrayOutputStream;B[B)V

    return-void
.end method

.method public static a(Landroid/content/Context;ZZ)[B
    .locals 0

    .line 124
    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3sl/ik;->b(Landroid/content/Context;ZZ)Lcom/amap/api/col/3sl/ik$a;

    move-result-object p0

    invoke-static {p0}, Lcom/amap/api/col/3sl/ik;->b(Lcom/amap/api/col/3sl/ik$a;)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const-string p1, "CI"

    const-string p2, "gz"

    .line 126
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static a([B)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;,
            Ljava/security/spec/InvalidKeySpecException;,
            Ljava/security/NoSuchAlgorithmException;,
            Ljava/lang/NullPointerException;,
            Ljava/io/IOException;,
            Ljava/security/InvalidKeyException;,
            Ljavax/crypto/NoSuchPaddingException;,
            Ljavax/crypto/IllegalBlockSizeException;,
            Ljavax/crypto/BadPaddingException;
        }
    .end annotation

    .line 108
    invoke-static {p0}, Lcom/amap/api/col/3sl/im;->a([B)[B

    move-result-object p0

    return-object p0
.end method

.method private static b(Landroid/content/Context;ZZ)Lcom/amap/api/col/3sl/ik$a;
    .locals 5

    .line 410
    new-instance v0, Lcom/amap/api/col/3sl/ik$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/ik$a;-><init>(B)V

    .line 412
    invoke-static {}, Lcom/amap/api/col/3sl/il;->k()Ljava/lang/String;

    move-result-object v2

    .line 414
    iput-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->a:Ljava/lang/String;

    .line 417
    invoke-static {}, Lcom/amap/api/col/3sl/il;->h()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->b:Ljava/lang/String;

    .line 419
    invoke-static {p0}, Lcom/amap/api/col/3sl/il;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    if-nez v2, :cond_0

    move-object v2, v3

    .line 424
    :cond_0
    iput-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->c:Ljava/lang/String;

    .line 427
    invoke-static {p0}, Lcom/amap/api/col/3sl/ih;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->d:Ljava/lang/String;

    .line 431
    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    iput-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->e:Ljava/lang/String;

    .line 435
    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    iput-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->f:Ljava/lang/String;

    .line 439
    sget-object v2, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    iput-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->g:Ljava/lang/String;

    .line 443
    invoke-static {p0}, Lcom/amap/api/col/3sl/ih;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->h:Ljava/lang/String;

    .line 447
    invoke-static {p0}, Lcom/amap/api/col/3sl/ih;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->i:Ljava/lang/String;

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 450
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->j:Ljava/lang/String;

    .line 452
    invoke-static {}, Lcom/amap/api/col/3sl/il;->n()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->k:Ljava/lang/String;

    .line 455
    invoke-static {p0}, Lcom/amap/api/col/3sl/il;->m(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->l:Ljava/lang/String;

    .line 458
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/amap/api/col/3sl/il;->j(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->m:Ljava/lang/String;

    .line 461
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/amap/api/col/3sl/il;->i(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->n:Ljava/lang/String;

    .line 464
    invoke-static {p0}, Lcom/amap/api/col/3sl/il;->s(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->o:Ljava/lang/String;

    .line 467
    invoke-static {p0}, Lcom/amap/api/col/3sl/il;->h(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->p:Ljava/lang/String;

    .line 473
    iput-object v3, v0, Lcom/amap/api/col/3sl/ik$a;->q:Ljava/lang/String;

    .line 480
    iput-object v3, v0, Lcom/amap/api/col/3sl/ik$a;->r:Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 485
    iput-object v3, v0, Lcom/amap/api/col/3sl/ik$a;->s:Ljava/lang/String;

    .line 487
    iput-object v3, v0, Lcom/amap/api/col/3sl/ik$a;->t:Ljava/lang/String;

    goto :goto_0

    .line 490
    :cond_1
    invoke-static {}, Lcom/amap/api/col/3sl/il;->i()[Ljava/lang/String;

    move-result-object v2

    .line 492
    aget-object v1, v2, v1

    iput-object v1, v0, Lcom/amap/api/col/3sl/ik$a;->s:Ljava/lang/String;

    const/4 v1, 0x1

    .line 495
    aget-object v1, v2, v1

    iput-object v1, v0, Lcom/amap/api/col/3sl/ik$a;->t:Ljava/lang/String;

    .line 499
    :goto_0
    invoke-static {}, Lcom/amap/api/col/3sl/il;->a()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/col/3sl/ik$a;->w:Ljava/lang/String;

    .line 501
    invoke-static {p0}, Lcom/amap/api/col/3sl/il;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 502
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 503
    iput-object v1, v0, Lcom/amap/api/col/3sl/ik$a;->x:Ljava/lang/String;

    goto :goto_1

    .line 506
    :cond_2
    iput-object v3, v0, Lcom/amap/api/col/3sl/ik$a;->x:Ljava/lang/String;

    .line 511
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "aid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 512
    invoke-static {}, Lcom/amap/api/col/3sl/il;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/col/3sl/ik$a;->y:Ljava/lang/String;

    if-eqz p2, :cond_3

    .line 515
    sget-boolean p2, Lcom/amap/api/col/3sl/ji;->d:Z

    if-nez p2, :cond_4

    :cond_3
    sget-boolean p2, Lcom/amap/api/col/3sl/ji;->e:Z

    if-eqz p2, :cond_5

    .line 516
    :cond_4
    invoke-static {p0}, Lcom/amap/api/col/3sl/il;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    .line 517
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 518
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->y:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "|oaid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/amap/api/col/3sl/ik$a;->y:Ljava/lang/String;

    .line 523
    :cond_5
    invoke-static {}, Lcom/amap/api/col/3sl/il;->j()Ljava/lang/String;

    move-result-object p2

    .line 524
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 525
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->y:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "|multiImeis="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/amap/api/col/3sl/ik$a;->y:Ljava/lang/String;

    .line 527
    :cond_6
    invoke-static {}, Lcom/amap/api/col/3sl/il;->m()Ljava/lang/String;

    move-result-object p2

    .line 528
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 529
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->y:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "|meid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/amap/api/col/3sl/ik$a;->y:Ljava/lang/String;

    .line 531
    :cond_7
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v0, Lcom/amap/api/col/3sl/ik$a;->y:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "|serial="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/col/3sl/il;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/amap/api/col/3sl/ik$a;->y:Ljava/lang/String;

    .line 532
    invoke-static {}, Lcom/amap/api/col/3sl/il;->b()Ljava/lang/String;

    move-result-object p2

    .line 533
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 534
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Lcom/amap/api/col/3sl/ik$a;->y:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "|adiuExtras="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/amap/api/col/3sl/ik$a;->y:Ljava/lang/String;

    .line 536
    :cond_8
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v0, Lcom/amap/api/col/3sl/ik$a;->y:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "|storage="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/col/3sl/il;->o()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "|ram="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 537
    invoke-static {p0}, Lcom/amap/api/col/3sl/il;->r(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "|arch="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 538
    invoke-static {}, Lcom/amap/api/col/3sl/il;->p()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/amap/api/col/3sl/ik$a;->y:Ljava/lang/String;

    .line 541
    invoke-static {}, Lcom/amap/api/col/3sl/jt;->a()Lcom/amap/api/col/3sl/js;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/col/3sl/js;->b()Ljava/lang/String;

    move-result-object p2

    .line 542
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 543
    iput-object p2, v0, Lcom/amap/api/col/3sl/ik$a;->z:Ljava/lang/String;

    goto :goto_2

    .line 545
    :cond_9
    iput-object v3, v0, Lcom/amap/api/col/3sl/ik$a;->z:Ljava/lang/String;

    :goto_2
    if-eqz p1, :cond_a

    .line 550
    invoke-static {p0}, Lcom/amap/api/col/3sl/iz;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/iz;

    move-result-object p0

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/iz;->a()Ljava/lang/String;

    move-result-object p0

    .line 551
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a

    .line 552
    iput-object p0, v0, Lcom/amap/api/col/3sl/ik$a;->A:Ljava/lang/String;

    :cond_a
    return-object v0
.end method

.method public static b(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 133
    invoke-static {p0}, Lcom/amap/api/col/3sl/ik;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static b(Lcom/amap/api/col/3sl/ik$a;)[B
    .locals 4

    const/4 v0, 0x0

    .line 231
    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 234
    :try_start_1
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->a:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 237
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->b:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 240
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->c:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 243
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->d:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 247
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->e:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 251
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->f:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 255
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->g:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 259
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->h:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 262
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->i:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 266
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->j:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 269
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->k:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 272
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->l:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 275
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->m:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 278
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->n:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 281
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->o:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 284
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->p:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 287
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->q:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 290
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->r:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 293
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->s:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 295
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->t:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 297
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->u:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 299
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->v:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 301
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->w:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 303
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->x:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 305
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->y:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 307
    iget-object v2, p0, Lcom/amap/api/col/3sl/ik$a;->z:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 309
    iget-object p0, p0, Lcom/amap/api/col/3sl/ik$a;->A:Ljava/lang/String;

    invoke-static {v1, p0}, Lcom/amap/api/col/3sl/ik;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 1331
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 1333
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p0}, Ljava/lang/String;-><init>([B)V

    .line 1335
    invoke-static {p0}, Lcom/amap/api/col/3sl/iu;->b([B)[B

    move-result-object p0

    .line 1337
    invoke-static {p0}, Lcom/amap/api/col/3sl/ik;->b([B)[B

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 319
    :try_start_2
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 321
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-object p0

    :catchall_1
    move-exception p0

    goto :goto_1

    :catchall_2
    move-exception p0

    move-object v1, v0

    :goto_1
    :try_start_3
    const-string v2, "CI"

    const-string v3, "gzx"

    .line 315
    invoke-static {p0, v2, v3}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-eqz v1, :cond_0

    .line 319
    :try_start_4
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    .line 321
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_2
    return-object v0

    :catchall_4
    move-exception p0

    if-eqz v1, :cond_1

    .line 319
    :try_start_5
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_3

    :catchall_5
    move-exception v0

    .line 321
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 324
    :cond_1
    :goto_3
    throw p0
.end method

.method private static b([B)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;,
            Ljava/security/spec/InvalidKeySpecException;,
            Ljava/security/NoSuchAlgorithmException;,
            Ljava/lang/NullPointerException;,
            Ljava/io/IOException;,
            Ljava/security/InvalidKeyException;,
            Ljavax/crypto/NoSuchPaddingException;,
            Ljavax/crypto/IllegalBlockSizeException;,
            Ljavax/crypto/BadPaddingException;
        }
    .end annotation

    .line 203
    invoke-static {}, Lcom/amap/api/col/3sl/iu;->d()Ljava/security/PublicKey;

    move-result-object v0

    .line 205
    array-length v1, p0

    const/16 v2, 0x75

    if-le v1, v2, :cond_0

    new-array v1, v2, [B

    const/4 v3, 0x0

    .line 208
    invoke-static {p0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 210
    invoke-static {v1, v0}, Lcom/amap/api/col/3sl/im;->a([BLjava/security/Key;)[B

    move-result-object v0

    .line 212
    array-length v1, p0

    add-int/lit8 v1, v1, 0xb

    new-array v1, v1, [B

    const/16 v4, 0x80

    .line 214
    invoke-static {v0, v3, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 216
    array-length v0, p0

    sub-int/2addr v0, v2

    invoke-static {p0, v2, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0

    .line 218
    :cond_0
    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/im;->a([BLjava/security/Key;)[B

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method private static c(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    .line 138
    :try_start_0
    invoke-static {p0, v0, v0}, Lcom/amap/api/col/3sl/ik;->b(Landroid/content/Context;ZZ)Lcom/amap/api/col/3sl/ik$a;

    move-result-object p0

    invoke-static {p0}, Lcom/amap/api/col/3sl/ik;->a(Lcom/amap/api/col/3sl/ik$a;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const-string v0, "CI"

    const-string v1, "gCXi"

    .line 140
    invoke-static {p0, v0, v1}, Lcom/amap/api/col/3sl/ju;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
