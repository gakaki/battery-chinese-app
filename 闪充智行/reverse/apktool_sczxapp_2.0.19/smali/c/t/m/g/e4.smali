.class public Lc/t/m/g/e4;
.super Ljava/lang/Object;
.source "TML"


# direct methods
.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 26
    :try_start_0
    invoke-static {p0}, Lc/t/m/g/s3;->a(Ljava/lang/String;)[B

    move-result-object p0

    .line 27
    invoke-static {p0}, Lc/t/m/g/e4;->a([B)[B

    move-result-object p0

    .line 28
    new-instance v0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    const-string v0, "Encrypt2Util"

    const-string v1, "dec aes base64 error."

    .line 30
    invoke-static {v0, v1, p0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string p0, ""

    return-object p0
.end method

.method public static a([B[BI)Ljavax/crypto/Cipher;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/crypto/NoSuchPaddingException;,
            Ljava/security/NoSuchAlgorithmException;,
            Ljava/security/InvalidAlgorithmParameterException;,
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 1
    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    const-string v1, "AES"

    invoke-direct {v0, p0, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    const-string p0, "AES/CBC/PKCS5Padding"

    .line 2
    invoke-static {p0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p0

    .line 3
    new-instance v1, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {v1, p1}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 4
    invoke-virtual {p0, p2, v0, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    return-object p0
.end method

.method public static a([B)[B
    .locals 2

    .line 22
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Lc/t/m/g/e4;->a([BII)[B

    move-result-object p0

    return-object p0
.end method

.method public static a([BII)[B
    .locals 7

    const/16 v0, 0x10

    .line 23
    new-array v4, v0, [B

    const/4 v1, 0x0

    .line 24
    invoke-static {p0, v1, v4, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v2, p1, 0x10

    add-int/lit8 v3, p2, -0x10

    const/4 v6, 0x2

    move-object v5, v4

    move-object v1, p0

    .line 25
    invoke-static/range {v1 .. v6}, Lc/t/m/g/e4;->a([BII[B[BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static a([BII[B[B)[B
    .locals 6

    const/4 v5, 0x2

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 21
    invoke-static/range {v0 .. v5}, Lc/t/m/g/e4;->a([BII[B[BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static a([BII[B[BI)[B
    .locals 1

    const/4 v0, 0x1

    if-eq p5, v0, :cond_1

    const/4 v0, 0x2

    if-ne p5, v0, :cond_0

    goto :goto_0

    .line 5
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "wrong mode."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    if-eqz p0, :cond_4

    .line 7
    array-length v0, p0

    if-eqz v0, :cond_4

    if-ltz p1, :cond_4

    if-gtz p2, :cond_2

    goto :goto_1

    .line 11
    :cond_2
    :try_start_0
    invoke-static {p3, p4, p5}, Lc/t/m/g/e4;->a([B[BI)Ljavax/crypto/Cipher;

    move-result-object p3

    if-nez p3, :cond_3

    .line 13
    sget-object p0, Lc/t/m/g/r3;->a:[B

    return-object p0

    .line 15
    :cond_3
    invoke-virtual {p3, p0, p1, p2}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const-string p1, "Encrypt2Util"

    const-string p2, "en-de crypt error."

    .line 17
    invoke-static {p1, p2, p0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 18
    sget-object p0, Lc/t/m/g/r3;->a:[B

    return-object p0

    .line 19
    :cond_4
    :goto_1
    sget-object p0, Lc/t/m/g/r3;->a:[B

    return-object p0
.end method

.method public static a([B[B[B)[B
    .locals 2

    .line 20
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, p1, p2}, Lc/t/m/g/e4;->a([BII[B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    :try_start_0
    const-string v0, "UTF-8"

    .line 17
    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0}, Lc/t/m/g/e4;->b([B)[B

    move-result-object p0

    .line 18
    invoke-static {p0}, Lc/t/m/g/s3;->a([B)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const-string v0, "Encrypt2Util"

    const-string v1, "enc aes base64 error."

    .line 20
    invoke-static {v0, v1, p0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string p0, ""

    return-object p0
.end method

.method public static b([B)[B
    .locals 2

    .line 3
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Lc/t/m/g/e4;->b([BII)[B

    move-result-object p0

    return-object p0
.end method

.method public static b([BII)[B
    .locals 7

    const/16 v0, 0x10

    .line 4
    :try_start_0
    invoke-static {v0}, Lc/t/m/g/i4;->a(I)[B

    move-result-object v4

    const/4 v6, 0x1

    move-object v5, v4

    move-object v1, p0

    move v2, p1

    move v3, p2

    .line 5
    invoke-static/range {v1 .. v6}, Lc/t/m/g/e4;->a([BII[B[BI)[B

    move-result-object p0

    .line 6
    invoke-static {p0}, Lc/t/m/g/b5;->a([B)Z

    move-result p1

    if-eqz p1, :cond_0

    return-object p0

    .line 10
    :cond_0
    array-length p1, v4

    array-length p2, p0

    add-int/2addr p1, p2

    new-array p1, p1, [B

    .line 11
    array-length p2, v4

    const/4 v0, 0x0

    invoke-static {v4, v0, p1, v0, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 12
    array-length p2, v4

    array-length v1, p0

    invoke-static {p0, v0, p1, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception v0

    move-object p0, v0

    const-string p1, "Encrypt2Util"

    const-string p2, "encrypt error."

    .line 15
    invoke-static {p1, p2, p0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 16
    sget-object p0, Lc/t/m/g/r3;->a:[B

    return-object p0
.end method

.method public static b([BII[B[B)[B
    .locals 6

    const/4 v5, 0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 2
    invoke-static/range {v0 .. v5}, Lc/t/m/g/e4;->a([BII[B[BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static b([B[B[B)[B
    .locals 2

    .line 1
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, p1, p2}, Lc/t/m/g/e4;->b([BII[B[B)[B

    move-result-object p0

    return-object p0
.end method
