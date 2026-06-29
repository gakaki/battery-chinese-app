.class public final Lcom/amap/api/col/s/be;
.super Ljava/lang/Object;
.source "XXTEA.java"


# static fields
.field private static a:I = 0x4


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static a([B[B)[B
    .locals 6

    .line 49
    array-length v0, p0

    if-nez v0, :cond_0

    return-object p0

    .line 52
    :cond_0
    array-length v0, p0

    .line 53
    sget v1, Lcom/amap/api/col/s/be;->a:I

    rem-int v2, v0, v1

    sub-int v2, v1, v2

    .line 54
    div-int v3, v0, v1

    add-int/lit8 v3, v3, 0x1

    mul-int v3, v3, v1

    .line 55
    new-array v1, v3, [B

    .line 56
    array-length v4, p0

    const/4 v5, 0x0

    invoke-static {p0, v5, v1, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_0
    if-ge v0, v3, :cond_1

    int-to-byte p0, v2

    .line 58
    aput-byte p0, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 62
    :cond_1
    invoke-static {v1}, Lcom/amap/api/col/s/be;->a([B)[I

    move-result-object p0

    invoke-static {p1}, Lcom/amap/api/col/s/be;->a([B)[I

    move-result-object p1

    invoke-static {p0, p1}, Lcom/amap/api/col/s/be;->a([I[I)[I

    move-result-object p0

    .line 61
    invoke-static {p0}, Lcom/amap/api/col/s/be;->a([I)[B

    move-result-object p0

    return-object p0
.end method

.method private static a([I)[B
    .locals 5

    .line 169
    array-length v0, p0

    shl-int/lit8 v0, v0, 0x2

    .line 181
    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    ushr-int/lit8 v3, v2, 0x2

    .line 184
    aget v3, p0, v3

    and-int/lit8 v4, v2, 0x3

    shl-int/lit8 v4, v4, 0x3

    ushr-int/2addr v3, v4

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private static a([B)[I
    .locals 7

    .line 149
    array-length v0, p0

    ushr-int/lit8 v0, v0, 0x2

    .line 152
    new-array v0, v0, [I

    .line 154
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    ushr-int/lit8 v3, v2, 0x2

    .line 156
    aget v4, v0, v3

    aget-byte v5, p0, v2

    and-int/lit16 v5, v5, 0xff

    and-int/lit8 v6, v2, 0x3

    shl-int/lit8 v6, v6, 0x3

    shl-int/2addr v5, v6

    or-int/2addr v4, v5

    aput v4, v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static a([I[I)[I
    .locals 13

    .line 74
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    if-gtz v0, :cond_0

    return-object p0

    .line 79
    :cond_0
    array-length v1, p1

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-ge v1, v2, :cond_1

    new-array v1, v2, [I

    .line 82
    array-length v2, p1

    invoke-static {p1, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object p1, v1

    .line 85
    :cond_1
    aget v1, p0, v0

    const/16 v2, 0x34

    add-int/lit8 v4, v0, 0x1

    .line 86
    div-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x6

    const/4 v4, 0x0

    :goto_0
    add-int/lit8 v5, v2, -0x1

    if-lez v2, :cond_3

    const v2, -0x61c88647

    add-int/2addr v4, v2

    ushr-int/lit8 v2, v4, 0x2

    and-int/lit8 v2, v2, 0x3

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v0, :cond_2

    add-int/lit8 v7, v6, 0x1

    .line 92
    aget v8, p0, v7

    .line 93
    aget v9, p0, v6

    ushr-int/lit8 v10, v1, 0x5

    shl-int/lit8 v11, v8, 0x2

    xor-int/2addr v10, v11

    ushr-int/lit8 v11, v8, 0x3

    shl-int/lit8 v12, v1, 0x4

    xor-int/2addr v11, v12

    add-int/2addr v10, v11

    xor-int/2addr v8, v4

    and-int/lit8 v11, v6, 0x3

    xor-int/2addr v11, v2

    aget v11, p1, v11

    xor-int/2addr v1, v11

    add-int/2addr v8, v1

    xor-int v1, v10, v8

    add-int/2addr v1, v9

    aput v1, p0, v6

    move v6, v7

    goto :goto_1

    .line 96
    :cond_2
    aget v7, p0, v3

    .line 97
    aget v8, p0, v0

    ushr-int/lit8 v9, v1, 0x5

    shl-int/lit8 v10, v7, 0x2

    xor-int/2addr v9, v10

    ushr-int/lit8 v10, v7, 0x3

    shl-int/lit8 v11, v1, 0x4

    xor-int/2addr v10, v11

    add-int/2addr v9, v10

    xor-int/2addr v7, v4

    and-int/lit8 v6, v6, 0x3

    xor-int/2addr v2, v6

    aget v2, p1, v2

    xor-int/2addr v1, v2

    add-int/2addr v7, v1

    xor-int v1, v9, v7

    add-int/2addr v1, v8

    aput v1, p0, v0

    move v2, v5

    goto :goto_0

    :cond_3
    return-object p0
.end method
