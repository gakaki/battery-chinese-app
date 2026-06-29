.class public Lcom/mtxny/ibms/jt808/coding/JT808Directive;
.super Ljava/lang/Object;
.source "JT808Directive.java"


# static fields
.field public static mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    invoke-static {}, Lcom/mtxny/ibms/bean/BmsInfo;->getInstance()Lcom/mtxny/ibms/bean/BmsInfo;

    move-result-object v0

    sput-object v0, Lcom/mtxny/ibms/jt808/coding/JT808Directive;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static additionLocationData(Ljava/lang/String;ILjava/lang/String;)[B
    .locals 6

    const/4 v0, 0x2

    new-array v1, v0, [B

    const/16 v2, -0x1f

    const/4 v3, 0x0

    aput-byte v2, v1, v3

    .line 239
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    array-length v2, v2

    invoke-static {v2}, Lcom/mtxny/ibms/util/ByteUtil;->int2Byte(I)B

    move-result v2

    const/4 v4, 0x1

    aput-byte v2, v1, v4

    new-array v2, v0, [[B

    aput-object v1, v2, v3

    .line 240
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    aput-object p0, v2, v4

    invoke-static {v2}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object p0

    const/4 v1, 0x3

    new-array v2, v1, [B

    const/16 v5, -0x1e

    aput-byte v5, v2, v3

    aput-byte v4, v2, v4

    if-gez p1, :cond_0

    const/16 p1, 0x31

    goto :goto_0

    :cond_0
    const/16 p1, 0x30

    :goto_0
    int-to-byte p1, p1

    aput-byte p1, v2, v0

    new-array p1, v0, [B

    const/16 v5, -0x1d

    aput-byte v5, p1, v3

    .line 249
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    array-length v5, v5

    invoke-static {v5}, Lcom/mtxny/ibms/util/ByteUtil;->int2Byte(I)B

    move-result v5

    aput-byte v5, p1, v4

    new-array v5, v0, [[B

    aput-object p1, v5, v3

    .line 250
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    aput-object p1, v5, v4

    invoke-static {v5}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object p1

    new-array p2, v1, [[B

    aput-object p0, p2, v3

    aput-object v2, p2, v4

    aput-object p1, p2, v0

    .line 252
    invoke-static {p2}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object p0

    return-object p0
.end method

.method private static additionLocationDataMT()[B
    .locals 13

    const/4 v0, 0x6

    new-array v1, v0, [B

    .line 193
    fill-array-data v1, :array_0

    new-array v0, v0, [B

    const/16 v2, 0x2b

    const/4 v3, 0x0

    aput-byte v2, v0, v3

    const/4 v2, 0x4

    const/4 v4, 0x1

    aput-byte v2, v0, v4

    .line 204
    sget-object v5, Lcom/mtxny/ibms/jt808/coding/JT808Directive;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    iget v5, v5, Lcom/mtxny/ibms/bean/BmsInfo;->volt:I

    shr-int/lit8 v6, v5, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    const/4 v7, 0x2

    aput-byte v6, v0, v7

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    const/4 v6, 0x3

    aput-byte v5, v0, v6

    int-to-byte v5, v3

    aput-byte v5, v0, v2

    const/16 v5, 0x21

    int-to-byte v5, v5

    const/4 v8, 0x5

    aput-byte v5, v0, v8

    .line 210
    sget-object v5, Lcom/mtxny/ibms/jt808/coding/JT808Directive;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    iget v5, v5, Lcom/mtxny/ibms/bean/BmsInfo;->gsmSingal:I

    add-int/lit16 v5, v5, 0x85

    div-int/2addr v5, v7

    add-int/lit8 v5, v5, 0x8

    new-array v9, v6, [B

    const/16 v10, 0x30

    aput-byte v10, v9, v3

    aput-byte v4, v9, v4

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v9, v7

    .line 215
    sget-object v5, Lcom/mtxny/ibms/jt808/coding/JT808Directive;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    iget v5, v5, Lcom/mtxny/ibms/bean/BmsInfo;->gpsCount:I

    new-array v10, v6, [B

    const/16 v11, 0x31

    aput-byte v11, v10, v3

    aput-byte v4, v10, v4

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v10, v7

    const/16 v5, 0x16

    new-array v5, v5, [B

    const/16 v11, -0x2a

    aput-byte v11, v5, v3

    const/16 v11, 0x14

    aput-byte v11, v5, v4

    .line 224
    sget-object v12, Lcom/mtxny/ibms/jt808/coding/JT808Directive;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    iget-object v12, v12, Lcom/mtxny/ibms/bean/BmsInfo;->iccid:[B

    invoke-static {v12, v3, v5, v7, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-array v8, v8, [[B

    aput-object v1, v8, v3

    aput-object v9, v8, v4

    aput-object v10, v8, v7

    aput-object v0, v8, v6

    aput-object v5, v8, v2

    .line 226
    invoke-static {v8}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object v0

    return-object v0

    nop

    :array_0
    .array-data 1
        0x1t
        0x4t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public static advancedDriverAssistance(BLjava/lang/String;[B[B[BID)[B
    .locals 7

    .line 90
    invoke-static {p5}, Lcom/mtxny/ibms/util/ByteUtil;->int2Bytes(I)[B

    move-result-object p5

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    mul-double p6, p6, v0

    double-to-int p6, p6

    .line 92
    invoke-static {p6}, Lcom/mtxny/ibms/util/ByteUtil;->int2Byte(I)B

    move-result p6

    const/16 p7, 0xb

    new-array p7, p7, [B

    const/4 v0, 0x1

    const/4 v1, 0x0

    aput-byte v0, p7, v1

    aput-byte p0, p7, v0

    const/4 p0, 0x4

    const/4 v2, 0x2

    aput-byte p0, p7, v2

    const/4 v3, 0x3

    aput-byte v1, p7, v3

    aput-byte v1, p7, p0

    const/4 v4, 0x5

    aput-byte v1, p7, v4

    const/4 v5, 0x6

    aput-byte v1, p7, v5

    const/4 v6, 0x7

    aput-byte v1, p7, v6

    const/16 v6, 0x8

    aput-byte p6, p7, v6

    const/16 p6, 0x9

    aput-byte v1, p7, p6

    const/16 p6, 0xa

    aput-byte v1, p7, p6

    new-array p6, v2, [B

    .line 95
    fill-array-data p6, :array_0

    new-array v5, v5, [[B

    aput-object p5, v5, v1

    aput-object p7, v5, v0

    aput-object p2, v5, v2

    aput-object p3, v5, v3

    aput-object p4, v5, p0

    aput-object p6, v5, v4

    .line 96
    invoke-static {v5}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object p2

    .line 98
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    new-array p3, v3, [B

    .line 99
    fill-array-data p3, :array_1

    new-array p0, p0, [[B

    aput-object p2, p0, v1

    aput-object p1, p0, v0

    aput-object p4, p0, v2

    aput-object p3, p0, v3

    .line 100
    invoke-static {p0}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object p0

    new-array p1, v2, [B

    const/16 p2, 0x64

    aput-byte p2, p1, v1

    .line 102
    array-length p2, p0

    int-to-byte p2, p2

    aput-byte p2, p1, v0

    new-array p2, v2, [[B

    aput-object p1, p2, v1

    aput-object p0, p2, v0

    .line 103
    invoke-static {p2}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object p0

    return-object p0

    :array_0
    .array-data 1
        0x0t
        0x0t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public static batchReportLocation(Ljava/util/List;)[B
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[B>;)[B"
        }
    .end annotation

    .line 260
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/ByteUtil;->int2Word(J)[B

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [B

    const/4 v3, 0x0

    aput-byte v3, v2, v3

    .line 263
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    .line 264
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x2

    if-ge v5, v6, :cond_0

    .line 266
    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 267
    array-length v8, v6

    int-to-long v8, v8

    invoke-static {v8, v9}, Lcom/mtxny/ibms/util/ByteUtil;->int2Word(J)[B

    move-result-object v8

    new-array v7, v7, [[B

    aput-object v8, v7, v3

    aput-object v6, v7, v1

    .line 268
    invoke-static {v7}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 271
    :cond_0
    invoke-static {v4}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll(Ljava/util/List;)[B

    move-result-object p0

    const/4 v4, 0x3

    new-array v4, v4, [[B

    aput-object v0, v4, v3

    aput-object v2, v4, v1

    aput-object p0, v4, v7

    .line 272
    invoke-static {v4}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static heartPkg(Ljava/lang/String;)[B
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [B

    const/4 v1, 0x2

    .line 279
    invoke-static {v1, p0, v0}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->generate808(ILjava/lang/String;[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static locationReport(BLjava/lang/String;JJID)[B
    .locals 18

    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 57
    fill-array-data v1, :array_0

    const/4 v2, 0x2

    const-string v3, "00000000000000000000000000000010"

    .line 61
    invoke-static {v3, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Lcom/mtxny/ibms/util/ByteUtil;->int2Bytes(I)[B

    move-result-object v3

    .line 63
    invoke-static/range {p2 .. p3}, Lcom/mtxny/ibms/util/ByteUtil;->longToDword(J)[B

    move-result-object v12

    .line 64
    invoke-static/range {p4 .. p5}, Lcom/mtxny/ibms/util/ByteUtil;->longToDword(J)[B

    move-result-object v13

    new-array v14, v2, [B

    .line 65
    fill-array-data v14, :array_1

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    mul-double v4, v4, p7

    double-to-int v4, v4

    int-to-long v4, v4

    .line 66
    invoke-static {v4, v5, v2}, Lcom/mtxny/ibms/util/BitOperator;->numToByteArray(JI)[B

    move-result-object v15

    new-array v10, v2, [B

    .line 67
    fill-array-data v10, :array_2

    .line 69
    invoke-static {}, Lcom/mtxny/ibms/util/TimeUtils;->getBcdTime()[B

    move-result-object v16

    move/from16 v4, p0

    move-object/from16 v5, p1

    move-object v6, v12

    move-object v7, v13

    move-object/from16 v8, v16

    move/from16 v9, p6

    move-object/from16 v17, v10

    move-wide/from16 v10, p7

    .line 71
    invoke-static/range {v4 .. v11}, Lcom/mtxny/ibms/jt808/coding/JT808Directive;->advancedDriverAssistance(BLjava/lang/String;[B[B[BID)[B

    move-result-object v4

    const/16 v5, 0x9

    new-array v5, v5, [[B

    const/4 v6, 0x0

    aput-object v1, v5, v6

    const/4 v1, 0x1

    aput-object v3, v5, v1

    aput-object v12, v5, v2

    const/4 v1, 0x3

    aput-object v13, v5, v1

    aput-object v14, v5, v0

    const/4 v0, 0x5

    aput-object v15, v5, v0

    const/4 v0, 0x6

    aput-object v17, v5, v0

    const/4 v0, 0x7

    aput-object v16, v5, v0

    const/16 v0, 0x8

    aput-object v4, v5, v0

    .line 72
    invoke-static {v5}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object v0

    return-object v0

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_1
    .array-data 1
        0x0t
        0x0t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x0t
        0x0t
    .end array-data
.end method

.method public static register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B
    .locals 8

    const/4 v0, 0x2

    const-wide/16 v1, 0x1f

    .line 28
    invoke-static {v1, v2, v0}, Lcom/mtxny/ibms/util/BitOperator;->numToByteArray(JI)[B

    move-result-object v1

    const-wide/16 v2, 0x48

    .line 30
    invoke-static {v2, v3, v0}, Lcom/mtxny/ibms/util/BitOperator;->numToByteArray(JI)[B

    move-result-object v2

    .line 32
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    .line 34
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    .line 36
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    const/4 v3, 0x1

    new-array v4, v3, [B

    const/4 v5, 0x0

    aput-byte v5, v4, v5

    .line 41
    sget-object v6, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->mVin:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    const/4 v7, 0x7

    new-array v7, v7, [[B

    aput-object v1, v7, v5

    aput-object v2, v7, v3

    aput-object p0, v7, v0

    const/4 p0, 0x3

    aput-object p1, v7, p0

    const/4 p0, 0x4

    aput-object p2, v7, p0

    const/4 p0, 0x5

    aput-object v4, v7, p0

    const/4 p0, 0x6

    aput-object v6, v7, p0

    .line 43
    invoke-static {v7}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static reportLatLng(JJ)[B
    .locals 8

    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 114
    fill-array-data v1, :array_0

    const/4 v2, 0x2

    const-string v3, "00000000000000000000000000000010"

    .line 118
    invoke-static {v3, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Lcom/mtxny/ibms/util/ByteUtil;->int2Bytes(I)[B

    move-result-object v3

    .line 120
    invoke-static {p0, p1}, Lcom/mtxny/ibms/util/ByteUtil;->longToDword(J)[B

    move-result-object p0

    .line 121
    invoke-static {p2, p3}, Lcom/mtxny/ibms/util/ByteUtil;->longToDword(J)[B

    move-result-object p1

    new-array p2, v2, [B

    .line 122
    fill-array-data p2, :array_1

    new-array p3, v2, [B

    .line 123
    fill-array-data p3, :array_2

    new-array v4, v2, [B

    .line 124
    fill-array-data v4, :array_3

    .line 126
    invoke-static {}, Lcom/mtxny/ibms/util/TimeUtils;->getBcdTime()[B

    move-result-object v5

    const/16 v6, 0x8

    new-array v6, v6, [[B

    const/4 v7, 0x0

    aput-object v1, v6, v7

    const/4 v1, 0x1

    aput-object v3, v6, v1

    aput-object p0, v6, v2

    const/4 p0, 0x3

    aput-object p1, v6, p0

    aput-object p2, v6, v0

    const/4 p0, 0x5

    aput-object p3, v6, p0

    const/4 p0, 0x6

    aput-object v4, v6, p0

    const/4 p0, 0x7

    aput-object v5, v6, p0

    .line 128
    invoke-static {v6}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object p0

    return-object p0

    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_1
    .array-data 1
        0x0t
        0x0t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x0t
        0x0t
    .end array-data

    nop

    :array_3
    .array-data 1
        0x0t
        0x0t
    .end array-data
.end method

.method public static reportLocation(DDDFFFLjava/lang/String;)[B
    .locals 6

    const/4 p8, 0x4

    new-array v0, p8, [B

    .line 144
    fill-array-data v0, :array_0

    new-array v1, p8, [B

    .line 145
    fill-array-data v1, :array_1

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    const-wide/high16 v4, 0x4018000000000000L    # 6.0

    .line 148
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    mul-double p0, p0, v2

    mul-double p2, p2, v2

    .line 151
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    invoke-static {p0, p1}, Lcom/mtxny/ibms/util/ByteUtil;->longToDword(J)[B

    move-result-object p0

    .line 152
    invoke-static {p2, p3}, Ljava/lang/Math;->round(D)J

    move-result-wide p1

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/ByteUtil;->longToDword(J)[B

    move-result-object p1

    double-to-int p2, p4

    int-to-long p2, p2

    const/4 p4, 0x2

    .line 154
    invoke-static {p2, p3, p4}, Lcom/mtxny/ibms/util/BitOperator;->numToByteArray(JI)[B

    move-result-object p2

    float-to-double p5, p6

    const-wide v2, 0x400ccccccccccccdL    # 3.6

    mul-double p5, p5, v2

    double-to-int p3, p5

    int-to-long p5, p3

    .line 155
    invoke-static {p5, p6, p4}, Lcom/mtxny/ibms/util/BitOperator;->numToByteArray(JI)[B

    move-result-object p3

    float-to-int p5, p7

    int-to-long p5, p5

    .line 156
    invoke-static {p5, p6, p4}, Lcom/mtxny/ibms/util/BitOperator;->numToByteArray(JI)[B

    move-result-object p5

    const-string p6, "-"

    const-string p7, ""

    .line 158
    invoke-virtual {p9, p6, p7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p6

    .line 159
    invoke-static {p6}, Lcom/mtxny/ibms/util/BCD8421Operater;->string2Bcd(Ljava/lang/String;)[B

    move-result-object p7

    .line 160
    new-instance p9, Ljava/lang/StringBuilder;

    invoke-direct {p9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "-------time=---"

    invoke-virtual {p9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p9, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    const-string p9, "bttest"

    invoke-static {p9, p6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/JT808Directive;->additionLocationDataMT()[B

    move-result-object p6

    const/16 p9, 0x9

    new-array p9, p9, [[B

    const/4 v2, 0x0

    aput-object v0, p9, v2

    const/4 v0, 0x1

    aput-object v1, p9, v0

    aput-object p0, p9, p4

    const/4 p0, 0x3

    aput-object p1, p9, p0

    aput-object p2, p9, p8

    const/4 p0, 0x5

    aput-object p3, p9, p0

    const/4 p0, 0x6

    aput-object p5, p9, p0

    const/4 p0, 0x7

    aput-object p7, p9, p0

    const/16 p0, 0x8

    aput-object p6, p9, p0

    .line 164
    invoke-static {p9}, Lcom/mtxny/ibms/util/ByteUtil;->byteMergerAll([[B)[B

    move-result-object p0

    return-object p0

    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_1
    .array-data 1
        0x0t
        0xct
        0x0t
        0x2t
    .end array-data
.end method

.method public static reportLocation(Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;)[B
    .locals 10

    .line 168
    invoke-virtual {p0}, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->getLat()D

    move-result-wide v0

    .line 169
    invoke-virtual {p0}, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->getLng()D

    move-result-wide v2

    .line 170
    invoke-virtual {p0}, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->getAccuracy()F

    move-result v4

    float-to-double v4, v4

    .line 171
    invoke-virtual {p0}, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->getSpeed()F

    move-result v6

    .line 172
    invoke-virtual {p0}, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->getBearing()F

    move-result v7

    .line 173
    invoke-virtual {p0}, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->getAccuracy()F

    move-result v8

    .line 174
    invoke-virtual {p0}, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->getTime()Ljava/lang/String;

    move-result-object v9

    .line 168
    invoke-static/range {v0 .. v9}, Lcom/mtxny/ibms/jt808/coding/JT808Directive;->reportLocation(DDDFFFLjava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private static stateLocationData(DD)[B
    .locals 6

    .line 185
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "00"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "1"

    const-string v2, "0"

    const-wide/16 v3, 0x0

    cmpg-double v5, p0, v3

    if-gez v5, :cond_0

    move-object p0, v1

    goto :goto_0

    :cond_0
    move-object p0, v2

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 186
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    cmpg-double p0, p2, v3

    if-gez p0, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 187
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "0000000000000000000000000000"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x2

    .line 188
    invoke-static {p0, p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Lcom/mtxny/ibms/util/ByteUtil;->int2DWord(I)[B

    move-result-object p0

    return-object p0
.end method
