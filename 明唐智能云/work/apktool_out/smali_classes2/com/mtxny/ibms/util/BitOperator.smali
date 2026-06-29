.class public Lcom/mtxny/ibms/util/BitOperator;
.super Ljava/lang/Object;
.source "BitOperator.java"


# instance fields
.field final WORD:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 8
    iput v0, p0, Lcom/mtxny/ibms/util/BitOperator;->WORD:I

    return-void
.end method

.method public static msgHeaderGetBodyLength([B)I
    .locals 2

    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    aget-byte v1, p0, v1

    invoke-static {v1}, Lcom/mtxny/ibms/util/ByteUtil;->byteToBit(B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    aget-byte p0, p0, v1

    invoke-static {p0}, Lcom/mtxny/ibms/util/ByteUtil;->byteToBit(B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x6

    .line 29
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x2

    .line 31
    invoke-static {p0, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static numToByteArray(JI)[B
    .locals 6

    .line 14
    new-array v0, p2, [B

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_0

    sub-int v2, p2, v1

    add-int/lit8 v2, v2, -0x1

    mul-int/lit8 v2, v2, 0x8

    shr-long v2, p0, v2

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    long-to-int v3, v2

    int-to-byte v2, v3

    .line 16
    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public byte2Float([B)F
    .locals 2

    const/4 v0, 0x3

    .line 298
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    const/4 v1, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    add-int/2addr v0, v1

    const/4 v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    add-int/2addr v0, v1

    const/4 v1, 0x0

    aget-byte p1, p1, v1

    and-int/lit16 p1, p1, 0xff

    add-int/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    return p1
.end method

.method public byteBE2Float([B)F
    .locals 5

    const/4 v0, 0x0

    .line 304
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    int-to-long v0, v0

    const/4 v2, 0x1

    .line 306
    aget-byte v2, p1, v2

    int-to-long v2, v2

    const/16 v4, 0x8

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    long-to-int v1, v0

    const v0, 0xffff

    and-int/2addr v0, v1

    int-to-long v0, v0

    const/4 v2, 0x2

    .line 308
    aget-byte v2, p1, v2

    int-to-long v2, v2

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    long-to-int v1, v0

    const v0, 0xffffff

    and-int/2addr v0, v1

    int-to-long v0, v0

    const/4 v2, 0x3

    .line 310
    aget-byte p1, p1, v2

    int-to-long v2, p1

    const/16 p1, 0x18

    shl-long/2addr v2, p1

    or-long/2addr v0, v2

    long-to-int p1, v0

    .line 311
    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    return p1
.end method

.method public byteToInteger([B)I
    .locals 2

    .line 69
    array-length v0, p1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    .line 70
    aget-byte p1, p1, v0

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/util/BitOperator;->oneByteToInteger(B)I

    move-result p1

    goto :goto_0

    .line 71
    :cond_0
    array-length v0, p1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 72
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/util/BitOperator;->twoBytesToInteger([B)I

    move-result p1

    goto :goto_0

    .line 73
    :cond_1
    array-length v0, p1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 74
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/util/BitOperator;->threeBytesToInteger([B)I

    move-result p1

    goto :goto_0

    .line 75
    :cond_2
    array-length v0, p1

    const/4 v1, 0x4

    if-ne v0, v1, :cond_3

    .line 76
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/util/BitOperator;->fourBytesToInteger([B)I

    move-result p1

    goto :goto_0

    .line 78
    :cond_3
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/util/BitOperator;->fourBytesToInteger([B)I

    move-result p1

    :goto_0
    return p1
.end method

.method public bytes2Long([B)J
    .locals 6

    .line 169
    array-length v0, p1

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    add-int/lit8 v4, v0, -0x1

    sub-int/2addr v4, v3

    mul-int/lit8 v4, v4, 0x8

    if-nez v4, :cond_0

    .line 174
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    goto :goto_1

    .line 176
    :cond_0
    aget-byte v5, p1, v3

    and-int/lit16 v5, v5, 0xff

    shl-int v4, v5, v4

    :goto_1
    int-to-long v4, v4

    add-long/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-wide v1
.end method

.method public concatAll(Ljava/util/List;)[B
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[B>;)[B"
        }
    .end annotation

    .line 281
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    if-eqz v3, :cond_0

    .line 283
    array-length v3, v3

    add-int/2addr v2, v3

    goto :goto_0

    .line 286
    :cond_1
    new-array v0, v2, [B

    .line 288
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v2, 0x0

    :cond_2
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    if-eqz v3, :cond_2

    .line 290
    array-length v4, v3

    invoke-static {v3, v1, v0, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 291
    array-length v3, v3

    add-int/2addr v2, v3

    goto :goto_1

    :cond_3
    return-object v0
.end method

.method public varargs concatAll([B[[B)[B
    .locals 6

    .line 256
    array-length v0, p1

    .line 257
    array-length v1, p2

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p2, v3

    if-eqz v4, :cond_0

    .line 259
    array-length v4, v4

    add-int/2addr v0, v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 262
    :cond_1
    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    .line 263
    array-length p1, p1

    .line 264
    array-length v1, p2

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v1, :cond_3

    aget-object v4, p2, v3

    if-eqz v4, :cond_2

    .line 266
    array-length v5, v4

    invoke-static {v4, v2, v0, p1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 267
    array-length v4, v4

    add-int/2addr p1, v4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    return-object v0
.end method

.method public fourBytesToInteger([B)I
    .locals 4

    const/4 v0, 0x0

    .line 135
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    .line 136
    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x2

    .line 137
    aget-byte v2, p1, v2

    and-int/lit16 v2, v2, 0xff

    const/4 v3, 0x3

    .line 138
    aget-byte p1, p1, v3

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 v0, v0, 0x18

    shl-int/lit8 v1, v1, 0x10

    add-int/2addr v0, v1

    shl-int/lit8 v1, v2, 0x8

    add-int/2addr v0, v1

    add-int/2addr v0, p1

    return v0
.end method

.method public fourBytesToLong([B)J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 153
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    .line 154
    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x2

    .line 155
    aget-byte v2, p1, v2

    and-int/lit16 v2, v2, 0xff

    const/4 v3, 0x3

    .line 156
    aget-byte p1, p1, v3

    and-int/lit16 p1, p1, 0xff

    int-to-long v3, v0

    const/16 v0, 0x18

    shl-long/2addr v3, v0

    shl-int/lit8 v0, v1, 0x10

    int-to-long v0, v0

    add-long/2addr v3, v0

    shl-int/lit8 v0, v2, 0x8

    int-to-long v0, v0

    add-long/2addr v3, v0

    int-to-long v0, p1

    add-long/2addr v3, v0

    return-wide v3
.end method

.method public getBitAt(II)I
    .locals 2

    if-ltz p2, :cond_1

    const/16 v0, 0x20

    if-ge p2, v0, :cond_0

    const/4 v0, 0x1

    shl-int/2addr v0, p2

    and-int/2addr p1, v0

    shr-int/2addr p1, p2

    return p1

    .line 339
    :cond_0
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "max index is 31,but "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 337
    :cond_1
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "min index is 0,but "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getBitAtS(II)I
    .locals 1

    .line 345
    invoke-static {p1}, Ljava/lang/Integer;->toBinaryString(I)Ljava/lang/String;

    move-result-object p1

    .line 346
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public getBitRange(III)I
    .locals 2

    if-ltz p2, :cond_1

    const/16 v0, 0x20

    if-ge p3, v0, :cond_0

    add-int/lit8 v1, p3, 0x1

    rsub-int/lit8 v1, v1, 0x20

    shl-int/2addr p1, v1

    sub-int/2addr p3, p2

    add-int/lit8 p3, p3, 0x1

    sub-int/2addr v0, p3

    ushr-int/2addr p1, v0

    return p1

    .line 330
    :cond_0
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "max index is 31,but end = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 328
    :cond_1
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "min index is 0,but start = "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getCheckSum4JT808([BII)I
    .locals 3

    if-ltz p2, :cond_1

    .line 315
    array-length v0, p1

    if-gt p3, v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    if-ge p2, p3, :cond_0

    .line 320
    aget-byte v1, p1, p2

    xor-int/2addr v0, v1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return v0

    .line 316
    :cond_1
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCheckSum4JT808 error : index out of bounds(start="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ",end="

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ",bytes length="

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getIntIPValue(Ljava/lang/String;)[I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "[.]"

    .line 223
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x4

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 227
    aget-object v2, p1, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x1

    aget-object v2, p1, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x2

    aget-object v2, p1, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x3

    aget-object p1, p1, v1

    .line 228
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    aput p1, v0, v1

    return-object v0
.end method

.method public getStringIPValue([B)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 240
    aget-byte v0, p1, v0

    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/util/BitOperator;->oneByteToInteger(B)I

    move-result v0

    const/4 v1, 0x1

    .line 241
    aget-byte v1, p1, v1

    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/util/BitOperator;->oneByteToInteger(B)I

    move-result v1

    const/4 v2, 0x2

    .line 242
    aget-byte v2, p1, v2

    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/util/BitOperator;->oneByteToInteger(B)I

    move-result v2

    const/4 v3, 0x3

    .line 243
    aget-byte p1, p1, v3

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/util/BitOperator;->oneByteToInteger(B)I

    move-result p1

    .line 245
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public integerTo1Byte(I)B
    .locals 0

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    return p1
.end method

.method public integerTo1Bytes(I)[B
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [B

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    return-object v0
.end method

.method public longToBytes(J)[B
    .locals 1

    const/16 v0, 0x8

    .line 190
    invoke-virtual {p0, p1, p2, v0}, Lcom/mtxny/ibms/util/BitOperator;->longToBytes(JI)[B

    move-result-object p1

    return-object p1
.end method

.method public longToBytes(JI)[B
    .locals 9

    .line 201
    new-array v0, p3, [B

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p3, :cond_1

    add-int/lit8 v2, p3, -0x1

    sub-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x8

    const-wide/16 v3, 0xff

    if-nez v2, :cond_0

    .line 206
    aget-byte v2, v0, v1

    int-to-long v5, v2

    and-long v2, p1, v3

    add-long/2addr v5, v2

    long-to-int v2, v5

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    goto :goto_1

    .line 208
    :cond_0
    aget-byte v5, v0, v1

    int-to-long v5, v5

    ushr-long v7, p1, v2

    and-long v2, v7, v3

    add-long/2addr v5, v2

    long-to-int v2, v5

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public oneByteToInteger(B)I
    .locals 0

    and-int/lit16 p1, p1, 0xff

    return p1
.end method

.method public splitBytes([BII)[B
    .locals 4

    sub-int v0, p3, p2

    add-int/lit8 v0, v0, 0x1

    .line 351
    new-array v0, v0, [B

    move v1, p2

    :goto_0
    if-gt v1, p3, :cond_0

    sub-int v2, v1, p2

    .line 354
    aget-byte v3, p1, v1

    aput-byte v3, v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public threeBytesToInteger([B)I
    .locals 3

    const/4 v0, 0x0

    .line 118
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    .line 119
    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x2

    .line 120
    aget-byte p1, p1, v2

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 v0, v0, 0x10

    shl-int/lit8 v1, v1, 0x8

    add-int/2addr v0, v1

    add-int/2addr v0, p1

    return v0
.end method

.method public twoBytesToInteger([B)I
    .locals 2

    const/4 v0, 0x0

    .line 105
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    .line 106
    aget-byte p1, p1, v1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/2addr v0, p1

    return v0
.end method
