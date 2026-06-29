.class public final Lcom/amap/api/col/3sl/gt;
.super Lcom/amap/api/col/3sl/fi;
.source "ReverseGeocodingHandler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/amap/api/col/3sl/fi<",
        "Lcom/amap/api/services/geocoder/RegeocodeQuery;",
        "Lcom/amap/api/services/geocoder/RegeocodeAddress;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/services/geocoder/RegeocodeQuery;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/fi;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    return-void
.end method

.method private a(Z)Ljava/lang/String;
    .locals 3

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "output=json&location="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 81
    iget-object p1, p0, Lcom/amap/api/col/3sl/gt;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeQuery;->getPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string p1, ","

    .line 82
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gt;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    .line 83
    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeQuery;->getPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 85
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/gt;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeQuery;->getPoiType()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "&poitype="

    .line 86
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gt;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeQuery;->getPoiType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/gt;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeQuery;->getMode()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "&mode="

    .line 89
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gt;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeQuery;->getMode()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/gt;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeQuery;->getExtensions()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "&extensions="

    .line 93
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gt;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeQuery;->getExtensions()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    const-string p1, "&extensions=base"

    .line 96
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    const-string p1, "&radius="

    .line 99
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gt;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeQuery;->getRadius()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "&coordsys="

    .line 100
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gt;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeQuery;->getLatLonType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&key="

    .line 101
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gt;->e:Landroid/content/Context;

    invoke-static {p1}, Lcom/amap/api/col/3sl/ih;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static c(Ljava/lang/String;)Lcom/amap/api/services/geocoder/RegeocodeAddress;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 33
    new-instance v0, Lcom/amap/api/services/geocoder/RegeocodeAddress;

    invoke-direct {v0}, Lcom/amap/api/services/geocoder/RegeocodeAddress;-><init>()V

    .line 36
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "regeocode"

    .line 37
    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "formatted_address"

    .line 41
    invoke-static {p0, v1}, Lcom/amap/api/col/3sl/fy;->a(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/services/geocoder/RegeocodeAddress;->setFormatAddress(Ljava/lang/String;)V

    const-string v1, "addressComponent"

    .line 44
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 46
    invoke-static {v1, v0}, Lcom/amap/api/col/3sl/fy;->a(Lorg/json/JSONObject;Lcom/amap/api/services/geocoder/RegeocodeAddress;)V

    .line 48
    :cond_1
    invoke-static {p0}, Lcom/amap/api/col/3sl/fy;->c(Lorg/json/JSONObject;)Ljava/util/ArrayList;

    move-result-object v1

    .line 49
    invoke-virtual {v0, v1}, Lcom/amap/api/services/geocoder/RegeocodeAddress;->setPois(Ljava/util/List;)V

    const-string v1, "roads"

    .line 52
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 54
    invoke-static {v1, v0}, Lcom/amap/api/col/3sl/fy;->b(Lorg/json/JSONArray;Lcom/amap/api/services/geocoder/RegeocodeAddress;)V

    :cond_2
    const-string v1, "roadinters"

    .line 57
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 59
    invoke-static {v1, v0}, Lcom/amap/api/col/3sl/fy;->a(Lorg/json/JSONArray;Lcom/amap/api/services/geocoder/RegeocodeAddress;)V

    :cond_3
    const-string v1, "aois"

    .line 61
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 63
    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/fy;->c(Lorg/json/JSONArray;Lcom/amap/api/services/geocoder/RegeocodeAddress;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v1, "ReverseGeocodingHandler"

    const-string v2, "paseJSON"

    .line 66
    invoke-static {p0, v1, v2}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-object v0
.end method

.method private static f()Lcom/amap/api/col/3sl/gr;
    .locals 2

    .line 111
    invoke-static {}, Lcom/amap/api/col/3sl/gp;->a()Lcom/amap/api/col/3sl/gp;

    move-result-object v0

    const-string v1, "regeo"

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/gp;->a(Ljava/lang/String;)Lcom/amap/api/col/3sl/gq;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 115
    :cond_0
    check-cast v0, Lcom/amap/api/col/3sl/gr;

    return-object v0
.end method


# virtual methods
.method protected final synthetic a(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 19
    invoke-static {p1}, Lcom/amap/api/col/3sl/gt;->c(Ljava/lang/String;)Lcom/amap/api/services/geocoder/RegeocodeAddress;

    move-result-object p1

    return-object p1
.end method

.method protected final c()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 107
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/gt;->a(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected final e()Lcom/amap/api/col/3sl/gp$b;
    .locals 9

    .line 121
    invoke-static {}, Lcom/amap/api/col/3sl/gt;->f()Lcom/amap/api/col/3sl/gr;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 125
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/gr;->a()D

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    move-wide v7, v0

    .line 127
    new-instance v0, Lcom/amap/api/col/3sl/gp$b;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/gp$b;-><init>()V

    .line 129
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 130
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/gt;->getURL()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    .line 131
    invoke-direct {p0, v2}, Lcom/amap/api/col/3sl/gt;->a(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "language="

    .line 132
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/services/core/ServiceSettings;->getInstance()Lcom/amap/api/services/core/ServiceSettings;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/core/ServiceSettings;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/col/3sl/gp$b;->a:Ljava/lang/String;

    .line 135
    iget-object v1, p0, Lcom/amap/api/col/3sl/gt;->b:Ljava/lang/Object;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/amap/api/col/3sl/gt;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/geocoder/RegeocodeQuery;->getPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 136
    new-instance v1, Lcom/amap/api/col/3sl/gr$a;

    iget-object v2, p0, Lcom/amap/api/col/3sl/gt;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/geocoder/RegeocodeQuery;->getPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v3

    iget-object v2, p0, Lcom/amap/api/col/3sl/gt;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/geocoder/RegeocodeQuery;->getPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v5

    move-object v2, v1

    invoke-direct/range {v2 .. v8}, Lcom/amap/api/col/3sl/gr$a;-><init>(DDD)V

    iput-object v1, v0, Lcom/amap/api/col/3sl/gp$b;->b:Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method public final getURL()Ljava/lang/String;
    .locals 2

    .line 28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/amap/api/col/3sl/fp;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/geocode/regeo?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
