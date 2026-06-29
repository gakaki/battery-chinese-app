.class public Lio/dcloud/js/geolocation/a;
.super Ljava/lang/Object;


# instance fields
.field a:Lio/dcloud/common/DHInterface/AbsMgr;

.field b:Lio/dcloud/js/geolocation/GeoManagerBase;

.field c:Lio/dcloud/js/geolocation/GeoManagerBase;

.field d:Lio/dcloud/js/geolocation/GeoManagerBase;

.field e:Z


# direct methods
.method public constructor <init>(Lio/dcloud/common/DHInterface/AbsMgr;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/js/geolocation/a;->b:Lio/dcloud/js/geolocation/GeoManagerBase;

    iput-object v0, p0, Lio/dcloud/js/geolocation/a;->c:Lio/dcloud/js/geolocation/GeoManagerBase;

    iput-object v0, p0, Lio/dcloud/js/geolocation/a;->d:Lio/dcloud/js/geolocation/GeoManagerBase;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/js/geolocation/a;->e:Z

    iput-object p1, p0, Lio/dcloud/js/geolocation/a;->a:Lio/dcloud/common/DHInterface/AbsMgr;

    return-void
.end method

.method private a(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/dcloud/js/geolocation/GeoManagerBase;
    .locals 7

    .line 29
    invoke-static {p3}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "wgs84"

    if-eqz v0, :cond_0

    move-object p3, v1

    .line 32
    :cond_0
    invoke-static {p2}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "io.dcloud.js.geolocation.amap.AMapGeoManager"

    const-string v3, "io.dcloud.js.geolocation.system.LocalGeoManager"

    const-string v4, "io.dcloud.js.geolocation.baidu.BaiduGeoManager"

    if-eqz v0, :cond_a

    .line 33
    invoke-static {p3, v1}, Lio/dcloud/common/util/PdrUtil;->isEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    iget-object p2, p0, Lio/dcloud/js/geolocation/a;->d:Lio/dcloud/js/geolocation/GeoManagerBase;

    if-nez p2, :cond_1

    .line 34
    invoke-direct {p0, v3}, Lio/dcloud/js/geolocation/a;->a(Ljava/lang/String;)Lio/dcloud/js/geolocation/GeoManagerBase;

    move-result-object p2

    :cond_1
    iput-object p2, p0, Lio/dcloud/js/geolocation/a;->d:Lio/dcloud/js/geolocation/GeoManagerBase;

    goto :goto_1

    :cond_2
    const-string p2, "gcj02"

    .line 35
    invoke-static {p3, p2}, Lio/dcloud/common/util/PdrUtil;->isEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object p2, p0, Lio/dcloud/js/geolocation/a;->c:Lio/dcloud/js/geolocation/GeoManagerBase;

    if-nez p2, :cond_3

    .line 36
    invoke-direct {p0, v2}, Lio/dcloud/js/geolocation/a;->a(Ljava/lang/String;)Lio/dcloud/js/geolocation/GeoManagerBase;

    move-result-object p2

    :cond_3
    iput-object p2, p0, Lio/dcloud/js/geolocation/a;->c:Lio/dcloud/js/geolocation/GeoManagerBase;

    if-nez p2, :cond_9

    if-nez p2, :cond_4

    .line 38
    invoke-direct {p0, v4}, Lio/dcloud/js/geolocation/a;->a(Ljava/lang/String;)Lio/dcloud/js/geolocation/GeoManagerBase;

    move-result-object p2

    :cond_4
    iput-object p2, p0, Lio/dcloud/js/geolocation/a;->c:Lio/dcloud/js/geolocation/GeoManagerBase;

    goto :goto_1

    :cond_5
    const-string v0, "bd09"

    .line 40
    invoke-static {p3, v0}, Lio/dcloud/common/util/PdrUtil;->isEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "bd09ll"

    invoke-static {p3, v0}, Lio/dcloud/common/util/PdrUtil;->isEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-static {p3, p2}, Lio/dcloud/common/util/PdrUtil;->isEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_6

    goto :goto_0

    :cond_6
    const/4 p2, 0x0

    goto :goto_1

    :cond_7
    :goto_0
    iget-object p2, p0, Lio/dcloud/js/geolocation/a;->c:Lio/dcloud/js/geolocation/GeoManagerBase;

    if-nez p2, :cond_8

    .line 41
    invoke-direct {p0, v4}, Lio/dcloud/js/geolocation/a;->a(Ljava/lang/String;)Lio/dcloud/js/geolocation/GeoManagerBase;

    move-result-object p2

    :cond_8
    iput-object p2, p0, Lio/dcloud/js/geolocation/a;->c:Lio/dcloud/js/geolocation/GeoManagerBase;

    :cond_9
    :goto_1
    if-nez p2, :cond_10

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "not support "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const/16 v0, 0x12

    invoke-static {v0, p3}, Lio/dcloud/common/constant/DOMException;->toJSON(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 45
    sget v4, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, p4

    invoke-static/range {v1 .. v6}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    goto :goto_3

    :cond_a
    const-string p3, "baidu"

    .line 48
    invoke-static {p3, p2}, Lio/dcloud/common/util/PdrUtil;->isEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_c

    iget-object p2, p0, Lio/dcloud/js/geolocation/a;->b:Lio/dcloud/js/geolocation/GeoManagerBase;

    if-nez p2, :cond_b

    .line 49
    invoke-direct {p0, v4}, Lio/dcloud/js/geolocation/a;->a(Ljava/lang/String;)Lio/dcloud/js/geolocation/GeoManagerBase;

    move-result-object p2

    :cond_b
    iput-object p2, p0, Lio/dcloud/js/geolocation/a;->b:Lio/dcloud/js/geolocation/GeoManagerBase;

    goto :goto_2

    :cond_c
    const-string p3, "amap"

    .line 50
    invoke-static {p3, p2}, Lio/dcloud/common/util/PdrUtil;->isEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_e

    iget-object p2, p0, Lio/dcloud/js/geolocation/a;->c:Lio/dcloud/js/geolocation/GeoManagerBase;

    if-nez p2, :cond_d

    .line 51
    invoke-direct {p0, v2}, Lio/dcloud/js/geolocation/a;->a(Ljava/lang/String;)Lio/dcloud/js/geolocation/GeoManagerBase;

    move-result-object p2

    :cond_d
    iput-object p2, p0, Lio/dcloud/js/geolocation/a;->c:Lio/dcloud/js/geolocation/GeoManagerBase;

    goto :goto_2

    :cond_e
    iget-object p2, p0, Lio/dcloud/js/geolocation/a;->d:Lio/dcloud/js/geolocation/GeoManagerBase;

    if-nez p2, :cond_f

    .line 53
    invoke-direct {p0, v3}, Lio/dcloud/js/geolocation/a;->a(Ljava/lang/String;)Lio/dcloud/js/geolocation/GeoManagerBase;

    move-result-object p2

    :cond_f
    iput-object p2, p0, Lio/dcloud/js/geolocation/a;->d:Lio/dcloud/js/geolocation/GeoManagerBase;

    :goto_2
    if-nez p2, :cond_10

    .line 56
    sget-object p3, Lio/dcloud/common/constant/DOMException;->MSG_GEOLOCATION_PROVIDER_ERROR:Ljava/lang/String;

    const/16 v0, 0x11

    invoke-static {v0, p3}, Lio/dcloud/common/constant/DOMException;->toJSON(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 57
    sget v4, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, p4

    invoke-static/range {v1 .. v6}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    :cond_10
    :goto_3
    return-object p2
.end method

.method private a(Ljava/lang/String;)Lio/dcloud/js/geolocation/GeoManagerBase;
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "io.dcloud.js.geolocation.amap.AMapGeoManager"

    .line 1
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    const-string v1, "getInstance"

    :try_start_1
    new-array v4, v3, [Ljava/lang/Class;

    .line 2
    const-class v5, Landroid/content/Context;

    aput-object v5, v4, v2

    new-array v5, v3, [Ljava/lang/Object;

    iget-object v6, p0, Lio/dcloud/js/geolocation/a;->a:Lio/dcloud/common/DHInterface/AbsMgr;

    invoke-virtual {v6}, Lio/dcloud/common/DHInterface/AbsMgr;->getContext()Landroid/content/Context;

    move-result-object v6

    aput-object v6, v5, v2

    invoke-static {p1, v1, v0, v4, v5}, Lio/dcloud/common/adapter/util/PlatformUtil;->invokeMethod(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/js/geolocation/GeoManagerBase;

    if-eqz v1, :cond_0

    return-object v1

    .line 7
    :cond_0
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    new-array v4, v3, [Ljava/lang/Class;

    .line 8
    const-class v5, Landroid/content/Context;

    aput-object v5, v4, v2

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lio/dcloud/js/geolocation/a;->a:Lio/dcloud/common/DHInterface/AbsMgr;

    .line 9
    invoke-virtual {v4}, Lio/dcloud/common/DHInterface/AbsMgr;->getContext()Landroid/content/Context;

    move-result-object v4

    aput-object v4, v3, v2

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/js/geolocation/GeoManagerBase;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v1

    .line 12
    :catch_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " exception"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "geoLoaction"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method


# virtual methods
.method public a(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, "clearWatch"

    .line 13
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/dcloud/js/geolocation/a;->d:Lio/dcloud/js/geolocation/GeoManagerBase;

    if-eqz v0, :cond_0

    .line 15
    aget-object v3, p3, v1

    invoke-virtual {v0, v3}, Lio/dcloud/js/geolocation/GeoManagerBase;->hasKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/geolocation/a;->d:Lio/dcloud/js/geolocation/GeoManagerBase;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/geolocation/a;->c:Lio/dcloud/js/geolocation/GeoManagerBase;

    if-eqz v0, :cond_1

    .line 17
    aget-object v3, p3, v1

    invoke-virtual {v0, v3}, Lio/dcloud/js/geolocation/GeoManagerBase;->hasKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/js/geolocation/a;->c:Lio/dcloud/js/geolocation/GeoManagerBase;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lio/dcloud/js/geolocation/a;->b:Lio/dcloud/js/geolocation/GeoManagerBase;

    if-eqz v0, :cond_2

    .line 19
    aget-object v1, p3, v1

    invoke-virtual {v0, v1}, Lio/dcloud/js/geolocation/GeoManagerBase;->hasKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/dcloud/js/geolocation/a;->b:Lio/dcloud/js/geolocation/GeoManagerBase;

    goto :goto_0

    :cond_2
    move-object v0, v2

    goto :goto_0

    :cond_3
    const/4 v0, 0x3

    .line 23
    aget-object v0, p3, v0

    const/4 v3, 0x4

    .line 24
    aget-object v3, p3, v3

    .line 25
    aget-object v1, p3, v1

    invoke-direct {p0, p1, v3, v0, v1}, Lio/dcloud/js/geolocation/a;->a(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/dcloud/js/geolocation/GeoManagerBase;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_4

    .line 28
    invoke-virtual {v0, p1, p2, p3}, Lio/dcloud/js/geolocation/GeoManagerBase;->execute(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    :cond_4
    return-object v2
.end method

.method public a()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/geolocation/a;->b:Lio/dcloud/js/geolocation/GeoManagerBase;

    if-eqz v0, :cond_0

    .line 59
    invoke-virtual {v0}, Lio/dcloud/js/geolocation/GeoManagerBase;->onDestroy()V

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/geolocation/a;->d:Lio/dcloud/js/geolocation/GeoManagerBase;

    if-eqz v0, :cond_1

    .line 62
    invoke-virtual {v0}, Lio/dcloud/js/geolocation/GeoManagerBase;->onDestroy()V

    :cond_1
    iget-object v0, p0, Lio/dcloud/js/geolocation/a;->c:Lio/dcloud/js/geolocation/GeoManagerBase;

    if-eqz v0, :cond_2

    .line 65
    invoke-virtual {v0}, Lio/dcloud/js/geolocation/GeoManagerBase;->onDestroy()V

    :cond_2
    return-void
.end method
