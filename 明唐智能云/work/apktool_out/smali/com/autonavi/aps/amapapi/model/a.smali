.class public final Lcom/autonavi/aps/amapapi/model/a;
.super Lcom/amap/api/location/AMapLocation;
.source "AMapLocationServer.java"


# instance fields
.field protected d:Ljava/lang/String;

.field e:Z

.field f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:I

.field private j:Ljava/lang/String;

.field private k:I

.field private l:Ljava/lang/String;

.field private m:Lorg/json/JSONObject;

.field private n:Ljava/lang/String;

.field private o:Ljava/lang/String;

.field private p:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 26
    invoke-direct {p0, p1}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    const-string p1, ""

    .line 28
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/model/a;->d:Ljava/lang/String;

    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/model/a;->g:Ljava/lang/String;

    .line 47
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/model/a;->h:Ljava/lang/String;

    .line 128
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/model/a;->j:Ljava/lang/String;

    const/4 v1, 0x0

    .line 129
    iput v1, p0, Lcom/autonavi/aps/amapapi/model/a;->k:I

    const-string v1, "new"

    .line 148
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/model/a;->l:Ljava/lang/String;

    .line 172
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/model/a;->m:Lorg/json/JSONObject;

    .line 193
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/model/a;->n:Ljava/lang/String;

    const/4 v1, 0x1

    .line 251
    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/model/a;->e:Z

    .line 267
    sget-object v1, Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;->DEFAULT:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/model/a;->f:Ljava/lang/String;

    .line 290
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/model/a;->o:Ljava/lang/String;

    .line 467
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/model/a;->p:Ljava/lang/String;

    return-void
.end method

.method private i(Ljava/lang/String;)V
    .locals 0

    .line 208
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/model/a;->n:Ljava/lang/String;

    return-void
.end method

