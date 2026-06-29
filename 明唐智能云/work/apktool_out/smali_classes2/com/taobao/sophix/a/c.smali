.class public Lcom/taobao/sophix/a/c;
.super Ljava/lang/Object;
.source "Sophix"


# instance fields
.field private a:I

.field private b:Ljava/io/File;

.field private c:Ljava/io/File;

.field private d:Ljava/io/File;

.field private e:Ljava/io/File;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Z

.field private i:Landroid/app/Application;

.field private j:Z

.field private volatile k:Lcom/taobao/sophix/a/d;

.field private l:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private m:Z

.field private n:Z

.field private o:Ljava/util/List;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/taobao/sophix/a/c;->l:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 94
    iput-boolean v1, p0, Lcom/taobao/sophix/a/c;->m:Z

    .line 96
    iput-boolean v1, p0, Lcom/taobao/sophix/a/c;->n:Z

    .line 98
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/taobao/sophix/a/c;->o:Ljava/util/List;

    return-void
.end method

.method private a(Ljava/io/File;)Ljava/util/jar/Attributes;
    .locals 6

    const/4 v0, 0x0

    .line 533
    :try_start_0
    new-instance v1, Ljava/util/jar/JarFile;

    invoke-direct {v1, p1}, Ljava/util/jar/JarFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    const-string p1, "META-INF/SOPHIX.MF"

    .line 534
    invoke-virtual {v1, p1}, Ljava/util/jar/JarFile;->getJarEntry(Ljava/lang/String;)Ljava/util/jar/JarEntry;

    move-result-object p1

    .line 535
    invoke-virtual {v1, p1}, Ljava/util/jar/JarFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0

    .line 536
    new-instance p1, Ljava/util/jar/Manifest;

    invoke-direct {p1, v0}, Ljava/util/jar/Manifest;-><init>(Ljava/io/InputStream;)V

    .line 537
    invoke-virtual {p1}, Ljava/util/jar/Manifest;->getMainAttributes()Ljava/util/jar/Attributes;

    move-result-object p1

    const-string v2, "Sophix-Version"

    .line 538
    invoke-virtual {p1, v2}, Ljava/util/jar/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 539
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "2.0"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v3, :cond_0

    .line 546
    invoke-static {v0}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 547
    invoke-static {v1}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V

    return-object p1

    .line 540
    :cond_0
    :try_start_2
    new-instance p1, Lcom/taobao/sophix/a/b;

    const/16 v3, 0x4c

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "require version:2.0 but patch version:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v3, v2}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catch_0
    move-exception p1

    goto :goto_0

    :catchall_0
    move-exception p1

    move-object v1, v0

    goto :goto_1

    :catch_1
    move-exception p1

    move-object v1, v0

    .line 544
    :goto_0
    :try_start_3
    new-instance v2, Lcom/taobao/sophix/a/b;

    const/16 v3, 0x49

    invoke-direct {v2, v3, p1}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p1

    .line 546
    :goto_1
    invoke-static {v0}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 547
    invoke-static {v1}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V

    .line 548
    throw p1
.end method

