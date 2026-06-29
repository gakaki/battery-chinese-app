.class public final Lcom/amap/api/col/3l/fl;
.super Ljava/lang/Object;
.source "ClientInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/fl$a;
    }
.end annotation


# direct methods
.method public static a()Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    .line 56
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    .line 59
    invoke-static {}, Lcom/amap/api/col/3l/fj;->a()Z

    move-result v2

    if-nez v2, :cond_0

    const-string v1, "0"

    .line 63
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    .line 65
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    add-int/lit8 v5, v2, -0x2

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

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

    .line 68
    invoke-static {v1, v2, v3}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-object v0
.end method

.method public static a(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 80
    :try_start_0
    new-instance v0, Lcom/amap/api/col/3l/fl$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/amap/api/col/3l/fl$a;-><init>(B)V

    .line 82
    invoke-static {p0}, Lcom/amap/api/col/3l/fj;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 83
    iput-object v1, v0, Lcom/amap/api/col/3l/fl$a;->d:Ljava/lang/String;

    .line 86
    invoke-static {p0}, Lcom/amap/api/col/3l/fj;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 87
    iput-object p0, v0, Lcom/amap/api/col/3l/fl$a;->i:Ljava/lang/String;

    .line 89
    invoke-static {v0}, Lcom/amap/api/col/3l/fl;->a(Lcom/amap/api/col/3l/fl$a;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const-string v0, "CI"

    const-string v1, "IX"

    .line 91
    invoke-static {p0, v0, v1}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, ":"

    .line 36
    :try_start_0
    invoke-static {p0}, Lcom/amap/api/col/3l/fj;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 39
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p0, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x3

    invoke-virtual {p1, p0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/amap/api/col/3l/fq;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string p1, "CI"

    const-string p2, "Sco"

    .line 43
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static a(Lcom/amap/api/col/3l/fl$a;)Ljava/lang/String;
    .locals 0

    .line 222
    invoke-static {p0}, Lcom/amap/api/col/3l/fl;->b(Lcom/amap/api/col/3l/fl$a;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/amap/api/col/3l/fn;->b([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V
    .locals 2

    .line 366
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 367
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    const/16 v1, 0xff

    if-le v0, v1, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    .line 373
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    int-to-byte v0, v0

    .line 375
    :goto_0
    invoke-static {p1}, Lcom/amap/api/col/3l/fv;->a(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/amap/api/col/3l/fv;->a(Ljava/io/ByteArrayOutputStream;B[B)V

    return-void

    :cond_1
    const/4 p1, 0x0

    new-array v0, p1, [B

    .line 377
    invoke-static {p0, p1, v0}, Lcom/amap/api/col/3l/fv;->a(Ljava/io/ByteArrayOutputStream;B[B)V

    return-void
.end method

.method public static a(Landroid/content/Context;ZZ)[B
    .locals 0

    .line 121
    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3l/fl;->b(Landroid/content/Context;ZZ)Lcom/amap/api/col/3l/fl$a;

    move-result-object p0

    invoke-static {p0}, Lcom/amap/api/col/3l/fl;->b(Lcom/amap/api/col/3l/fl$a;)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const-string p1, "CI"

    const-string p2, "gz"

    .line 123
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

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

    .line 105
    invoke-static {p0}, Lcom/amap/api/col/3l/fn;->a([B)[B

    move-result-object p0

    return-object p0
.end method

.method private static b(Landroid/content/Context;ZZ)Lcom/amap/api/col/3l/fl$a;
    .locals 5

    .line 407
    new-instance v0, Lcom/amap/api/col/3l/fl$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/amap/api/col/3l/fl$a;-><init>(B)V

    .line 409
    invoke-static {}, Lcom/amap/api/col/3l/fm;->k()Ljava/lang/String;

    move-result-object v2

    .line 411
    iput-object v2, v0, Lcom/amap/api/col/3l/fl$a;->a:Ljava/lang/String;

    .line 414
    invoke-static {}, Lcom/amap/api/col/3l/fm;->h()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3l/fl$a;->b:Ljava/lang/String;

    .line 416
    invoke-static {p0}, Lcom/amap/api/col/3l/fm;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    if-nez v2, :cond_0

    move-object v2, v3

    .line 421
    :cond_0
    iput-object v2, v0, Lcom/amap/api/col/3l/fl$a;->c:Ljava/lang/String;

    .line 424
    invoke-static {p0}, Lcom/amap/api/col/3l/fj;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3l/fl$a;->d:Ljava/lang/String;

    .line 428
    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    iput-object v2, v0, Lcom/amap/api/col/3l/fl$a;->e:Ljava/lang/String;

    .line 432
    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    iput-object v2, v0, Lcom/amap/api/col/3l/fl$a;->f:Ljava/lang/String;

    .line 436
    sget-object v2, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    iput-object v2, v0, Lcom/amap/api/col/3l/fl$a;->g:Ljava/lang/String;

    .line 440
    invoke-static {p0}, Lcom/amap/api/col/3l/fj;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3l/fl$a;->h:Ljava/lang/String;

    .line 444
    invoke-static {p0}, Lcom/amap/api/col/3l/fj;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3l/fl$a;->i:Ljava/lang/String;

    .line 447
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3l/fl$a;->j:Ljava/lang/String;

    .line 449
    invoke-static {}, Lcom/amap/api/col/3l/fm;->n()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3l/fl$a;->k:Ljava/lang/String;

    .line 452
    invoke-static {p0}, Lcom/amap/api/col/3l/fm;->m(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3l/fl$a;->l:Ljava/lang/String;

    .line 455
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/amap/api/col/3l/fm;->j(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3l/fl$a;->m:Ljava/lang/String;

    .line 458
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/amap/api/col/3l/fm;->i(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3l/fl$a;->n:Ljava/lang/String;

    .line 461
    invoke-static {p0}, Lcom/amap/api/col/3l/fm;->s(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3l/fl$a;->o:Ljava/lang/String;

    .line 464
    invoke-static {p0}, Lcom/amap/api/col/3l/fm;->h(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/col/3l/fl$a;->p:Ljava/lang/String;

    .line 470
    iput-object v3, v0, Lcom/amap/api/col/3l/fl$a;->q:Ljava/lang/String;

    .line 477
    iput-object v3, v0, Lcom/amap/api/col/3l/fl$a;->r:Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 482
    iput-object v3, v0, Lcom/amap/api/col/3l/fl$a;->s:Ljava/lang/String;

    .line 484
    iput-object v3, v0, Lcom/amap/api/col/3l/fl$a;->t:Ljava/lang/String;

    goto :goto_0

    .line 487
    :cond_1
    invoke-static {}, Lcom/amap/api/col/3l/fm;->i()[Ljava/lang/String;

    move-result-object v2

    .line 489
    aget-object v1, v2, v1

    iput-object v1, v0, Lcom/amap/api/col/3l/fl$a;->s:Ljava/lang/String;

    const/4 v1, 0x1

    .line 492
    aget-object v1, v2, v1

    iput-object v1, v0, Lcom/amap/api/col/3l/fl$a;->t:Ljava/lang/String;

    .line 496
    :goto_0
    invoke-static {}, Lcom/amap/api/col/3l/fm;->a()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/col/3l/fl$a;->w:Ljava/lang/String;

    .line 498
    invoke-static {p0}, Lcom/amap/api/col/3l/fm;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 499
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 500
    iput-object v1, v0, Lcom/amap/api/col/3l/fl$a;->x:Ljava/lang/String;

    goto :goto_1

    .line 503
    :cond_2
    iput-object v3, v0, Lcom/amap/api/col/3l/fl$a;->x:Ljava/lang/String;

    .line 508
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "aid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 509
    invoke-static {}, Lcom/amap/api/col/3l/fm;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/col/3l/fl$a;->y:Ljava/lang/String;

    if-eqz p2, :cond_3

    .line 512
    sget-boolean p2, Lcom/amap/api/col/3l/gj;->d:Z

    if-nez p2, :cond_4

    :cond_3
    sget-boolean p2, Lcom/amap/api/col/3l/gj;->e:Z

    if-eqz p2, :cond_5

    .line 513
    :cond_4
    invoke-static {p0}, Lcom/amap/api/col/3l/fm;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    .line 514
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 515
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Lcom/amap/api/col/3l/fl$a;->y:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "|oaid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/amap/api/col/3l/fl$a;->y:Ljava/lang/String;

    .line 520
    :cond_5
    invoke-static {}, Lcom/amap/api/col/3l/fm;->j()Ljava/lang/String;

    move-result-object p2

    .line 521
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 522
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Lcom/amap/api/col/3l/fl$a;->y:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "|multiImeis="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/amap/api/col/3l/fl$a;->y:Ljava/lang/String;

    .line 524
    :cond_6
    invoke-static {}, Lcom/amap/api/col/3l/fm;->m()Ljava/lang/String;

    move-result-object p2

    .line 525
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 526
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Lcom/amap/api/col/3l/fl$a;->y:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "|meid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/amap/api/col/3l/fl$a;->y:Ljava/lang/String;

    .line 528
    :cond_7
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v0, Lcom/amap/api/col/3l/fl$a;->y:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "|serial="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/col/3l/fm;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/amap/api/col/3l/fl$a;->y:Ljava/lang/String;

    .line 529
    invoke-static {}, Lcom/amap/api/col/3l/fm;->b()Ljava/lang/String;

    move-result-object p2

    .line 530
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 531
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Lcom/amap/api/col/3l/fl$a;->y:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "|adiuExtras="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/amap/api/col/3l/fl$a;->y:Ljava/lang/String;

    .line 533
    :cond_8
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v0, Lcom/amap/api/col/3l/fl$a;->y:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "|storage="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/col/3l/fm;->o()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "|ram="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 534
    invoke-static {p0}, Lcom/amap/api/col/3l/fm;->r(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "|arch="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 535
    invoke-static {}, Lcom/amap/api/col/3l/fm;->p()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/amap/api/col/3l/fl$a;->y:Ljava/lang/String;

    .line 538
    invoke-static {}, Lcom/amap/api/col/3l/gu;->a()Lcom/amap/api/col/3l/gt;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/col/3l/gt;->b()Ljava/lang/String;

    move-result-object p2

    .line 539
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 540
    iput-object p2, v0, Lcom/amap/api/col/3l/fl$a;->z:Ljava/lang/String;

    goto :goto_2

    .line 542
    :cond_9
    iput-object v3, v0, Lcom/amap/api/col/3l/fl$a;->z:Ljava/lang/String;

    :goto_2
    if-eqz p1, :cond_a

    .line 547
    invoke-static {p0}, Lcom/amap/api/col/3l/ga;->a(Landroid/content/Context;)Lcom/amap/api/col/3l/ga;

    move-result-object p0

    invoke-virtual {p0}, Lcom/amap/api/col/3l/ga;->a()Ljava/lang/String;

    move-result-object p0

    .line 548
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a

    .line 549
    iput-object p0, v0, Lcom/amap/api/col/3l/fl$a;->A:Ljava/lang/String;

    :cond_a
    return-object v0
.end method

.method public static b(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 130
    invoke-static {p0}, Lcom/amap/api/col/3l/fl;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static b(Lcom/amap/api/col/3l/fl$a;)[B
    .locals 4

    const/4 v0, 0x0

    .line 228
    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 231
    :try_start_1
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->a:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 234
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->b:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 237
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->c:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 240
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->d:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 244
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->e:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 248
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->f:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 252
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->g:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 256
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->h:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 259
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->i:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 263
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->j:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 266
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->k:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 269
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->l:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 272
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->m:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 275
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->n:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 278
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->o:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 281
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->p:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 284
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->q:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 287
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->r:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 290
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->s:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 292
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->t:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 294
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->u:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 296
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->v:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 298
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->w:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 300
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->x:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 302
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->y:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 304
    iget-object v2, p0, Lcom/amap/api/col/3l/fl$a;->z:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 306
    iget-object p0, p0, Lcom/amap/api/col/3l/fl$a;->A:Ljava/lang/String;

    invoke-static {v1, p0}, Lcom/amap/api/col/3l/fl;->a(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V

    .line 1328
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 1330
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p0}, Ljava/lang/String;-><init>([B)V

    .line 1332
    invoke-static {p0}, Lcom/amap/api/col/3l/fv;->b([B)[B

    move-result-object p0

    .line 1334
    invoke-static {p0}, Lcom/amap/api/col/3l/fl;->b([B)[B

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 316
    :try_start_2
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 318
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

    .line 312
    invoke-static {p0, v2, v3}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-eqz v1, :cond_0

    .line 316
    :try_start_4
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    .line 318
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_2
    return-object v0

    :catchall_4
    move-exception p0

    if-eqz v1, :cond_1

    .line 316
    :try_start_5
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_3

    :catchall_5
    move-exception v0

    .line 318
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 321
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

    .line 200
    invoke-static {}, Lcom/amap/api/col/3l/fv;->d()Ljava/security/PublicKey;

    move-result-object v0

    .line 202
    array-length v1, p0

    const/16 v2, 0x75

    if-le v1, v2, :cond_0

    new-array v1, v2, [B

    const/4 v3, 0x0

    .line 205
    invoke-static {p0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 207
    invoke-static {v1, v0}, Lcom/amap/api/col/3l/fn;->a([BLjava/security/Key;)[B

    move-result-object v0

    .line 209
    array-length v1, p0

    const/16 v4, 0x80

    add-int/2addr v1, v4

    sub-int/2addr v1, v2

    new-array v1, v1, [B

    .line 211
    invoke-static {v0, v3, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 213
    array-length v0, p0

    sub-int/2addr v0, v2

    invoke-static {p0, v2, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0

    .line 215
    :cond_0
    invoke-static {p0, v0}, Lcom/amap/api/col/3l/fn;->a([BLjava/security/Key;)[B

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method private static c(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    .line 135
    :try_start_0
    invoke-static {p0, v0, v0}, Lcom/amap/api/col/3l/fl;->b(Landroid/content/Context;ZZ)Lcom/amap/api/col/3l/fl$a;

    move-result-object p0

    invoke-static {p0}, Lcom/amap/api/col/3l/fl;->a(Lcom/amap/api/col/3l/fl$a;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const-string v0, "CI"

    const-string v1, "gCXi"

    .line 137
    invoke-static {p0, v0, v1}, Lcom/amap/api/col/3l/gv;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
