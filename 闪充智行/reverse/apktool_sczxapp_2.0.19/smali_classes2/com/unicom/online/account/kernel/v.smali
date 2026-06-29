.class public final Lcom/unicom/online/account/kernel/v;
.super Ljava/lang/Object;


# instance fields
.field a:Lcom/unicom/online/account/kernel/w;

.field private b:Ljava/util/concurrent/ScheduledExecutorService;

.field private c:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/unicom/online/account/kernel/v;->c:Ljava/util/concurrent/ExecutorService;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(I)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/unicom/online/account/kernel/v;->b:Ljava/util/concurrent/ScheduledExecutorService;

    return-void
.end method

.method static a(Landroid/content/Context;I)Ljava/lang/String;
    .locals 16

    move-object/from16 v0, p0

    const-string v1, "\n"

    const-string v2, "\njson\n"

    const-string v3, ""

    :try_start_0
    invoke-static {}, Lcom/unicom/online/account/kernel/ah;->b()Ljava/lang/String;

    move-result-object v4

    const-string v5, "json"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/unicom/online/account/kernel/aa;->c()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x2

    invoke-static {v9}, Lcom/unicom/online/account/kernel/ai;->b(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {}, Lcom/unicom/online/account/kernel/ai;->a()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    const/16 v12, 0x10

    invoke-virtual {v10, v11, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    const/16 v13, 0x20

    invoke-virtual {v10, v12, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    invoke-static {}, Lcom/unicom/online/account/kernel/e;->a()Lcom/unicom/online/account/kernel/d;

    move-result-object v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    iput-wide v14, v13, Lcom/unicom/online/account/kernel/d;->c:J

    sget-boolean v13, Lcom/unicom/online/account/kernel/aa;->a:Z

    if-eqz v13, :cond_0

    const-string v13, "045C5DD4890819CEB16B0A66ED62B2FFA29B08F3CBF344A52A3A100ECB271BBEF3A9BC3743E753CA16EF238A1E55B72E95659A70425064D506B48F8EE3442786F7"

    const-string v14, "3.1"

    const-string v15, "Utf-8"

    invoke-virtual {v9, v15}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v9

    invoke-virtual {v11}, Ljava/lang/String;->getBytes()[B

    move-result-object v11

    invoke-virtual {v12}, Ljava/lang/String;->getBytes()[B

    move-result-object v12

    invoke-static {v9, v11, v12}, Lcom/unicom/online/account/kernel/q;->a([B[B[B)[B

    move-result-object v9

    invoke-static {v9}, Lcom/unicom/online/account/kernel/n;->a([B)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10}, Ljava/lang/String;->getBytes()[B

    move-result-object v10

    invoke-static {v13}, Lcom/unicom/online/account/kernel/o;->a(Ljava/lang/String;)[B

    move-result-object v11

    invoke-static {v10, v11}, Lcom/unicom/online/account/kernel/q;->a([B[B)[B

    move-result-object v10

    invoke-static {v10}, Lcom/unicom/online/account/kernel/n;->a([B)Ljava/lang/String;

    move-result-object v10

    goto :goto_0

    :cond_0
    const-string v13, "MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQCVc1ecjpc5k7TkabF935iQONDZ0/E5XWPVv9FEsI59XTRW0+BCMK1MODRSWMvHFrPMh9ZilnRr7qXuAKCBEynQEghmpIVvMYhFu48FAI9bKfkI5lKuQK+tc4X0+zTbNrpedNoKXK4C7dDjTETBH6prwWE9j5WsAf0gbjUbIs3FxwIDAQAB"

    const-string v14, "2.1"

    invoke-static {v9, v11, v12}, Lcom/unicom/online/account/kernel/ai;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v11, Ljava/security/spec/X509EncodedKeySpec;

    invoke-static {v13}, Lcom/unicom/online/account/kernel/n;->b(Ljava/lang/String;)[B

    move-result-object v12

    invoke-direct {v11, v12}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    const-string v12, "RSA"

    invoke-static {v12}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object v11

    const-string v12, "RSA/ECB/PKCS1Padding"

    invoke-static {v12}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v12

    const/4 v13, 0x1

    invoke-virtual {v12, v13, v11}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    invoke-virtual {v10}, Ljava/lang/String;->getBytes()[B

    move-result-object v10

    invoke-virtual {v12, v10}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v10

    invoke-static {v10}, Lcom/unicom/online/account/kernel/n;->a([B)Ljava/lang/String;

    move-result-object v10

    :goto_0
    sget-object v11, Lcom/unicom/online/account/kernel/aa;->e:Ljava/lang/String;

    const-string v12, "sm3"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Lcom/unicom/online/account/kernel/ai;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v11

    sget-object v12, Lcom/unicom/online/account/kernel/aa;->e:Ljava/lang/String;

    invoke-static {v0, v11, v12}, Lcom/unicom/online/account/kernel/ai;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-static/range {p1 .. p1}, Lcom/unicom/online/account/kernel/aa;->a(I)Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-static {}, Lcom/unicom/online/account/kernel/ah;->a()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_3

    const-string v11, "0"

    goto :goto_2

    :cond_2
    move-object v11, v3

    :cond_3
    :goto_2
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-boolean v12, Lcom/unicom/online/account/kernel/aa;->a:Z

    if-eqz v12, :cond_4

    invoke-static {v1}, Lcom/unicom/online/account/kernel/ai;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_4
    invoke-static {v1}, Lcom/unicom/online/account/kernel/ai;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_3
    const-string v12, "unSignDebugInfo="

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/unicom/online/account/kernel/ag;->a(Ljava/lang/String;)V

    invoke-static {v9}, Lcom/unicom/online/account/kernel/n;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v10}, Lcom/unicom/online/account/kernel/n;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    const-string v12, "androidMd5"

    invoke-virtual {v10, v12, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "apiKey"

    invoke-virtual {v10, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "apiVersion"

    invoke-virtual {v10, v0, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "format"

    invoke-virtual {v10, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static/range {p1 .. p1}, Lcom/unicom/online/account/kernel/aa;->a(I)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "operator"

    invoke-virtual {v10, v0, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_5
    const-string v0, "packName"

    invoke-virtual {v10, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "privateIp"

    invoke-virtual {v10, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "sdkVersion"

    invoke-virtual {v10, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "secretKey"

    invoke-virtual {v10, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "timeStamp"

    invoke-virtual {v10, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "sign"

    invoke-virtual {v10, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v0, "getPreCheckParam_CU_Oath: param ok  \n"

    invoke-static {v0}, Lcom/unicom/online/account/kernel/ag;->b(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    :catch_0
    invoke-static {}, Lcom/unicom/online/account/kernel/ag;->b()V

    return-object v3
.end method

.method private a(Landroid/content/Context;ILcom/unicom/online/account/kernel/x;)V
    .locals 9

    const-string v0, "\n\u25a0\u2605\u25a0\u2605\u25a0\u2605\u25a0\u2605\u25a0\u2605\u25a0\u2605\u25a0\u2605\u25a0\u2605\u25a0\u2605\u25a0\nrequestPreCheck()\n\u25a0\u2605\u25a0\u2605\u25a0\u2605\u25a0\u2605\u25a0\u2605\u25a0\u2605\u25a0\u2605\u25a0\u2605\u25a0\u2605\u25a0\n"

    invoke-static {v0}, Lcom/unicom/online/account/kernel/ag;->b(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/unicom/online/account/kernel/ai;->b(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Lcom/unicom/online/account/kernel/ah;->d(I)V

    const-string v1, "-1=NULL; 0=\u6d41\u91cf; 1=\u53cc\u5f00; 2=WIFI; networkType = "

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/unicom/online/account/kernel/ag;->b(Ljava/lang/String;)V

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {}, Lcom/unicom/online/account/kernel/ac;->a()Lcom/unicom/online/account/kernel/ac;

    move-result-object v0

    new-instance v2, Lcom/unicom/online/account/kernel/v$3;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-object v3, p0

    move-object v6, p1

    move v7, p2

    move-object v8, p3

    :try_start_1
    invoke-direct/range {v2 .. v8}, Lcom/unicom/online/account/kernel/v$3;-><init>(Lcom/unicom/online/account/kernel/v;JLandroid/content/Context;ILcom/unicom/online/account/kernel/x;)V

    invoke-virtual {v0, v6, v2}, Lcom/unicom/online/account/kernel/ac;->a(Landroid/content/Context;Lcom/unicom/online/account/kernel/ac$a;)V

    return-void

    :cond_0
    move-object v3, p0

    move-object v6, p1

    move v7, p2

    move-object v8, p3

    if-nez v0, :cond_1

    invoke-static {}, Lcom/unicom/online/account/kernel/e;->a()Lcom/unicom/online/account/kernel/d;

    move-result-object p1

    const-wide/16 p2, 0x0

    iput-wide p2, p1, Lcom/unicom/online/account/kernel/d;->b:J

    const/4 p1, 0x0

    invoke-virtual {p0, v6, v7, p1, v8}, Lcom/unicom/online/account/kernel/v;->a(Landroid/content/Context;ILjava/lang/Object;Lcom/unicom/online/account/kernel/x;)V

    return-void

    :cond_1
    const-string/jumbo p1, "\u6570\u636e\u7f51\u7edc\u672a\u5f00\u542f"

    const p2, 0x64194

    invoke-interface {v8, v7, p2, p1}, Lcom/unicom/online/account/kernel/x;->a(IILjava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    move-object v3, p0

    move v7, p2

    move-object v8, p3

    :goto_0
    move-object p1, v0

    invoke-static {}, Lcom/unicom/online/account/kernel/ag;->b()V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "\u7f51\u7edc\u5224\u65ad\u5f02\u5e38"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const p2, 0x64195

    invoke-interface {v8, v7, p2, p1}, Lcom/unicom/online/account/kernel/x;->a(IILjava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/unicom/online/account/kernel/v;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/unicom/online/account/kernel/v;->b:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/unicom/online/account/kernel/v;->b:Ljava/util/concurrent/ScheduledExecutorService;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    invoke-static {}, Lcom/unicom/online/account/kernel/ag;->b()V

    return-void
.end method

.method private b(Landroid/content/Context;I)V
    .locals 1

    new-instance v0, Lcom/unicom/online/account/kernel/v$2;

    invoke-direct {v0, p0}, Lcom/unicom/online/account/kernel/v$2;-><init>(Lcom/unicom/online/account/kernel/v;)V

    invoke-direct {p0, p1, p2, v0}, Lcom/unicom/online/account/kernel/v;->a(Landroid/content/Context;ILcom/unicom/online/account/kernel/x;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;IILcom/unicom/online/account/kernel/h;)V
    .locals 3

    new-instance v0, Lcom/unicom/online/account/kernel/w;

    invoke-direct {v0}, Lcom/unicom/online/account/kernel/w;-><init>()V

    iput-object v0, p0, Lcom/unicom/online/account/kernel/v;->a:Lcom/unicom/online/account/kernel/w;

    iput-object p4, v0, Lcom/unicom/online/account/kernel/w;->a:Lcom/unicom/online/account/kernel/h;

    :try_start_0
    iget-object p4, p0, Lcom/unicom/online/account/kernel/v;->b:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v0, Lcom/unicom/online/account/kernel/v$1;

    invoke-direct {v0, p0, p3}, Lcom/unicom/online/account/kernel/v$1;-><init>(Lcom/unicom/online/account/kernel/v;I)V

    int-to-long v1, p2

    sget-object p2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p4, v0, v1, v2, p2}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    invoke-direct {p0, p1, p3}, Lcom/unicom/online/account/kernel/v;->b(Landroid/content/Context;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    invoke-static {}, Lcom/unicom/online/account/kernel/ag;->b()V

    return-void
.end method

.method final a(Landroid/content/Context;ILjava/lang/Object;Lcom/unicom/online/account/kernel/x;)V
    .locals 7

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/unicom/online/account/kernel/v;->c:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/unicom/online/account/kernel/v$4;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v2, p0

    move-object v4, p1

    move v3, p2

    move-object v6, p3

    move-object v5, p4

    :try_start_1
    invoke-direct/range {v1 .. v6}, Lcom/unicom/online/account/kernel/v$4;-><init>(Lcom/unicom/online/account/kernel/v;ILandroid/content/Context;Lcom/unicom/online/account/kernel/x;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v2, p0

    :goto_0
    move-object p1, v0

    goto :goto_3

    :catch_1
    move-exception v0

    move-object v2, p0

    move v3, p2

    move-object v5, p4

    :goto_1
    move-object p1, v0

    :try_start_2
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "410009"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const p2, 0x64199

    invoke-interface {v5, v3, p2, p1}, Lcom/unicom/online/account/kernel/x;->a(IILjava/lang/String;)V

    :goto_2
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    goto :goto_0

    :goto_3
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method
