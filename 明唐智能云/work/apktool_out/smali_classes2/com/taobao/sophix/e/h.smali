.class public Lcom/taobao/sophix/e/h;
.super Ljava/lang/Object;
.source "Sophix"


# direct methods
.method private static a()Ljava/security/PublicKey;
    .locals 6

    const-string v0, "getPublicKey"

    const-string v1, "SecurityUtils"

    .line 117
    :try_start_0
    sget-object v2, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v2}, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 118
    sget-object v3, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v3}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x40

    .line 120
    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    const-string v3, "X.509"

    .line 121
    invoke-static {v3}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v3

    .line 122
    new-instance v4, Ljava/io/ByteArrayInputStream;

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    const/4 v5, 0x0

    aget-object v2, v2, v5

    invoke-virtual {v2}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v2

    invoke-direct {v4, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 123
    invoke-virtual {v3, v4}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v2

    check-cast v2, Ljava/security/cert/X509Certificate;

    .line 124
    invoke-virtual {v2}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v2

    .line 128
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception v2

    .line 126
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static a(Ljava/io/File;Ljava/lang/String;)V
    .locals 2

    .line 157
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "-md5"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p1}, Lcom/taobao/sophix/e/i;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static a(Ljava/util/jar/JarFile;Ljava/util/jar/JarEntry;)V
    .locals 1

    .line 91
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/util/jar/JarFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 p1, 0x2000

    :try_start_1
    new-array p1, p1, [B

    .line 93
    :goto_0
    invoke-virtual {p0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-lez v0, :cond_0

    goto :goto_0

    .line 96
    :cond_0
    invoke-static {p0}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    return-void

    :catchall_0
    move-exception p1

    goto :goto_1

    :catchall_1
    move-exception p1

    const/4 p0, 0x0

    :goto_1
    invoke-static {p0}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 97
    throw p1
.end method

.method public static a(Ljava/io/File;)Z
    .locals 9

    const-string v0, "verifyPatchLegal"

    const-string v1, "SecurityUtils"

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 40
    :try_start_0
    new-instance v4, Ljava/util/jar/JarFile;

    invoke-direct {v4, p0}, Ljava/util/jar/JarFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 41
    :try_start_1
    invoke-virtual {v4}, Ljava/util/jar/JarFile;->getManifest()Ljava/util/jar/Manifest;

    move-result-object v3

    const/4 v5, 0x1

    if-eqz v3, :cond_8

    .line 42
    invoke-virtual {v3}, Ljava/util/jar/Manifest;->getEntries()Ljava/util/Map;

    move-result-object v3

    if-nez v3, :cond_0

    goto/16 :goto_1

    .line 47
    :cond_0
    invoke-virtual {v4}, Ljava/util/jar/JarFile;->entries()Ljava/util/Enumeration;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    if-eqz v6, :cond_7

    .line 48
    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/jar/JarEntry;

    .line 49
    invoke-virtual {v6}, Ljava/util/jar/JarEntry;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_0

    .line 52
    :cond_2
    invoke-virtual {v6}, Ljava/util/jar/JarEntry;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "META-INF"

    .line 53
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_0

    :cond_3
    const-string v7, ".dex"

    .line 58
    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    const-string v7, "classes.dex"

    .line 59
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    goto :goto_0

    .line 63
    :cond_4
    invoke-virtual {v4, v6}, Ljava/util/jar/JarFile;->getJarEntry(Ljava/lang/String;)Ljava/util/jar/JarEntry;

    move-result-object v7

    const/4 v8, 0x2

    if-nez v7, :cond_5

    new-array p0, v8, [Ljava/lang/Object;

    const-string v3, "jarEntry not exist in patch"

    aput-object v3, p0, v2

    aput-object v6, p0, v5

    .line 65
    invoke-static {v1, v0, p0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 84
    invoke-static {v4}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V

    return v2

    .line 68
    :cond_5
    :try_start_2
    invoke-static {v4, v7}, Lcom/taobao/sophix/e/h;->a(Ljava/util/jar/JarFile;Ljava/util/jar/JarEntry;)V

    .line 69
    invoke-virtual {v7}, Ljava/util/jar/JarEntry;->getCertificates()[Ljava/security/cert/Certificate;

    move-result-object v7

    if-nez v7, :cond_6

    new-array p0, v8, [Ljava/lang/Object;

    const-string v3, "no certs in META-INF"

    aput-object v3, p0, v2

    aput-object v6, p0, v5

    .line 71
    invoke-static {v1, v0, p0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 84
    invoke-static {v4}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V

    return v2

    .line 74
    :cond_6
    :try_start_3
    invoke-static {p0, v7}, Lcom/taobao/sophix/e/h;->a(Ljava/io/File;[Ljava/security/cert/Certificate;)Z

    move-result v7

    if-nez v7, :cond_1

    new-array p0, v8, [Ljava/lang/Object;

    const-string v3, "certs no match in META-INF"

    aput-object v3, p0, v2

    aput-object v6, p0, v5

    .line 75
    invoke-static {v1, v0, p0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 84
    invoke-static {v4}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V

    return v2

    :cond_7
    invoke-static {v4}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V

    return v5

    :cond_8
    :goto_1
    :try_start_4
    new-array p0, v5, [Ljava/lang/Object;

    const-string v3, "no META-INF"

    aput-object v3, p0, v2

    .line 43
    invoke-static {v1, v0, p0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 84
    invoke-static {v4}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V

    return v2

    :catchall_0
    move-exception p0

    move-object v3, v4

    goto :goto_3

    :catch_0
    move-exception p0

    move-object v3, v4

    goto :goto_2

    :catchall_1
    move-exception p0

    goto :goto_3

    :catch_1
    move-exception p0

    :goto_2
    :try_start_5
    new-array v4, v2, [Ljava/lang/Object;

    .line 81
    invoke-static {v1, v0, p0, v4}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 84
    invoke-static {v3}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V

    return v2

    :goto_3
    invoke-static {v3}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V

    .line 85
    throw p0
.end method

.method private static a(Ljava/io/File;[Ljava/security/cert/Certificate;)Z
    .locals 8

    .line 101
    invoke-static {}, Lcom/taobao/sophix/e/h;->a()Ljava/security/PublicKey;

    move-result-object v0

    .line 102
    array-length v1, p1

    const/4 v2, 0x0

    if-lez v1, :cond_0

    .line 103
    array-length v1, p1

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    :goto_0
    if-ltz v1, :cond_0

    .line 105
    :try_start_0
    aget-object v4, p1, v1

    invoke-virtual {v4, v0}, Ljava/security/cert/Certificate;->verify(Ljava/security/PublicKey;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v3

    :catch_0
    move-exception v4

    .line 108
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    new-array v6, v2, [Ljava/lang/Object;

    const-string v7, "SecurityUtils"

    invoke-static {v7, v5, v4, v6}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_0
    return v2
.end method

.method public static b(Ljava/io/File;)Z
    .locals 3

    .line 144
    invoke-static {p0}, Lcom/taobao/sophix/e/e;->a(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 145
    sget-object v1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "-md5"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    invoke-static {v1, p0, v2}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz v0, :cond_0

    .line 146
    invoke-static {v0, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static c(Ljava/io/File;)V
    .locals 3

    .line 153
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "-md5"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/taobao/sophix/e/e;->a(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lcom/taobao/sophix/e/i;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
