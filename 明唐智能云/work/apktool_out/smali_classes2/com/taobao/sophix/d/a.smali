.class public Lcom/taobao/sophix/d/a;
.super Ljava/lang/Object;
.source "Sophix"

# interfaces
.implements Lcom/taobao/sophix/c/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/sophix/d/a$a;
    }
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile i:Z

.field private j:J

.field private k:Ljava/lang/String;

.field private l:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 68
    iput-boolean v0, p0, Lcom/taobao/sophix/d/a;->i:Z

    .line 71
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/taobao/sophix/d/a;->l:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/taobao/sophix/c/c;)Lcom/taobao/sophix/d/b/a;
    .locals 18

    move-object/from16 v1, p0

    const-string v2, "x-hotfix-hmac"

    const-string v3, "x-hotfix-cur-time"

    const-string v4, "x-hotfix-retcode"

    const-string v5, "getPatchRemote"

    const-string v6, "NetworkManager"

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 283
    :goto_0
    :try_start_0
    new-instance v15, Lcom/taobao/sophix/d/a/b;

    invoke-direct {v15}, Lcom/taobao/sophix/d/a/b;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    move-object/from16 v9, p1

    move-object/from16 v7, p2

    .line 284
    :try_start_1
    invoke-direct {v1, v15, v9, v7}, Lcom/taobao/sophix/d/a;->a(Lcom/taobao/sophix/d/a/c;Ljava/lang/String;Lcom/taobao/sophix/c/c;)V

    .line 285
    invoke-interface {v15}, Lcom/taobao/sophix/d/a/c;->a()V

    .line 286
    invoke-interface {v15}, Lcom/taobao/sophix/d/a/c;->b()I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    const/16 v11, 0xc8

    if-ne v0, v11, :cond_a

    .line 293
    :try_start_2
    invoke-interface {v15}, Lcom/taobao/sophix/d/a/c;->c()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 294
    invoke-interface {v0, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 295
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    invoke-interface {v11, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    if-eqz v11, :cond_3

    const/16 v16, 0x1f

    .line 298
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "query retCode:"

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12
    :try_end_2
    .catch Lcom/taobao/sophix/a/b; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    const/16 v13, 0x15

    const/16 v14, 0x16

    const-string v17, "no update"

    if-eq v11, v13, :cond_2

    if-eq v11, v14, :cond_1

    packed-switch v11, :pswitch_data_0

    packed-switch v11, :pswitch_data_1

    const/16 v14, 0x1f

    goto :goto_2

    :pswitch_0
    :try_start_3
    const-string v12, "clear patch"

    const/16 v14, 0x12

    goto :goto_2

    :pswitch_1
    const/16 v16, 0x11

    const/16 v14, 0x11

    goto :goto_2

    :goto_1
    :pswitch_2
    move-object/from16 v12, v17

    const/4 v14, 0x6

    goto :goto_2

    :pswitch_3
    const/16 v16, 0xf

    const/16 v14, 0xf

    goto :goto_2

    :pswitch_4
    const/16 v16, 0x10

    .line 309
    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_0

    .line 310
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 311
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_0

    iget-object v11, v1, Lcom/taobao/sophix/d/a;->k:Ljava/lang/String;

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_0

    const/4 v11, 0x4

    new-array v11, v11, [Ljava/lang/Object;

    const-string v13, "base date"

    aput-object v13, v11, v8

    .line 312
    iget-object v13, v1, Lcom/taobao/sophix/d/a;->k:Ljava/lang/String;

    const/4 v14, 0x1

    aput-object v13, v11, v14

    const-string v13, "correct date"

    const/4 v14, 0x2

    aput-object v13, v11, v14

    const/4 v13, 0x3

    aput-object v0, v11, v13

    invoke-static {v6, v5, v11}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 313
    iput-object v0, v1, Lcom/taobao/sophix/d/a;->k:Ljava/lang/String;

    :cond_0
    const/16 v14, 0x10

    goto :goto_2

    :cond_1
    const/4 v11, 0x1

    .line 332
    iput-boolean v11, v1, Lcom/taobao/sophix/d/a;->i:Z

    goto :goto_1

    .line 327
    :cond_2
    iput-boolean v8, v1, Lcom/taobao/sophix/d/a;->i:Z

    goto :goto_1

    .line 341
    :goto_2
    :pswitch_5
    new-instance v0, Lcom/taobao/sophix/a/b;

    invoke-direct {v0, v14, v12}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw v0
    :try_end_3
    .catch Lcom/taobao/sophix/a/b; {:try_start_3 .. :try_end_3} :catch_5
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    .line 349
    :cond_3
    :try_start_4
    invoke-interface {v15}, Lcom/taobao/sophix/d/a/c;->d()Ljava/io/InputStream;

    move-result-object v11
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 350
    :try_start_5
    new-instance v12, Ljava/io/BufferedInputStream;

    invoke-direct {v12, v11}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 351
    :try_start_6
    new-instance v13, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v13}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    const/16 v14, 0x2000

    :try_start_7
    new-array v14, v14, [B

    .line 354
    :goto_3
    invoke-virtual {v12, v14}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v8
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    move-object/from16 v17, v3

    const/4 v3, -0x1

    if-eq v8, v3, :cond_4

    const/4 v3, 0x0

    .line 355
    :try_start_8
    invoke-virtual {v13, v14, v3, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    move-object/from16 v3, v17

    goto :goto_3

    .line 357
    :cond_4
    new-instance v3, Ljava/lang/String;

    invoke-virtual {v13}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v8

    invoke-direct {v3, v8}, Ljava/lang/String;-><init>([B)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 361
    :try_start_9
    invoke-static {v11}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 362
    invoke-static {v12}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 363
    invoke-static {v13}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 366
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_9

    .line 370
    sget-boolean v8, Lcom/taobao/sophix/d/a/a;->c:Z

    if-eqz v8, :cond_7

    .line 371
    iget-object v8, v1, Lcom/taobao/sophix/d/a;->c:Ljava/lang/String;

    invoke-static {v3, v8}, Lcom/taobao/sophix/e/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v0, :cond_6

    .line 372
    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 373
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    const/4 v11, 0x0

    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 374
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_5

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_4

    .line 375
    :cond_5
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v3, 0x23

    const-string v8, "query broken"

    invoke-direct {v0, v3, v8}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_6
    const/4 v8, 0x1

    new-array v0, v8, [Ljava/lang/Object;

    const-string v8, "not found remote hmac"

    const/4 v11, 0x0

    aput-object v8, v0, v11

    .line 378
    invoke-static {v6, v5, v0}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_9
    .catch Lcom/taobao/sophix/a/b; {:try_start_9 .. :try_end_9} :catch_6
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 384
    :cond_7
    :goto_4
    :try_start_a
    new-instance v0, Lcom/taobao/sophix/d/b/a;

    invoke-direct {v0}, Lcom/taobao/sophix/d/b/a;-><init>()V

    .line 385
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "file_token"

    .line 386
    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/taobao/sophix/d/b/a;->c:Ljava/lang/String;

    const-string v3, "file_url"

    .line 387
    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/taobao/sophix/d/b/a;->a:Ljava/lang/String;

    const-string v3, "patch_version"

    .line 388
    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/taobao/sophix/d/b/a;->b:I

    const-string v3, "file_hmac"

    .line 389
    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/taobao/sophix/d/b/a;->d:Ljava/lang/String;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 393
    :try_start_b
    iget-object v3, v0, Lcom/taobao/sophix/d/b/a;->c:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_8

    iget-object v3, v0, Lcom/taobao/sophix/d/b/a;->a:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_b
    .catch Lcom/taobao/sophix/a/b; {:try_start_b .. :try_end_b} :catch_6
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    if-nez v3, :cond_8

    .line 413
    invoke-interface {v15}, Lcom/taobao/sophix/d/a/c;->e()V

    return-object v0

    .line 394
    :cond_8
    :try_start_c
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v3, 0x25

    const-string v8, "query lack token or url"

    invoke-direct {v0, v3, v8}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw v0

    .line 391
    :catchall_0
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v3, 0x24

    const-string v8, "query parse json fail"

    invoke-direct {v0, v3, v8}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw v0

    .line 367
    :cond_9
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v3, 0x22

    const-string v8, "no content"

    invoke-direct {v0, v3, v8}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw v0
    :try_end_c
    .catch Lcom/taobao/sophix/a/b; {:try_start_c .. :try_end_c} :catch_6
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    :catch_0
    move-exception v0

    goto :goto_9

    :catchall_1
    move-exception v0

    move-object/from16 v17, v3

    goto :goto_a

    :catch_1
    move-exception v0

    move-object/from16 v17, v3

    goto :goto_9

    :catchall_2
    move-exception v0

    move-object/from16 v17, v3

    goto :goto_6

    :catch_2
    move-exception v0

    move-object/from16 v17, v3

    goto :goto_8

    :catchall_3
    move-exception v0

    move-object/from16 v17, v3

    goto :goto_5

    :catch_3
    move-exception v0

    move-object/from16 v17, v3

    goto :goto_7

    :catchall_4
    move-exception v0

    move-object/from16 v17, v3

    const/4 v11, 0x0

    :goto_5
    const/4 v12, 0x0

    :goto_6
    const/4 v13, 0x0

    goto :goto_a

    :catch_4
    move-exception v0

    move-object/from16 v17, v3

    const/4 v11, 0x0

    :goto_7
    const/4 v12, 0x0

    :goto_8
    const/4 v13, 0x0

    .line 359
    :goto_9
    :try_start_d
    new-instance v3, Lcom/taobao/sophix/a/b;

    const/16 v8, 0x21

    invoke-direct {v3, v8, v0}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v3
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    :catchall_5
    move-exception v0

    .line 361
    :goto_a
    :try_start_e
    invoke-static {v11}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 362
    invoke-static {v12}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 363
    invoke-static {v13}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 364
    throw v0

    :catchall_6
    move-exception v0

    goto :goto_e

    :catch_5
    move-exception v0

    move-object/from16 v17, v3

    :goto_b
    move-object v9, v15

    goto :goto_d

    :cond_a
    move-object/from16 v17, v3

    .line 291
    new-instance v3, Lcom/taobao/sophix/a/b;

    const-string v8, "query fail as response code"

    invoke-direct {v3, v0, v8}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw v3
    :try_end_e
    .catch Lcom/taobao/sophix/a/b; {:try_start_e .. :try_end_e} :catch_6
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    :catch_6
    move-exception v0

    goto :goto_b

    :catchall_7
    move-exception v0

    move-object/from16 v17, v3

    move-object v9, v15

    goto :goto_c

    :catchall_8
    move-exception v0

    move-object/from16 v7, p2

    move-object/from16 v17, v3

    .line 288
    :goto_c
    :try_start_f
    new-instance v3, Lcom/taobao/sophix/a/b;

    const/16 v8, 0x20

    invoke-direct {v3, v8, v0}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v3
    :try_end_f
    .catch Lcom/taobao/sophix/a/b; {:try_start_f .. :try_end_f} :catch_7
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    :catchall_9
    move-exception v0

    move-object v15, v9

    goto :goto_e

    :catch_7
    move-exception v0

    :goto_d
    const/4 v3, 0x1

    add-int/2addr v10, v3

    const/4 v3, 0x2

    if-gt v10, v3, :cond_d

    .line 401
    :try_start_10
    invoke-virtual {v0}, Lcom/taobao/sophix/a/b;->a()I

    move-result v3

    const/4 v8, 0x6

    if-eq v3, v8, :cond_c

    .line 402
    invoke-virtual {v0}, Lcom/taobao/sophix/a/b;->a()I

    move-result v3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    const/16 v8, 0x12

    if-eq v3, v8, :cond_c

    const-wide/16 v11, 0x1f4

    .line 406
    :try_start_11
    invoke-static {v11, v12}, Ljava/lang/Thread;->sleep(J)V
    :try_end_11
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_11} :catch_8
    .catchall {:try_start_11 .. :try_end_11} :catchall_9

    :catch_8
    const/4 v3, 0x2

    :try_start_12
    new-array v0, v3, [Ljava/lang/Object;

    const-string v3, "retry num"

    const/4 v8, 0x0

    aput-object v3, v0, v8

    .line 409
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v11, 0x1

    aput-object v3, v0, v11

    invoke-static {v6, v5, v0}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    if-eqz v9, :cond_b

    .line 413
    invoke-interface {v9}, Lcom/taobao/sophix/d/a/c;->e()V

    :cond_b
    move-object/from16 v3, v17

    goto/16 :goto_0

    .line 403
    :cond_c
    :try_start_13
    throw v0

    .line 399
    :cond_d
    throw v0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_9

    :goto_e
    if-eqz v15, :cond_e

    .line 413
    invoke-interface {v15}, Lcom/taobao/sophix/d/a/c;->e()V

    .line 415
    :cond_e
    throw v0

    :pswitch_data_0
    .packed-switch -0x66
        :pswitch_4
        :pswitch_3
        :pswitch_5
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xa
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private a(Lcom/taobao/sophix/d/b/a;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x0

    .line 484
    :try_start_0
    new-instance v1, Lcom/taobao/sophix/d/a/b;

    invoke-direct {v1}, Lcom/taobao/sophix/d/a/b;-><init>()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 485
    :try_start_1
    iget-object v2, p1, Lcom/taobao/sophix/d/b/a;->a:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/taobao/sophix/d/a/c;->a(Ljava/lang/String;)V

    .line 486
    invoke-interface {v1}, Lcom/taobao/sophix/d/a/c;->a()V

    .line 487
    invoke-interface {v1}, Lcom/taobao/sophix/d/a/c;->b()I

    move-result v2
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_4

    .line 494
    :try_start_2
    new-instance v2, Ljava/io/File;

    iget-object v3, p1, Lcom/taobao/sophix/d/b/a;->a:Ljava/lang/String;

    iget v4, p1, Lcom/taobao/sophix/d/b/a;->b:I

    invoke-direct {p0, v3, v4}, Lcom/taobao/sophix/d/a;->a(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 499
    :try_start_3
    invoke-interface {v1}, Lcom/taobao/sophix/d/a/c;->d()Ljava/io/InputStream;

    move-result-object p2
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 500
    :try_start_4
    new-instance v3, Ljava/io/BufferedInputStream;

    invoke-direct {v3, p2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 501
    :try_start_5
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 502
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 504
    :cond_0
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    const/16 v0, 0x2000

    :try_start_6
    new-array v0, v0, [B

    .line 507
    :goto_0
    invoke-virtual {v3, v0}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_1

    const/4 v6, 0x0

    .line 508
    invoke-virtual {v4, v0, v6, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_0

    .line 513
    :cond_1
    :try_start_7
    invoke-static {p2}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 514
    invoke-static {v3}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 515
    invoke-static {v4}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 517
    sget-boolean p2, Lcom/taobao/sophix/d/a/a;->c:Z

    if-eqz p2, :cond_3

    .line 518
    iget-object p2, p0, Lcom/taobao/sophix/d/a;->c:Ljava/lang/String;

    invoke-static {v2, p2}, Lcom/taobao/sophix/e/c;->a(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 519
    iget-object p1, p1, Lcom/taobao/sophix/d/b/a;->d:Ljava/lang/String;

    .line 520
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    .line 521
    :cond_2
    new-instance p1, Lcom/taobao/sophix/a/b;

    const/16 p2, 0xa

    const-string v0, "download broken"

    invoke-direct {p1, p2, v0}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw p1

    .line 524
    :cond_3
    :goto_1
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 527
    invoke-interface {v1}, Lcom/taobao/sophix/d/a/c;->e()V

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_3

    :catchall_1
    move-exception p1

    move-object v4, v0

    goto :goto_2

    :catch_1
    move-exception p1

    move-object v4, v0

    goto :goto_3

    :catchall_2
    move-exception p1

    move-object v3, v0

    move-object v4, v3

    :goto_2
    move-object v0, p2

    goto :goto_5

    :catch_2
    move-exception p1

    move-object v3, v0

    move-object v4, v3

    :goto_3
    move-object v0, p2

    goto :goto_4

    :catchall_3
    move-exception p1

    move-object v3, v0

    move-object v4, v3

    goto :goto_5

    :catch_3
    move-exception p1

    move-object v3, v0

    move-object v4, v3

    .line 511
    :goto_4
    :try_start_8
    new-instance p2, Lcom/taobao/sophix/a/b;

    const/16 v2, 0x34

    invoke-direct {p2, v2, p1}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw p2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception p1

    .line 513
    :goto_5
    :try_start_9
    invoke-static {v0}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 514
    invoke-static {v3}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 515
    invoke-static {v4}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 516
    throw p1

    .line 492
    :cond_4
    new-instance p1, Lcom/taobao/sophix/a/b;

    const-string p2, "download fail as response code"

    invoke-direct {p1, v2, p2}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    :catchall_5
    move-exception p1

    move-object v0, v1

    goto :goto_7

    :catch_4
    move-exception p1

    move-object v0, v1

    goto :goto_6

    :catchall_6
    move-exception p1

    goto :goto_7

    :catch_5
    move-exception p1

    .line 489
    :goto_6
    :try_start_a
    new-instance p2, Lcom/taobao/sophix/a/b;

    const/16 v1, 0x33

    invoke-direct {p2, v1, p1}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw p2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    :goto_7
    if-eqz v0, :cond_5

    .line 527
    invoke-interface {v0}, Lcom/taobao/sophix/d/a/c;->e()V

    .line 529
    :cond_5
    throw p1
.end method

.method private a(Ljava/lang/String;I)Ljava/lang/String;
    .locals 5

    const-string v0, "/"

    .line 533
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 534
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\\."

    .line 535
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const-string v2, "_"

    if-eqz v0, :cond_0

    .line 537
    array-length v3, v0

    const/4 v4, 0x2

    if-lt v3, v4, :cond_0

    .line 538
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    aget-object v3, v0, v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p2, v0, v1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 540
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ".patch"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method static synthetic a(Lcom/taobao/sophix/d/a;)Ljava/util/List;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/taobao/sophix/d/a;->h:Ljava/util/List;

    return-object p0
.end method

.method private a()V
    .locals 7

    const-string v0, "NetworkManager"

    const/4 v1, 0x0

    .line 208
    :try_start_0
    sget-object v2, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v2}, Landroid/app/Application;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    const-string v3, "com.ta.utdid2.device.UTDevice"

    .line 209
    invoke-virtual {v2, v3}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getUtdid"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/content/Context;

    aput-object v6, v5, v1

    .line 210
    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    sget-object v5, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    .line 211
    invoke-virtual {v5}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    .line 208
    invoke-static {v2, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 216
    iget-object v3, p0, Lcom/taobao/sophix/d/a;->f:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 217
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 218
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "device id changed! "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/taobao/sophix/d/a;->f:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v1}, Lcom/taobao/sophix/e/d;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_0

    .line 221
    :cond_0
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v1, "SP_SOPHIX_DEVICE_ID"

    invoke-static {v0, v1, v2}, Lcom/taobao/sophix/e/i;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    iput-object v2, p0, Lcom/taobao/sophix/d/a;->f:Ljava/lang/String;

    :cond_1
    :goto_0
    return-void

    :catchall_0
    move-exception v2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v3, "initDeviceId"

    .line 213
    invoke-static {v0, v3, v2, v1}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    .line 214
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "fail to include utdid"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private a(Lcom/taobao/sophix/d/a/c;Ljava/lang/String;Lcom/taobao/sophix/c/c;)V
    .locals 11

    .line 427
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "3.2.15"

    const-string v2, "x-hotfix-sdk-version"

    const-string v3, "android"

    const-string v4, "x-hotfix-os"

    const/4 v5, 0x2

    const-string v6, "openConnection"

    const/4 v7, 0x1

    const/4 v8, 0x0

    const-string v9, "NetworkManager"

    if-nez v0, :cond_0

    new-array p3, v5, [Ljava/lang/Object;

    const-string v0, "cdn reqUrl"

    aput-object v0, p3, v8

    aput-object p2, p3, v7

    .line 428
    invoke-static {v9, v6, p3}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 429
    invoke-interface {p1, p2}, Lcom/taobao/sophix/d/a/c;->a(Ljava/lang/String;)V

    .line 430
    invoke-interface {p1, v4, v3}, Lcom/taobao/sophix/d/a/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    invoke-interface {p1, v2, v1}, Lcom/taobao/sophix/d/a/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 434
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 435
    iget-object v0, p3, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "/u/"

    .line 436
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/taobao/sophix/d/a;->b:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/taobao/sophix/d/a;->f:Ljava/lang/String;

    .line 437
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    const-string v0, "/r/"

    .line 439
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/taobao/sophix/d/a;->b:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/taobao/sophix/d/a;->f:Ljava/lang/String;

    .line 440
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 441
    iget-object v0, p3, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 443
    :goto_0
    iget-object v0, p0, Lcom/taobao/sophix/d/a;->a:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p3, Lcom/taobao/sophix/c/c;->d:I

    .line 444
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 446
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v10, Lcom/taobao/sophix/d/a/a;->b:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v10, Lcom/taobao/sophix/d/a/a;->a:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v5, v5, [Ljava/lang/Object;

    const-string v10, "auth reqUrl"

    aput-object v10, v5, v8

    aput-object v0, v5, v7

    .line 447
    invoke-static {v9, v6, v5}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 448
    invoke-interface {p1, v0}, Lcom/taobao/sophix/d/a/c;->a(Ljava/lang/String;)V

    .line 450
    invoke-interface {p1, v4, v3}, Lcom/taobao/sophix/d/a/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 451
    invoke-interface {p1, v2, v1}, Lcom/taobao/sophix/d/a/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 452
    iget-object v0, p0, Lcom/taobao/sophix/d/a;->e:Ljava/lang/String;

    const-string v1, "x-hotfix-info"

    invoke-interface {p1, v1, v0}, Lcom/taobao/sophix/d/a/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 453
    iget-object v0, p0, Lcom/taobao/sophix/d/a;->k:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 454
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-string v2, "yyyyMMdd"

    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 455
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/sophix/d/a;->k:Ljava/lang/String;

    .line 458
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/taobao/sophix/d/a;->k:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/taobao/sophix/d/a;->c:Ljava/lang/String;

    invoke-static {p2, v0}, Lcom/taobao/sophix/e/c;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "x-hotfix-token"

    .line 459
    invoke-interface {p1, v0, p2}, Lcom/taobao/sophix/d/a/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 462
    iget-object p2, p3, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 463
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "cdate="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/taobao/sophix/d/a;->k:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 465
    :cond_3
    invoke-virtual {p3}, Lcom/taobao/sophix/c/c;->b()Ljava/lang/String;

    move-result-object p2

    .line 466
    iget v0, p3, Lcom/taobao/sophix/c/c;->i:I

    const/16 v1, -0x270f

    if-eq v0, v1, :cond_4

    .line 467
    iget v0, p3, Lcom/taobao/sophix/c/c;->i:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "x-hotfix-error"

    invoke-interface {p1, v1, v0}, Lcom/taobao/sophix/d/a/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 470
    :cond_4
    :goto_1
    iget-object p3, p3, Lcom/taobao/sophix/c/c;->a:Ljava/lang/String;

    const-string v0, "x-hotfix-request-id"

    invoke-interface {p1, v0, p3}, Lcom/taobao/sophix/d/a/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string p3, "x-hotfix-ext"

    .line 471
    invoke-interface {p1, p3, p2}, Lcom/taobao/sophix/d/a/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    const-string p2, "x-hotfix-env"

    .line 473
    new-instance p3, Lcom/taobao/sophix/d/a$a;

    const/4 v0, 0x0

    invoke-direct {p3, p0, v0}, Lcom/taobao/sophix/d/a$a;-><init>(Lcom/taobao/sophix/d/a;Lcom/taobao/sophix/d/a$1;)V

    invoke-virtual {p3}, Lcom/taobao/sophix/d/a$a;->a()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lcom/taobao/sophix/d/a/c;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 475
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-array p3, v7, [Ljava/lang/Object;

    aput-object p1, p3, v8

    invoke-static {v9, p2, p3}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :goto_2
    return-void
.end method

.method static synthetic a(Lcom/taobao/sophix/d/a;Lcom/taobao/sophix/d/a/c;Ljava/lang/String;Lcom/taobao/sophix/c/c;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2, p3}, Lcom/taobao/sophix/d/a;->a(Lcom/taobao/sophix/d/a/c;Ljava/lang/String;Lcom/taobao/sophix/c/c;)V

    return-void
.end method

.method private b()V
    .locals 4

    .line 227
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "osversion"

    .line 228
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ","

    .line 229
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "manufacturer"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "brand"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "model"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 232
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "os"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "android"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 233
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/sophix/d/a;->e:Ljava/lang/String;

    .line 234
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v1, "SP_SOPHIX_DEVICE_ID"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/sophix/d/a;->f:Ljava/lang/String;

    return-void
.end method

.method private c()V
    .locals 6

    const/4 v0, 0x0

    .line 547
    :try_start_0
    sget-object v1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const-string v2, "com.ta.utdid2.device.SophixInvoker"

    .line 548
    invoke-virtual {v1, v2}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "invokeAlicloudReport"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/app/Application;

    aput-object v5, v4, v0

    .line 549
    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    sget-object v4, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    aput-object v4, v3, v0

    .line 550
    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "NetworkManager"

    const-string v3, "reportDailyActive fail to invoke ams reporter"

    .line 552
    invoke-static {v2, v3, v1, v0}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    .line 553
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "may not keep com.ta.utdid2.device"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public declared-synchronized a(Ljava/lang/String;Lcom/taobao/sophix/c/c;Lcom/taobao/sophix/listener/PatchLoadStatusListener;)Ljava/lang/String;
    .locals 11

    monitor-enter p0

    .line 114
    :try_start_0
    iget-object v0, p0, Lcom/taobao/sophix/d/a;->l:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    const-string p1, "NetworkManager"

    const-string p2, "query fail as not init"

    new-array p3, v2, [Ljava/lang/Object;

    .line 115
    invoke-static {p1, p2, p3}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 116
    monitor-exit p0

    return-object v1

    .line 118
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/taobao/sophix/d/a;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "NetworkManager"

    const-string p2, "query fail as appId is empty"

    new-array p3, v2, [Ljava/lang/Object;

    .line 119
    invoke-static {p1, p2, p3}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 120
    monitor-exit p0

    return-object v1

    .line 122
    :cond_1
    :try_start_2
    sget-boolean v0, Lcom/taobao/sophix/d/a/a;->c:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/taobao/sophix/d/a;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/taobao/sophix/d/a;->d:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    const-string p1, "NetworkManager"

    const-string p2, "query fail as appSecret/rsaSecret is empty"

    new-array p3, v2, [Ljava/lang/Object;

    .line 123
    invoke-static {p1, p2, p3}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 124
    monitor-exit p0

    return-object v1

    .line 127
    :cond_3
    :try_start_3
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    if-nez p2, :cond_4

    const-string p1, "NetworkManager"

    const-string p2, "query fail as param is empty"

    new-array p3, v2, [Ljava/lang/Object;

    .line 128
    invoke-static {p1, p2, p3}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 129
    monitor-exit p0

    return-object v1

    .line 131
    :cond_4
    :try_start_4
    invoke-direct {p0}, Lcom/taobao/sophix/d/a;->a()V

    .line 132
    iget-object v0, p0, Lcom/taobao/sophix/d/a;->f:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p1, "NetworkManager"

    const-string p2, "query fail as can\'t get device id"

    new-array p3, v2, [Ljava/lang/Object;

    .line 133
    invoke-static {p1, p2, p3}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 134
    monitor-exit p0

    return-object v1

    .line 136
    :cond_5
    :try_start_5
    iget-wide v3, p0, Lcom/taobao/sophix/d/a;->j:J

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-eqz v0, :cond_6

    .line 137
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/taobao/sophix/d/a;->j:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0xbb8

    cmp-long v0, v3, v5

    if-gtz v0, :cond_6

    const-string p1, "NetworkManager"

    const-string p2, "query fail as two consecutive query should not short than 3s"

    new-array p3, v2, [Ljava/lang/Object;

    .line 138
    invoke-static {p1, p2, p3}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 139
    monitor-exit p0

    return-object v1

    .line 143
    :cond_6
    :try_start_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/taobao/sophix/d/a;->j:J

    .line 145
    sget-boolean v0, Lcom/taobao/sophix/d/a/a;->c:Z

    if-eqz v0, :cond_7

    .line 146
    invoke-direct {p0}, Lcom/taobao/sophix/d/a;->c()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :cond_7
    const/4 v0, 0x2

    const/4 v3, 0x1

    :try_start_7
    const-string v4, "NetworkManager"

    const-string v5, "query start"

    new-array v6, v2, [Ljava/lang/Object;

    .line 150
    invoke-static {v4, v5, v6}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 151
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 152
    invoke-direct {p0, p1, p2}, Lcom/taobao/sophix/d/a;->a(Ljava/lang/String;Lcom/taobao/sophix/c/c;)Lcom/taobao/sophix/d/b/a;

    move-result-object p1

    const-string v6, "NetworkManager"

    const-string v7, "query"

    new-array v8, v0, [Ljava/lang/Object;

    const-string v9, "get remote patch"

    aput-object v9, v8, v2

    aput-object p1, v8, v3

    .line 153
    invoke-static {v6, v7, v8}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 154
    iget v6, p2, Lcom/taobao/sophix/c/c;->d:I

    const/4 v7, -0x1

    if-eq v6, v7, :cond_9

    iget v6, p1, Lcom/taobao/sophix/d/b/a;->b:I

    iget v8, p2, Lcom/taobao/sophix/c/c;->d:I

    if-le v6, v8, :cond_8

    goto :goto_0

    .line 155
    :cond_8
    new-instance p1, Lcom/taobao/sophix/a/b;

    const/4 v4, 0x7

    const-string v5, "patch version is smaller than current"

    invoke-direct {p1, v4, v5}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw p1

    .line 157
    :cond_9
    :goto_0
    iget v6, p2, Lcom/taobao/sophix/c/c;->d:I

    if-eq v6, v7, :cond_a

    .line 158
    iget v6, p1, Lcom/taobao/sophix/d/b/a;->b:I

    iput v6, p2, Lcom/taobao/sophix/c/c;->d:I

    .line 161
    :cond_a
    new-instance v6, Ljava/io/File;

    iget-object v7, p0, Lcom/taobao/sophix/d/a;->g:Ljava/lang/String;

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    .line 162
    invoke-direct {p0, p1, v6}, Lcom/taobao/sophix/d/a;->a(Lcom/taobao/sophix/d/b/a;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "NetworkManager"

    const-string v8, "query"

    new-array v9, v0, [Ljava/lang/Object;

    const-string v10, "local server decrypt patch"

    aput-object v10, v9, v2

    aput-object v6, v9, v3

    .line 164
    invoke-static {v7, v8, v9}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 165
    iget-object v7, p0, Lcom/taobao/sophix/d/a;->g:Ljava/lang/String;

    iget-object v8, p1, Lcom/taobao/sophix/d/b/a;->c:Ljava/lang/String;

    iget-object v9, p0, Lcom/taobao/sophix/d/a;->d:Ljava/lang/String;

    invoke-static {v6, v7, v8, v9}, Lcom/taobao/sophix/e/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 166
    new-instance v6, Ljava/io/File;

    iget-object v7, p0, Lcom/taobao/sophix/d/a;->g:Ljava/lang/String;

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_c

    const-string v6, "NetworkManager"

    const-string v7, "query"

    new-array v8, v3, [Ljava/lang/Object;

    const-string v9, "download success"

    aput-object v9, v8, v2

    .line 170
    invoke-static {v6, v7, v8}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    const/16 v6, 0x9

    const-string v7, "download success"

    .line 171
    iget p1, p1, Lcom/taobao/sophix/d/b/a;->b:I

    invoke-interface {p3, v2, v6, v7, p1}, Lcom/taobao/sophix/listener/PatchLoadStatusListener;->onLoad(IILjava/lang/String;I)V

    .line 172
    sget-object p1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v6, "hpatch_clear"

    invoke-static {p1, v6, v2}, Lcom/taobao/sophix/e/i;->b(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 174
    new-instance p1, Ljava/io/File;

    iget-object v6, p0, Lcom/taobao/sophix/d/a;->g:Ljava/lang/String;

    invoke-direct {p1, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string v6, "100"

    .line 175
    iput-object v6, p2, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    .line 176
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v6

    iput-wide v6, p2, Lcom/taobao/sophix/c/c;->g:J

    .line 177
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v4

    iput-wide v6, p2, Lcom/taobao/sophix/c/c;->e:J

    .line 178
    invoke-virtual {p0, p2}, Lcom/taobao/sophix/d/a;->a(Lcom/taobao/sophix/c/c;)V

    .line 180
    new-instance p1, Ljava/io/File;

    iget-object v4, p0, Lcom/taobao/sophix/d/a;->g:Ljava/lang/String;

    invoke-direct {p1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object v1, p0, Lcom/taobao/sophix/d/a;->g:Ljava/lang/String;
    :try_end_7
    .catch Lcom/taobao/sophix/a/b; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :cond_b
    monitor-exit p0

    return-object v1

    .line 167
    :cond_c
    :try_start_8
    new-instance p1, Lcom/taobao/sophix/a/b;

    const/16 v4, 0xb

    const-string v5, "server decrypt fail"

    invoke-direct {p1, v4, v5}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw p1
    :try_end_8
    .catch Lcom/taobao/sophix/a/b; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :catchall_0
    move-exception p1

    .line 197
    :try_start_9
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    iget v0, p2, Lcom/taobao/sophix/c/c;->d:I

    const/16 v3, 0x1f

    invoke-interface {p3, v2, v3, p1, v0}, Lcom/taobao/sophix/listener/PatchLoadStatusListener;->onLoad(IILjava/lang/String;I)V

    const-string p1, "101"

    .line 198
    iput-object p1, p2, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    .line 199
    iput v3, p2, Lcom/taobao/sophix/c/c;->i:I

    .line 200
    invoke-virtual {p0, p2}, Lcom/taobao/sophix/d/a;->a(Lcom/taobao/sophix/c/c;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 201
    monitor-exit p0

    return-object v1

    :catch_0
    move-exception p1

    .line 182
    :try_start_a
    invoke-virtual {p1}, Lcom/taobao/sophix/a/b;->a()I

    move-result v4

    invoke-virtual {p1}, Lcom/taobao/sophix/a/b;->getMessage()Ljava/lang/String;

    move-result-object v5

    iget v6, p2, Lcom/taobao/sophix/c/c;->d:I

    invoke-interface {p3, v2, v4, v5, v6}, Lcom/taobao/sophix/listener/PatchLoadStatusListener;->onLoad(IILjava/lang/String;I)V

    .line 183
    invoke-virtual {p1}, Lcom/taobao/sophix/a/b;->a()I

    move-result p3

    const/4 v4, 0x6

    if-ne p3, v4, :cond_d

    const-string p2, "NetworkManager"

    const-string p3, "query"

    new-array v0, v3, [Ljava/lang/Object;

    .line 184
    invoke-virtual {p1}, Lcom/taobao/sophix/a/b;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    invoke-static {p2, p3, v0}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_1

    .line 185
    :cond_d
    invoke-virtual {p1}, Lcom/taobao/sophix/a/b;->a()I

    move-result p3

    const/16 v4, 0x12

    if-ne p3, v4, :cond_e

    const-string p2, "NetworkManager"

    const-string p3, "query"

    new-array v0, v3, [Ljava/lang/Object;

    .line 186
    invoke-virtual {p1}, Lcom/taobao/sophix/a/b;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    invoke-static {p2, p3, v0}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 187
    sget-object p1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string p2, "hpatch_clear"

    invoke-static {p1, p2, v3}, Lcom/taobao/sophix/e/i;->b(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_1

    :cond_e
    const-string p3, "NetworkManager"

    const-string v4, "query fail"

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    const-string v6, "code"

    aput-object v6, v5, v2

    .line 189
    invoke-virtual {p1}, Lcom/taobao/sophix/a/b;->a()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v5, v3

    const-string v2, "msg"

    aput-object v2, v5, v0

    const/4 v0, 0x3

    invoke-virtual {p1}, Lcom/taobao/sophix/a/b;->getMessage()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v0

    invoke-static {p3, v4, p1, v5}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    const-string p3, "101"

    .line 191
    iput-object p3, p2, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    .line 192
    invoke-virtual {p1}, Lcom/taobao/sophix/a/b;->a()I

    move-result p1

    iput p1, p2, Lcom/taobao/sophix/c/c;->i:I

    .line 193
    invoke-virtual {p0, p2}, Lcom/taobao/sophix/d/a;->a(Lcom/taobao/sophix/c/c;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 195
    :goto_1
    monitor-exit p0

    return-object v1

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public a(Lcom/taobao/sophix/c/c;)V
    .locals 6

    .line 239
    iget-object v0, p0, Lcom/taobao/sophix/d/a;->l:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v3, "commit"

    const-string v4, "NetworkManager"

    .line 242
    invoke-static {v4, v3, v1}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 243
    iget-boolean v1, p0, Lcom/taobao/sophix/d/a;->i:Z

    if-eqz v1, :cond_5

    sget-object v1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-static {v1}, Lcom/taobao/sophix/e/f;->a(Landroid/app/Application;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    if-eqz p1, :cond_5

    .line 246
    iget-object v1, p1, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    iget v1, p1, Lcom/taobao/sophix/c/c;->d:I

    const/4 v5, -0x1

    if-ne v1, v5, :cond_2

    goto :goto_1

    .line 249
    :cond_2
    iget-object v1, p0, Lcom/taobao/sophix/d/a;->f:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    new-array p1, v0, [Ljava/lang/Object;

    const-string v0, "device id is empty"

    aput-object v0, p1, v2

    .line 250
    invoke-static {v4, v3, p1}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 253
    :cond_3
    new-instance v0, Lcom/taobao/sophix/c/c;

    invoke-direct {v0, p1}, Lcom/taobao/sophix/c/c;-><init>(Lcom/taobao/sophix/c/c;)V

    .line 255
    iget-object p1, v0, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    const-string v1, "301"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const-wide/16 v1, 0x0

    goto :goto_0

    :cond_4
    const-wide/16 v1, 0xbb8

    .line 260
    :goto_0
    new-instance p1, Lcom/taobao/sophix/d/a$1;

    invoke-direct {p1, p0, v0}, Lcom/taobao/sophix/d/a$1;-><init>(Lcom/taobao/sophix/d/a;Lcom/taobao/sophix/c/c;)V

    invoke-static {p1, v1, v2}, Lcom/taobao/sophix/e/k;->a(Ljava/lang/Runnable;J)V

    :cond_5
    :goto_1
    return-void
.end method

.method public declared-synchronized a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    monitor-enter p0

    .line 74
    :try_start_0
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 78
    iget-object v0, p0, Lcom/taobao/sophix/d/a;->l:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "NetworkManager"

    const-string v1, "init"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "appVersion"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object p2, v2, v3

    .line 79
    invoke-static {v0, v1, v2}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 80
    iput-object p2, p0, Lcom/taobao/sophix/d/a;->a:Ljava/lang/String;

    .line 81
    new-instance p2, Ljava/io/File;

    const-string v0, "download"

    invoke-direct {p2, p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    .line 83
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    goto :goto_0

    .line 84
    :cond_0
    sget-object p1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-static {p1}, Lcom/taobao/sophix/e/f;->a(Landroid/app/Application;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 85
    invoke-static {p2}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;)V

    .line 87
    :cond_1
    :goto_0
    new-instance p1, Ljava/io/File;

    const-string v0, "sophix-patch.jar"

    invoke-direct {p1, p2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/sophix/d/a;->g:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 89
    :try_start_1
    sget-object p1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {p1}, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    sget-object p2, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {p2}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    const/16 v0, 0x80

    invoke-virtual {p1, p2, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 90
    iget-object p2, p0, Lcom/taobao/sophix/d/a;->b:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 91
    iget-object p2, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v0, "com.taobao.android.hotfix.IDSECRET"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/taobao/sophix/d/a;->b:Ljava/lang/String;

    .line 93
    :cond_2
    iget-object p2, p0, Lcom/taobao/sophix/d/a;->c:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 94
    iget-object p2, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v0, "com.taobao.android.hotfix.APPSECRET"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/taobao/sophix/d/a;->c:Ljava/lang/String;

    .line 96
    :cond_3
    iget-object p2, p0, Lcom/taobao/sophix/d/a;->d:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 97
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string p2, "com.taobao.android.hotfix.RSASECRET"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/sophix/d/a;->d:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    :try_start_2
    const-string p2, "NetworkManager"

    const-string v0, "init"

    new-array v1, v4, [Ljava/lang/Object;

    .line 100
    invoke-static {p2, v0, p1, v1}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    .line 102
    :cond_4
    :goto_1
    invoke-direct {p0}, Lcom/taobao/sophix/d/a;->b()V

    .line 103
    iget-object p1, p0, Lcom/taobao/sophix/d/a;->l:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 105
    :cond_5
    monitor-exit p0

    return-void

    .line 75
    :cond_6
    :try_start_3
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "app version is null"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/taobao/sophix/d/a;->b:Ljava/lang/String;

    .line 109
    iput-object p2, p0, Lcom/taobao/sophix/d/a;->c:Ljava/lang/String;

    .line 110
    iput-object p3, p0, Lcom/taobao/sophix/d/a;->d:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 558
    iput-object p1, p0, Lcom/taobao/sophix/d/a;->h:Ljava/util/List;

    return-void
.end method
