.class public Lcom/mtxny/ibms/jt808/coding/JTT808Coding;
.super Ljava/lang/Object;
.source "JTT808Coding.java"


# static fields
.field private static final FLAG_7D:Ljava/lang/String; = " 7D"

.field private static final FLAG_7E:Ljava/lang/String; = " 7E"

.field private static FLOW_NUM:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static check808Data([B)[B
    .locals 4

    .line 205
    array-length v0, p0

    add-int/lit8 v0, v0, -0x2

    const/4 v1, 0x1

    invoke-static {p0, v1, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    .line 207
    array-length v2, p0

    add-int/lit8 v2, v2, -0x2

    array-length v3, p0

    sub-int/2addr v3, v1

    invoke-static {p0, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    invoke-static {p0}, Lcom/mtxny/ibms/util/HexUtil;->byte2HexStr([B)Ljava/lang/String;

    move-result-object p0

    .line 209
    invoke-static {v0}, Lcom/mtxny/ibms/util/HexUtil;->byte2HexStr([B)Ljava/lang/String;

    move-result-object v0

    const-string v1, " 7D 02"

    const-string v2, " 7E"

    .line 211
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, " 7D 01"

    const-string v2, " 7D"

    .line 212
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, " "

    const-string v2, ""

    .line 214
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 215
    invoke-static {v0}, Lcom/mtxny/ibms/util/HexUtil;->hexStringToByte(Ljava/lang/String;)[B

    move-result-object v0

    .line 217
    invoke-static {v0}, Lcom/mtxny/ibms/util/HexUtil;->getBCC([B)Ljava/lang/String;

    move-result-object v1

    .line 218
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public static check808Data([BZ)[B
    .locals 0

    .line 237
    invoke-static {p0}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->check808Data([B)[B

    move-result-object p0

    return-object p0
.end method

.method public static check808DataThrows([B)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 248
    array-length v0, p0

    add-int/lit8 v0, v0, -0x2

    const/4 v1, 0x1

    invoke-static {p0, v1, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    .line 250
    array-length v2, p0

    add-int/lit8 v2, v2, -0x2

    array-length v3, p0

    sub-int/2addr v3, v1

    invoke-static {p0, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    invoke-static {v1}, Lcom/mtxny/ibms/util/HexUtil;->byte2HexStr([B)Ljava/lang/String;

    move-result-object v1

    .line 252
    invoke-static {v0}, Lcom/mtxny/ibms/util/HexUtil;->byte2HexStr([B)Ljava/lang/String;

    move-result-object v0

    const-string v2, " 7D 02"

    const-string v3, " 7E"

    .line 254
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, " 7D 01"

    const-string v3, " 7D"

    .line 255
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, " "

    const-string v3, ""

    .line 257
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 258
    invoke-static {v0}, Lcom/mtxny/ibms/util/HexUtil;->hexStringToByte(Ljava/lang/String;)[B

    move-result-object v0

    .line 260
    invoke-static {v0}, Lcom/mtxny/ibms/util/HexUtil;->getBCC([B)Ljava/lang/String;

    move-result-object v2

    .line 261
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 262
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8ba1\u7b97\u6821\u9a8c\u7801\u5931\u8d25\uff1a "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/mtxny/ibms/util/HexUtil;->byte2HexStr([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static generate808(ILjava/lang/String;[B)[B
    .locals 8

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    move v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 44
    invoke-static/range {v0 .. v7}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->generate808(ILjava/lang/String;[BIJJ)[B

    move-result-object p0

    return-object p0
.end method

.method public static generate808(ILjava/lang/String;[BIJJ)[B
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [B

    const/16 v2, 0x7e

    const/4 v3, 0x0

    aput-byte v2, v1, v3

    int-to-long v4, p0

    const/4 p0, 0x2

    .line 64
    invoke-static {v4, v5, p0}, Lcom/mtxny/ibms/util/BitOperator;->numToByteArray(JI)[B

    move-result-object v2

    if-nez p2, :cond_0

    .line 68
    invoke-static {v3, p3}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->msgBodyAttributes(II)[B

    move-result-object v4

    goto :goto_0

    .line 70
    :cond_0
    array-length v4, p2

    invoke-static {v4, p3}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->msgBodyAttributes(II)[B

    move-result-object v4

    .line 73
    :goto_0
    invoke-static {p1}, Lcom/mtxny/ibms/util/BCD8421Operater;->string2Bcd(Ljava/lang/String;)[B

    move-result-object p1

    .line 75
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getSocketMsgCount()I

    move-result v5

    int-to-long v5, v5

    invoke-static {v5, v6, p0}, Lcom/mtxny/ibms/util/BitOperator;->numToByteArray(JI)[B

    move-result-object v5

    const/4 v6, 0x4

    const/4 v7, 0x3

    if-ne p3, v0, :cond_1

    .line 81
    invoke-static {p4, p5, p0}, Lcom/mtxny/ibms/util/BitOperator;->numToByteArray(JI)[B

    move-result-object p3

    .line 82
    invoke-static {p6, p7, p0}, Lcom/mtxny/ibms/util/BitOperator;->numToByteArray(JI)[B

    move-result-object p4

    const/4 p5, 0x6

    new-array p5, p5, [[B

    aput-object v2, p5, v3

    aput-object v4, p5, v0

    aput-object p1, p5, p0

    aput-object v5, p5, v7

    aput-object p3, p5, v6

    const/4 p1, 0x5

    aput-object p4, p5, p1

    .line 83
    invoke-static {p5}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object p1

    goto :goto_1

    :cond_1
    new-array p3, v6, [[B

    aput-object v2, p3, v3

    aput-object v4, p3, v0

    aput-object p1, p3, p0

    aput-object v5, p3, v7

    .line 85
    invoke-static {p3}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object p1

    :goto_1
    if-nez p2, :cond_2

    goto :goto_2

    :cond_2
    new-array p3, p0, [[B

    aput-object p1, p3, v3

    aput-object p2, p3, v0

    .line 92
    invoke-static {p3}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object p1

    .line 96
    :goto_2
    invoke-static {p1}, Lcom/mtxny/ibms/util/HexUtil;->getBCC([B)Ljava/lang/String;

    move-result-object p2

    .line 97
    invoke-static {p2}, Lcom/mtxny/ibms/util/HexUtil;->hexStringToByte(Ljava/lang/String;)[B

    move-result-object p2

    new-array p3, p0, [[B

    aput-object p1, p3, v3

    aput-object p2, p3, v0

    .line 100
    invoke-static {p3}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object p1

    .line 104
    invoke-static {p1}, Lcom/mtxny/ibms/util/HexUtil;->byte2HexStr([B)Ljava/lang/String;

    move-result-object p1

    const-string p2, " 7D"

    const-string p3, " 7D 01"

    .line 106
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, " 7E"

    const-string p3, " 7D 02"

    .line 107
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, " "

    const-string p3, ""

    .line 109
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 112
    invoke-static {p1}, Lcom/mtxny/ibms/util/HexUtil;->hexStringToByte(Ljava/lang/String;)[B

    move-result-object p1

    new-array p2, v7, [[B

    aput-object v1, p2, v3

    aput-object p1, p2, v0

    aput-object v1, p2, p0

    .line 115
    invoke-static {p2}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static generate808orSeqNo(ILjava/lang/String;[B)Lcom/mtxny/ibms/jt808/bean/Generate808andSeqBean;
    .locals 8

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    move v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 121
    invoke-static/range {v0 .. v7}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->generate808orSeqNo(ILjava/lang/String;[BIJJ)Lcom/mtxny/ibms/jt808/bean/Generate808andSeqBean;

    move-result-object p0

    return-object p0
.end method

.method public static generate808orSeqNo(ILjava/lang/String;[BIJJ)Lcom/mtxny/ibms/jt808/bean/Generate808andSeqBean;
    .locals 15

    move-object/from16 v0, p2

    move/from16 v1, p3

    const/4 v2, 0x1

    new-array v3, v2, [B

    const/16 v4, 0x7e

    const/4 v5, 0x0

    aput-byte v4, v3, v5

    move v4, p0

    int-to-long v6, v4

    const/4 v4, 0x2

    .line 141
    invoke-static {v6, v7, v4}, Lcom/mtxny/ibms/util/BitOperator;->numToByteArray(JI)[B

    move-result-object v6

    if-nez v0, :cond_0

    .line 145
    invoke-static {v5, v1}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->msgBodyAttributes(II)[B

    move-result-object v7

    goto :goto_0

    .line 147
    :cond_0
    array-length v7, v0

    invoke-static {v7, v1}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->msgBodyAttributes(II)[B

    move-result-object v7

    .line 150
    :goto_0
    invoke-static/range {p1 .. p1}, Lcom/mtxny/ibms/util/BCD8421Operater;->string2Bcd(Ljava/lang/String;)[B

    move-result-object v8

    .line 152
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getSocketMsgCount()I

    move-result v9

    int-to-long v10, v9

    .line 153
    invoke-static {v10, v11, v4}, Lcom/mtxny/ibms/util/BitOperator;->numToByteArray(JI)[B

    move-result-object v10

    const/4 v11, 0x4

    const/4 v12, 0x3

    if-ne v1, v2, :cond_1

    move-wide/from16 v13, p4

    .line 159
    invoke-static {v13, v14, v4}, Lcom/mtxny/ibms/util/BitOperator;->numToByteArray(JI)[B

    move-result-object v1

    move-wide/from16 v13, p6

    .line 160
    invoke-static {v13, v14, v4}, Lcom/mtxny/ibms/util/BitOperator;->numToByteArray(JI)[B

    move-result-object v13

    const/4 v14, 0x6

    new-array v14, v14, [[B

    aput-object v6, v14, v5

    aput-object v7, v14, v2

    aput-object v8, v14, v4

    aput-object v10, v14, v12

    aput-object v1, v14, v11

    const/4 v1, 0x5

    aput-object v13, v14, v1

    .line 161
    invoke-static {v14}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object v1

    goto :goto_1

    :cond_1
    new-array v1, v11, [[B

    aput-object v6, v1, v5

    aput-object v7, v1, v2

    aput-object v8, v1, v4

    aput-object v10, v1, v12

    .line 163
    invoke-static {v1}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object v1

    :goto_1
    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    new-array v6, v4, [[B

    aput-object v1, v6, v5

    aput-object v0, v6, v2

    .line 170
    invoke-static {v6}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object v1

    .line 174
    :goto_2
    invoke-static {v1}, Lcom/mtxny/ibms/util/HexUtil;->getBCC([B)Ljava/lang/String;

    move-result-object v0

    .line 175
    invoke-static {v0}, Lcom/mtxny/ibms/util/HexUtil;->hexStringToByte(Ljava/lang/String;)[B

    move-result-object v0

    new-array v6, v4, [[B

    aput-object v1, v6, v5

    aput-object v0, v6, v2

    .line 178
    invoke-static {v6}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object v0

    .line 182
    invoke-static {v0}, Lcom/mtxny/ibms/util/HexUtil;->byte2HexStr([B)Ljava/lang/String;

    move-result-object v0

    const-string v1, " 7D"

    const-string v6, " 7D 01"

    .line 184
    invoke-virtual {v0, v1, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, " 7E"

    const-string v6, " 7D 02"

    .line 185
    invoke-virtual {v0, v1, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, " "

    const-string v6, ""

    .line 187
    invoke-virtual {v0, v1, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 190
    invoke-static {v0}, Lcom/mtxny/ibms/util/HexUtil;->hexStringToByte(Ljava/lang/String;)[B

    move-result-object v0

    new-array v1, v12, [[B

    aput-object v3, v1, v5

    aput-object v0, v1, v2

    aput-object v3, v1, v4

    .line 193
    invoke-static {v1}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object v0

    .line 194
    new-instance v1, Lcom/mtxny/ibms/jt808/bean/Generate808andSeqBean;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v1, v9, v0, v2, v3}, Lcom/mtxny/ibms/jt808/bean/Generate808andSeqBean;-><init>(I[BJ)V

    return-object v1
.end method

.method private static msgBodyAttributes(II)[B
    .locals 5

    int-to-long v0, p0

    const/4 p0, 0x2

    .line 338
    invoke-static {v0, v1, p0}, Lcom/mtxny/ibms/util/BitOperator;->numToByteArray(JI)[B

    move-result-object v0

    .line 340
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    aget-byte v3, v0, v2

    const/4 v4, 0x1

    shr-int/2addr v3, v4

    and-int/2addr v3, v4

    int-to-byte v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    aget-byte v3, v0, v2

    shr-int/2addr v3, v2

    and-int/2addr v3, v4

    int-to-byte v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    aget-byte v3, v0, v4

    shr-int/lit8 v3, v3, 0x7

    and-int/2addr v3, v4

    int-to-byte v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    aget-byte v3, v0, v4

    shr-int/lit8 v3, v3, 0x6

    and-int/2addr v3, v4

    int-to-byte v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    aget-byte v3, v0, v4

    shr-int/lit8 v3, v3, 0x5

    and-int/2addr v3, v4

    int-to-byte v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    aget-byte v3, v0, v4

    shr-int/lit8 v3, v3, 0x4

    and-int/2addr v3, v4

    int-to-byte v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    aget-byte v3, v0, v4

    shr-int/lit8 v3, v3, 0x3

    and-int/2addr v3, v4

    int-to-byte v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    aget-byte v3, v0, v4

    shr-int/2addr v3, p0

    and-int/2addr v3, v4

    int-to-byte v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    aget-byte v3, v0, v4

    shr-int/2addr v3, v4

    and-int/2addr v3, v4

    int-to-byte v3, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    aget-byte v0, v0, v4

    shr-int/2addr v0, v2

    and-int/2addr v0, v4

    int-to-byte v0, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 349
    sget-object v1, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->JT808HEADER_ENCRYPT:Ljava/lang/String;

    .line 351
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 353
    sget-object v2, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->JT808HEADER_RESERVE:Ljava/lang/String;

    .line 354
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 356
    invoke-static {p1, p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    int-to-long v0, p1

    .line 357
    invoke-static {v0, v1, p0}, Lcom/mtxny/ibms/util/BitOperator;->numToByteArray(JI)[B

    move-result-object p0

    return-object p0
.end method

.method public static resolve808([B)Lcom/mtxny/ibms/jt808/bean/JTT808Bean;
    .locals 6

    .line 276
    new-instance v0, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;

    invoke-direct {v0}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;-><init>()V

    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 277
    invoke-static {p0, v2, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    const/4 v3, 0x4

    .line 278
    invoke-static {p0, v1, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    const/16 v4, 0xa

    .line 279
    invoke-static {p0, v3, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    const/16 v5, 0xc

    .line 280
    invoke-static {p0, v4, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    .line 281
    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->setMsgId([B)V

    .line 282
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->setMsgBodyAttributes([B)V

    .line 283
    invoke-virtual {v0, v3}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->setPhoneNumber([B)V

    .line 284
    invoke-virtual {v0, v4}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->setMsgFlowNumber([B)V

    const/16 v1, 0xe

    .line 287
    invoke-static {p0, v5, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    .line 288
    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->setReplyFlowNumber([B)V

    .line 290
    invoke-virtual {v0}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->getMsgId()I

    move-result v2

    const v3, 0x8100

    if-eq v3, v2, :cond_1

    const v2, 0x8101

    invoke-virtual {v0}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->getMsgId()I

    move-result v3

    if-ne v2, v3, :cond_0

    goto :goto_0

    :cond_0
    const v2, 0x8001

    .line 296
    invoke-virtual {v0}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->getMsgId()I

    move-result v3

    if-ne v2, v3, :cond_2

    const/16 v2, 0x10

    .line 297
    invoke-static {p0, v1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    .line 299
    array-length v2, p0

    add-int/lit8 v2, v2, -0x1

    aget-byte p0, p0, v2

    .line 300
    invoke-virtual {v0, p0}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->setReplyResult(B)V

    .line 301
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->setReturnMsgId([B)V

    goto :goto_1

    .line 291
    :cond_1
    :goto_0
    aget-byte v1, p0, v1

    const/16 v2, 0xf

    .line 292
    array-length v3, p0

    invoke-static {p0, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    .line 293
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->setReplyResult(B)V

    .line 294
    invoke-virtual {v0, p0}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->setAuthenticationCode([B)V

    :cond_2
    :goto_1
    return-object v0
.end method

.method public static resolve808ToHeader([B)Lcom/mtxny/ibms/jt808/bean/Header808Bean;
    .locals 8

    .line 314
    new-instance v0, Lcom/mtxny/ibms/jt808/bean/Header808Bean;

    invoke-direct {v0}, Lcom/mtxny/ibms/jt808/bean/Header808Bean;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x2

    .line 315
    invoke-static {p0, v1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    const/4 v4, 0x4

    .line 316
    invoke-static {p0, v2, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    const/16 v6, 0xa

    .line 317
    invoke-static {p0, v4, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    const/16 v7, 0xc

    .line 318
    invoke-static {p0, v6, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    .line 320
    invoke-static {v3}, Lcom/mtxny/ibms/util/ByteUtil;->bytes2Int([B)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/mtxny/ibms/jt808/bean/Header808Bean;->setMsgID(I)V

    .line 321
    invoke-static {v4}, Lcom/mtxny/ibms/util/HexUtil;->byte2HexStrNoSpace([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/mtxny/ibms/jt808/bean/Header808Bean;->setMobile(Ljava/lang/String;)V

    .line 322
    invoke-static {p0}, Lcom/mtxny/ibms/util/ByteUtil;->bytes2Int([B)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/mtxny/ibms/jt808/bean/Header808Bean;->setSeqNO(I)V

    .line 323
    new-instance p0, Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;

    invoke-direct {p0}, Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;-><init>()V

    .line 324
    invoke-static {v5}, Lcom/mtxny/ibms/util/BitOperator;->msgHeaderGetBodyLength([B)I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;->setBodyLength(I)V

    .line 325
    aget-byte v1, v5, v1

    invoke-static {v1}, Lcom/mtxny/ibms/util/ByteUtil;->byteToBit(B)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x3

    const/4 v4, 0x6

    .line 326
    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const-string v5, "000"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    invoke-virtual {p0, v4}, Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;->setEncrypt(Z)V

    .line 327
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const-string v2, "0"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;->setSplit(Z)V

    .line 328
    invoke-virtual {v0, p0}, Lcom/mtxny/ibms/jt808/bean/Header808Bean;->setBodyAttr(Lcom/mtxny/ibms/jt808/bean/Header808Bean$BodyAttrBean;)V

    return-object v0
.end method
