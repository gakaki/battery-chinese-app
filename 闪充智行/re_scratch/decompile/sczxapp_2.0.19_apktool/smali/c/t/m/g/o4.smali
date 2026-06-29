.class public Lc/t/m/g/o4;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/o4$b;,
        Lc/t/m/g/o4$a;,
        Lc/t/m/g/o4$c;
    }
.end annotation


# static fields
.field public static volatile a:Lc/t/m/g/c3;

.field public static final b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static volatile c:Lc/t/m/g/y0;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lc/t/m/g/o4;->b:Ljava/util/HashMap;

    const/4 v0, 0x0

    .line 49
    sput-object v0, Lc/t/m/g/o4;->c:Lc/t/m/g/y0;

    return-void
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    if-eqz p0, :cond_1

    const-string v0, ";"

    .line 202
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 203
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 204
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, "charset="

    .line 208
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    const/4 v4, -0x1

    if-eq v4, v3, :cond_0

    add-int/lit8 v3, v3, 0x8

    .line 209
    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const-string p0, "GBK"

    return-object p0
.end method

.method public static a(Ljava/lang/Object;I[BLjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "I[B",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    if-nez p0, :cond_0

    goto :goto_3

    .line 240
    :cond_0
    instance-of v0, p0, Lc/t/m/g/o4$c;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Lc/t/m/g/o4$c;

    goto :goto_0

    :cond_1
    move-object v0, v1

    .line 241
    :goto_0
    instance-of v2, p0, Lc/t/m/g/o4$a;

    if-eqz v2, :cond_2

    move-object v2, p0

    check-cast v2, Lc/t/m/g/o4$a;

    goto :goto_1

    :cond_2
    move-object v2, v1

    .line 242
    :goto_1
    instance-of v3, p0, Lc/t/m/g/o4$b;

    if-eqz v3, :cond_3

    move-object v1, p0

    check-cast v1, Lc/t/m/g/o4$b;

    :cond_3
    const/4 p0, 0x1

    if-ne p1, p0, :cond_5

    if-eqz v2, :cond_4

    .line 245
    invoke-interface {v2, p2}, Lc/t/m/g/o4$a;->a([B)V

    :cond_4
    if-eqz v0, :cond_7

    .line 249
    :try_start_0
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, p2, p3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-interface {v0, p0}, Lc/t/m/g/o4$c;->b(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    .line 251
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result p2

    if-eqz p2, :cond_7

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "str ["

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "] onSuccesses failed."

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "HttpUtil"

    invoke-static {p3, p2, p0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_5
    if-nez p1, :cond_7

    if-eqz v2, :cond_6

    .line 256
    invoke-interface {v2, p4}, Lc/t/m/g/o4$a;->a(Ljava/lang/String;)V

    :cond_6
    if-eqz v0, :cond_7

    .line 259
    invoke-interface {v0, p4}, Lc/t/m/g/o4$c;->a(Ljava/lang/String;)V

    :cond_7
    :goto_2
    if-eqz v1, :cond_8

    if-eqz p5, :cond_8

    .line 263
    invoke-interface {v1, p1, p5}, Lc/t/m/g/o4$b;->a(ILjava/util/Map;)V

    :cond_8
    :goto_3
    return-void
.end method

.method public static a(Ljava/lang/String;ZJIZJJJ)V
    .locals 13

    .line 210
    sget-object v0, Lc/t/m/g/o4;->a:Lc/t/m/g/c3;

    const-string v1, "HttpUtil"

    if-eqz v0, :cond_0

    .line 212
    :try_start_0
    sget-object v2, Lc/t/m/g/o4;->a:Lc/t/m/g/c3;

    move-object v3, p0

    move-wide v4, p2

    move/from16 v12, p5

    move-wide/from16 v10, p6

    move-wide/from16 v6, p8

    move-wide/from16 v8, p10

    invoke-interface/range {v2 .. v12}, Lc/t/m/g/c3;->a(Ljava/lang/String;JJJJZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 214
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "onHttpRequestStatusDataChanged error."

    invoke-static {v1, v2, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 219
    :cond_0
    :goto_0
    :try_start_1
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v2, "MD5"

    invoke-static {v0, v2}, Lc/t/m/g/x4;->a([BLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x8

    if-eqz v0, :cond_1

    .line 220
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v3, v2, :cond_2

    :cond_1
    move-object v0, p0

    :cond_2
    if-eqz v0, :cond_4

    .line 221
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v3, v2, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :cond_4
    :goto_1
    const-string v0, "def_url"

    :goto_2
    move-object v6, v0

    .line 222
    :try_start_2
    sget-object v0, Lc/t/m/g/o4;->b:Ljava/util/HashMap;

    invoke-virtual {v0, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v3, "HTTP"

    const-string v4, ","

    if-nez v2, :cond_5

    .line 223
    :try_start_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lc/t/m/g/u4;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    invoke-virtual {v0, v6, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0xa

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 228
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 231
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide v8, p2

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 p1, p4

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v12, p5

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v10, p6

    invoke-virtual {v7, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v8, p8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v10, p10

    invoke-virtual {v7, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/y4;->b()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 232
    invoke-static {v3, p1}, Lc/t/m/g/u4;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 234
    sget-object p1, Lc/t/m/g/o4;->c:Lc/t/m/g/y0;

    if-eqz p1, :cond_7

    .line 235
    invoke-static {}, Lc/t/m/g/y4;->c()Lc/t/m/g/y4$a;

    move-result-object p1

    sget-object v0, Lc/t/m/g/y4$a;->c:Lc/t/m/g/y4$a;

    if-ne p1, v0, :cond_6

    const/4 v2, 0x1

    .line 236
    :cond_6
    sget-object v3, Lc/t/m/g/o4;->c:Lc/t/m/g/y0;

    move-object v5, p0

    move-wide v7, v8

    move-wide v9, v10

    move v4, v12

    move v11, v2

    invoke-virtual/range {v3 .. v11}, Lc/t/m/g/y0;->a(ZLjava/lang/String;Ljava/lang/String;JJZ)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const/4 p0, 0x0

    throw p0

    :catchall_1
    move-exception v0

    move-object p0, v0

    .line 239
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "httpInfoToCoreLog error."

    invoke-static {v1, p1, p0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_7
    return-void
.end method

.method public static a(Ljava/lang/String;[BIZLjava/util/HashMap;Ljava/lang/Object;)V
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[BIZ",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    move/from16 v2, p2

    move-object/from16 v6, p4

    const-string v4, "msg_fail"

    const-string v5, "tmap_traceid"

    const-string v7, ","

    const-string v8, "HttpUtil"

    const-string v0, "url: "

    move-object/from16 v9, p5

    .line 48
    instance-of v10, v9, Lc/t/m/g/o4$b;

    const/4 v11, 0x0

    if-eqz v10, :cond_0

    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    move-object v14, v10

    goto :goto_0

    :cond_0
    move-object v14, v11

    .line 49
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    const-string v10, ""

    if-eqz v6, :cond_2

    .line 54
    const-string v12, "tmap-traceid"

    invoke-virtual {v6, v12}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2

    .line 55
    invoke-virtual {v6, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-nez v12, :cond_1

    goto :goto_1

    :cond_1
    move-object v10, v12

    .line 63
    :cond_2
    :goto_1
    sget-object v12, Lc/t/m/g/o4;->c:Lc/t/m/g/y0;

    const/16 v17, 0x0

    if-eqz v12, :cond_4

    .line 64
    invoke-static {}, Lc/t/m/g/y4;->c()Lc/t/m/g/y4$a;

    move-result-object v0

    sget-object v2, Lc/t/m/g/y4$a;->c:Lc/t/m/g/y4$a;

    if-ne v0, v2, :cond_3

    const/4 v13, 0x1

    goto :goto_2

    :cond_3
    const/4 v13, 0x0

    .line 65
    :goto_2
    sget-object v0, Lc/t/m/g/o4;->c:Lc/t/m/g/y0;

    invoke-virtual {v0, v1, v13}, Lc/t/m/g/y0;->a(Ljava/lang/String;Z)Z

    throw v11

    :cond_4
    const-wide/16 v18, 0x4

    const-wide/16 v20, 0x0

    .line 83
    :try_start_0
    new-instance v12, Ljava/net/URL;

    invoke-direct {v12, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_c

    .line 86
    :try_start_1
    invoke-virtual {v12}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v22

    .line 87
    invoke-static/range {v22 .. v22}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v22

    .line 88
    invoke-virtual/range {v22 .. v22}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v11

    .line 89
    invoke-virtual {v12}, Ljava/net/URL;->getPort()I

    move-result v13

    .line 90
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v24

    if-eqz v24, :cond_5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ",ipStr: "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",port:"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_c

    goto :goto_3

    :catch_0
    move-exception v0

    .line 92
    :try_start_2
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v6

    if-eqz v6, :cond_5

    const-string v6, "get IP error."

    invoke-static {v8, v6, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 94
    :cond_5
    :goto_3
    invoke-virtual {v12}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/net/HttpURLConnection;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_c

    :try_start_3
    const-string v0, "Content-Type"

    const-string v11, "application/octet-stream"

    .line 96
    invoke-virtual {v6, v0, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p4, :cond_7

    .line 97
    invoke-virtual/range {p4 .. p4}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    .line 98
    invoke-virtual/range {p4 .. p4}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    if-eqz v11, :cond_6

    .line 100
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 101
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 102
    invoke-virtual {v6, v12, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v13

    if-eqz v13, :cond_6

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v23, v0

    const-string v0, "http setRequestProperty: "

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v23

    goto :goto_4

    :cond_7
    const-string v0, "POST"

    .line 107
    invoke-virtual {v6, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v0, 0x2710

    .line 108
    invoke-virtual {v6, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 109
    invoke-virtual {v6, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v11, 0x1

    .line 110
    invoke-virtual {v6, v11}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 111
    array-length v0, v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_b

    int-to-long v12, v0

    .line 112
    :try_start_4
    invoke-virtual {v6, v12, v13}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(J)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_a

    const-string v0, "Connection"

    if-eqz p3, :cond_8

    :try_start_5
    const-string v11, "Keep-Alive"

    .line 114
    invoke-virtual {v6, v0, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    :cond_8
    const-string v11, "close"

    .line 117
    invoke-virtual {v6, v0, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    :goto_5
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "start write stream data"

    invoke-static {v8, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    :cond_9
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-static {v3, v0}, Lc/t/m/g/o4;->a([BLjava/io/OutputStream;)V

    .line 123
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v11
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_a

    .line 125
    :try_start_6
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v0

    if-eqz v0, :cond_a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "response code: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_9

    :cond_a
    const/16 v0, 0xc8

    const-string v3, "resp_code"

    if-ne v11, v0, :cond_d

    :try_start_7
    const-string v0, "content-type"

    .line 127
    invoke-virtual {v6, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 128
    invoke-static {v0}, Lc/t/m/g/o4;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 130
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v20
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    move-object/from16 v24, v6

    :try_start_8
    invoke-static/range {v20 .. v20}, Lc/t/m/g/o4;->a(Ljava/io/InputStream;)[B

    move-result-object v6

    .line 131
    array-length v9, v6
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    move-wide/from16 v20, v12

    move-object/from16 v25, v14

    int-to-long v13, v9

    .line 134
    :try_start_9
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v9
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    if-eqz v9, :cond_b

    :try_start_a
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "read stream data finish: sizeDown="

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto :goto_6

    :catchall_0
    move-exception v0

    move-object v3, v10

    move/from16 v22, v11

    move-object/from16 v14, v25

    goto/16 :goto_d

    :cond_b
    :goto_6
    if-eqz v25, :cond_c

    .line 136
    :try_start_b
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    move-object/from16 v12, v25

    :try_start_c
    invoke-virtual {v12, v3, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "charset"

    .line 137
    invoke-virtual {v12, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "byte_data"

    .line 138
    invoke-virtual {v12, v3, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    invoke-virtual {v12, v5, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    goto :goto_8

    :catchall_1
    move-exception v0

    goto :goto_7

    :catchall_2
    move-exception v0

    move-object/from16 v12, v25

    :goto_7
    move-object v3, v10

    move/from16 v22, v11

    move-object v14, v12

    goto/16 :goto_d

    :cond_c
    move-object/from16 v12, v25

    :goto_8
    move-object v3, v10

    const/4 v10, 0x1

    move-wide/from16 v25, v13

    const/4 v13, 0x0

    move v9, v11

    move-object v11, v6

    move v6, v9

    move-object/from16 v9, p5

    move-object v14, v12

    const/16 v22, 0x1

    move-object v12, v0

    .line 141
    :try_start_d
    invoke-static/range {v9 .. v14}, Lc/t/m/g/o4;->a(Ljava/lang/Object;I[BLjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    move/from16 v22, v6

    const/4 v6, 0x1

    const/4 v13, 0x1

    goto :goto_c

    :catchall_3
    move-exception v0

    goto :goto_b

    :catchall_4
    move-exception v0

    move-object v3, v10

    move v6, v11

    move-object/from16 v14, v25

    goto :goto_a

    :catchall_5
    move-exception v0

    goto :goto_9

    :catchall_6
    move-exception v0

    move-object/from16 v24, v6

    :goto_9
    move-object v3, v10

    move v6, v11

    move-wide/from16 v20, v12

    :goto_a
    const/16 v22, 0x1

    :goto_b
    move/from16 v22, v6

    goto :goto_d

    :cond_d
    move-object/from16 v24, v6

    move-object v9, v10

    move v6, v11

    move-wide/from16 v20, v12

    const/16 v22, 0x1

    .line 145
    :try_start_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "net sdk error: "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    if-eqz v14, :cond_e

    .line 147
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v14, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    invoke-virtual {v14, v4, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    invoke-virtual {v14, v5, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    :cond_e
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v10, 0x0

    move/from16 v22, v6

    move-object v3, v9

    const/4 v6, 0x1

    move-object/from16 v9, p5

    .line 151
    :try_start_f
    invoke-static/range {v9 .. v14}, Lc/t/m/g/o4;->a(Ljava/lang/Object;I[BLjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    .line 155
    invoke-virtual/range {v24 .. v24}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/p4;->a(Ljava/io/Closeable;)V

    move-wide/from16 v25, v18

    const/4 v13, 0x0

    :goto_c
    if-nez p3, :cond_f

    .line 158
    invoke-virtual/range {v24 .. v24}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    :cond_f
    move v6, v13

    move-wide/from16 v11, v25

    goto/16 :goto_11

    :catchall_7
    move-exception v0

    goto :goto_f

    :catchall_8
    move-exception v0

    move/from16 v22, v6

    move-object v3, v9

    goto :goto_d

    :catchall_9
    move-exception v0

    move-object/from16 v24, v6

    move-object v3, v10

    move/from16 v22, v11

    move-wide/from16 v20, v12

    :goto_d
    const/4 v6, 0x1

    goto :goto_f

    :catchall_a
    move-exception v0

    move-object/from16 v24, v6

    move-object v3, v10

    move-wide/from16 v20, v12

    goto :goto_e

    :catchall_b
    move-exception v0

    move-object/from16 v24, v6

    move-object v3, v10

    :goto_e
    const/4 v6, 0x1

    const/16 v22, 0x0

    goto :goto_f

    :catchall_c
    move-exception v0

    move-object v3, v10

    const/4 v6, 0x1

    const/16 v22, 0x0

    const/16 v24, 0x0

    .line 164
    :goto_f
    instance-of v9, v0, Ljava/net/UnknownHostException;

    const-string v10, "postSync error."

    if-eqz v9, :cond_10

    .line 165
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 167
    :cond_10
    invoke-static {v8, v10, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    if-ge v2, v6, :cond_12

    .line 170
    instance-of v8, v0, Ljava/security/GeneralSecurityException;

    if-nez v8, :cond_11

    instance-of v8, v0, Ljavax/net/ssl/SSLException;

    if-eqz v8, :cond_12

    :cond_11
    const-string v0, "https:"

    const-string v3, "http:"

    .line 172
    invoke-virtual {v1, v0, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v4, v2, 0x1

    move-object/from16 v3, p1

    move/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object v2, v0

    .line 173
    invoke-static/range {v2 .. v7}, Lc/t/m/g/o4;->a(Ljava/lang/String;[BIZLjava/util/HashMap;Ljava/lang/Object;)V

    goto :goto_10

    .line 175
    :cond_12
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "tryTime="

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lc/t/m/g/u4;->a(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    if-eqz v14, :cond_13

    .line 177
    invoke-virtual {v14, v4, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    invoke-virtual {v14, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_13
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v10, 0x0

    move-object/from16 v9, p5

    .line 180
    invoke-static/range {v9 .. v14}, Lc/t/m/g/o4;->a(Ljava/lang/Object;I[BLjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :goto_10
    if-eqz v24, :cond_14

    .line 183
    invoke-virtual/range {v24 .. v24}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_14
    move-wide/from16 v11, v18

    const/4 v6, 0x0

    :goto_11
    move-wide/from16 v9, v20

    move/from16 v5, v22

    .line 187
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long v7, v2, v15

    move/from16 v2, p3

    move-wide v3, v15

    .line 188
    invoke-static/range {v1 .. v12}, Lc/t/m/g/o4;->a(Ljava/lang/String;ZJIZJJJ)V

    return-void
.end method

.method public static a(Ljava/lang/String;[BLjava/lang/Object;)V
    .locals 3

    .line 1
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 2
    invoke-static {}, Lc/t/m/g/g5;->q()Ljava/lang/String;

    move-result-object v1

    const-string v2, "tmap-traceid"

    .line 3
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    invoke-static {p0, p1, v0, p2}, Lc/t/m/g/o4;->b(Ljava/lang/String;[BLjava/util/HashMap;Ljava/lang/Object;)V

    return-void
.end method

.method public static a(Ljava/lang/String;[BLjava/util/HashMap;Ljava/lang/Object;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_0

    goto :goto_0

    .line 5
    :cond_0
    sget-object p1, Lc/t/m/g/r3;->a:[B

    :goto_0
    move-object v1, p1

    const/4 v2, 0x1

    const/4 v3, 0x1

    move-object v0, p0

    move-object v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lc/t/m/g/o4;->a(Ljava/lang/String;[BIZLjava/util/HashMap;Ljava/lang/Object;)V

    return-void
.end method

.method public static a([BLjava/io/OutputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 189
    invoke-virtual {p1, p0}, Ljava/io/OutputStream;->write([B)V

    .line 190
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 191
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method public static a(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 192
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 194
    invoke-static {}, Lc/t/m/g/m3;->a()Lc/t/m/g/m3;

    move-result-object v1

    const/16 v2, 0x200

    invoke-virtual {v1, v2}, Lc/t/m/g/m3;->a(I)[B

    move-result-object v1

    .line 195
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    .line 196
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 198
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 199
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 200
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 201
    invoke-static {}, Lc/t/m/g/m3;->a()Lc/t/m/g/m3;

    move-result-object p0

    invoke-virtual {p0, v1}, Lc/t/m/g/m3;->a([B)V

    return-object v2
.end method

.method public static a(Ljava/lang/String;Ljava/lang/Object;)[B
    .locals 16

    move-object/from16 v0, p1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 6
    instance-of v2, v0, Lc/t/m/g/o4$c;

    if-eqz v2, :cond_0

    move-object v2, v0

    check-cast v2, Lc/t/m/g/o4$c;

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    if-eqz v0, :cond_1

    .line 7
    instance-of v3, v0, Lc/t/m/g/o4$a;

    if-eqz v3, :cond_1

    move-object v1, v0

    check-cast v1, Lc/t/m/g/o4$a;

    .line 9
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const/4 v3, 0x0

    .line 14
    new-array v4, v3, [B

    .line 16
    :try_start_0
    new-instance v0, Ljava/net/URL;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object/from16 v9, p0

    :try_start_1
    invoke-direct {v0, v9}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 17
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 18
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->connect()V

    .line 19
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    invoke-static {v10}, Lc/t/m/g/o4;->a(Ljava/io/InputStream;)[B

    move-result-object v4

    .line 20
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v4, :cond_2

    .line 22
    :try_start_2
    invoke-virtual {v9}, Ljava/lang/String;->getBytes()[B

    move-result-object v11

    array-length v11, v11

    int-to-long v11, v11

    .line 23
    array-length v13, v4

    int-to-long v13, v13

    const/4 v15, 0x1

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_2
    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    :goto_1
    if-eqz v1, :cond_3

    .line 27
    invoke-interface {v1, v4}, Lc/t/m/g/o4$a;->a([B)V

    :cond_3
    if-eqz v2, :cond_4

    .line 30
    new-instance v3, Ljava/lang/String;

    const-string v7, "UTF-8"

    invoke-direct {v3, v4, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-interface {v2, v3}, Lc/t/m/g/o4$c;->b(Ljava/lang/String;)V

    .line 32
    :cond_4
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move v8, v15

    goto :goto_4

    :catchall_1
    move-exception v0

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object/from16 v9, p0

    :goto_2
    const/4 v10, 0x0

    .line 34
    :goto_3
    invoke-virtual {v9}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    array-length v3, v3

    int-to-long v11, v3

    const-string v3, "HttpUtil"

    const-string v7, "getSync error."

    .line 37
    invoke-static {v3, v7, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    if-eqz v1, :cond_5

    .line 39
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Lc/t/m/g/o4$a;->a(Ljava/lang/String;)V

    :cond_5
    if-eqz v2, :cond_6

    .line 42
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lc/t/m/g/o4$c;->a(Ljava/lang/String;)V

    :cond_6
    const/4 v8, 0x0

    const-wide/16 v13, 0x0

    :goto_4
    move-object v0, v4

    move v7, v10

    .line 45
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v5

    const/4 v4, 0x1

    move-object v3, v9

    move-wide v9, v1

    .line 47
    invoke-static/range {v3 .. v14}, Lc/t/m/g/o4;->a(Ljava/lang/String;ZJIZJJJ)V

    return-object v0
.end method

.method public static b(Ljava/lang/String;[BLjava/lang/Object;)V
    .locals 3

    .line 1
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 2
    invoke-static {}, Lc/t/m/g/g5;->q()Ljava/lang/String;

    move-result-object v1

    const-string v2, "tmap-traceid"

    .line 3
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    invoke-static {p0, p1, v0, p2}, Lc/t/m/g/o4;->a(Ljava/lang/String;[BLjava/util/HashMap;Ljava/lang/Object;)V

    return-void
.end method

.method public static b(Ljava/lang/String;[BLjava/util/HashMap;Ljava/lang/Object;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_0

    goto :goto_0

    .line 5
    :cond_0
    sget-object p1, Lc/t/m/g/r3;->a:[B

    :goto_0
    move-object v1, p1

    const/4 v2, 0x1

    const/4 v3, 0x0

    move-object v0, p0

    move-object v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lc/t/m/g/o4;->a(Ljava/lang/String;[BIZLjava/util/HashMap;Ljava/lang/Object;)V

    return-void
.end method
