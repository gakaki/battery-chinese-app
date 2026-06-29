.class public Lcom/cmic/gen/sdk/c/a/a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/cmic/gen/sdk/c/a/b;


# static fields
.field private static a:Lcom/cmic/gen/sdk/c/c;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a()Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/cmic/gen/sdk/b;->a:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/cmic/gen/sdk/b;->a:[Ljava/lang/String;

    const/4 v3, 0x2

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/cmic/gen/sdk/b;->a:[Ljava/lang/String;

    const/4 v3, 0x4

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/cmic/gen/sdk/b;->a:[Ljava/lang/String;

    const/4 v2, 0x6

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private a(Ljava/io/Closeable;)V
    .locals 0

    if-eqz p1, :cond_0

    :try_start_0
    invoke-interface {p1}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    return-void
.end method


# virtual methods
.method public declared-synchronized a(Lcom/cmic/gen/sdk/c/b/g;Lcom/cmic/gen/sdk/a;)Ljavax/net/ssl/SSLSocketFactory;
    .locals 1

    monitor-enter p0

    :try_start_0
    instance-of p1, p1, Lcom/cmic/gen/sdk/c/b/e;

    if-eqz p1, :cond_1

    new-instance p1, Lcom/cmic/gen/sdk/c/c;

    invoke-static {}, Ljavax/net/ssl/HttpsURLConnection;->getDefaultSSLSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-direct {p1, v0, p2}, Lcom/cmic/gen/sdk/c/c;-><init>(Ljavax/net/ssl/SSLSocketFactory;Lcom/cmic/gen/sdk/a;)V

    sget-object p2, Lcom/cmic/gen/sdk/c/a/a;->a:Lcom/cmic/gen/sdk/c/c;

    if-nez p2, :cond_0

    sput-object p1, Lcom/cmic/gen/sdk/c/a/a;->a:Lcom/cmic/gen/sdk/c/c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-object p1

    :cond_1
    :try_start_1
    sget-object p1, Lcom/cmic/gen/sdk/c/a/a;->a:Lcom/cmic/gen/sdk/c/c;

    if-nez p1, :cond_2

    new-instance p1, Lcom/cmic/gen/sdk/c/c;

    invoke-static {}, Ljavax/net/ssl/HttpsURLConnection;->getDefaultSSLSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-direct {p1, v0, p2}, Lcom/cmic/gen/sdk/c/c;-><init>(Ljavax/net/ssl/SSLSocketFactory;Lcom/cmic/gen/sdk/a;)V

    sput-object p1, Lcom/cmic/gen/sdk/c/a/a;->a:Lcom/cmic/gen/sdk/c/c;

    :cond_2
    sget-object p1, Lcom/cmic/gen/sdk/c/a/a;->a:Lcom/cmic/gen/sdk/c/c;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public a(Lcom/cmic/gen/sdk/c/c/c;Lcom/cmic/gen/sdk/c/d/c;Lcom/cmic/gen/sdk/a;)V
    .locals 22

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    const-string v5, "remote_ip"

    const-string v6, ""

    const-string v7, "responseResult: "

    const-string v8, "responseCode: "

    const-string v0, "\u5f00\u59cbwifi\u4e0b\u53d6\u53f7"

    const-string v9, "\u4f7f\u7528\u5f53\u524d\u7f51\u7edc\u73af\u5883\u53d1\u9001\u8bf7\u6c42"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "\u8bf7\u6c42\u5730\u5740: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/cmic/gen/sdk/c/c/c;->a()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "ConnectionInterceptor"

    invoke-static {v11, v10}, Lcom/cmic/gen/sdk/e/c;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v16, -0x1

    :try_start_0
    invoke-virtual {v2}, Lcom/cmic/gen/sdk/c/c/c;->a()Ljava/lang/String;

    move-result-object v15

    new-instance v12, Ljava/net/URL;

    invoke-direct {v12, v15}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2}, Lcom/cmic/gen/sdk/c/c/c;->k()Lcom/cmic/gen/sdk/c/b/g;

    move-result-object v14
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_8
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    move-object/from16 v17, v6

    :try_start_1
    instance-of v6, v14, Lcom/cmic/gen/sdk/c/b/h;

    move/from16 v18, v6

    if-nez v18, :cond_0

    instance-of v6, v14, Lcom/cmic/gen/sdk/c/b/e;

    if-eqz v6, :cond_1

    :cond_0
    invoke-virtual {v4, v5}, Lcom/cmic/gen/sdk/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v20

    if-nez v20, :cond_1

    new-instance v12, Ljava/net/URL;

    invoke-virtual {v15, v13, v6}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v12, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x1

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    :goto_0
    invoke-virtual {v2}, Lcom/cmic/gen/sdk/c/c/c;->h()Landroid/net/Network;

    move-result-object v15

    if-eqz v15, :cond_2

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/cmic/gen/sdk/e/c;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/cmic/gen/sdk/c/c/c;->h()Landroid/net/Network;

    move-result-object v0

    invoke-virtual {v0, v12}, Landroid/net/Network;->openConnection(Ljava/net/URL;)Ljava/net/URLConnection;

    move-result-object v0

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/cmic/gen/sdk/e/c;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    :goto_1
    check-cast v0, Ljava/net/HttpURLConnection;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_7
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    move-object v9, v0

    :try_start_2
    invoke-virtual {v2}, Lcom/cmic/gen/sdk/c/c/c;->c()Ljava/util/Map;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_6
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    if-eqz v0, :cond_3

    :try_start_3
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_3

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-interface {v0, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v21, v0

    move-object/from16 v0, v20

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v9, v15, v0}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object/from16 v0, v21

    goto :goto_2

    :catchall_0
    move-exception v0

    goto/16 :goto_9

    :catch_0
    move-exception v0

    goto/16 :goto_d

    :cond_3
    :try_start_4
    instance-of v0, v9, Ljavax/net/ssl/HttpsURLConnection;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_6
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    if-eqz v0, :cond_6

    :try_start_5
    instance-of v0, v14, Lcom/cmic/gen/sdk/c/b/h;

    if-nez v0, :cond_4

    instance-of v0, v14, Lcom/cmic/gen/sdk/c/b/e;

    if-eqz v0, :cond_6

    :cond_4
    if-eqz v6, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "host = "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/cmic/gen/sdk/e/c;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Host"

    invoke-virtual {v9, v0, v13}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "need sni handle"

    invoke-static {v11, v0}, Lcom/cmic/gen/sdk/e/c;->b(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v9

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    new-instance v6, Lcom/cmic/gen/sdk/c/d;

    move-object v12, v9

    check-cast v12, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v2}, Lcom/cmic/gen/sdk/c/c/c;->h()Landroid/net/Network;

    move-result-object v14

    invoke-direct {v6, v12, v14, v4}, Lcom/cmic/gen/sdk/c/d;-><init>(Ljavax/net/ssl/HttpsURLConnection;Landroid/net/Network;Lcom/cmic/gen/sdk/a;)V

    invoke-virtual {v0, v6}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    move-object v0, v9

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    new-instance v6, Lcom/cmic/gen/sdk/c/a/a$1;

    invoke-direct {v6, v1, v13}, Lcom/cmic/gen/sdk/c/a/a$1;-><init>(Lcom/cmic/gen/sdk/c/a/a;Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    goto :goto_3

    :cond_5
    move-object v0, v9

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v1, v14, v4}, Lcom/cmic/gen/sdk/c/a/a;->a(Lcom/cmic/gen/sdk/c/b/g;Lcom/cmic/gen/sdk/a;)Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :cond_6
    :goto_3
    const/4 v0, 0x1

    :try_start_6
    invoke-virtual {v9, v0}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    const/4 v0, 0x0

    invoke-virtual {v9, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v6, 0x1388

    invoke-virtual {v9, v6}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v9, v6}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {v9, v0}, Ljava/net/HttpURLConnection;->setDefaultUseCaches(Z)V

    invoke-virtual {v2}, Lcom/cmic/gen/sdk/c/c/c;->e()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v6, 0x1

    invoke-virtual {v9, v6}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    instance-of v6, v2, Lcom/cmic/gen/sdk/c/c/b;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    if-eqz v6, :cond_7

    :try_start_7
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->connect()V

    move-object v6, v2

    check-cast v6, Lcom/cmic/gen/sdk/c/c/b;

    invoke-virtual {v6, v4}, Lcom/cmic/gen/sdk/c/c/b;->a(Lcom/cmic/gen/sdk/a;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :cond_7
    :try_start_8
    const-string v6, "POST"

    invoke-virtual {v0, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    const-string v6, "utf-8"

    if-eqz v0, :cond_8

    :try_start_9
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v12
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    :try_start_a
    invoke-virtual {v2}, Lcom/cmic/gen/sdk/c/c/c;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v12}, Ljava/io/OutputStream;->flush()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    goto/16 :goto_a

    :catch_1
    move-exception v0

    goto/16 :goto_e

    :cond_8
    const/4 v12, 0x0

    :goto_4
    :try_start_b
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v13
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_5
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    :try_start_c
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v14
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_4
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    const/16 v0, 0x800

    :try_start_d
    new-array v0, v0, [B

    :goto_5
    invoke-virtual {v14, v0}, Ljava/io/InputStream;->read([B)I

    move-result v15

    if-lez v15, :cond_9

    new-instance v2, Ljava/lang/String;
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_3
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    move-object/from16 v19, v9

    const/4 v9, 0x0

    :try_start_e
    invoke-direct {v2, v0, v9, v15, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, p1

    move-object/from16 v9, v19

    goto :goto_5

    :cond_9
    move-object/from16 v19, v9

    new-instance v0, Lcom/cmic/gen/sdk/c/d/b;

    invoke-virtual/range {v19 .. v19}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v13, v2, v6}, Lcom/cmic/gen/sdk/c/d/b;-><init>(ILjava/util/Map;Ljava/lang/String;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_2
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    invoke-direct {v1, v12}, Lcom/cmic/gen/sdk/c/a/a;->a(Ljava/io/Closeable;)V

    invoke-direct {v1, v14}, Lcom/cmic/gen/sdk/c/a/a;->a(Ljava/io/Closeable;)V

    if-eqz v19, :cond_a

    invoke-virtual/range {v19 .. v19}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Lcom/cmic/gen/sdk/e/c;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_b

    move-object/from16 v6, v17

    goto :goto_6

    :cond_b
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_6
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Lcom/cmic/gen/sdk/e/c;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xc8

    if-eq v13, v2, :cond_c

    const/16 v2, 0x12d

    if-eq v13, v2, :cond_c

    const/16 v2, 0x12e

    if-eq v13, v2, :cond_c

    invoke-static {v13}, Lcom/cmic/gen/sdk/c/d/a;->a(I)Lcom/cmic/gen/sdk/c/d/a;

    move-result-object v0

    :goto_7
    invoke-interface {v3, v0}, Lcom/cmic/gen/sdk/c/d/c;->a(Lcom/cmic/gen/sdk/c/d/a;)V

    return-void

    :cond_c
    invoke-interface {v3, v0}, Lcom/cmic/gen/sdk/c/d/c;->a(Lcom/cmic/gen/sdk/c/d/b;)V

    return-void

    :catchall_2
    move-exception v0

    move-object/from16 v9, v19

    goto/16 :goto_12

    :catch_2
    move-exception v0

    move/from16 v16, v13

    move-object/from16 v9, v19

    goto :goto_f

    :catchall_3
    move-exception v0

    move-object/from16 v19, v9

    goto/16 :goto_12

    :catch_3
    move-exception v0

    move-object/from16 v19, v9

    move/from16 v16, v13

    goto :goto_f

    :catchall_4
    move-exception v0

    move-object/from16 v19, v9

    goto :goto_b

    :catch_4
    move-exception v0

    move-object/from16 v19, v9

    move/from16 v16, v13

    goto :goto_e

    :catchall_5
    move-exception v0

    move-object/from16 v19, v9

    goto :goto_a

    :catch_5
    move-exception v0

    move-object/from16 v19, v9

    goto :goto_e

    :catchall_6
    move-exception v0

    move-object/from16 v19, v9

    goto :goto_9

    :catch_6
    move-exception v0

    move-object/from16 v19, v9

    goto :goto_d

    :catchall_7
    move-exception v0

    goto :goto_8

    :catch_7
    move-exception v0

    goto :goto_c

    :catchall_8
    move-exception v0

    move-object/from16 v17, v6

    :goto_8
    const/4 v9, 0x0

    :goto_9
    const/4 v12, 0x0

    :goto_a
    const/4 v13, -0x1

    :goto_b
    const/4 v14, 0x0

    goto/16 :goto_12

    :catch_8
    move-exception v0

    move-object/from16 v17, v6

    :goto_c
    const/4 v9, 0x0

    :goto_d
    const/4 v12, 0x0

    :goto_e
    const/4 v14, 0x0

    :goto_f
    :try_start_f
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u8bf7\u6c42\u5931\u8d25: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/cmic/gen/sdk/c/c/c;->a()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Lcom/cmic/gen/sdk/e/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/cmic/gen/sdk/a;->a()Lcom/cmic/gen/sdk/d/b;

    move-result-object v2

    iget-object v2, v2, Lcom/cmic/gen/sdk/d/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    instance-of v2, v0, Ljava/io/EOFException;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_a

    if-eqz v2, :cond_d

    const v2, 0x30d72

    goto :goto_10

    :cond_d
    const v2, 0x18ed6

    :goto_10
    :try_start_10
    instance-of v0, v0, Ljava/net/UnknownHostException;

    if-eqz v0, :cond_f

    invoke-virtual/range {p1 .. p1}, Lcom/cmic/gen/sdk/c/c/c;->k()Lcom/cmic/gen/sdk/c/b/g;

    move-result-object v0

    instance-of v0, v0, Lcom/cmic/gen/sdk/c/b/h;

    if-nez v0, :cond_e

    invoke-virtual/range {p1 .. p1}, Lcom/cmic/gen/sdk/c/c/c;->k()Lcom/cmic/gen/sdk/c/b/g;

    move-result-object v0

    instance-of v0, v0, Lcom/cmic/gen/sdk/c/b/e;

    if-eqz v0, :cond_f

    :cond_e
    invoke-direct {v1}, Lcom/cmic/gen/sdk/c/a/a;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v5, v0}, Lcom/cmic/gen/sdk/a;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    :cond_f
    invoke-direct {v1, v12}, Lcom/cmic/gen/sdk/c/a/a;->a(Ljava/io/Closeable;)V

    invoke-direct {v1, v14}, Lcom/cmic/gen/sdk/c/a/a;->a(Ljava/io/Closeable;)V

    if-eqz v9, :cond_10

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/cmic/gen/sdk/e/c;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_11

    move-object/from16 v6, v17

    goto :goto_11

    :cond_11
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_11
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/cmic/gen/sdk/e/c;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/cmic/gen/sdk/c/d/a;->a(I)Lcom/cmic/gen/sdk/c/d/a;

    move-result-object v0

    goto/16 :goto_7

    :catchall_9
    move-exception v0

    move v13, v2

    goto :goto_12

    :catchall_a
    move-exception v0

    move/from16 v13, v16

    :goto_12
    invoke-direct {v1, v12}, Lcom/cmic/gen/sdk/c/a/a;->a(Ljava/io/Closeable;)V

    invoke-direct {v1, v14}, Lcom/cmic/gen/sdk/c/a/a;->a(Ljava/io/Closeable;)V

    if-eqz v9, :cond_12

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_12
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Lcom/cmic/gen/sdk/e/c;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_13

    move-object/from16 v6, v17

    goto :goto_13

    :cond_13
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_13
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Lcom/cmic/gen/sdk/e/c;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xc8

    if-eq v13, v2, :cond_14

    const/16 v2, 0x12d

    if-eq v13, v2, :cond_14

    const/16 v2, 0x12e

    if-eq v13, v2, :cond_14

    invoke-static {v13}, Lcom/cmic/gen/sdk/c/d/a;->a(I)Lcom/cmic/gen/sdk/c/d/a;

    move-result-object v2

    invoke-interface {v3, v2}, Lcom/cmic/gen/sdk/c/d/c;->a(Lcom/cmic/gen/sdk/c/d/a;)V

    goto :goto_14

    :cond_14
    const/4 v2, 0x0

    invoke-interface {v3, v2}, Lcom/cmic/gen/sdk/c/d/c;->a(Lcom/cmic/gen/sdk/c/d/b;)V

    :goto_14
    throw v0
.end method
