.class public Lcom/alibaba/sdk/android/feedback/xblink/c/c;
.super Ljava/lang/Object;


# static fields
.field private static a:Ljava/lang/String; = "HttpConnector"


# instance fields
.field private b:I

.field private c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "http.keepAlive"

    const-string v1, "false"

    invoke-static {v0, v1}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->b:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;

    return-void
.end method

.method private a(Ljava/net/HttpURLConnection;Lcom/alibaba/sdk/android/feedback/xblink/c/h;)V
    .locals 3

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/feedback/xblink/c/h;->h()I

    move-result v0

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/feedback/xblink/c/h;->e()I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    mul-int v1, v1, v0

    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/feedback/xblink/c/h;->f()I

    move-result v1

    mul-int v1, v1, v0

    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/feedback/xblink/c/h;->a()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Host"

    invoke-virtual {p1, v2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "Connection"

    const-string v2, "close"

    invoke-virtual {p1, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "Accept-Encoding"

    const-string v2, "gzip"

    invoke-virtual {p1, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/alibaba/sdk/android/feedback/xblink/webview/t;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "Cookie"

    invoke-virtual {p1, v2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p2}, Lcom/alibaba/sdk/android/feedback/xblink/c/h;->d()Ljava/util/Map;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    return-void
.end method

.method private b(Lcom/alibaba/sdk/android/feedback/xblink/c/h;)Lcom/alibaba/sdk/android/feedback/xblink/c/i;
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "http"

    const-string v4, "too many redirect"

    const-string v5, ""

    invoke-virtual/range {p1 .. p1}, Lcom/alibaba/sdk/android/feedback/xblink/c/h;->a()Landroid/net/Uri;

    move-result-object v6

    invoke-static {}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->a()Z

    move-result v7

    if-eqz v7, :cond_0

    sget-object v7, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "url:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v7, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;

    if-eqz v7, :cond_1

    invoke-virtual {v7}, Lcom/alibaba/sdk/android/feedback/xblink/c/b;->a()V

    :cond_1
    new-instance v7, Lcom/alibaba/sdk/android/feedback/xblink/c/i;

    invoke-direct {v7}, Lcom/alibaba/sdk/android/feedback/xblink/c/i;-><init>()V

    invoke-virtual {v6}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v8

    const-string v9, "https"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    new-instance v9, Ljava/io/ByteArrayOutputStream;

    const/16 v10, 0x80

    invoke-direct {v9, v10}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/4 v11, 0x0

    :try_start_0
    new-instance v12, Ljava/net/URL;

    invoke-virtual {v6}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v12, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v6

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-eqz v8, :cond_7

    sget-object v8, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    const-string v15, "proxy or https"

    invoke-static {v8, v15}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/g; {:try_start_0 .. :try_end_0} :catch_21
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/d; {:try_start_0 .. :try_end_0} :catch_20
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_0 .. :try_end_0} :catch_1b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1a
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    :try_start_1
    invoke-static {}, Lcom/alibaba/sdk/android/feedback/xblink/g/d;->a()Ljavax/net/ssl/X509TrustManager;

    move-result-object v8

    if-eqz v8, :cond_2

    new-array v8, v14, [Ljavax/net/ssl/TrustManager;

    invoke-static {}, Lcom/alibaba/sdk/android/feedback/xblink/g/d;->a()Ljavax/net/ssl/X509TrustManager;

    move-result-object v15

    aput-object v15, v8, v13

    goto :goto_0

    :cond_2
    new-array v8, v14, [Ljavax/net/ssl/TrustManager;

    new-instance v15, Lcom/alibaba/sdk/android/feedback/xblink/g/a;

    invoke-direct {v15}, Lcom/alibaba/sdk/android/feedback/xblink/g/a;-><init>()V

    aput-object v15, v8, v13

    :goto_0
    const-string v15, "TLS"

    invoke-static {v15}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v15

    new-instance v10, Ljava/security/SecureRandom;

    invoke-direct {v10}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v15, v11, v8, v10}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    invoke-virtual {v15}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v8
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/g; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/d; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object v6, v11

    move-object v10, v6

    move-object/from16 v16, v10

    goto/16 :goto_22

    :catch_0
    move-exception v0

    move-object v2, v0

    move-object v6, v11

    move-object v10, v6

    move-object/from16 v16, v10

    goto/16 :goto_19

    :catch_1
    move-exception v0

    move-object v2, v0

    move-object v3, v11

    move-object v6, v3

    move-object/from16 v16, v6

    goto/16 :goto_1f

    :catch_2
    move-exception v0

    move-object v2, v0

    move-object v3, v11

    move-object v6, v3

    move-object/from16 v16, v6

    goto/16 :goto_21

    :catch_3
    move-exception v0

    move-object v8, v0

    :try_start_2
    sget-object v10, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v10, v8}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    move-object v8, v11

    :goto_1
    sget-object v10, Lcom/alibaba/sdk/android/feedback/xblink/b/b;->c:Landroid/app/Application;

    invoke-static {v10}, Lcom/alibaba/sdk/android/feedback/xblink/i/f;->a(Landroid/content/Context;)Lorg/apache/http/HttpHost;

    move-result-object v10

    if-eqz v10, :cond_4

    invoke-static {}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->a()Z

    move-result v15

    if-eqz v15, :cond_3

    sget-object v15, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "https:proxy:"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lorg/apache/http/HttpHost;->getHostName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ":"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lorg/apache/http/HttpHost;->getPort()I

    move-result v14

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v15, v11}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    new-instance v11, Lcom/alibaba/sdk/android/feedback/xblink/g/b;

    invoke-virtual {v10}, Lorg/apache/http/HttpHost;->getHostName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10}, Lorg/apache/http/HttpHost;->getPort()I

    move-result v10

    const-string v15, "taobao_hybrid_4.5.1"

    invoke-direct {v11, v14, v10, v8, v15}, Lcom/alibaba/sdk/android/feedback/xblink/g/b;-><init>(Ljava/lang/String;ILjavax/net/ssl/SSLSocketFactory;Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    sget-object v10, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    const-string v11, "https:proxy: none"

    invoke-static {v10, v11}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v11, 0x0

    :goto_2
    invoke-virtual {v12}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v10

    check-cast v10, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v11, :cond_5

    invoke-virtual {v10, v11}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    goto :goto_3

    :cond_5
    invoke-virtual {v10, v8}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    :goto_3
    invoke-static {}, Lcom/alibaba/sdk/android/feedback/xblink/g/d;->a()Ljavax/net/ssl/X509TrustManager;

    move-result-object v8

    if-nez v8, :cond_6

    new-instance v8, Lorg/apache/http/conn/ssl/StrictHostnameVerifier;

    invoke-direct {v8}, Lorg/apache/http/conn/ssl/StrictHostnameVerifier;-><init>()V

    invoke-virtual {v10, v8}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V
    :try_end_2
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/g; {:try_start_2 .. :try_end_2} :catch_21
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/d; {:try_start_2 .. :try_end_2} :catch_20
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_2 .. :try_end_2} :catch_1b
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1a
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    :cond_6
    :try_start_3
    const-string v8, "Connection"

    const-string v11, "Keep-Alive"

    invoke-virtual {v10, v8, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/g; {:try_start_3 .. :try_end_3} :catch_19
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/d; {:try_start_3 .. :try_end_3} :catch_18
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_3 .. :try_end_3} :catch_17
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_16
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    goto :goto_4

    :cond_7
    :try_start_4
    invoke-virtual {v12}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v8

    move-object v10, v8

    check-cast v10, Ljava/net/HttpURLConnection;
    :try_end_4
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/g; {:try_start_4 .. :try_end_4} :catch_21
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/d; {:try_start_4 .. :try_end_4} :catch_20
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_4 .. :try_end_4} :catch_1b
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1a
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    :goto_4
    :try_start_5
    invoke-direct {v1, v10, v2}, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a(Ljava/net/HttpURLConnection;Lcom/alibaba/sdk/android/feedback/xblink/c/h;)V

    iget-object v8, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;

    if-eqz v8, :cond_8

    iget-object v8, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;

    invoke-virtual {v8, v13}, Lcom/alibaba/sdk/android/feedback/xblink/c/b;->a(I)V

    :cond_8
    const-string v8, "post"

    invoke-virtual/range {p1 .. p1}, Lcom/alibaba/sdk/android/feedback/xblink/c/h;->c()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_a

    invoke-static {}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->a()Z

    move-result v8

    if-eqz v8, :cond_9

    invoke-virtual/range {p1 .. p1}, Lcom/alibaba/sdk/android/feedback/xblink/c/h;->b()[B

    move-result-object v8

    if-eqz v8, :cond_9

    sget-object v8, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "post data: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v12, Ljava/lang/String;

    invoke-virtual/range {p1 .. p1}, Lcom/alibaba/sdk/android/feedback/xblink/c/h;->b()[B

    move-result-object v14

    invoke-direct {v12, v14}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v11}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    const/4 v8, 0x1

    invoke-virtual {v10, v8}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    invoke-virtual {v10, v8}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    const-string v8, "POST"

    invoke-virtual {v10, v8}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->connect()V

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v8

    invoke-virtual/range {p1 .. p1}, Lcom/alibaba/sdk/android/feedback/xblink/c/h;->b()[B

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v8}, Ljava/io/OutputStream;->flush()V

    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V

    goto :goto_5

    :cond_a
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->connect()V

    :goto_5
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8

    invoke-static {}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->a()Z

    move-result v11

    if-eqz v11, :cond_b

    sget-object v11, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "responeCode:"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    const/16 v11, 0x12c

    if-lt v8, v11, :cond_11

    const/16 v12, 0x190

    if-ge v8, v12, :cond_11

    const/16 v12, 0x130

    if-eq v8, v12, :cond_11

    invoke-virtual/range {p1 .. p1}, Lcom/alibaba/sdk/android/feedback/xblink/c/h;->g()Z

    move-result v12

    if-eqz v12, :cond_11

    iget v12, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->b:I

    const/4 v14, 0x5

    if-gt v12, v14, :cond_10

    iget v12, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->b:I

    const/4 v14, 0x1

    add-int/2addr v12, v14

    iput v12, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->b:I

    const-string v12, "location"

    invoke-virtual {v10, v12}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_12

    invoke-virtual {v12}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_c

    new-instance v7, Ljava/net/URL;

    invoke-direct {v7, v3, v6, v12}, Ljava/net/URL;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v12

    :cond_c
    const/16 v3, 0x131

    if-eq v8, v3, :cond_e

    invoke-static {v12}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/alibaba/sdk/android/feedback/xblink/c/h;->a(Landroid/net/Uri;)V

    invoke-direct/range {p0 .. p1}, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->b(Lcom/alibaba/sdk/android/feedback/xblink/c/h;)Lcom/alibaba/sdk/android/feedback/xblink/c/i;

    move-result-object v2
    :try_end_5
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/g; {:try_start_5 .. :try_end_5} :catch_19
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/d; {:try_start_5 .. :try_end_5} :catch_18
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_5 .. :try_end_5} :catch_17
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_16
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :try_start_6
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    goto :goto_6

    :catch_4
    move-exception v0

    move-object v3, v0

    sget-object v4, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_6
    if-eqz v10, :cond_d

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_d
    return-object v2

    :cond_e
    :try_start_7
    new-instance v2, Lcom/alibaba/sdk/android/feedback/xblink/c/h;

    invoke-direct {v2, v12}, Lcom/alibaba/sdk/android/feedback/xblink/c/h;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->b(Lcom/alibaba/sdk/android/feedback/xblink/c/h;)Lcom/alibaba/sdk/android/feedback/xblink/c/i;

    move-result-object v2
    :try_end_7
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/g; {:try_start_7 .. :try_end_7} :catch_19
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/d; {:try_start_7 .. :try_end_7} :catch_18
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_7 .. :try_end_7} :catch_17
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_16
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :try_start_8
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_5

    goto :goto_7

    :catch_5
    move-exception v0

    move-object v3, v0

    sget-object v4, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_7
    if-eqz v10, :cond_f

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_f
    return-object v2

    :cond_10
    :try_start_9
    new-instance v2, Lcom/alibaba/sdk/android/feedback/xblink/c/g;

    invoke-direct {v2, v1, v4}, Lcom/alibaba/sdk/android/feedback/xblink/c/g;-><init>(Lcom/alibaba/sdk/android/feedback/xblink/c/c;Ljava/lang/String;)V

    throw v2

    :cond_11
    const/4 v14, 0x1

    :cond_12
    invoke-virtual {v7, v8}, Lcom/alibaba/sdk/android/feedback/xblink/c/i;->a(I)V

    :goto_8
    invoke-virtual {v10, v14}, Ljava/net/HttpURLConnection;->getHeaderFieldKey(I)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1e

    const/16 v2, 0xc8

    if-lt v8, v2, :cond_19

    if-ge v8, v11, :cond_19

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v2

    const/high16 v3, 0x500000

    if-gt v2, v3, :cond_18

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_9
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/g; {:try_start_9 .. :try_end_9} :catch_19
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/d; {:try_start_9 .. :try_end_9} :catch_18
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_9 .. :try_end_9} :catch_17
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_16
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    :try_start_a
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_13

    const-string v8, "gzip"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_13

    new-instance v6, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v6, v3}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_a
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/g; {:try_start_a .. :try_end_a} :catch_11
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/d; {:try_start_a .. :try_end_a} :catch_10
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_a .. :try_end_a} :catch_f
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_e
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :try_start_b
    new-instance v8, Ljava/io/DataInputStream;

    invoke-direct {v8, v6}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_b
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/g; {:try_start_b .. :try_end_b} :catch_9
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/d; {:try_start_b .. :try_end_b} :catch_8
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_b .. :try_end_b} :catch_7
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_6
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    move-object v11, v6

    move-object v6, v8

    goto :goto_9

    :catchall_1
    move-exception v0

    move-object v2, v0

    move-object/from16 v16, v3

    goto/16 :goto_b

    :catch_6
    move-exception v0

    move-object v2, v0

    move-object/from16 v16, v6

    move-object v11, v10

    const/4 v6, 0x0

    goto/16 :goto_17

    :catch_7
    move-exception v0

    move-object v2, v0

    move-object/from16 v16, v3

    goto/16 :goto_c

    :catch_8
    move-exception v0

    move-object v2, v0

    move-object/from16 v16, v6

    move-object v11, v10

    const/4 v6, 0x0

    goto/16 :goto_1f

    :catch_9
    move-exception v0

    move-object v2, v0

    move-object/from16 v16, v6

    move-object v11, v10

    const/4 v6, 0x0

    goto/16 :goto_21

    :cond_13
    :try_start_c
    new-instance v6, Ljava/io/DataInputStream;

    invoke-direct {v6, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_c
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/g; {:try_start_c .. :try_end_c} :catch_11
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/d; {:try_start_c .. :try_end_c} :catch_10
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_c .. :try_end_c} :catch_f
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_e
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    const/4 v11, 0x0

    :goto_9
    const/16 v8, 0x800

    :try_start_d
    new-array v12, v8, [B

    const/4 v14, 0x0

    :goto_a
    invoke-virtual {v6, v12, v13, v8}, Ljava/io/DataInputStream;->read([BII)I

    move-result v15

    const/4 v8, -0x1

    if-eq v15, v8, :cond_16

    invoke-virtual {v9, v12, v13, v15}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    iget-object v8, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;

    if-eqz v8, :cond_15

    add-int/2addr v14, v15

    if-le v14, v2, :cond_14

    move v2, v14

    :cond_14
    int-to-float v8, v14

    int-to-float v15, v2

    div-float/2addr v8, v15

    const/high16 v15, 0x42c80000    # 100.0f

    mul-float v8, v8, v15

    float-to-int v8, v8

    iget-object v15, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;

    invoke-virtual {v15, v8}, Lcom/alibaba/sdk/android/feedback/xblink/c/b;->a(I)V

    :cond_15
    const/16 v8, 0x800

    goto :goto_a

    :cond_16
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    invoke-virtual {v7, v2}, Lcom/alibaba/sdk/android/feedback/xblink/c/i;->a([B)V

    iget-object v2, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;

    if-eqz v2, :cond_17

    iget-object v2, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;

    invoke-virtual {v2, v7, v13}, Lcom/alibaba/sdk/android/feedback/xblink/c/b;->a(Ljava/lang/Object;I)V
    :try_end_d
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/g; {:try_start_d .. :try_end_d} :catch_d
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/d; {:try_start_d .. :try_end_d} :catch_c
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_d .. :try_end_d} :catch_b
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_a
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    :cond_17
    move-object/from16 v16, v3

    move-object v2, v11

    move-object v11, v6

    goto/16 :goto_d

    :catchall_2
    move-exception v0

    move-object v2, v0

    move-object/from16 v16, v3

    move-object/from16 v17, v11

    move-object v11, v6

    move-object/from16 v6, v17

    goto/16 :goto_22

    :catch_a
    move-exception v0

    move-object v2, v0

    move-object/from16 v16, v11

    move-object v11, v10

    goto/16 :goto_17

    :catch_b
    move-exception v0

    move-object v2, v0

    move-object/from16 v16, v3

    move-object/from16 v17, v11

    move-object v11, v6

    move-object/from16 v6, v17

    goto/16 :goto_19

    :catch_c
    move-exception v0

    move-object v2, v0

    move-object/from16 v16, v11

    move-object v11, v10

    goto/16 :goto_1f

    :catch_d
    move-exception v0

    move-object v2, v0

    move-object/from16 v16, v11

    move-object v11, v10

    goto/16 :goto_21

    :catchall_3
    move-exception v0

    move-object v2, v0

    move-object/from16 v16, v3

    const/4 v6, 0x0

    :goto_b
    const/4 v11, 0x0

    goto/16 :goto_22

    :catch_e
    move-exception v0

    move-object v2, v0

    move-object v11, v10

    goto/16 :goto_12

    :catch_f
    move-exception v0

    move-object v2, v0

    move-object/from16 v16, v3

    const/4 v6, 0x0

    :goto_c
    const/4 v11, 0x0

    goto/16 :goto_19

    :catch_10
    move-exception v0

    move-object v2, v0

    move-object v11, v10

    goto/16 :goto_13

    :catch_11
    move-exception v0

    move-object v2, v0

    move-object v11, v10

    goto/16 :goto_14

    :cond_18
    :try_start_e
    new-instance v3, Lcom/alibaba/sdk/android/feedback/xblink/c/d;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "The Content-Length is too large:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v1, v2}, Lcom/alibaba/sdk/android/feedback/xblink/c/d;-><init>(Lcom/alibaba/sdk/android/feedback/xblink/c/c;Ljava/lang/String;)V

    throw v3
    :try_end_e
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/g; {:try_start_e .. :try_end_e} :catch_19
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/d; {:try_start_e .. :try_end_e} :catch_18
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_e .. :try_end_e} :catch_17
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_16
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    :cond_19
    const/4 v2, 0x0

    const/4 v11, 0x0

    const/16 v16, 0x0

    :goto_d
    if-eqz v11, :cond_1a

    :try_start_f
    invoke-virtual {v11}, Ljava/io/DataInputStream;->close()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_12

    goto :goto_e

    :catch_12
    move-exception v0

    move-object v3, v0

    sget-object v4, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1a
    :goto_e
    if-eqz v16, :cond_1b

    :try_start_10
    invoke-virtual/range {v16 .. v16}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_13

    goto :goto_f

    :catch_13
    move-exception v0

    move-object v3, v0

    sget-object v4, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1b
    :goto_f
    if-eqz v2, :cond_1c

    :try_start_11
    invoke-virtual {v2}, Ljava/util/zip/GZIPInputStream;->close()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_14

    goto :goto_10

    :catch_14
    move-exception v0

    move-object v2, v0

    sget-object v3, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1c
    :goto_10
    :try_start_12
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_15

    goto :goto_11

    :catch_15
    move-exception v0

    move-object v2, v0

    sget-object v3, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_11
    if-eqz v10, :cond_1d

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_1d
    return-object v7

    :cond_1e
    add-int/lit8 v14, v14, 0x1

    :try_start_13
    invoke-virtual {v10, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2, v3}, Lcom/alibaba/sdk/android/feedback/xblink/c/i;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_13
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/g; {:try_start_13 .. :try_end_13} :catch_19
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/d; {:try_start_13 .. :try_end_13} :catch_18
    .catch Ljavax/net/ssl/SSLHandshakeException; {:try_start_13 .. :try_end_13} :catch_17
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_16
    .catchall {:try_start_13 .. :try_end_13} :catchall_4

    goto/16 :goto_8

    :catchall_4
    move-exception v0

    move-object v2, v0

    const/4 v6, 0x0

    goto :goto_15

    :catch_16
    move-exception v0

    move-object v2, v0

    move-object v11, v10

    const/4 v3, 0x0

    :goto_12
    const/4 v6, 0x0

    goto :goto_16

    :catch_17
    move-exception v0

    move-object v2, v0

    const/4 v6, 0x0

    goto :goto_18

    :catch_18
    move-exception v0

    move-object v2, v0

    move-object v11, v10

    const/4 v3, 0x0

    :goto_13
    const/4 v6, 0x0

    goto/16 :goto_1e

    :catch_19
    move-exception v0

    move-object v2, v0

    move-object v11, v10

    const/4 v3, 0x0

    :goto_14
    const/4 v6, 0x0

    goto/16 :goto_20

    :catchall_5
    move-exception v0

    move-object v2, v0

    const/4 v6, 0x0

    const/4 v10, 0x0

    :goto_15
    const/4 v11, 0x0

    const/16 v16, 0x0

    goto/16 :goto_22

    :catch_1a
    move-exception v0

    move-object v2, v0

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v11, 0x0

    :goto_16
    const/16 v16, 0x0

    :goto_17
    :try_start_14
    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    iget-object v7, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;

    if-eqz v7, :cond_1f

    iget-object v7, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;

    const/4 v8, -0x4

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "network exception: "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v8, v10}, Lcom/alibaba/sdk/android/feedback/xblink/c/b;->a(ILjava/lang/String;)V

    :cond_1f
    sget-object v7, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->reset()V

    new-instance v2, Lcom/alibaba/sdk/android/feedback/xblink/c/f;

    invoke-direct {v2, v1, v4}, Lcom/alibaba/sdk/android/feedback/xblink/c/f;-><init>(Lcom/alibaba/sdk/android/feedback/xblink/c/c;Ljava/lang/String;)V

    throw v2
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_8

    :catch_1b
    move-exception v0

    move-object v2, v0

    const/4 v6, 0x0

    const/4 v10, 0x0

    :goto_18
    const/4 v11, 0x0

    const/16 v16, 0x0

    :goto_19
    :try_start_15
    iget-object v3, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;

    if-eqz v3, :cond_20

    iget-object v3, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;

    const/4 v4, -0x3

    const-string v7, "ssl handshake exception"

    invoke-virtual {v3, v4, v7}, Lcom/alibaba/sdk/android/feedback/xblink/c/b;->a(ILjava/lang/String;)V

    :cond_20
    invoke-virtual {v2}, Ljavax/net/ssl/SSLHandshakeException;->getCause()Ljava/lang/Throwable;

    move-result-object v2
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_7

    if-nez v2, :cond_25

    if-eqz v11, :cond_21

    :try_start_16
    invoke-virtual {v11}, Ljava/io/DataInputStream;->close()V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_1c

    goto :goto_1a

    :catch_1c
    move-exception v0

    move-object v2, v0

    sget-object v3, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_21
    :goto_1a
    if-eqz v16, :cond_22

    :try_start_17
    invoke-virtual/range {v16 .. v16}, Ljava/io/InputStream;->close()V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_1d

    goto :goto_1b

    :catch_1d
    move-exception v0

    move-object v2, v0

    sget-object v3, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_22
    :goto_1b
    if-eqz v6, :cond_23

    :try_start_18
    invoke-virtual {v6}, Ljava/util/zip/GZIPInputStream;->close()V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_1e

    goto :goto_1c

    :catch_1e
    move-exception v0

    move-object v2, v0

    sget-object v3, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_23
    :goto_1c
    :try_start_19
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_1f

    goto :goto_1d

    :catch_1f
    move-exception v0

    move-object v2, v0

    sget-object v3, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1d
    if-eqz v10, :cond_24

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_24
    new-instance v2, Lcom/alibaba/sdk/android/feedback/xblink/c/i;

    invoke-direct {v2}, Lcom/alibaba/sdk/android/feedback/xblink/c/i;-><init>()V

    return-object v2

    :cond_25
    :try_start_1a
    throw v2
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_6

    :catchall_6
    move-exception v0

    move-object v2, v0

    :try_start_1b
    new-instance v3, Lcom/alibaba/sdk/android/feedback/xblink/c/e;

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v1, v2}, Lcom/alibaba/sdk/android/feedback/xblink/c/e;-><init>(Lcom/alibaba/sdk/android/feedback/xblink/c/c;Ljava/lang/String;)V

    throw v3
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_7

    :catchall_7
    move-exception v0

    move-object v2, v0

    goto :goto_22

    :catch_20
    move-exception v0

    move-object v2, v0

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v11, 0x0

    :goto_1e
    const/16 v16, 0x0

    :goto_1f
    :try_start_1c
    iget-object v4, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;

    if-eqz v4, :cond_26

    iget-object v4, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;

    const/4 v7, -0x2

    const-string v8, "connect file is too large"

    invoke-virtual {v4, v7, v8}, Lcom/alibaba/sdk/android/feedback/xblink/c/b;->a(ILjava/lang/String;)V

    :cond_26
    throw v2

    :catch_21
    move-exception v0

    move-object v2, v0

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v11, 0x0

    :goto_20
    const/16 v16, 0x0

    :goto_21
    iget-object v7, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;

    if-eqz v7, :cond_27

    iget-object v7, v1, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;

    const/4 v8, -0x1

    invoke-virtual {v7, v8, v4}, Lcom/alibaba/sdk/android/feedback/xblink/c/b;->a(ILjava/lang/String;)V

    :cond_27
    throw v2
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_8

    :catchall_8
    move-exception v0

    move-object v2, v0

    move-object v10, v11

    move-object v11, v6

    move-object/from16 v6, v16

    move-object/from16 v16, v3

    :goto_22
    if-eqz v11, :cond_28

    :try_start_1d
    invoke-virtual {v11}, Ljava/io/DataInputStream;->close()V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_22

    goto :goto_23

    :catch_22
    move-exception v0

    move-object v3, v0

    sget-object v4, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_28
    :goto_23
    if-eqz v16, :cond_29

    :try_start_1e
    invoke-virtual/range {v16 .. v16}, Ljava/io/InputStream;->close()V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_23

    goto :goto_24

    :catch_23
    move-exception v0

    move-object v3, v0

    sget-object v4, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_29
    :goto_24
    if-eqz v6, :cond_2a

    :try_start_1f
    invoke-virtual {v6}, Ljava/util/zip/GZIPInputStream;->close()V
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_24

    goto :goto_25

    :catch_24
    move-exception v0

    move-object v3, v0

    sget-object v4, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2a
    :goto_25
    :try_start_20
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_25

    goto :goto_26

    :catch_25
    move-exception v0

    move-object v3, v0

    sget-object v4, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_26
    if-eqz v10, :cond_2b

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_2b
    throw v2
