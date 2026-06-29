.class public Lio/dcloud/js/geolocation/amap/AMapGeoManager;
.super Lio/dcloud/js/geolocation/GeoManagerBase;
.source "AMapGeoManager.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "AMapGeoManager"

.field static mInstance:Lio/dcloud/js/geolocation/amap/AMapGeoManager;


# instance fields
.field hasAppkey:Z

.field isGeocode:Z

.field isStreamApp:Z

.field mClient:Lcom/amap/api/location/AMapLocationClient;

.field mContinuousMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/amap/api/location/AMapLocationClient;",
            ">;"
        }
    .end annotation
.end field

.field mOption:Lcom/amap/api/location/AMapLocationClientOption;

.field mSingleTimeMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/amap/api/location/AMapLocationClient;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pContext"
        }
    .end annotation

    .line 51
    invoke-direct {p0, p1}, Lio/dcloud/js/geolocation/GeoManagerBase;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->hasAppkey:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->isGeocode:Z

    iput-boolean v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->isStreamApp:Z

    const/4 v2, 0x0

    iput-object v2, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mClient:Lcom/amap/api/location/AMapLocationClient;

    iput-object v2, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 46
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mContinuousMap:Ljava/util/HashMap;

    .line 47
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mSingleTimeMap:Ljava/util/HashMap;

    .line 52
    invoke-static {p1}, Lio/dcloud/common/util/AppRuntime;->hasPrivacyForNotShown(Landroid/content/Context;)Z

    move-result v3

    xor-int/2addr v3, v1

    const-string v4, "com.amap.api.v2.apikey"

    .line 53
    invoke-static {v4}, Lio/dcloud/common/adapter/util/AndroidResources;->getMetaValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v4

    xor-int/2addr v4, v1

    iput-boolean v4, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->hasAppkey:Z

    const/4 v4, 0x3

    new-array v5, v4, [Ljava/lang/Class;

    .line 55
    const-class v6, Landroid/content/Context;

    aput-object v6, v5, v0

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x2

    aput-object v6, v5, v7

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v0

    .line 56
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    aput-object v6, v4, v1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    aput-object v6, v4, v7

    const-string v6, "com.amap.api.location.AMapLocationClient"

    const-string v8, "updatePrivacyShow"

    .line 55
    invoke-static {v6, v8, v2, v5, v4}, Lio/dcloud/common/adapter/util/PlatformUtil;->invokeMethod(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    new-array v4, v7, [Ljava/lang/Class;

    .line 58
    const-class v5, Landroid/content/Context;

    aput-object v5, v4, v0

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v1

    new-array v5, v7, [Ljava/lang/Object;

    aput-object p1, v5, v0

    .line 59
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    aput-object p1, v5, v1

    const-string p1, "updatePrivacyAgree"

    .line 58
    invoke-static {v6, p1, v2, v4, v5}, Lio/dcloud/common/adapter/util/PlatformUtil;->invokeMethod(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic access$000(Lio/dcloud/js/geolocation/amap/AMapGeoManager;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->stopContinuousLocating()V

    return-void
.end method

.method static synthetic access$100(Lio/dcloud/js/geolocation/amap/AMapGeoManager;Lcom/amap/api/location/AMapLocation;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;ZZ)V
    .locals 0

    .line 35
    invoke-direct/range {p0 .. p5}, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->callBack2Front(Lcom/amap/api/location/AMapLocation;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;ZZ)V

    return-void
.end method

.method private callBack2Front(Lcom/amap/api/location/AMapLocation;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;ZZ)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "location",
            "pWebViewImpl",
            "callbackId",
            "isDLGeo",
            "continuous"
        }
    .end annotation

    if-nez p5, :cond_0

    iget-object v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mSingleTimeMap:Ljava/util/HashMap;

    .line 257
    invoke-virtual {v0, p3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mSingleTimeMap:Ljava/util/HashMap;

    .line 258
    invoke-virtual {v0, p3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    :cond_0
    if-eqz p1, :cond_1

    .line 261
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_1

    .line 262
    invoke-direct {p0, p1}, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->makeJSON(Lcom/amap/api/location/AMapLocation;)Lorg/json/JSONObject;

    move-result-object p1

    .line 263
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    sget v4, Lio/dcloud/common/util/JSUtil;->OK:I

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move v6, p5

    move v7, p4

    invoke-virtual/range {v0 .. v7}, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->callback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZZ)V

    goto :goto_1

    :cond_1
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    const-string/jumbo v3, "{code:%d,message:\'%s\'}"

    const/4 v4, 0x0

    const-string v5, "geolocation"

    if-nez p1, :cond_2

    .line 267
    sget-object p1, Lio/dcloud/common/constant/DOMException;->MSG_GEOLOCATION_PROVIDER_ERROR:Ljava/lang/String;

    const/16 v6, 0x11

    invoke-static {v6, v5, p1, v4}, Lio/dcloud/common/constant/DOMException;->toString(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-array v2, v2, [Ljava/lang/Object;

    .line 268
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v1

    aput-object p1, v2, v0

    invoke-static {v3, v2}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 270
    :cond_2
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v6

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorInfo()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v5, v7, v4}, Lio/dcloud/common/constant/DOMException;->toString(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-array v2, v2, [Ljava/lang/Object;

    .line 271
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result p1

    invoke-direct {p0, p1}, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->convertGeolocationErrorCode(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v1

    aput-object v4, v2, v0

    invoke-static {v3, v2}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    move-object v3, p1

    .line 273
    sget v4, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move v6, p5

    move v7, p4

    invoke-virtual/range {v0 .. v7}, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->callback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZZ)V

    :goto_1
    return-void
.end method

.method private convertGeolocationErrorCode(I)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sdkCode"
        }
    .end annotation

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v1, 0x4

    if-eq p1, v1, :cond_0

    packed-switch p1, :pswitch_data_0

    const/4 v0, 0x4

    goto :goto_0

    :pswitch_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    :cond_1
    :goto_0
    :pswitch_1
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0xc
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public static getInstance(Landroid/content/Context;)Lio/dcloud/js/geolocation/amap/AMapGeoManager;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pContext"
        }
    .end annotation

    .line 63
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object v0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mInstance:Lio/dcloud/js/geolocation/amap/AMapGeoManager;

    if-eqz v0, :cond_0

    return-object v0

    .line 67
    :cond_0
    new-instance v0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;

    invoke-direct {v0, p0}, Lio/dcloud/js/geolocation/amap/AMapGeoManager;-><init>(Landroid/content/Context;)V

    sput-object v0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mInstance:Lio/dcloud/js/geolocation/amap/AMapGeoManager;

    return-object v0
.end method

.method private makeJSON(Lcom/amap/api/location/AMapLocation;)Lorg/json/JSONObject;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pLoc"
        }
    .end annotation

    const-string v0, "gcj02"

    .line 201
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v2, "latitude"

    .line 203
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "longitude"

    .line 204
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "altitude"

    .line 205
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAltitude()D

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "accuracy"

    .line 206
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v3

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "altitudeAccuracy"

    const/4 v3, 0x0

    .line 207
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "heading"

    .line 208
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getBearing()F

    move-result v3

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "velocity"

    .line 209
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getSpeed()F

    move-result v3

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "coordsType"

    .line 210
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "timestamp"

    .line 211
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getTime()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-boolean v2, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->isGeocode:Z

    if-eqz v2, :cond_0

    .line 213
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "address"

    .line 214
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "country"

    .line 215
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getCountry()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "province"

    .line 216
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getProvince()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "city"

    .line 217
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getCity()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "district"

    .line 218
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getDistrict()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "street"

    .line 219
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getStreet()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "streetNum"

    .line 220
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getStreetNum()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "poiName"

    .line 221
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getPoiName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "postalCode"

    const/4 v4, 0x0

    .line 222
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "cityCode"

    .line 223
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getCityCode()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "addresses"

    .line 224
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 227
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    .line 229
    :cond_0
    :goto_0
    invoke-direct {p0, p1, v0}, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->saveGeoData(Lcom/amap/api/location/AMapLocation;Ljava/lang/String;)V

    return-object v1
.end method

.method private saveGeoData(Lcom/amap/api/location/AMapLocation;Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pLoc",
            "coordsType"
        }
    .end annotation

    iget-boolean v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->isStreamApp:Z

    if-nez v0, :cond_1

    .line 309
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 310
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v2, "latitude"

    .line 312
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "longitude"

    .line 313
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "coords"

    .line 314
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "coordsType"

    .line 315
    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-boolean p2, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->isGeocode:Z

    if-eqz p2, :cond_0

    const-string p2, "addresses"

    .line 317
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAddress()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    const-string p1, "start_statistics_data"

    .line 319
    invoke-static {p1}, Lio/dcloud/common/adapter/util/SP;->getOrCreateBundle(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string p2, "geo_data"

    .line 320
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lio/dcloud/common/adapter/util/SP;->setBundleData(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 323
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method private stopContinuousLocating()V
    .locals 5

    iget-object v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mContinuousMap:Ljava/util/HashMap;

    .line 191
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 192
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "key= "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " and value= "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 193
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 194
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public callback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "webview",
            "callId",
            "json",
            "code",
            "isJson",
            "keback",
            "isDLGeo"
        }
    .end annotation

    if-eqz p7, :cond_0

    .line 330
    invoke-static/range {p1 .. p6}, Lio/dcloud/common/util/JSUtil;->execGEOCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    goto :goto_0

    .line 332
    :cond_0
    invoke-static/range {p1 .. p6}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    :goto_0
    return-void
.end method

.method public execute(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pWebViewImpl",
            "pActionName",
            "pJsArgs"
        }
    .end annotation

    const-string v10, ""

    .line 77
    :try_start_0
    array-length v2, p3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x7

    const-string v4, "null"

    if-le v2, v3, :cond_0

    const/4 v2, 0x6

    :try_start_1
    aget-object v2, p3, v2

    goto :goto_0

    :cond_0
    move-object v2, v4

    .line 79
    :goto_0
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 80
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    move v6, v2

    goto :goto_1

    :cond_1
    const v2, 0x7fffffff

    const v6, 0x7fffffff

    .line 82
    :goto_1
    array-length v2, p3

    const/16 v5, 0x8

    if-le v2, v5, :cond_2

    aget-object v2, p3, v3

    goto :goto_2

    :cond_2
    const-string v2, "5000"

    .line 84
    :goto_2
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 85
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/16 v3, 0x3e8

    if-ge v2, v3, :cond_3

    const/16 v7, 0x3e8

    goto :goto_3

    :cond_3
    move v7, v2

    goto :goto_3

    :cond_4
    const/16 v2, 0x1388

    const/16 v7, 0x1388

    :goto_3
    const/4 v2, 0x0

    .line 90
    invoke-static {v2}, Lcom/amap/apis/utils/core/api/AMapUtilCoreApi;->setCollectInfoEnable(Z)V

    const-string v3, "getCurrentPosition"

    .line 91
    invoke-virtual {p2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v4, "DLGEO"

    const/4 v5, 0x1

    const/4 v8, 0x5

    if-eqz v3, :cond_5

    .line 92
    :try_start_2
    aget-object v3, p3, v8

    invoke-static {v3}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->isGeocode:Z

    .line 93
    aget-object v3, p3, v5

    invoke-static {v3}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v5

    .line 94
    aget-object v3, p3, v2

    const/4 v7, 0x0

    const/4 v8, -0x1

    invoke-virtual {p2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v9, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v4, v7

    move v7, v8

    move v8, v0

    invoke-virtual/range {v1 .. v9}, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->startLocating(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;ZIIZZ)V

    goto :goto_4

    :cond_5
    const-string v3, "watchPosition"

    .line 95
    invoke-virtual {p2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 96
    aget-object v3, p3, v8

    invoke-static {v3}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->isGeocode:Z

    const/4 v3, 0x2

    .line 97
    aget-object v3, p3, v3

    invoke-static {v3}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v8

    .line 98
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v3

    new-instance v9, Lio/dcloud/js/geolocation/amap/AMapGeoManager$1;

    invoke-direct {v9, p0}, Lio/dcloud/js/geolocation/amap/AMapGeoManager$1;-><init>(Lio/dcloud/js/geolocation/amap/AMapGeoManager;)V

    invoke-interface {v3, v9}, Lio/dcloud/common/DHInterface/IFrameView;->addFrameViewListener(Lio/dcloud/common/DHInterface/IEventCallback;)V

    .line 108
    aget-object v3, p3, v2

    aget-object v5, p3, v5

    invoke-virtual {p2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v9, 0x1

    move-object v1, p0

    move-object v2, p1

    move-object v4, v5

    move v5, v8

    move v8, v0

    invoke-virtual/range {v1 .. v9}, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->startLocating(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;ZIIZZ)V

    goto :goto_4

    :cond_6
    const-string v3, "clearWatch"

    .line 109
    invoke-virtual {p2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 111
    iget-object v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->keySet:Ljava/util/ArrayList;

    aget-object v3, p3, v2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mContinuousMap:Ljava/util/HashMap;

    .line 112
    aget-object v1, p3, v2

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/location/AMapLocationClient;

    if-eqz v0, :cond_7

    const/4 v1, 0x0

    .line 114
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClient;->setLocationListener(Lcom/amap/api/location/AMapLocationListener;)V

    .line 115
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_7
    :goto_4
    return-object v10

    :catch_0
    move-exception v0

    sget-object v1, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->TAG:Ljava/lang/String;

    .line 120
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/dcloud/common/adapter/util/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v10
.end method

.method public onDestroy()V
    .locals 3

    iget-object v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mContinuousMap:Ljava/util/HashMap;

    .line 235
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 236
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 237
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClient;->onDestroy()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mContinuousMap:Ljava/util/HashMap;

    .line 240
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mSingleTimeMap:Ljava/util/HashMap;

    .line 241
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 242
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 243
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClient;->onDestroy()V

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mSingleTimeMap:Ljava/util/HashMap;

    .line 246
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method public startLocating(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;ZIIZZ)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x0,
            0x0,
            0x0,
            0x10,
            0x10
        }
        names = {
            "pWebViewImpl",
            "pCallbackId",
            "key",
            "enableHighAccuracy",
            "timeOut",
            "intervals",
            "isDLGeo",
            "continuous"
        }
    .end annotation

    iget-boolean v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->hasAppkey:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    .line 128
    :try_start_0
    new-instance v0, Lcom/amap/api/location/AMapLocationClient;

    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/amap/api/location/AMapLocationClient;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mClient:Lcom/amap/api/location/AMapLocationClient;

    .line 129
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 130
    invoke-virtual {v0, v2}, Lcom/amap/api/location/AMapLocationClientOption;->setNoLocReqCgiEnable(Z)V

    iget-object v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 131
    invoke-virtual {v0, v2}, Lcom/amap/api/location/AMapLocationClientOption;->setOnceLocationLatest(Z)Lcom/amap/api/location/AMapLocationClientOption;

    .line 132
    invoke-static {p3}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 133
    invoke-virtual {p3, v1}, Lcom/amap/api/location/AMapLocationClientOption;->setOnceLocation(Z)Lcom/amap/api/location/AMapLocationClientOption;

    iget-object p3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mSingleTimeMap:Ljava/util/HashMap;

    iget-object p6, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mClient:Lcom/amap/api/location/AMapLocationClient;

    .line 134
    invoke-virtual {p3, p2, p6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mOption:Lcom/amap/api/location/AMapLocationClientOption;

    int-to-long v3, p6

    .line 136
    invoke-virtual {v0, v3, v4}, Lcom/amap/api/location/AMapLocationClientOption;->setInterval(J)Lcom/amap/api/location/AMapLocationClientOption;

    .line 137
    iget-object p6, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->keySet:Ljava/util/ArrayList;

    invoke-virtual {p6, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p6, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mContinuousMap:Ljava/util/HashMap;

    iget-object v0, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mClient:Lcom/amap/api/location/AMapLocationClient;

    .line 138
    invoke-virtual {p6, p3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    :goto_0
    iget-object p3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mContext:Landroid/content/Context;

    invoke-static {p3}, Lio/dcloud/common/util/NetTool;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result p3

    if-eqz p3, :cond_2

    if-eqz p4, :cond_1

    iget-object p3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 143
    sget-object p4, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {p3, p4}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)Lcom/amap/api/location/AMapLocationClientOption;

    iget-object p3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 144
    invoke-virtual {p3, v1}, Lcom/amap/api/location/AMapLocationClientOption;->setOnceLocationLatest(Z)Lcom/amap/api/location/AMapLocationClientOption;

    goto :goto_1

    :cond_1
    iget-object p3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 147
    sget-object p4, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Battery_Saving:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {p3, p4}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)Lcom/amap/api/location/AMapLocationClientOption;

    iget-object p3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 148
    invoke-virtual {p3, v2}, Lcom/amap/api/location/AMapLocationClientOption;->setOnceLocationLatest(Z)Lcom/amap/api/location/AMapLocationClientOption;

    :goto_1
    iget-object p3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 153
    invoke-virtual {p3, v2}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationCacheEnable(Z)Lcom/amap/api/location/AMapLocationClientOption;

    iget-object p3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mOption:Lcom/amap/api/location/AMapLocationClientOption;

    int-to-long p4, p5

    .line 154
    invoke-virtual {p3, p4, p5}, Lcom/amap/api/location/AMapLocationClientOption;->setHttpTimeOut(J)Lcom/amap/api/location/AMapLocationClientOption;

    goto :goto_2

    :cond_2
    iget-object p3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 156
    sget-object p4, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Device_Sensors:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {p3, p4}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)Lcom/amap/api/location/AMapLocationClientOption;

    iget-object p3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 157
    invoke-virtual {p3, v2}, Lcom/amap/api/location/AMapLocationClientOption;->setOnceLocationLatest(Z)Lcom/amap/api/location/AMapLocationClientOption;

    const p3, 0x7fffffff

    if-ne p3, p5, :cond_3

    iget-object p3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mOption:Lcom/amap/api/location/AMapLocationClientOption;

    const-wide/16 p4, 0xbb8

    .line 159
    invoke-virtual {p3, p4, p5}, Lcom/amap/api/location/AMapLocationClientOption;->setHttpTimeOut(J)Lcom/amap/api/location/AMapLocationClientOption;

    goto :goto_2

    :cond_3
    iget-object p3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mOption:Lcom/amap/api/location/AMapLocationClientOption;

    int-to-long p4, p5

    .line 161
    invoke-virtual {p3, p4, p5}, Lcom/amap/api/location/AMapLocationClientOption;->setHttpTimeOut(J)Lcom/amap/api/location/AMapLocationClientOption;

    :goto_2
    iget-object p3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mClient:Lcom/amap/api/location/AMapLocationClient;

    iget-object p4, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 165
    invoke-virtual {p3, p4}, Lcom/amap/api/location/AMapLocationClient;->setLocationOption(Lcom/amap/api/location/AMapLocationClientOption;)V

    iget-object p3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mClient:Lcom/amap/api/location/AMapLocationClient;

    .line 167
    new-instance p4, Lio/dcloud/js/geolocation/amap/AMapGeoManager$2;

    move-object v0, p4

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p7

    move v5, p8

    invoke-direct/range {v0 .. v5}, Lio/dcloud/js/geolocation/amap/AMapGeoManager$2;-><init>(Lio/dcloud/js/geolocation/amap/AMapGeoManager;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;ZZ)V

    invoke-virtual {p3, p4}, Lcom/amap/api/location/AMapLocationClient;->setLocationListener(Lcom/amap/api/location/AMapLocationListener;)V

    iget-object p1, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->mClient:Lcom/amap/api/location/AMapLocationClient;

    .line 176
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->startLocation()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :cond_4
    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    const/16 p4, 0x10

    .line 181
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    aput-object p4, p3, v2

    const-string p4, "has not amap  appkey"

    aput-object p4, p3, v1

    const-string/jumbo p4, "{code:%d,message:\'%s\'}"

    invoke-static {p4, p3}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 182
    sget v3, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, p1

    move-object v1, p2

    invoke-static/range {v0 .. v5}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    :catch_0
    :goto_3
    return-void
.end method
