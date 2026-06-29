.class public final Lcom/amap/api/col/3l/jp;
.super Ljava/lang/Object;
.source "CollectionUploader.java"


# direct methods
.method public static a([B)Z
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    const/4 v1, 0x0

    .line 28
    :try_start_0
    new-instance v2, Lcom/amap/api/col/3l/kw;

    invoke-direct {v2}, Lcom/amap/api/col/3l/kw;-><init>()V

    .line 29
    iget-object v3, v2, Lcom/amap/api/col/3l/kw;->b:Ljava/util/Map;

    const-string v4, "Content-Type"

    const-string v5, "application/octet-stream"

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    iget-object v3, v2, Lcom/amap/api/col/3l/kw;->b:Ljava/util/Map;

    const-string v4, "aps_c_src"

    .line 31
    invoke-static {}, Lcom/amap/api/col/3l/kw;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    const/4 v6, 0x2

    invoke-static {v5, v6}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v5

    .line 30
    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    iget-object v3, v2, Lcom/amap/api/col/3l/kw;->b:Ljava/util/Map;

    const-string v4, "aps_c_key"

    .line 33
    invoke-static {}, Lcom/amap/api/col/3l/kw;->b()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    invoke-static {v5, v6}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v5

    .line 32
    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    iput-object p0, v2, Lcom/amap/api/col/3l/kw;->d:[B

    .line 35
    sget-boolean p0, Lcom/amap/api/col/3l/jg;->a:Z

    if-eqz p0, :cond_0

    const-string p0, "http://cgicol.amap.com/collection/collectData?src=baseCol&ver=v74&"

    .line 36
    iput-object p0, v2, Lcom/amap/api/col/3l/kw;->a:Ljava/lang/String;

    goto :goto_1

    .line 39
    :cond_0
    sget-boolean p0, Lcom/amap/api/col/3l/jg;->b:Z

    if-eqz p0, :cond_1

    const-string p0, "https://"

    goto :goto_0

    :cond_1
    const-string p0, "http://"

    :goto_0
    const-string v3, "cgicol.amap.com/collection/collectData?src=baseCol&ver=v74&"

    .line 42
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Lcom/amap/api/col/3l/kw;->a:Ljava/lang/String;

    .line 47
    :goto_1
    invoke-static {}, Lcom/amap/api/col/3l/kk;->b()Lcom/amap/api/col/3l/ky;

    move-result-object p0

    invoke-interface {p0, v2}, Lcom/amap/api/col/3l/ky;->a(Lcom/amap/api/col/3l/kw;)Lcom/amap/api/col/3l/kx;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 48
    iget v2, p0, Lcom/amap/api/col/3l/kx;->a:I

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_2

    .line 49
    iget-object v1, p0, Lcom/amap/api/col/3l/kx;->c:[B

    :cond_2
    if-eqz v1, :cond_3

    const-string p0, "true"

    .line 51
    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_3

    const/4 p0, 0x1

    const/4 v0, 0x1

    goto :goto_2

    :catch_0
    move-exception p0

    .line 55
    invoke-static {p0}, Lcom/amap/api/col/3l/kv;->a(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    return v0
.end method