.end method


# virtual methods
.method public a(Lcom/alibaba/sdk/android/feedback/xblink/c/h;)Lcom/alibaba/sdk/android/feedback/xblink/c/i;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a(Lcom/alibaba/sdk/android/feedback/xblink/c/h;Lcom/alibaba/sdk/android/feedback/xblink/c/b;)Lcom/alibaba/sdk/android/feedback/xblink/c/i;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/alibaba/sdk/android/feedback/xblink/c/h;Lcom/alibaba/sdk/android/feedback/xblink/c/b;)Lcom/alibaba/sdk/android/feedback/xblink/c/i;
    .locals 6

    const-string v0, ""

    if-eqz p1, :cond_2

    iput-object p2, p0, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->c:Lcom/alibaba/sdk/android/feedback/xblink/c/b;

    const/4 p2, 0x0

    iput p2, p0, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->b:I

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/feedback/xblink/c/h;->h()I

    move-result v1

    :goto_0
    if-ge p2, v1, :cond_1

    :try_start_0
    invoke-direct {p0, p1}, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->b(Lcom/alibaba/sdk/android/feedback/xblink/c/h;)Lcom/alibaba/sdk/android/feedback/xblink/c/i;

    move-result-object p1
    :try_end_0
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/f; {:try_start_0 .. :try_end_0} :catch_3
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/d; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/g; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/alibaba/sdk/android/feedback/xblink/c/e; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    sget-object p2, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_1

    :catch_1
    move-exception p1

    sget-object p2, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_1

    :catch_2
    move-exception p1

    sget-object p2, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    :goto_1
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :catch_3
    move-exception v2

    sget-object v3, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->a()Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object v2, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "retryTime: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    add-int/lit8 p2, p2, 0x1

    mul-int/lit8 v2, p2, 0x2

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_4

    goto :goto_0

    :catch_4
    sget-object v2, Lcom/alibaba/sdk/android/feedback/xblink/c/c;->a:Ljava/lang/String;

    const-string v3, "HttpConnector retry Sleep has been interrupted, go ahead"

    invoke-static {v2, v3}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    :goto_2
    new-instance p1, Lcom/alibaba/sdk/android/feedback/xblink/c/i;

    invoke-direct {p1}, Lcom/alibaba/sdk/android/feedback/xblink/c/i;-><init>()V

    return-object p1

    :cond_2
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Http connect error, request is null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
