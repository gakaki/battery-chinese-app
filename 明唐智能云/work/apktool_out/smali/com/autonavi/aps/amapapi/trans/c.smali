.class public final Lcom/autonavi/aps/amapapi/trans/c;
.super Ljava/lang/Object;
.source "LocNetManager.java"


# static fields
.field private static b:Lcom/autonavi/aps/amapapi/trans/c;


# instance fields
.field a:Lcom/amap/api/col/3l/hw;

.field private c:Landroid/content/Context;

.field private d:I

.field private e:Z

.field private f:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/trans/c;->a:Lcom/amap/api/col/3l/hw;

    .line 33
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/trans/c;->c:Landroid/content/Context;

    .line 48
    sget v0, Lcom/autonavi/aps/amapapi/utils/b;->i:I

    iput v0, p0, Lcom/autonavi/aps/amapapi/trans/c;->d:I

    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/trans/c;->e:Z

    .line 51
    iput v0, p0, Lcom/autonavi/aps/amapapi/trans/c;->f:I

    .line 62
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3l/fo;->a()Lcom/amap/api/col/3l/fo;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/fo;->a(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 64
    :catchall_0
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/c;->c:Landroid/content/Context;

    .line 65
    invoke-static {}, Lcom/amap/api/col/3l/hw;->a()Lcom/amap/api/col/3l/hw;

    move-result-object p1

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/c;->a:Lcom/amap/api/col/3l/hw;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/trans/c;
    .locals 1

    .line 75
    sget-object v0, Lcom/autonavi/aps/amapapi/trans/c;->b:Lcom/autonavi/aps/amapapi/trans/c;

    if-nez v0, :cond_0

    .line 76
    new-instance v0, Lcom/autonavi/aps/amapapi/trans/c;

    invoke-direct {v0, p0}, Lcom/autonavi/aps/amapapi/trans/c;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/autonavi/aps/amapapi/trans/c;->b:Lcom/autonavi/aps/amapapi/trans/c;

    .line 78
    :cond_0
    sget-object p0, Lcom/autonavi/aps/amapapi/trans/c;->b:Lcom/autonavi/aps/amapapi/trans/c;

    return-object p0
.end method


# virtual methods
.method public final a(Lcom/autonavi/aps/amapapi/trans/d;)Lcom/amap/api/col/3l/ie;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 209
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/trans/c;->e:Z

    if-eqz v0, :cond_0

    .line 210
    sget-object v0, Lcom/amap/api/col/3l/id$c;->b:Lcom/amap/api/col/3l/id$c;

    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/trans/d;->setHttpProtocol(Lcom/amap/api/col/3l/id$c;)V

    .line 212
    :cond_0
    invoke-static {p1}, Lcom/amap/api/col/3l/hw;->a(Lcom/amap/api/col/3l/id;)Lcom/amap/api/col/3l/ie;

    move-result-object p1

    return-object p1
.end method

.method public final a(Landroid/content/Context;[BLjava/lang/String;Ljava/lang/String;Z)Lcom/autonavi/aps/amapapi/trans/d;
    .locals 10

    const-string v0, "1"

    .line 115
    :try_start_0
    new-instance v1, Ljava/util/HashMap;

    const/16 v2, 0x10

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    .line 116
    new-instance v3, Lcom/autonavi/aps/amapapi/trans/d;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/b;->c()Lcom/amap/api/col/3l/fu;

    move-result-object v4

    invoke-direct {v3, p1, v4}, Lcom/autonavi/aps/amapapi/trans/d;-><init>(Landroid/content/Context;Lcom/amap/api/col/3l/fu;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    const-string v4, "Content-Type"

    const-string v5, "application/octet-stream"

    .line 117
    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "Accept-Encoding"

    const-string v5, "gzip"

    .line 119
    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "gzipped"

    .line 120
    invoke-interface {v1, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "Connection"

    const-string v5, "Keep-Alive"

    .line 121
    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "User-Agent"

    const-string v5, "AMAP_Location_SDK_Android 6.3.0"

    .line 122
    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "KEY"

    .line 123
    invoke-static {p1}, Lcom/amap/api/col/3l/fj;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "enginever"

    .line 125
    sget-object v5, Lcom/autonavi/aps/amapapi/utils/b;->a:Ljava/lang/String;

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    invoke-static {}, Lcom/amap/api/col/3l/fl;->a()Ljava/lang/String;

    move-result-object v4

    .line 128
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "key="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/amap/api/col/3l/fj;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p1, v4, v5}, Lcom/amap/api/col/3l/fl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "ts"

    .line 129
    invoke-interface {v1, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "scode"

    .line 130
    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    sget-object v4, Lcom/autonavi/aps/amapapi/utils/b;->a:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    const-wide v6, 0x4015333333333333L    # 5.3

    cmpl-double v8, v4, v6

    if-ltz v8, :cond_0

    const-string v4, "aps_s_src"

    const-string v5, "openapi"

    .line 133
    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    const-string v4, "encr"

    .line 138
    invoke-interface {v1, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    invoke-virtual {v3, v1}, Lcom/autonavi/aps/amapapi/trans/d;->b(Ljava/util/Map;)V

    const-string v0, "loc"

    if-nez p5, :cond_1

    const-string v0, "locf"

    :cond_1
    const/4 v1, 0x1

    .line 147
    invoke-virtual {v3, v1}, Lcom/autonavi/aps/amapapi/trans/d;->b(Z)V

    .line 148
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v5, "platform=Android&sdkversion=%s&product=%s&loc_channel=%s"

    const/4 v6, 0x3

    new-array v7, v6, [Ljava/lang/Object;

    const/4 v8, 0x0

    const-string v9, "6.3.0"

    aput-object v9, v7, v8

    aput-object v0, v7, v1

    .line 151
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v6, 0x2

    aput-object v0, v7, v6

    .line 148
    invoke-static {v4, v5, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/autonavi/aps/amapapi/trans/d;->a(Ljava/lang/String;)V

    .line 152
    invoke-virtual {v3, p5}, Lcom/autonavi/aps/amapapi/trans/d;->a(Z)V

    .line 153
    invoke-virtual {v3, p3}, Lcom/autonavi/aps/amapapi/trans/d;->b(Ljava/lang/String;)V

    .line 154
    invoke-virtual {v3, p4}, Lcom/autonavi/aps/amapapi/trans/d;->c(Ljava/lang/String;)V

    .line 155
    invoke-static {p2}, Lcom/autonavi/aps/amapapi/utils/i;->a([B)[B

    move-result-object p2

    invoke-virtual {v3, p2}, Lcom/autonavi/aps/amapapi/trans/d;->c([B)V

    .line 156
    invoke-static {p1}, Lcom/amap/api/col/3l/ft;->a(Landroid/content/Context;)Ljava/net/Proxy;

    move-result-object p1

    invoke-virtual {v3, p1}, Lcom/autonavi/aps/amapapi/trans/d;->setProxy(Ljava/net/Proxy;)V

    .line 157
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1, v2}, Ljava/util/HashMap;-><init>(I)V

    const-string p2, "output"

    const-string p3, "bin"

    .line 158
    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "policy"

    const-string p3, "3103"

    .line 159
    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    iget p2, p0, Lcom/autonavi/aps/amapapi/trans/c;->f:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string p3, "custom"

    if-eqz p2, :cond_4

    if-eq p2, v1, :cond_3

    if-eq p2, v6, :cond_2

    .line 171
    :try_start_2
    invoke-interface {p1, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    const-string p2, "language:en"

    .line 168
    invoke-interface {p1, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    const-string p2, "language:cn"

    .line 165
    invoke-interface {p1, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 162
    :cond_4
    invoke-interface {p1, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    :goto_0
    invoke-virtual {v3, p1}, Lcom/autonavi/aps/amapapi/trans/d;->a(Ljava/util/Map;)V

    .line 175
    iget p1, p0, Lcom/autonavi/aps/amapapi/trans/c;->d:I

    invoke-virtual {v3, p1}, Lcom/autonavi/aps/amapapi/trans/d;->setConnectionTimeout(I)V

    .line 176
    iget p1, p0, Lcom/autonavi/aps/amapapi/trans/c;->d:I

    invoke-virtual {v3, p1}, Lcom/autonavi/aps/amapapi/trans/d;->setSoTimeout(I)V

    .line 182
    iget-boolean p1, p0, Lcom/autonavi/aps/amapapi/trans/c;->e:Z

    if-eqz p1, :cond_5

    .line 183
    sget-object p1, Lcom/amap/api/col/3l/id$c;->b:Lcom/amap/api/col/3l/id$c;

    invoke-virtual {v3, p1}, Lcom/autonavi/aps/amapapi/trans/d;->setHttpProtocol(Lcom/amap/api/col/3l/id$c;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_0
    const/4 v3, 0x0

    :catchall_1
    :cond_5
    :goto_1
    return-object v3
.end method

.method public final a(Landroid/content/Context;DD)Ljava/lang/String;
    .locals 8

    .line 250
    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 251
    new-instance v2, Lcom/autonavi/aps/amapapi/trans/d;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/b;->c()Lcom/amap/api/col/3l/fu;

    move-result-object v3

    invoke-direct {v2, p1, v3}, Lcom/autonavi/aps/amapapi/trans/d;-><init>(Landroid/content/Context;Lcom/amap/api/col/3l/fu;)V

    .line 252
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const-string v3, "Content-Type"

    const-string v4, "application/x-www-form-urlencoded"

    .line 253
    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "Connection"

    const-string v4, "Keep-Alive"

    .line 255
    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "User-Agent"

    const-string v4, "AMAP_Location_SDK_Android 6.3.0"

    .line 256
    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 257
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3, v1}, Ljava/util/HashMap;-><init>(I)V

    const-string v1, "custom"

    const-string v4, "26260A1F00020002"

    .line 258
    invoke-interface {v3, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "key"

    .line 259
    invoke-static {p1}, Lcom/amap/api/col/3l/fj;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 260
    iget v1, p0, Lcom/autonavi/aps/amapapi/trans/c;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v4, 0x2

    const/4 v5, 0x1

    const-string v6, "language"

    if-eqz v1, :cond_2

    if-eq v1, v5, :cond_1

    if-eq v1, v4, :cond_0

    .line 271
    :try_start_1
    invoke-interface {v3, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const-string v1, "en"

    .line 268
    invoke-interface {v3, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    const-string v1, "zh-CN"

    .line 265
    invoke-interface {v3, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 262
    :cond_2
    invoke-interface {v3, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    const-string v1, "curLocationType"

    .line 274
    iget-object v6, p0, Lcom/autonavi/aps/amapapi/trans/c;->c:Landroid/content/Context;

    invoke-static {v6}, Lcom/autonavi/aps/amapapi/utils/i;->m(Landroid/content/Context;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, "coarseLoc"

    goto :goto_1

    :cond_3
    const-string v6, "fineLoc"

    :goto_1
    invoke-interface {v3, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    invoke-static {}, Lcom/amap/api/col/3l/fl;->a()Ljava/lang/String;

    move-result-object v1

    .line 276
    invoke-static {v3}, Lcom/amap/api/col/3l/fv;->b(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p1, v1, v6}, Lcom/amap/api/col/3l/fl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "ts"

    .line 277
    invoke-interface {v3, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "scode"

    .line 278
    invoke-interface {v3, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "output=json&radius=1000&extensions=all&location="

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p4, p5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string p4, ","

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "UTF-8"

    .line 281
    invoke-virtual {p2, p3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    .line 282
    invoke-virtual {v2, p2}, Lcom/autonavi/aps/amapapi/trans/d;->b([B)V

    const/4 p2, 0x0

    .line 283
    invoke-virtual {v2, p2}, Lcom/autonavi/aps/amapapi/trans/d;->b(Z)V

    .line 284
    invoke-virtual {v2, v5}, Lcom/autonavi/aps/amapapi/trans/d;->a(Z)V

    .line 285
    sget-object p3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string p4, "platform=Android&sdkversion=%s&product=%s&loc_channel=%s"

    const/4 p5, 0x3

    new-array v1, p5, [Ljava/lang/Object;

    const-string v6, "6.3.0"

    aput-object v6, v1, p2

    const-string p2, "loc"

    aput-object p2, v1, v5

    .line 287
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v1, v4

    .line 285
    invoke-static {p3, p4, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Lcom/autonavi/aps/amapapi/trans/d;->a(Ljava/lang/String;)V

    .line 288
    invoke-virtual {v2, v3}, Lcom/autonavi/aps/amapapi/trans/d;->a(Ljava/util/Map;)V

    .line 289
    invoke-virtual {v2, v0}, Lcom/autonavi/aps/amapapi/trans/d;->b(Ljava/util/Map;)V

    .line 290
    invoke-static {p1}, Lcom/amap/api/col/3l/ft;->a(Landroid/content/Context;)Ljava/net/Proxy;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/autonavi/aps/amapapi/trans/d;->setProxy(Ljava/net/Proxy;)V

    .line 291
    sget p1, Lcom/autonavi/aps/amapapi/utils/b;->i:I

    invoke-virtual {v2, p1}, Lcom/autonavi/aps/amapapi/trans/d;->setConnectionTimeout(I)V

    .line 292
    sget p1, Lcom/autonavi/aps/amapapi/utils/b;->i:I

    invoke-virtual {v2, p1}, Lcom/autonavi/aps/amapapi/trans/d;->setSoTimeout(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    const-string p1, "http://restsdk.amap.com/v3/geocode/regeo"

    const-string p2, "http://dualstack-arestapi.amap.com/v3/geocode/regeo"

    .line 296
    invoke-virtual {v2, p2}, Lcom/autonavi/aps/amapapi/trans/d;->c(Ljava/lang/String;)V

    .line 297
    invoke-virtual {v2, p1}, Lcom/autonavi/aps/amapapi/trans/d;->b(Ljava/lang/String;)V

    .line 298
    iget-boolean p1, p0, Lcom/autonavi/aps/amapapi/trans/c;->e:Z

    if-eqz p1, :cond_4

    .line 299
    sget-object p1, Lcom/amap/api/col/3l/id$c;->b:Lcom/amap/api/col/3l/id$c;

    invoke-virtual {v2, p1}, Lcom/autonavi/aps/amapapi/trans/d;->setHttpProtocol(Lcom/amap/api/col/3l/id$c;)V

    .line 301
    :cond_4
    invoke-static {v2}, Lcom/amap/api/col/3l/hw;->a(Lcom/amap/api/col/3l/id;)Lcom/amap/api/col/3l/ie;

    move-result-object p1

    .line 302
    new-instance p2, Ljava/lang/String;

    iget-object p1, p1, Lcom/amap/api/col/3l/ie;->a:[B

    const-string p3, "utf-8"

    invoke-direct {p2, p1, p3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    :try_start_3
    const-string p2, "LocNetManager"

    const-string p3, "post"

    .line 304
    invoke-static {p1, p2, p3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    const/4 p2, 0x0

    :goto_2
    return-object p2
.end method

.method public final a(JZI)V
    .locals 0

    .line 91
    :try_start_0
    iput-boolean p3, p0, Lcom/autonavi/aps/amapapi/trans/c;->e:Z

    .line 92
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->intValue()I

    move-result p1

    iput p1, p0, Lcom/autonavi/aps/amapapi/trans/c;->d:I

    .line 93
    iput p4, p0, Lcom/autonavi/aps/amapapi/trans/c;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "LocNetManager"

    const-string p3, "setOption"

    .line 95
    invoke-static {p1, p2, p3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
