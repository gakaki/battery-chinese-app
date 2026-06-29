.class public Lcom/taobao/sophix/e/a;
.super Ljava/lang/Object;
.source "Sophix"


# direct methods
.method private static a(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 8

    const-string v0, "UTF-8"

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 147
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".decrypt"

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    invoke-static {v3, v4, v5}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 148
    :try_start_1
    new-instance v4, Ljavax/crypto/spec/IvParameterSpec;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-direct {v4, p2}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 149
    new-instance p2, Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    const-string v0, "AES"

    invoke-direct {p2, p1, v0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    const-string p1, "AES/CBC/PKCS7PADDING"

    .line 150
    invoke-static {p1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p1

    const/4 v0, 0x2

    .line 151
    invoke-virtual {p1, v0, p2, v4}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 152
    new-instance p2, Ljava/io/FileInputStream;

    invoke-direct {p2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 153
    :try_start_2
    new-instance v0, Ljavax/crypto/CipherInputStream;

    invoke-direct {v0, p2, p1}, Ljavax/crypto/CipherInputStream;-><init>(Ljava/io/InputStream;Ljavax/crypto/Cipher;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 154
    :try_start_3
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/16 v4, 0x400

    :try_start_4
    new-array v4, v4, [B

    .line 157
    :goto_0
    invoke-virtual {v0, v4}, Ljavax/crypto/CipherInputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_0

    .line 158
    invoke-virtual {p1, v4, v1, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    goto :goto_2

    :catch_0
    move-exception v4

    goto :goto_1

    :catchall_0
    move-exception p0

    move-object p1, v2

    goto :goto_3

    :catch_1
    move-exception v4

    move-object p1, v2

    goto :goto_1

    :catchall_1
    move-exception p0

    move-object p1, v2

    move-object v0, p1

    goto :goto_3

    :catch_2
    move-exception v4

    move-object p1, v2

    move-object v0, p1

    goto :goto_1

    :catch_3
    move-exception v4

    move-object p1, v2

    move-object p2, p1

    move-object v0, p2

    goto :goto_1

    :catchall_2
    move-exception p0

    move-object p1, v2

    move-object v0, p1

    goto :goto_4

    :catch_4
    move-exception v4

    move-object p1, v2

    move-object p2, p1

    move-object v0, p2

    move-object v3, v0

    :goto_1
    :try_start_5
    const-string v5, "DecryptUtils"

    const-string v6, "decryptByPair decrypt hotfix patch file error"

    new-array v7, v1, [Ljava/lang/Object;

    .line 162
    invoke-static {v5, v6, v4, v7}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    if-eqz v3, :cond_1

    .line 164
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 167
    :cond_1
    :goto_2
    invoke-static {p2}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 168
    invoke-static {v0}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 169
    invoke-static {p1}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    if-eqz v1, :cond_2

    .line 172
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-object v3

    :cond_2
    return-object v2

    :catchall_3
    move-exception p0

    :goto_3
    move-object v2, p2

    .line 167
    :goto_4
    invoke-static {v2}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 168
    invoke-static {v0}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 169
    invoke-static {p1}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 170
    throw p0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7

    .line 179
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    const/4 v1, 0x0

    .line 185
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".ldecrypt"

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    invoke-static {v2, v3, v4}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    const-string v3, "AES/ECB/PKCS5Padding"

    .line 186
    invoke-static {v3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v3

    .line 187
    new-instance v4, Ljavax/crypto/spec/SecretKeySpec;

    const-string v5, "UTF-8"

    invoke-virtual {p1, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    const-string v5, "AES"

    invoke-direct {v4, p1, v5}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    const/4 p1, 0x2

    .line 188
    new-instance v5, Ljava/security/SecureRandom;

    invoke-direct {v5}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v3, p1, v4, v5}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/SecureRandom;)V

    .line 190
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 191
    :try_start_2
    new-instance v4, Ljavax/crypto/CipherInputStream;

    invoke-direct {v4, p1, v3}, Ljavax/crypto/CipherInputStream;-><init>(Ljava/io/InputStream;Ljavax/crypto/Cipher;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 192
    :try_start_3
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/16 v1, 0x400

    :try_start_4
    new-array v1, v1, [B

    .line 195
    :goto_0
    invoke-virtual {v4, v1}, Ljavax/crypto/CipherInputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_0

    .line 196
    invoke-virtual {v3, v1, p0, v5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 198
    :cond_0
    invoke-virtual {v2, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 205
    invoke-static {p1}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 206
    invoke-static {v4}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 207
    invoke-static {v3}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    return p0

    :catch_0
    move-exception v0

    goto :goto_2

    :catchall_0
    move-exception p0

    move-object v3, v1

    goto :goto_4

    :catch_1
    move-exception v0

    move-object v3, v1

    goto :goto_2

    :catchall_1
    move-exception p0

    move-object v3, v1

    move-object v4, v3

    goto :goto_4

    :catch_2
    move-exception v0

    move-object v3, v1

    goto :goto_1

    :catch_3
    move-exception v0

    move-object p1, v1

    move-object v3, p1

    :goto_1
    move-object v4, v3

    :goto_2
    move-object v1, v2

    goto :goto_3

    :catchall_2
    move-exception p0

    move-object v3, v1

    move-object v4, v3

    goto :goto_5

    :catch_4
    move-exception v0

    move-object p1, v1

    move-object v3, p1

    move-object v4, v3

    :goto_3
    if-eqz v1, :cond_1

    .line 201
    :try_start_5
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_1
    const-string v1, "DecryptUtils"

    const-string v2, "aesDecrypt"

    new-array v5, p0, [Ljava/lang/Object;

    .line 203
    invoke-static {v1, v2, v0, v5}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 205
    invoke-static {p1}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 206
    invoke-static {v4}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 207
    invoke-static {v3}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    return p0

    :catchall_3
    move-exception p0

    :goto_4
    move-object v1, p1

    .line 205
    :goto_5
    invoke-static {v1}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 206
    invoke-static {v4}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 207
    invoke-static {v3}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 208
    throw p0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 37
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 38
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 39
    invoke-static {p2, p3}, Lcom/taobao/sophix/e/a;->b(Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 41
    iget-object p2, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    .line 42
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    .line 43
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/taobao/sophix/e/a;->c(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 45
    invoke-static {p3, p2, p1}, Lcom/taobao/sophix/e/a;->a(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 47
    invoke-virtual {p1, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static b(Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 57
    :try_start_0
    invoke-static {p0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    const-string v3, "RSA"

    .line 58
    invoke-static {v3}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v3

    .line 59
    new-instance v4, Ljava/security/spec/PKCS8EncodedKeySpec;

    invoke-static {p1, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    invoke-direct {v4, p1}, Ljava/security/spec/PKCS8EncodedKeySpec;-><init>([B)V

    .line 60
    invoke-virtual {v3, v4}, Ljava/security/KeyFactory;->generatePrivate(Ljava/security/spec/KeySpec;)Ljava/security/PrivateKey;

    move-result-object p1

    const-string v3, "RSA/ECB/PKCS1Padding"

    .line 62
    invoke-static {v3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v3

    .line 63
    invoke-virtual {v3, v0, p1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 64
    invoke-virtual {v3, p0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    new-array p1, v2, [Ljava/lang/Object;

    const-string v3, "DecryptUtils"

    const-string v4, "decryptFileToken"

    .line 66
    invoke-static {v3, v4, p0, p1}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    move-object p0, v1

    :goto_0
    if-eqz p0, :cond_0

    .line 72
    :try_start_1
    new-instance p1, Ljava/lang/String;

    const-string v3, "utf-8"

    invoke-direct {p1, p0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string p0, "\\|"

    .line 73
    invoke-virtual {p1, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 74
    array-length p1, p0

    if-ne p1, v0, :cond_0

    .line 75
    aget-object p1, p0, v2

    const/4 v0, 0x1

    .line 76
    aget-object p0, p0, v0

    .line 77
    new-instance v0, Landroid/util/Pair;

    invoke-direct {v0, p1, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    :catch_1
    move-exception p0

    .line 80
    invoke-virtual {p0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    :cond_0
    return-object v1
.end method

.method private static c(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 10

    const-string v0, "unZipSingleFile unZip hotfix patch file error"

    const-string v1, "DecryptUtils"

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 90
    :try_start_0
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 91
    :try_start_1
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "unZipSingleFile file don\'t exist"

    new-array p1, v2, [Ljava/lang/Object;

    .line 92
    invoke-static {v1, p0, p1}, Lcom/taobao/sophix/e/d;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 134
    invoke-static {v3}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 135
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    return-object v3

    .line 95
    :cond_0
    :try_start_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "unzip"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 96
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 97
    invoke-static {p1}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;)V

    .line 98
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_1

    .line 99
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 102
    :cond_1
    new-instance p1, Ljava/util/zip/ZipInputStream;

    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p1, v5}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 105
    :goto_0
    :try_start_3
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 106
    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v6

    .line 107
    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 108
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v6, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 109
    new-instance v6, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 110
    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    goto :goto_0

    .line 112
    :cond_2
    new-instance v5, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 113
    invoke-virtual {v5}, Ljava/io/File;->createNewFile()Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 116
    :try_start_4
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const/16 v7, 0x400

    :try_start_5
    new-array v7, v7, [B

    .line 119
    :goto_1
    invoke-virtual {p1, v7}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_3

    .line 120
    invoke-virtual {v6, v7, v2, v8}, Ljava/io/FileOutputStream;->write([BII)V

    .line 121
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->flush()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_1

    .line 127
    :cond_3
    :try_start_6
    invoke-static {v6}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 134
    invoke-static {p1}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 135
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    return-object v5

    :catchall_0
    move-exception p0

    goto :goto_3

    :catch_0
    move-exception v5

    goto :goto_2

    :catchall_1
    move-exception p0

    move-object v6, v3

    goto :goto_3

    :catch_1
    move-exception v5

    move-object v6, v3

    :goto_2
    :try_start_7
    new-array v7, v2, [Ljava/lang/Object;

    .line 125
    invoke-static {v1, v0, v5, v7}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 127
    :try_start_8
    invoke-static {v6}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    goto/16 :goto_0

    :goto_3
    invoke-static {v6}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 128
    throw p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catch_2
    move-exception p0

    goto :goto_4

    :catchall_2
    move-exception p0

    goto :goto_5

    :catch_3
    move-exception p0

    move-object p1, v3

    goto :goto_4

    :catchall_3
    move-exception p0

    move-object v4, v3

    goto :goto_5

    :catch_4
    move-exception p0

    move-object p1, v3

    move-object v4, p1

    :goto_4
    :try_start_9
    new-array v2, v2, [Ljava/lang/Object;

    .line 132
    invoke-static {v1, v0, p0, v2}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 134
    :cond_4
    invoke-static {p1}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 135
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    return-object v3

    :catchall_4
    move-exception p0

    move-object v3, p1

    .line 134
    :goto_5
    invoke-static {v3}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 135
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 136
    throw p0
.end method