.method static synthetic a(Lcom/taobao/sophix/a/c;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/taobao/sophix/a/c;->k()V

    return-void
.end method

.method private a(Lcom/taobao/sophix/listener/PatchLoadStatusListener;)V
    .locals 6

    .line 247
    iget-boolean v0, p0, Lcom/taobao/sophix/a/c;->j:Z

    const-string v1, "handleLocalPatch"

    const-string v2, "PatchManager"

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_1

    .line 249
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v5, "happ_crash_num"

    invoke-static {v0, v5, v4}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    const/4 v5, 0x5

    if-lt v0, v5, :cond_0

    new-array v0, v3, [Ljava/lang/Object;

    const-string v5, "continuous crash happened too mush, so cleaning patch by force"

    aput-object v5, v0, v4

    .line 251
    invoke-static {v2, v1, v0}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 252
    invoke-virtual {p0, v4}, Lcom/taobao/sophix/a/c;->b(Z)V

    .line 254
    :cond_0
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v5, "hpatch_clear"

    invoke-static {v0, v5, v4}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    new-array v0, v3, [Ljava/lang/Object;

    const-string v5, "force cleaning patch as server require clear"

    aput-object v5, v0, v4

    .line 255
    invoke-static {v2, v1, v0}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 256
    invoke-virtual {p0, v3}, Lcom/taobao/sophix/a/c;->b(Z)V

    .line 260
    :cond_1
    invoke-virtual {p0}, Lcom/taobao/sophix/a/c;->a()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 262
    new-instance v1, Lcom/taobao/sophix/c/c;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Lcom/taobao/sophix/c/c;-><init>(I)V

    .line 263
    sget v2, Lcom/taobao/sophix/b/b;->a:I

    iput v2, v1, Lcom/taobao/sophix/c/c;->d:I

    .line 264
    sput-object v0, Lcom/taobao/sophix/b/b;->c:Ljava/io/File;

    .line 265
    invoke-direct {p0, v0, p1, v1}, Lcom/taobao/sophix/a/c;->a(Ljava/io/File;Lcom/taobao/sophix/listener/PatchLoadStatusListener;Lcom/taobao/sophix/c/c;)V

    goto :goto_0

    :cond_2
    new-array p1, v3, [Ljava/lang/Object;

    const-string v0, "no any patch exists"

    aput-object v0, p1, v4

    .line 267
    invoke-static {v2, v1, p1}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 270
    :goto_0
    iget-boolean p1, p0, Lcom/taobao/sophix/a/c;->j:Z

    if-eqz p1, :cond_3

    .line 271
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    .line 272
    new-instance v0, Lcom/taobao/sophix/a/c$2;

    invoke-direct {v0, p0}, Lcom/taobao/sophix/a/c$2;-><init>(Lcom/taobao/sophix/a/c;)V

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    return-void
.end method

.method private declared-synchronized a(Ljava/io/File;Lcom/taobao/sophix/listener/PatchLoadStatusListener;Lcom/taobao/sophix/c/c;)V
    .locals 21

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    monitor-enter p0

    :try_start_0
    const-string v4, "PatchManager"

    const-string v5, "loadPatch"

    const/4 v6, 0x2

    new-array v7, v6, [Ljava/lang/Object;

    const-string v8, "patchFile"

    const/4 v9, 0x0

    aput-object v8, v7, v9

    .line 406
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x1

    aput-object v8, v7, v10

    invoke-static {v4, v5, v7}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    const/4 v4, 0x0

    .line 408
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 410
    :try_start_1
    iget-boolean v12, v1, Lcom/taobao/sophix/a/c;->h:Z

    if-nez v12, :cond_1

    .line 411
    invoke-static/range {p1 .. p1}, Lcom/taobao/sophix/e/h;->a(Ljava/io/File;)Z

    move-result v12

    if-eqz v12, :cond_0

    goto :goto_0

    .line 412
    :cond_0
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v7, 0x4b

    const-string v8, "patch signInfo not match to apk"

    invoke-direct {v0, v7, v8}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_1
    const-string v12, "PatchManager"

    const-string v13, "loadPatch"

    new-array v14, v10, [Ljava/lang/Object;

    const-string v15, "skip verifyPatchLegal in debug mode"

    aput-object v15, v14, v9

    .line 415
    invoke-static {v12, v13, v14}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_1
    .catch Lcom/taobao/sophix/a/b; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 418
    :goto_0
    :try_start_2
    new-instance v12, Ljava/util/zip/ZipFile;

    invoke-direct {v12, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Lcom/taobao/sophix/a/b; {:try_start_2 .. :try_end_2} :catch_4
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 423
    :try_start_3
    invoke-direct/range {p0 .. p1}, Lcom/taobao/sophix/a/c;->a(Ljava/io/File;)Ljava/util/jar/Attributes;

    move-result-object v4

    const-string v13, "Modified-So"

    .line 424
    invoke-virtual {v4, v13}, Ljava/util/jar/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "Has-Res"

    .line 426
    invoke-virtual {v4, v14}, Ljava/util/jar/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v14
    :try_end_3
    .catch Lcom/taobao/sophix/a/b; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-nez v14, :cond_3

    :try_start_4
    const-string v14, "resources.arsc"

    .line 427
    invoke-virtual {v12, v14}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v14

    if-nez v14, :cond_3

    const-string v14, "assets"

    .line 428
    invoke-virtual {v12, v14}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v14
    :try_end_4
    .catch Lcom/taobao/sophix/a/b; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v14, :cond_2

    goto :goto_1

    :cond_2
    const/4 v14, 0x0

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v4, v12

    goto/16 :goto_f

    :catch_0
    move-exception v0

    move-object v4, v12

    goto/16 :goto_11

    :cond_3
    :goto_1
    const/4 v14, 0x1

    :goto_2
    :try_start_5
    const-string v15, "classes.dex"

    .line 431
    invoke-virtual {v12, v15}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v15

    if-eqz v15, :cond_4

    const/4 v15, 0x1

    goto :goto_3

    :cond_4
    const/4 v15, 0x0

    :goto_3
    if-eqz v14, :cond_5

    or-int/lit8 v15, v15, 0x4

    .line 437
    :cond_5
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_6

    or-int/lit8 v15, v15, 0x2

    .line 440
    :cond_6
    iput v15, v3, Lcom/taobao/sophix/c/c;->f:I

    .line 441
    invoke-direct {v1, v4}, Lcom/taobao/sophix/a/c;->a(Ljava/util/jar/Attributes;)Z

    move-result v4
    :try_end_5
    .catch Lcom/taobao/sophix/a/b; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-eqz v4, :cond_7

    :try_start_6
    iget-boolean v4, v1, Lcom/taobao/sophix/a/c;->n:Z

    if-nez v4, :cond_7

    .line 442
    invoke-static {}, Lcom/taobao/sophix/b/a/b/b;->a()Z

    move-result v4
    :try_end_6
    .catch Lcom/taobao/sophix/a/b; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-eqz v4, :cond_7

    const/4 v4, 0x1

    goto :goto_4

    :cond_7
    const/4 v4, 0x0

    :goto_4
    if-eqz v4, :cond_8

    const/4 v15, 0x1

    goto :goto_5

    :cond_8
    const/4 v15, 0x0

    .line 443
    :goto_5
    :try_start_7
    iput v15, v3, Lcom/taobao/sophix/c/c;->h:I

    .line 445
    invoke-direct/range {p0 .. p0}, Lcom/taobao/sophix/a/c;->j()V

    const-string v15, "classes.dex"

    .line 450
    invoke-virtual {v12, v15}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v15
    :try_end_7
    .catch Lcom/taobao/sophix/a/b; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-eqz v15, :cond_b

    .line 451
    :try_start_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    const-string v11, "PatchManager"

    const-string v5, "loadPatch"

    new-array v6, v10, [Ljava/lang/Object;

    const-string v17, "start patch dex file"

    aput-object v17, v6, v9

    .line 452
    invoke-static {v11, v5, v6}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 453
    new-instance v5, Lcom/taobao/sophix/b/a;

    invoke-direct {v5}, Lcom/taobao/sophix/b/a;-><init>()V

    .line 454
    invoke-virtual {v5, v0, v4, v2, v3}, Lcom/taobao/sophix/b/a;->a(Ljava/io/File;ZLcom/taobao/sophix/listener/PatchLoadStatusListener;Lcom/taobao/sophix/c/c;)Z

    move-result v5

    if-eqz v5, :cond_9

    const-string v6, "PatchManager"

    const-string v11, "loadPatch"

    const/4 v10, 0x2

    new-array v9, v10, [Ljava/lang/Object;

    const-string v10, "finish patch dex file(ms)"

    const/16 v18, 0x0

    aput-object v10, v9, v18

    .line 456
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v19

    sub-long v19, v19, v15

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    const/4 v15, 0x1

    aput-object v10, v9, v15

    invoke-static {v6, v11, v9}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 457
    invoke-direct/range {p0 .. p0}, Lcom/taobao/sophix/a/c;->l()V

    goto :goto_6

    :cond_9
    const-string v6, "PatchManager"

    const-string v9, "loadPatch"

    const/4 v10, 0x1

    new-array v11, v10, [Ljava/lang/Object;

    const-string v10, "wait preload dex file complete"

    const/4 v15, 0x0

    aput-object v10, v11, v15

    .line 459
    invoke-static {v6, v9, v11}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 460
    sget-object v6, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-static {v6}, Lcom/taobao/sophix/e/f;->a(Landroid/app/Application;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 461
    invoke-direct/range {p0 .. p0}, Lcom/taobao/sophix/a/c;->k()V
    :try_end_8
    .catch Lcom/taobao/sophix/a/b; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :cond_a
    :goto_6
    const/4 v6, 0x0

    goto :goto_7

    :cond_b
    :try_start_9
    const-string v5, "PatchManager"

    const-string v6, "loadPatch"

    const/4 v9, 0x1

    new-array v10, v9, [Ljava/lang/Object;

    const-string v9, "no dex file found"

    const/4 v11, 0x0

    aput-object v9, v10, v11

    .line 466
    invoke-static {v5, v6, v10}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    const/4 v5, 0x0

    const/4 v6, 0x1

    :goto_7
    if-nez v5, :cond_c

    if-eqz v6, :cond_d

    :cond_c
    if-eqz v14, :cond_d

    .line 470
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    const-string v11, "PatchManager"

    const-string v14, "loadPatch"
    :try_end_9
    .catch Lcom/taobao/sophix/a/b; {:try_start_9 .. :try_end_9} :catch_2
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    move-object/from16 v16, v12

    const/4 v15, 0x1

    :try_start_a
    new-array v12, v15, [Ljava/lang/Object;

    const-string v15, "start patch res file"

    const/16 v18, 0x0

    aput-object v15, v12, v18

    .line 471
    invoke-static {v11, v14, v12}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 472
    new-instance v11, Lcom/taobao/sophix/b/d;

    invoke-direct {v11}, Lcom/taobao/sophix/b/d;-><init>()V

    .line 473
    invoke-virtual {v11, v0}, Lcom/taobao/sophix/b/d;->a(Ljava/io/File;)Z

    move-result v0

    const-string v11, "PatchManager"

    const-string v12, "loadPatch"

    const/4 v14, 0x2

    new-array v15, v14, [Ljava/lang/Object;

    const-string v14, "finish patch res file(ms)"

    const/16 v18, 0x0

    aput-object v14, v15, v18

    .line 474
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v19

    sub-long v19, v19, v9

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/4 v10, 0x1

    aput-object v9, v15, v10

    invoke-static {v11, v12, v15}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_8

    :cond_d
    move-object/from16 v16, v12

    const/4 v0, 0x0

    :goto_8
    if-eqz v5, :cond_f

    .line 479
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_e

    .line 480
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    const-string v11, "PatchManager"

    const-string v12, "loadPatch"

    const/4 v14, 0x1

    new-array v15, v14, [Ljava/lang/Object;

    const-string v14, "start patch lib file"

    const/16 v18, 0x0

    aput-object v14, v15, v18

    .line 481
    invoke-static {v11, v12, v15}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 482
    new-instance v11, Lcom/taobao/sophix/b/c;

    invoke-direct {v11}, Lcom/taobao/sophix/b/c;-><init>()V

    .line 483
    iget-object v12, v1, Lcom/taobao/sophix/a/c;->c:Ljava/io/File;

    invoke-virtual {v11, v13, v12}, Lcom/taobao/sophix/b/c;->a(Ljava/lang/String;Ljava/io/File;)Z

    move-result v11

    const-string v12, "PatchManager"

    const-string v13, "loadPatch"

    const/4 v14, 0x2

    new-array v15, v14, [Ljava/lang/Object;

    const-string v14, "finish patch lib file(ms)"

    const/16 v18, 0x0

    aput-object v14, v15, v18

    .line 484
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v19

    sub-long v19, v19, v9

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/4 v10, 0x1

    aput-object v9, v15, v10

    invoke-static {v12, v13, v15}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_9

    :cond_e
    const/4 v11, 0x0

    .line 487
    :goto_9
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x12

    if-lt v9, v10, :cond_10

    .line 488
    invoke-static {}, Lcom/taobao/sophix/b/c;->a()V

    goto :goto_a

    :catchall_1
    move-exception v0

    goto/16 :goto_d

    :catch_1
    move-exception v0

    goto/16 :goto_e

    :cond_f
    const/4 v11, 0x0

    :cond_10
    :goto_a
    if-nez v5, :cond_12

    if-nez v0, :cond_12

    if-eqz v11, :cond_11

    goto :goto_b

    :cond_11
    if-eqz v6, :cond_14

    const-string v0, "PatchManager"

    const-string v4, "loadPatch fail"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    const-string v5, "invalid patch"

    const/4 v7, 0x0

    aput-object v5, v6, v7

    .line 505
    invoke-static {v0, v4, v6}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    const/16 v0, 0x14

    const-string v4, "did not load anything"

    .line 506
    iget v5, v3, Lcom/taobao/sophix/c/c;->d:I

    invoke-interface {v2, v7, v0, v4, v5}, Lcom/taobao/sophix/listener/PatchLoadStatusListener;->onLoad(IILjava/lang/String;I)V

    goto :goto_c

    .line 493
    :cond_12
    :goto_b
    iget-object v6, v1, Lcom/taobao/sophix/a/c;->k:Lcom/taobao/sophix/a/d;

    if-nez v6, :cond_13

    .line 494
    new-instance v6, Lcom/taobao/sophix/a/d;

    invoke-direct {v6, v5, v0, v11, v4}, Lcom/taobao/sophix/a/d;-><init>(ZZZZ)V

    iput-object v6, v1, Lcom/taobao/sophix/a/c;->k:Lcom/taobao/sophix/a/d;

    .line 497
    :cond_13
    invoke-virtual/range {p3 .. p3}, Lcom/taobao/sophix/c/c;->a()V

    .line 498
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sub-long/2addr v9, v7

    iput-wide v9, v3, Lcom/taobao/sophix/c/c;->e:J

    const-string v4, "200"

    .line 499
    iput-object v4, v3, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    .line 500
    invoke-static/range {p3 .. p3}, Lcom/taobao/sophix/c/b;->a(Lcom/taobao/sophix/c/c;)V

    const-string v4, "PatchManager"

    const-string v6, "loadPatch success"

    const/4 v7, 0x6

    new-array v7, v7, [Ljava/lang/Object;

    const-string v8, "hasDexPatched"

    const/4 v9, 0x0

    aput-object v8, v7, v9

    .line 502
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const/4 v8, 0x1

    aput-object v5, v7, v8

    const-string v5, "hasResPatched"

    const/4 v8, 0x2

    aput-object v5, v7, v8

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v5, 0x3

    aput-object v0, v7, v5

    const-string v0, "hasSOPatched"

    const/4 v5, 0x4

    aput-object v0, v7, v5

    const/4 v0, 0x5

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v7, v0

    invoke-static {v4, v6, v7}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    const-string v0, "load success"

    .line 503
    iget v4, v3, Lcom/taobao/sophix/c/c;->d:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-interface {v2, v6, v5, v0, v4}, Lcom/taobao/sophix/listener/PatchLoadStatusListener;->onLoad(IILjava/lang/String;I)V
    :try_end_a
    .catch Lcom/taobao/sophix/a/b; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 525
    :cond_14
    :goto_c
    :try_start_b
    invoke-static/range {v16 .. v16}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto/16 :goto_12

    :catchall_2
    move-exception v0

    move-object/from16 v16, v12

    :goto_d
    move-object/from16 v4, v16

    goto :goto_f

    :catch_2
    move-exception v0

    move-object/from16 v16, v12

    :goto_e
    move-object/from16 v4, v16

    goto :goto_11

    :catch_3
    move-exception v0

    .line 420
    :try_start_c
    new-instance v5, Lcom/taobao/sophix/a/b;

    const/16 v6, 0x4d

    invoke-direct {v5, v6, v0}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v5
    :try_end_c
    .catch Lcom/taobao/sophix/a/b; {:try_start_c .. :try_end_c} :catch_4
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    :catchall_3
    move-exception v0

    .line 517
    :goto_f
    :try_start_d
    invoke-virtual/range {p3 .. p3}, Lcom/taobao/sophix/c/c;->a()V

    const-string v5, "201"

    .line 518
    iput-object v5, v3, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    const/16 v5, 0x47

    .line 519
    iput v5, v3, Lcom/taobao/sophix/c/c;->i:I

    .line 520
    invoke-static/range {p3 .. p3}, Lcom/taobao/sophix/c/b;->a(Lcom/taobao/sophix/c/c;)V

    const-string v6, "PatchManager"

    const-string v7, "loadPatch fail"

    const/4 v8, 0x0

    new-array v9, v8, [Ljava/lang/Object;

    .line 522
    invoke-static {v6, v7, v0, v9}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    .line 523
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    iget v3, v3, Lcom/taobao/sophix/c/c;->d:I

    invoke-interface {v2, v8, v5, v0, v3}, Lcom/taobao/sophix/listener/PatchLoadStatusListener;->onLoad(IILjava/lang/String;I)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .line 525
    :goto_10
    :try_start_e
    invoke-static {v4}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    goto :goto_12

    :catch_4
    move-exception v0

    .line 509
    :goto_11
    :try_start_f
    invoke-virtual/range {p3 .. p3}, Lcom/taobao/sophix/c/c;->a()V

    const-string v5, "201"

    .line 510
    iput-object v5, v3, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    .line 511
    invoke-virtual {v0}, Lcom/taobao/sophix/a/b;->a()I

    move-result v5

    iput v5, v3, Lcom/taobao/sophix/c/c;->i:I

    .line 512
    invoke-static/range {p3 .. p3}, Lcom/taobao/sophix/c/b;->a(Lcom/taobao/sophix/c/c;)V

    const-string v5, "PatchManager"

    const-string v6, "loadPatch fail"

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Object;

    const-string v8, "code"

    const/4 v9, 0x0

    aput-object v8, v7, v9

    .line 514
    invoke-virtual {v0}, Lcom/taobao/sophix/a/b;->a()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v9, 0x1

    aput-object v8, v7, v9

    const-string v8, "msg"

    const/4 v9, 0x2

    aput-object v8, v7, v9

    invoke-virtual {v0}, Lcom/taobao/sophix/a/b;->getMessage()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x3

    aput-object v8, v7, v9

    invoke-static {v5, v6, v0, v7}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    .line 515
    invoke-virtual {v0}, Lcom/taobao/sophix/a/b;->a()I

    move-result v5

    invoke-virtual {v0}, Lcom/taobao/sophix/a/b;->getMessage()Ljava/lang/String;

    move-result-object v0

    iget v3, v3, Lcom/taobao/sophix/c/c;->d:I

    const/4 v6, 0x0

    invoke-interface {v2, v6, v5, v0, v3}, Lcom/taobao/sophix/listener/PatchLoadStatusListener;->onLoad(IILjava/lang/String;I)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    goto :goto_10

    .line 527
    :goto_12
    monitor-exit p0

    return-void

    :catchall_4
    move-exception v0

    .line 525
    :try_start_10
    invoke-static {v4}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V

    .line 526
    throw v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_5

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private a(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 3

    .line 749
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "abandon initialization: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private a(I)Z
    .locals 1

    .line 177
    iget v0, p0, Lcom/taobao/sophix/a/c;->a:I

    and-int/2addr v0, p1

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private a(Ljava/util/jar/Attributes;)Z
    .locals 11

    const-string v0, "Support-Hot"

    .line 552
    invoke-virtual {p1, v0}, Ljava/util/jar/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v1, "System-Reference"

    .line 554
    invoke-virtual {p1, v1}, Ljava/util/jar/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 555
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "systemReferences"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object p1, v2, v3

    const-string v5, "checkSupportHotfix"

    const-string v6, "PatchManager"

    .line 556
    invoke-static {v6, v5, v2}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 557
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 558
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    const/4 v7, 0x0

    .line 559
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_1

    .line 560
    invoke-virtual {v2, v7}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 562
    :try_start_0
    invoke-virtual {p1, v8}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    .line 565
    invoke-virtual {v9}, Ljava/lang/Class;->getModifiers()I

    move-result v9

    and-int/2addr v9, v3

    if-nez v9, :cond_0

    const/4 v9, 0x3

    new-array v9, v9, [Ljava/lang/Object;

    const-string v10, "systemClzName"

    aput-object v10, v9, v4

    aput-object v8, v9, v3

    const-string v8, "not public"

    aput-object v8, v9, v1

    .line 566
    invoke-static {v6, v5, v9}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return v4

    :catch_0
    move-exception v8

    new-array v9, v4, [Ljava/lang/Object;

    .line 570
    invoke-static {v6, v5, v8, v9}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private g()V
    .locals 3

    .line 181
    iget v0, p0, Lcom/taobao/sophix/a/c;->a:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/taobao/sophix/a/c;->a:I

    .line 182
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    iget v1, p0, Lcom/taobao/sophix/a/c;->a:I

    const-string v2, "SP_SOPHIX_DIR_STATE"

    invoke-static {v0, v2, v1}, Lcom/taobao/sophix/e/i;->b(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method private h()Z
    .locals 6

    .line 188
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v1, "happ_version"

    const-string v2, "NO_FOUND_SOPHIX_APP_VERSION"

    invoke-static {v0, v1, v2}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 192
    iget-object v1, p0, Lcom/taobao/sophix/a/c;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 193
    iget-boolean v0, p0, Lcom/taobao/sophix/a/c;->j:Z

    const-string v3, "checkAppUpdatedForContinue"

    const-string v4, "PatchManager"

    if-eqz v0, :cond_0

    new-array v0, v2, [Ljava/lang/Object;

    const-string v5, "app is updated. clean old patch."

    aput-object v5, v0, v1

    .line 194
    invoke-static {v4, v3, v0}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 195
    invoke-virtual {p0, v1}, Lcom/taobao/sophix/a/c;->b(Z)V

    goto :goto_0

    :cond_0
    new-array v0, v2, [Ljava/lang/Object;

    const-string v2, "app is updated"

    aput-object v2, v0, v1

    .line 198
    invoke-static {v4, v3, v0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    return v1
.end method

.method private i()Z
    .locals 6

    .line 211
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v1, "INVALID_SYSTEM_FINGERPRINT"

    const-string v2, "sophix_system_fingerprint"

    invoke-static {v0, v2, v1}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 215
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_1

    sget-object v1, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 216
    iget-boolean v0, p0, Lcom/taobao/sophix/a/c;->j:Z

    const-string v1, "checkSystemOTAHappenedForContinue"

    const-string v4, "PatchManager"

    if-eqz v0, :cond_0

    new-array v0, v3, [Ljava/lang/Object;

    const-string v5, "OTA happened, so clear odex files"

    aput-object v5, v0, v2

    .line 217
    invoke-static {v4, v1, v0}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    new-array v0, v3, [Ljava/io/File;

    .line 219
    invoke-virtual {p0}, Lcom/taobao/sophix/a/c;->a()Ljava/io/File;

    move-result-object v1

    aput-object v1, v0, v2

    .line 220
    iget-object v1, p0, Lcom/taobao/sophix/a/c;->b:Ljava/io/File;

    invoke-static {v1, v0}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;[Ljava/io/File;)V

    goto :goto_0

    :cond_0
    new-array v0, v3, [Ljava/lang/Object;

    const-string v3, "OTA happened"

    aput-object v3, v0, v2

    .line 223
    invoke-static {v4, v1, v0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x1

    :goto_1
    return v2
.end method

.method private j()V
    .locals 4

    .line 283
    iget-boolean v0, p0, Lcom/taobao/sophix/a/c;->j:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    new-array v0, v2, [Ljava/lang/Object;

    const-string v2, "skip"

    aput-object v2, v0, v1

    const-string v1, "PatchManager"

    const-string v2, "prepareCrashHandler"

    .line 284
    invoke-static {v1, v2, v0}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 287
    :cond_0
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v3, "happ_crash_num"

    invoke-static {v0, v3, v1}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    add-int/2addr v0, v2

    .line 289
    sget-object v1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-static {v1, v3, v0}, Lcom/taobao/sophix/e/i;->b(Landroid/content/Context;Ljava/lang/String;I)V

    .line 291
    invoke-static {v2}, Lcom/taobao/sophix/a/a;->a(Z)V

    return-void
.end method

.method private k()V
    .locals 3

    .line 295
    invoke-static {}, Lcom/taobao/sophix/a/a;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/taobao/sophix/a/a;->b()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 296
    invoke-static {v0}, Lcom/taobao/sophix/a/a;->a(Z)V

    .line 297
    sget-object v1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v2, "happ_crash_num"

    invoke-static {v1, v2}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "clear crash flag"

    aput-object v2, v1, v0

    const-string v0, "PatchManager"

    const-string v2, "clearCrashHandler"

    .line 298
    invoke-static {v0, v2, v1}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void
.end method

.method private l()V
    .locals 3

    .line 580
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const/4 v1, 0x0

    const-string v2, "happ_ishotfix"

    invoke-static {v0, v2, v1}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "skip clear at hot"

    aput-object v2, v0, v1

    const-string v1, "PatchManager"

    const-string v2, "clearPreVerified"

    .line 581
    invoke-static {v1, v2, v0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 584
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/taobao/sophix/a/c;->a(Ljava/lang/Class;)V

    .line 585
    invoke-static {}, Lcom/taobao/sophix/b/a/a/b;->b()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    .line 586
    invoke-virtual {p0, v1}, Lcom/taobao/sophix/a/c;->a(Ljava/lang/Class;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private m()V
    .locals 4

    .line 592
    :try_start_0
    sget-object v0, Lcom/taobao/sophix/e/g;->a:Ljava/lang/Class;

    const-string v1, "mOuterContext"

    .line 595
    invoke-static {v0, v1}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sget-object v2, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    .line 596
    invoke-virtual {v2}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/taobao/sophix/a/c;->i:Landroid/app/Application;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v1, "mPackageInfo"

    .line 599
    invoke-static {v0, v1}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sget-object v1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 600
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "mApplication"

    invoke-static {v1, v2}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    iget-object v2, p0, Lcom/taobao/sophix/a/c;->i:Landroid/app/Application;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 604
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "mActivityThread"

    invoke-static {v1, v2}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 605
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "mInitialApplication"

    invoke-static {v1, v2}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    iget-object v2, p0, Lcom/taobao/sophix/a/c;->i:Landroid/app/Application;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 607
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "mAllApplications"

    invoke-static {v1, v2}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 608
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 609
    iget-object v3, p0, Lcom/taobao/sophix/a/c;->i:Landroid/app/Application;

    invoke-interface {v0, v2, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const-string v0, "PatchManager"

    const-string v2, "replaceRealApplication finish"

    new-array v1, v1, [Ljava/lang/Object;

    .line 612
    invoke-static {v0, v2, v1}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    const-string v1, "replaceRealApplication fail"

    .line 614
    invoke-direct {p0, v1, v0}, Lcom/taobao/sophix/a/c;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    return-void
.end method

.method private n()V
    .locals 8

    const-string v0, "$RealApplicationStub"

    const-string v1, "callRealAppAttach"

    .line 624
    :try_start_0
    sget-object v2, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 626
    :try_start_1
    sget-object v3, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v3}, Landroid/app/Application;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 628
    :catch_0
    :try_start_2
    sget-object v3, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v3}, Landroid/app/Application;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "_modified_name"

    const-string v6, ""

    invoke-virtual {v2, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 631
    :goto_0
    const-class v2, Lcom/taobao/sophix/SophixEntry;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lcom/taobao/sophix/SophixEntry;

    invoke-interface {v0}, Lcom/taobao/sophix/SophixEntry;->value()Ljava/lang/Class;

    move-result-object v0

    .line 632
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Application;

    .line 634
    const-class v2, Landroid/app/Application;

    const-string v3, "attach"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/content/Context;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-static {v2, v3, v5}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    sget-object v5, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    .line 635
    invoke-virtual {v5}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v5

    aput-object v5, v3, v7

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 636
    iput-object v0, p0, Lcom/taobao/sophix/a/c;->i:Landroid/app/Application;

    const-string v2, "PatchManager"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const-string v5, "finish call real App.attach, app"

    aput-object v5, v3, v7

    .line 638
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v4

    invoke-static {v2, v1, v3}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 640
    invoke-direct {p0, v1, v0}, Lcom/taobao/sophix/a/c;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    return-void
.end method

.method private o()V
    .locals 5

    .line 646
    :try_start_0
    sget-object v0, Lcom/taobao/sophix/e/g;->b:Ljava/lang/Class;

    const-string v1, "mBoundApplication"

    .line 648
    invoke-static {v0, v1}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const-string v2, "currentActivityThread"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    .line 649
    invoke-static {v0, v2, v4}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 651
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "providers"

    invoke-static {v1, v2}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_0

    .line 653
    iget-object v1, p0, Lcom/taobao/sophix/a/c;->o:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 654
    invoke-interface {v0}, Ljava/util/List;->clear()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "removeProvidersTemporarily"

    .line 657
    invoke-direct {p0, v1, v0}, Lcom/taobao/sophix/a/c;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private p()V
    .locals 9

    const-string v0, "currentActivityThread"

    .line 664
    :try_start_0
    sget-object v1, Lcom/taobao/sophix/e/g;->b:Ljava/lang/Class;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    .line 666
    invoke-static {v1, v0, v3}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "mBoundApplication"

    .line 668
    invoke-static {v1, v4}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    new-array v6, v2, [Ljava/lang/Class;

    .line 669
    invoke-static {v1, v0, v6}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 671
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "providers"

    invoke-static {v4, v5}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_0

    .line 674
    iget-object v4, p0, Lcom/taobao/sophix/a/c;->o:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 675
    iget-object v4, p0, Lcom/taobao/sophix/a/c;->o:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    const-string v4, "installContentProviders"

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Class;

    .line 677
    const-class v7, Landroid/content/Context;

    aput-object v7, v6, v2

    const-class v7, Ljava/util/List;

    const/4 v8, 0x1

    aput-object v7, v6, v8

    invoke-static {v1, v4, v6}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v5, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/taobao/sophix/a/c;->i:Landroid/app/Application;

    aput-object v5, v4, v2

    aput-object v0, v4, v8

    .line 678
    invoke-virtual {v1, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "installProviders"

    .line 681
    invoke-direct {p0, v1, v0}, Lcom/taobao/sophix/a/c;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public a()Ljava/io/File;
    .locals 2

    .line 234
    iget-object v0, p0, Lcom/taobao/sophix/a/c;->b:Ljava/io/File;

    new-instance v1, Lcom/taobao/sophix/a/c$1;

    invoke-direct {v1, p0}, Lcom/taobao/sophix/a/c$1;-><init>(Lcom/taobao/sophix/a/c;)V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 240
    array-length v1, v0

    if-lez v1, :cond_0

    const/4 v1, 0x0

    .line 241
    aget-object v0, v0, v1

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public a(Lcom/taobao/sophix/c/a;)V
    .locals 0

    .line 758
    invoke-static {p1}, Lcom/taobao/sophix/c/b;->a(Lcom/taobao/sophix/c/a;)V

    return-void
.end method

.method public a(Ljava/lang/Class;)V
    .locals 0

    .line 717
    invoke-static {p1}, Lcom/taobao/sophix/b/a/a/b;->a(Ljava/lang/Class;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 10

    .line 138
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 139
    sget-object p1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v1, "SP_SOPHIX_DIR_STATE"

    const/4 v2, 0x0

    invoke-static {p1, v1, v2}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/taobao/sophix/a/c;->a:I

    .line 140
    sget-object p1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-static {p1}, Lcom/taobao/sophix/e/f;->a(Landroid/app/Application;)Z

    move-result p1

    const/4 v3, 0x3

    const/4 v4, 0x2

    if-eqz p1, :cond_0

    .line 141
    invoke-direct {p0, v4}, Lcom/taobao/sophix/a/c;->a(I)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 143
    iget v5, p0, Lcom/taobao/sophix/a/c;->a:I

    not-int v5, v5

    and-int/2addr v5, v3

    iput v5, p0, Lcom/taobao/sophix/a/c;->a:I

    .line 144
    sget-object v5, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    iget v6, p0, Lcom/taobao/sophix/a/c;->a:I

    invoke-static {v5, v1, v6}, Lcom/taobao/sophix/e/i;->b(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_0
    const/4 v1, 0x1

    .line 146
    invoke-direct {p0, v1}, Lcom/taobao/sophix/a/c;->a(I)Z

    move-result v5

    const-string v6, "libs_"

    const-string v7, "patch_"

    const-string v8, "libs"

    const-string v9, "patch"

    if-eqz v5, :cond_1

    .line 147
    invoke-static {v0, v7}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    iput-object v5, p0, Lcom/taobao/sophix/a/c;->b:Ljava/io/File;

    .line 148
    invoke-static {v0, v6}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    iput-object v5, p0, Lcom/taobao/sophix/a/c;->c:Ljava/io/File;

    .line 149
    invoke-static {v0, v9}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    iput-object v5, p0, Lcom/taobao/sophix/a/c;->d:Ljava/io/File;

    .line 150
    invoke-static {v0, v8}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/sophix/a/c;->e:Ljava/io/File;

    goto :goto_0

    .line 152
    :cond_1
    invoke-static {v0, v9}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    iput-object v5, p0, Lcom/taobao/sophix/a/c;->b:Ljava/io/File;

    .line 153
    invoke-static {v0, v8}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    iput-object v5, p0, Lcom/taobao/sophix/a/c;->c:Ljava/io/File;

    .line 154
    invoke-static {v0, v7}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    iput-object v5, p0, Lcom/taobao/sophix/a/c;->d:Ljava/io/File;

    .line 155
    invoke-static {v0, v6}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/sophix/a/c;->e:Ljava/io/File;

    :goto_0
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const-string v5, "patchDir"

    aput-object v5, v0, v2

    .line 157
    iget-object v5, p0, Lcom/taobao/sophix/a/c;->b:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const-string v1, "nativeLibDir"

    aput-object v1, v0, v4

    iget-object v1, p0, Lcom/taobao/sophix/a/c;->c:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    const-string v1, "PatchManager"

    const-string v3, "initPatchDir"

    invoke-static {v1, v3, v0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 158
    iget-object v0, p0, Lcom/taobao/sophix/a/c;->b:Ljava/io/File;

    sput-object v0, Lcom/taobao/sophix/b/b;->d:Ljava/io/File;

    .line 159
    iget-object v0, p0, Lcom/taobao/sophix/a/c;->c:Ljava/io/File;

    sput-object v0, Lcom/taobao/sophix/b/b;->e:Ljava/io/File;

    if-eqz p1, :cond_2

    .line 161
    iget-object p1, p0, Lcom/taobao/sophix/a/c;->d:Ljava/io/File;

    invoke-static {p1}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;)V

    .line 162
    iget-object p1, p0, Lcom/taobao/sophix/a/c;->e:Ljava/io/File;

    invoke-static {p1}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;)V

    .line 165
    :cond_2
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    if-lt p1, v0, :cond_3

    .line 167
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lcom/taobao/sophix/a/c;->b:Ljava/io/File;

    const-string v3, "oat"

    invoke-direct {p1, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 168
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_3

    new-array v0, v2, [Ljava/lang/Object;

    const-string v2, "oat dir exist, clean."

    .line 169
    invoke-static {v1, v2, v0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 170
    invoke-static {p1}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;)V

    :cond_3
    return-void
.end method

.method public a(Ljava/lang/String;I)V
    .locals 0

    .line 713
    invoke-static {p1, p2}, Lcom/taobao/sophix/e/j;->a(Ljava/lang/String;I)V

    return-void
.end method

.method public declared-synchronized a(Ljava/lang/String;Lcom/taobao/sophix/listener/PatchLoadStatusListener;)V
    .locals 5

    monitor-enter p0

    .line 101
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 105
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    if-eqz v0, :cond_6

    .line 108
    iget-object v0, p0, Lcom/taobao/sophix/a/c;->l:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "PatchManager"

    const-string v1, "init"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "appVersion"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object p1, v2, v3

    .line 109
    invoke-static {v0, v1, v2}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 110
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    instance-of v0, v0, Lcom/taobao/sophix/SophixApplication;

    if-eqz v0, :cond_0

    .line 111
    sput-boolean v3, Lcom/taobao/sophix/b/b;->f:Z

    goto :goto_0

    .line 112
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_1

    const-string p1, "PatchManager"

    const-string p2, "should use stable initialize when android version >= 9.0."

    new-array v0, v4, [Ljava/lang/Object;

    .line 113
    invoke-static {p1, p2, v0}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    monitor-exit p0

    return-void

    .line 116
    :cond_1
    :goto_0
    :try_start_1
    iput-object p1, p0, Lcom/taobao/sophix/a/c;->f:Ljava/lang/String;

    .line 117
    sget-object p1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-static {p1}, Lcom/taobao/sophix/e/f;->a(Landroid/app/Application;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/taobao/sophix/a/c;->j:Z

    .line 118
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-eq p1, v0, :cond_2

    const-string p1, "PatchManager"

    const-string v0, "init recommend to best call in main thread"

    new-array v1, v4, [Ljava/lang/Object;

    .line 119
    invoke-static {p1, v0, v1}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 122
    :cond_2
    invoke-direct {p0}, Lcom/taobao/sophix/a/c;->h()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-direct {p0}, Lcom/taobao/sophix/a/c;->i()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 123
    invoke-direct {p0, p2}, Lcom/taobao/sophix/a/c;->a(Lcom/taobao/sophix/listener/PatchLoadStatusListener;)V

    goto :goto_1

    :cond_3
    const-string p1, "PatchManager"

    const-string p2, "patch is not the newest, skip loading in sub-process"

    new-array v0, v4, [Ljava/lang/Object;

    .line 125
    invoke-static {p1, p2, v0}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 128
    :goto_1
    sget-boolean p1, Lcom/taobao/sophix/b/b;->f:Z

    if-eqz p1, :cond_4

    .line 129
    invoke-direct {p0}, Lcom/taobao/sophix/a/c;->o()V

    .line 130
    invoke-direct {p0}, Lcom/taobao/sophix/a/c;->n()V

    .line 133
    :cond_4
    iget-object p1, p0, Lcom/taobao/sophix/a/c;->l:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 135
    :cond_5
    monitor-exit p0

    return-void

    .line 106
    :cond_6
    :try_start_2
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "app is null"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 102
    :cond_7
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "app version is null"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized a(Ljava/lang/String;Lcom/taobao/sophix/listener/PatchLoadStatusListener;Lcom/taobao/sophix/c/c;)V
    .locals 19

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    monitor-enter p0

    :try_start_0
    const-string v4, "PatchManager"

    const-string v5, "addPatch"

    const/4 v6, 0x2

    new-array v7, v6, [Ljava/lang/Object;

    const-string v8, "src patch"

    const/4 v9, 0x0

    aput-object v8, v7, v9

    const/4 v8, 0x1

    aput-object v0, v7, v8

    .line 303
    invoke-static {v4, v5, v7}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 304
    iget-object v4, v1, Lcom/taobao/sophix/a/c;->l:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-nez v4, :cond_0

    const-string v0, "PatchManager"

    const-string v2, "addPatch"

    new-array v3, v8, [Ljava/lang/Object;

    const-string v4, "did not init before!!"

    aput-object v4, v3, v9

    .line 305
    invoke-static {v0, v2, v3}, Lcom/taobao/sophix/e/d;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 306
    monitor-exit p0

    return-void

    :cond_0
    const/4 v5, 0x0

    .line 312
    :try_start_1
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 313
    invoke-static/range {p1 .. p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v10, ".jar"

    invoke-virtual {v0, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 316
    invoke-static {}, Lcom/taobao/sophix/e/j;->a()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 320
    invoke-virtual/range {p0 .. p0}, Lcom/taobao/sophix/a/c;->a()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 321
    iget-object v10, v1, Lcom/taobao/sophix/a/c;->d:Ljava/io/File;

    goto :goto_1

    :cond_2
    iget-object v10, v1, Lcom/taobao/sophix/a/c;->b:Ljava/io/File;

    .line 322
    :goto_1
    invoke-static {v10}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;)V

    .line 323
    new-instance v11, Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v10, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catch Lcom/taobao/sophix/a/b; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 325
    :try_start_2
    invoke-static {v7, v11}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;Ljava/io/File;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lcom/taobao/sophix/a/b; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    const-string v7, "PatchManager"

    const-string v10, "addPatch"

    new-array v12, v6, [Ljava/lang/Object;

    const-string v13, "dest patch"

    aput-object v13, v12, v9

    .line 329
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    aput-object v13, v12, v8

    invoke-static {v7, v10, v12}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 330
    iget v7, v3, Lcom/taobao/sophix/c/c;->d:I

    invoke-static {v7}, Lcom/taobao/sophix/b/b;->a(I)V

    .line 332
    iget-object v7, v1, Lcom/taobao/sophix/a/c;->g:Ljava/lang/String;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_4

    const-string v7, "PatchManager"

    const-string v10, "addPatch"

    new-array v12, v8, [Ljava/lang/Object;

    const-string v13, "aes key is set, do decrypt..."

    aput-object v13, v12, v9

    .line 333
    invoke-static {v7, v10, v12}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 334
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 335
    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    iget-object v10, v1, Lcom/taobao/sophix/a/c;->g:Ljava/lang/String;

    invoke-static {v7, v10}, Lcom/taobao/sophix/e/a;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 336
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_3

    const-string v7, "PatchManager"

    const-string v10, "addPatch"

    new-array v14, v6, [Ljava/lang/Object;

    const-string v15, "finish local aes decrypt patch(ms)"

    aput-object v15, v14, v9

    .line 339
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    sub-long/2addr v15, v12

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    aput-object v12, v14, v8

    invoke-static {v7, v10, v14}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_2

    .line 337
    :cond_3
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v7, 0x48

    const-string v10, "aes decrypt fail"

    invoke-direct {v0, v7, v10}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw v0

    .line 342
    :cond_4
    :goto_2
    invoke-direct {v1, v11}, Lcom/taobao/sophix/a/c;->a(Ljava/io/File;)Ljava/util/jar/Attributes;

    move-result-object v7

    const-string v10, "Modified-So"

    .line 343
    invoke-virtual {v7, v10}, Ljava/util/jar/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 345
    new-instance v12, Ljava/util/zip/ZipFile;

    invoke-direct {v12, v11}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_3
    .catch Lcom/taobao/sophix/a/b; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 347
    :try_start_4
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_6

    .line 349
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    const-string v5, "PatchManager"

    const-string v15, "addPatch"

    new-array v4, v8, [Ljava/lang/Object;

    const-string v17, "start unzip lib file"

    aput-object v17, v4, v9

    .line 350
    invoke-static {v5, v15, v4}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    if-eqz v0, :cond_5

    .line 351
    iget-object v4, v1, Lcom/taobao/sophix/a/c;->e:Ljava/io/File;

    goto :goto_3

    :cond_5
    iget-object v4, v1, Lcom/taobao/sophix/a/c;->c:Ljava/io/File;

    .line 352
    :goto_3
    new-instance v5, Lcom/taobao/sophix/b/c;

    invoke-direct {v5}, Lcom/taobao/sophix/b/c;-><init>()V

    .line 353
    invoke-virtual {v5, v10, v12, v4}, Lcom/taobao/sophix/b/c;->a(Ljava/lang/String;Ljava/util/zip/ZipFile;Ljava/io/File;)V

    const-string v4, "PatchManager"

    const-string v5, "addPatch"

    new-array v10, v6, [Ljava/lang/Object;

    const-string v15, "finish unzip lib file(ms)"

    aput-object v15, v10, v9

    .line 354
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    sub-long v17, v17, v13

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    aput-object v13, v10, v8

    invoke-static {v4, v5, v10}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    const/4 v4, 0x1

    goto :goto_4

    :cond_6
    const/4 v4, 0x0

    :goto_4
    if-eqz v0, :cond_7

    .line 357
    invoke-direct/range {p0 .. p0}, Lcom/taobao/sophix/a/c;->g()V

    .line 359
    :cond_7
    invoke-direct {v1, v7}, Lcom/taobao/sophix/a/c;->a(Ljava/util/jar/Attributes;)Z

    move-result v5

    if-eqz v5, :cond_8

    iget-boolean v5, v1, Lcom/taobao/sophix/a/c;->n:Z

    if-nez v5, :cond_8

    .line 360
    invoke-static {}, Lcom/taobao/sophix/b/a/b/b;->a()Z

    move-result v5

    if-eqz v5, :cond_8

    const/4 v5, 0x1

    goto :goto_5

    :cond_8
    const/4 v5, 0x0

    .line 361
    :goto_5
    iget-boolean v10, v1, Lcom/taobao/sophix/a/c;->m:Z

    const/16 v13, 0xc

    if-nez v10, :cond_9

    if-eqz v0, :cond_9

    if-eqz v5, :cond_9

    const-string v0, "PatchManager"

    const-string v4, "addPatch is hotfix patch, but app exist old patch, please relaunch app"

    new-array v5, v9, [Ljava/lang/Object;

    .line 362
    invoke-static {v0, v4, v5}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    const-string v0, "relaunch app"

    .line 363
    iget v4, v3, Lcom/taobao/sophix/c/c;->d:I

    invoke-interface {v2, v9, v13, v0, v4}, Lcom/taobao/sophix/listener/PatchLoadStatusListener;->onLoad(IILjava/lang/String;I)V
    :try_end_4
    .catch Lcom/taobao/sophix/a/b; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 401
    :try_start_5
    invoke-static {v12}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 364
    monitor-exit p0

    return-void

    :cond_9
    :try_start_6
    const-string v5, "classes.dex"

    .line 366
    invoke-virtual {v12, v5}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v5

    if-eqz v5, :cond_a

    const/4 v5, 0x1

    goto :goto_6

    :cond_a
    const/4 v5, 0x0

    :goto_6
    const-string v10, "Has-Res"

    .line 368
    invoke-virtual {v7, v10}, Ljava/util/jar/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-nez v7, :cond_c

    const-string v7, "resources.arsc"

    .line 369
    invoke-virtual {v12, v7}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v7

    if-nez v7, :cond_c

    const-string v7, "assets"

    .line 370
    invoke-virtual {v12, v7}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v7

    if-eqz v7, :cond_b

    goto :goto_7

    :cond_b
    const/4 v7, 0x0

    goto :goto_8

    :cond_c
    :goto_7
    const/4 v7, 0x1

    :goto_8
    if-nez v5, :cond_e

    if-nez v4, :cond_d

    if-eqz v7, :cond_e

    if-eqz v0, :cond_e

    :cond_d
    const-string v0, "PatchManager"

    const-string v4, "addPatch only need to patch so lib, please relaunch app"

    new-array v5, v9, [Ljava/lang/Object;

    .line 373
    invoke-static {v0, v4, v5}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    const-string v0, "relaunch app"

    .line 374
    iget v4, v3, Lcom/taobao/sophix/c/c;->d:I

    invoke-interface {v2, v9, v13, v0, v4}, Lcom/taobao/sophix/listener/PatchLoadStatusListener;->onLoad(IILjava/lang/String;I)V
    :try_end_6
    .catch Lcom/taobao/sophix/a/b; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 401
    :try_start_7
    invoke-static {v12}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 375
    monitor-exit p0

    return-void

    .line 377
    :cond_e
    :try_start_8
    invoke-direct {v1, v11, v2, v3}, Lcom/taobao/sophix/a/c;->a(Ljava/io/File;Lcom/taobao/sophix/listener/PatchLoadStatusListener;Lcom/taobao/sophix/c/c;)V
    :try_end_8
    .catch Lcom/taobao/sophix/a/b; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 401
    :goto_9
    :try_start_9
    invoke-static {v12}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto/16 :goto_e

    :catchall_0
    move-exception v0

    goto :goto_a

    :catch_0
    move-exception v0

    goto :goto_b

    :catchall_1
    move-exception v0

    move-object v12, v5

    :goto_a
    move-object v5, v11

    goto :goto_c

    :catch_1
    move-exception v0

    move-object v12, v5

    :goto_b
    move-object v5, v11

    goto :goto_d

    :catch_2
    move-exception v0

    move-object v4, v0

    .line 327
    :try_start_a
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v7, 0x4a

    invoke-direct {v0, v7, v4}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v0
    :try_end_a
    .catch Lcom/taobao/sophix/a/b; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 317
    :cond_f
    :try_start_b
    new-instance v0, Lcom/taobao/sophix/a/b;

    const-string v4, "device is not support"

    const/4 v7, 0x4

    invoke-direct {v0, v7, v4}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw v0

    .line 314
    :cond_10
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v4, 0x14

    const-string v7, "patch is illegal"

    invoke-direct {v0, v4, v7}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw v0
    :try_end_b
    .catch Lcom/taobao/sophix/a/b; {:try_start_b .. :try_end_b} :catch_3
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    :catchall_2
    move-exception v0

    move-object v12, v5

    :goto_c
    if-eqz v5, :cond_11

    .line 391
    :try_start_c
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 393
    :cond_11
    invoke-virtual/range {p3 .. p3}, Lcom/taobao/sophix/c/c;->a()V

    const-string v4, "201"

    .line 394
    iput-object v4, v3, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    const/16 v4, 0x47

    .line 395
    iput v4, v3, Lcom/taobao/sophix/c/c;->i:I

    .line 396
    invoke-static/range {p3 .. p3}, Lcom/taobao/sophix/c/b;->a(Lcom/taobao/sophix/c/c;)V

    const-string v5, "PatchManager"

    const-string v6, "addPatch fail"

    new-array v7, v9, [Ljava/lang/Object;

    .line 398
    invoke-static {v5, v6, v0, v7}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    .line 399
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    iget v3, v3, Lcom/taobao/sophix/c/c;->d:I

    invoke-interface {v2, v9, v4, v0, v3}, Lcom/taobao/sophix/listener/PatchLoadStatusListener;->onLoad(IILjava/lang/String;I)V

    goto :goto_9

    :catch_3
    move-exception v0

    move-object v12, v5

    :goto_d
    if-eqz v5, :cond_12

    .line 380
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 382
    :cond_12
    invoke-virtual/range {p3 .. p3}, Lcom/taobao/sophix/c/c;->a()V

    const-string v4, "201"

    .line 383
    iput-object v4, v3, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    .line 384
    invoke-virtual {v0}, Lcom/taobao/sophix/a/b;->a()I

    move-result v4

    iput v4, v3, Lcom/taobao/sophix/c/c;->i:I

    .line 385
    invoke-static/range {p3 .. p3}, Lcom/taobao/sophix/c/b;->a(Lcom/taobao/sophix/c/c;)V

    const-string v4, "PatchManager"

    const-string v5, "addPatch fail"

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Object;

    const-string v10, "code"

    aput-object v10, v7, v9

    .line 387
    invoke-virtual {v0}, Lcom/taobao/sophix/a/b;->a()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v7, v8

    const-string v8, "msg"

    aput-object v8, v7, v6

    const/4 v6, 0x3

    invoke-virtual {v0}, Lcom/taobao/sophix/a/b;->getMessage()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v6

    invoke-static {v4, v5, v0, v7}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    .line 388
    invoke-virtual {v0}, Lcom/taobao/sophix/a/b;->a()I

    move-result v4

    invoke-virtual {v0}, Lcom/taobao/sophix/a/b;->getMessage()Ljava/lang/String;

    move-result-object v0

    iget v3, v3, Lcom/taobao/sophix/c/c;->d:I

    invoke-interface {v2, v9, v4, v0, v3}, Lcom/taobao/sophix/listener/PatchLoadStatusListener;->onLoad(IILjava/lang/String;I)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    goto/16 :goto_9

    .line 403
    :goto_e
    monitor-exit p0

    return-void

    :catchall_3
    move-exception v0

    .line 401
    :try_start_d
    invoke-static {v12}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V

    .line 402
    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    :catchall_4
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public a(Z)V
    .locals 0

    .line 705
    iput-boolean p1, p0, Lcom/taobao/sophix/a/c;->h:Z

    return-void
.end method

.method public b()V
    .locals 3

    .line 686
    sget-boolean v0, Lcom/taobao/sophix/b/b;->f:Z

    const/4 v1, 0x0

    const-string v2, "PatchManager"

    if-nez v0, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "do not call real App.onCreate"

    .line 687
    invoke-static {v2, v1, v0}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 691
    :cond_0
    iget-object v0, p0, Lcom/taobao/sophix/a/c;->i:Landroid/app/Application;

    if-eqz v0, :cond_1

    .line 692
    invoke-direct {p0}, Lcom/taobao/sophix/a/c;->m()V

    .line 693
    invoke-direct {p0}, Lcom/taobao/sophix/a/c;->p()V

    .line 694
    iget-object v0, p0, Lcom/taobao/sophix/a/c;->i:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->onCreate()V

    goto :goto_0

    :cond_1
    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "real application is null, fail to call onCreate"

    .line 696
    invoke-static {v2, v1, v0}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :goto_0
    return-void
.end method

.method public b(Ljava/lang/Class;)V
    .locals 0

    .line 762
    invoke-static {p1}, Lcom/taobao/sophix/b/a/a/b;->b(Ljava/lang/Class;)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 0

    .line 701
    iput-object p1, p0, Lcom/taobao/sophix/a/c;->g:Ljava/lang/String;

    return-void
.end method

.method public declared-synchronized b(Z)V
    .locals 6

    monitor-enter p0

    :try_start_0
    const-string v0, "PatchManager"

    const-string v1, "cleanPatches"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "positive"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 728
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    invoke-static {v0, v1, v2}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 729
    invoke-virtual {p0}, Lcom/taobao/sophix/a/c;->a()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 730
    new-instance v0, Lcom/taobao/sophix/c/c;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lcom/taobao/sophix/c/c;-><init>(I)V

    .line 731
    sget v1, Lcom/taobao/sophix/b/b;->a:I

    iput v1, v0, Lcom/taobao/sophix/c/c;->d:I

    if-eqz p1, :cond_0

    const-string p1, "300"

    goto :goto_0

    :cond_0
    const-string p1, "301"

    .line 732
    :goto_0
    iput-object p1, v0, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    .line 733
    invoke-static {v0}, Lcom/taobao/sophix/c/b;->a(Lcom/taobao/sophix/c/c;)V

    .line 736
    :cond_1
    iget-object p1, p0, Lcom/taobao/sophix/a/c;->b:Ljava/io/File;

    invoke-static {p1}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;)V

    .line 737
    iget-object p1, p0, Lcom/taobao/sophix/a/c;->c:Ljava/io/File;

    invoke-static {p1}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;)V

    .line 738
    sget-object p1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v0, "happ_ishotfix"

    invoke-static {p1, v0, v4}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p1

    .line 739
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v1, "SP_SOPHIX_DEVICE_ID"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 740
    sget-object v1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-static {v1}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;)V

    .line 741
    sget v1, Lcom/taobao/sophix/b/b;->a:I

    invoke-static {v1}, Lcom/taobao/sophix/b/b;->a(I)V

    .line 742
    sget-object v1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v2, "happ_version"

    iget-object v3, p0, Lcom/taobao/sophix/a/c;->f:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lcom/taobao/sophix/e/i;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 743
    sget-object v1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v2, "SP_SOPHIX_DEVICE_ID"

    invoke-static {v1, v2, v0}, Lcom/taobao/sophix/e/i;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 744
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v1, "happ_ishotfix"

    invoke-static {v0, v1, p1}, Lcom/taobao/sophix/e/i;->b(Landroid/content/Context;Ljava/lang/String;Z)V

    const-string p1, "PatchManager"

    const-string v0, "cleanPatches"

    new-array v1, v5, [Ljava/lang/Object;

    const-string v2, "finish clean"

    aput-object v2, v1, v4

    .line 745
    invoke-static {p1, v0, v1}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 746
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public c(Z)V
    .locals 0

    .line 773
    iput-boolean p1, p0, Lcom/taobao/sophix/a/c;->m:Z

    return-void
.end method

.method public c()Z
    .locals 1

    .line 709
    iget-boolean v0, p0, Lcom/taobao/sophix/a/c;->h:Z

    return v0
.end method

.method public d()Ljava/lang/Object;
    .locals 1

    .line 721
    iget-object v0, p0, Lcom/taobao/sophix/a/c;->k:Lcom/taobao/sophix/a/d;

    return-object v0
.end method

.method public d(Z)V
    .locals 0

    .line 780
    iput-boolean p1, p0, Lcom/taobao/sophix/a/c;->n:Z

    return-void
.end method

.method public e()V
    .locals 3

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "PatchManager"

    const-string v2, "killProcessSafely"

    .line 753
    invoke-static {v1, v2, v0}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 754
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

.method public f()V
    .locals 0

    .line 766
    invoke-static {}, Lcom/taobao/sophix/b/a/a/b;->a()V

    return-void
.end method