.method private j(Ljava/lang/String;)V
    .locals 6

    .line 303
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "\\*"

    .line 306
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 308
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .line 312
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v0, ","

    .line 318
    invoke-virtual {v4, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 319
    aget-object v1, v0, v2

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/i;->c(Ljava/lang/String;)D

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Lcom/autonavi/aps/amapapi/model/a;->setLongitude(D)V

    const/4 v1, 0x1

    .line 320
    aget-object v1, v0, v1

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/i;->c(Ljava/lang/String;)D

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Lcom/autonavi/aps/amapapi/model/a;->setLatitude(D)V

    const/4 v1, 0x2

    .line 321
    aget-object v0, v0, v1

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->e(Ljava/lang/String;)I

    move-result v0

    int-to-float v0, v0

    .line 322
    invoke-virtual {p0, v0}, Lcom/autonavi/aps/amapapi/model/a;->setAccuracy(F)V

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 327
    :cond_2
    :goto_1
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/model/a;->o:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/model/a;->g:Ljava/lang/String;

    return-object v0
.end method

.method public final a(I)V
    .locals 0

    .line 497
    iput p1, p0, Lcom/autonavi/aps/amapapi/model/a;->k:I

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/model/a;->g:Ljava/lang/String;

    return-void
.end method

.method public final a(Lorg/json/JSONObject;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/model/a;->m:Lorg/json/JSONObject;

    return-void
.end method

.method public final a(Z)V
    .locals 0

    .line 264
    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/model/a;->e:Z

    return-void
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/model/a;->h:Ljava/lang/String;

    return-object v0
.end method

.method public final b(Ljava/lang/String;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/model/a;->h:Ljava/lang/String;

    return-void
.end method

.method public final b(Lorg/json/JSONObject;)V
    .locals 6

    const-string v0, "flr"

    const-string v1, "floor"

    const-string v2, "pid"

    const-string v3, "poiid"

    .line 415
    :try_start_0
    invoke-static {p0, p1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/AMapLocation;Lorg/json/JSONObject;)V

    const-string v4, "type"

    .line 416
    iget-object v5, p0, Lcom/autonavi/aps/amapapi/model/a;->l:Ljava/lang/String;

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/autonavi/aps/amapapi/model/a;->e(Ljava/lang/String;)V

    const-string v4, "retype"

    .line 417
    iget-object v5, p0, Lcom/autonavi/aps/amapapi/model/a;->j:Ljava/lang/String;

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/autonavi/aps/amapapi/model/a;->d(Ljava/lang/String;)V

    const-string v4, "cens"

    .line 418
    iget-object v5, p0, Lcom/autonavi/aps/amapapi/model/a;->o:Ljava/lang/String;

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/autonavi/aps/amapapi/model/a;->j(Ljava/lang/String;)V

    const-string v4, "desc"

    .line 419
    iget-object v5, p0, Lcom/autonavi/aps/amapapi/model/a;->d:Ljava/lang/String;

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/autonavi/aps/amapapi/model/a;->g(Ljava/lang/String;)V

    const-string v4, "coord"

    .line 420
    iget v5, p0, Lcom/autonavi/aps/amapapi/model/a;->i:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/autonavi/aps/amapapi/model/a;->c(Ljava/lang/String;)V

    const-string v4, "mcell"

    .line 421
    iget-object v5, p0, Lcom/autonavi/aps/amapapi/model/a;->n:Ljava/lang/String;

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/autonavi/aps/amapapi/model/a;->i(Ljava/lang/String;)V

    const-string v4, "isReversegeo"

    .line 422
    iget-boolean v5, p0, Lcom/autonavi/aps/amapapi/model/a;->e:Z

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {p0, v4}, Lcom/autonavi/aps/amapapi/model/a;->a(Z)V

    const-string v4, "geoLanguage"

    .line 423
    iget-object v5, p0, Lcom/autonavi/aps/amapapi/model/a;->f:Ljava/lang/String;

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/autonavi/aps/amapapi/model/a;->f(Ljava/lang/String;)V

    .line 424
    invoke-static {p1, v3}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 425
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/autonavi/aps/amapapi/model/a;->setBuildingId(Ljava/lang/String;)V

    .line 428
    :cond_0
    invoke-static {p1, v2}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 429
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/autonavi/aps/amapapi/model/a;->setBuildingId(Ljava/lang/String;)V

    .line 431
    :cond_1
    invoke-static {p1, v1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 432
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/autonavi/aps/amapapi/model/a;->setFloor(Ljava/lang/String;)V

    .line 435
    :cond_2
    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 436
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/autonavi/aps/amapapi/model/a;->setFloor(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AmapLoc"

    .line 439
    invoke-static {p1, v0, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final c()I
    .locals 1

    .line 76
    iget v0, p0, Lcom/autonavi/aps/amapapi/model/a;->i:I

    return v0
.end method

.method public final c(Ljava/lang/String;)V
    .locals 1

    .line 86
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "0"

    .line 90
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    .line 91
    iput p1, p0, Lcom/autonavi/aps/amapapi/model/a;->i:I

    goto :goto_0

    :cond_0
    const-string v0, "1"

    .line 92
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    .line 93
    iput p1, p0, Lcom/autonavi/aps/amapapi/model/a;->i:I

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    .line 95
    iput p1, p0, Lcom/autonavi/aps/amapapi/model/a;->i:I

    .line 101
    :goto_0
    iget p1, p0, Lcom/autonavi/aps/amapapi/model/a;->i:I

    if-nez p1, :cond_2

    const-string p1, "WGS84"

    .line 102
    invoke-super {p0, p1}, Lcom/amap/api/location/AMapLocation;->setCoordType(Ljava/lang/String;)V

    return-void

    :cond_2
    const-string p1, "GCJ02"

    .line 104
    invoke-super {p0, p1}, Lcom/amap/api/location/AMapLocation;->setCoordType(Ljava/lang/String;)V

    return-void
.end method

.method public final d()Ljava/lang/String;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/model/a;->j:Ljava/lang/String;

    return-object v0
.end method

.method public final d(Ljava/lang/String;)V
    .locals 0

    .line 141
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/model/a;->j:Ljava/lang/String;

    return-void
.end method

.method public final e()Ljava/lang/String;
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/model/a;->l:Ljava/lang/String;

    return-object v0
.end method

.method public final e(Ljava/lang/String;)V
    .locals 0

    .line 163
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/model/a;->l:Ljava/lang/String;

    return-void
.end method

.method public final f()Lorg/json/JSONObject;
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/model/a;->m:Lorg/json/JSONObject;

    return-object v0
.end method

.method public final f(Ljava/lang/String;)V
    .locals 0

    .line 281
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/model/a;->f:Ljava/lang/String;

    return-void
.end method

.method public final g()Ljava/lang/String;
    .locals 1

    .line 200
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/model/a;->n:Ljava/lang/String;

    return-object v0
.end method

.method public final g(Ljava/lang/String;)V
    .locals 0

    .line 456
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/model/a;->d:Ljava/lang/String;

    return-void
.end method

.method public final h()Lcom/autonavi/aps/amapapi/model/a;
    .locals 5

    .line 217
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->g()Ljava/lang/String;

    move-result-object v0

    .line 218
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return-object v2

    :cond_0
    const-string v1, ","

    .line 221
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 222
    array-length v1, v0

    const/4 v3, 0x3

    if-eq v1, v3, :cond_1

    return-object v2

    .line 228
    :cond_1
    new-instance v1, Lcom/autonavi/aps/amapapi/model/a;

    const-string v3, ""

    invoke-direct {v1, v3}, Lcom/autonavi/aps/amapapi/model/a;-><init>(Ljava/lang/String;)V

    .line 229
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->getProvider()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/autonavi/aps/amapapi/model/a;->setProvider(Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 230
    aget-object v3, v0, v3

    invoke-static {v3}, Lcom/autonavi/aps/amapapi/utils/i;->c(Ljava/lang/String;)D

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Lcom/autonavi/aps/amapapi/model/a;->setLongitude(D)V

    const/4 v3, 0x1

    .line 231
    aget-object v3, v0, v3

    invoke-static {v3}, Lcom/autonavi/aps/amapapi/utils/i;->c(Ljava/lang/String;)D

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Lcom/autonavi/aps/amapapi/model/a;->setLatitude(D)V

    const/4 v3, 0x2

    .line 232
    aget-object v0, v0, v3

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->d(Ljava/lang/String;)F

    move-result v0

    invoke-virtual {v1, v0}, Lcom/autonavi/aps/amapapi/model/a;->setAccuracy(F)V

    .line 233
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->getCityCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/autonavi/aps/amapapi/model/a;->setCityCode(Ljava/lang/String;)V

    .line 234
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->getAdCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/autonavi/aps/amapapi/model/a;->setAdCode(Ljava/lang/String;)V

    .line 235
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->getCountry()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/autonavi/aps/amapapi/model/a;->setCountry(Ljava/lang/String;)V

    .line 236
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->getProvince()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/autonavi/aps/amapapi/model/a;->setProvince(Ljava/lang/String;)V

    .line 237
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->getCity()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/autonavi/aps/amapapi/model/a;->setCity(Ljava/lang/String;)V

    .line 238
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->getTime()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Lcom/autonavi/aps/amapapi/model/a;->setTime(J)V

    .line 239
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->e()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/autonavi/aps/amapapi/model/a;->e(Ljava/lang/String;)V

    .line 240
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->c()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/autonavi/aps/amapapi/model/a;->c(Ljava/lang/String;)V

    .line 241
    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v0

    if-nez v0, :cond_2

    return-object v2

    :cond_2
    return-object v1
.end method

.method public final h(Ljava/lang/String;)V
    .locals 0

    .line 482
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/model/a;->p:Ljava/lang/String;

    return-void
.end method

.method public final i()Z
    .locals 1

    .line 257
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/model/a;->e:Z

    return v0
.end method

.method public final j()Ljava/lang/String;
    .locals 1

    .line 273
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/model/a;->f:Ljava/lang/String;

    return-object v0
.end method

.method public final k()Ljava/lang/String;
    .locals 1

    .line 474
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/model/a;->p:Ljava/lang/String;

    return-object v0
.end method

.method public final l()I
    .locals 1

    .line 490
    iget v0, p0, Lcom/autonavi/aps/amapapi/model/a;->k:I

    return v0
.end method

.method public final toJson(I)Lorg/json/JSONObject;
    .locals 3

    const-string v0, "offpct"

    .line 376
    :try_start_0
    invoke-super {p0, p1}, Lcom/amap/api/location/AMapLocation;->toJson(I)Lorg/json/JSONObject;

    move-result-object v1

    const/4 v2, 0x1

    if-eq p1, v2, :cond_0

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    goto :goto_0

    :cond_0
    const-string p1, "retype"

    .line 379
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/model/a;->j:Ljava/lang/String;

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "cens"

    .line 380
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/model/a;->o:Ljava/lang/String;

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "coord"

    .line 381
    iget v2, p0, Lcom/autonavi/aps/amapapi/model/a;->i:I

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "mcell"

    .line 382
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/model/a;->n:Ljava/lang/String;

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "desc"

    .line 383
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/model/a;->d:Ljava/lang/String;

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "address"

    .line 384
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/model/a;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 385
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/model/a;->m:Lorg/json/JSONObject;

    if-eqz p1, :cond_1

    .line 386
    invoke-static {v1, v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 387
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/model/a;->m:Lorg/json/JSONObject;

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    const-string p1, "type"

    .line 392
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/model/a;->l:Ljava/lang/String;

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "isReversegeo"

    .line 393
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/model/a;->e:Z

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string p1, "geoLanguage"

    .line 394
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/model/a;->f:Ljava/lang/String;

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const/4 v1, 0x0

    const-string v0, "AmapLoc"

    const-string v2, "toStr"

    .line 401
    invoke-static {p1, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-object v1
.end method

.method public final toStr()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 502
    invoke-virtual {p0, v0}, Lcom/autonavi/aps/amapapi/model/a;->toStr(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final toStr(I)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 516
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/autonavi/aps/amapapi/model/a;->toJson(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "nb"

    .line 517
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/model/a;->p:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v1, "AMapLocation"

    const-string v2, "toStr part2"

    .line 520
    invoke-static {p1, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    move-object p1, v0

    :goto_0
    if-nez p1, :cond_0

    return-object v0

    .line 522
    :cond_0
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
