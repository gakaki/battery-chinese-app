.class public final Lcom/amap/api/col/3sl/i;
.super Ljava/lang/Object;
.source "H5LocationClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/i$a;
    }
.end annotation


# instance fields
.field a:Ljava/lang/Object;

.field b:Lcom/amap/api/location/AMapLocationClientOption;

.field c:Lcom/amap/api/col/3sl/i$a;

.field private d:Landroid/content/Context;

.field private e:Lcom/amap/api/location/AMapLocationClient;

.field private f:Landroid/webkit/WebView;

.field private g:Ljava/lang/String;

.field private volatile h:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/webkit/WebView;)V
    .locals 2

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/i;->a:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/i;->e:Lcom/amap/api/location/AMapLocationClient;

    iput-object v0, p0, Lcom/amap/api/col/3sl/i;->f:Landroid/webkit/WebView;

    const-string v1, "AMap.Geolocation.cbk"

    iput-object v1, p0, Lcom/amap/api/col/3sl/i;->g:Ljava/lang/String;

    iput-object v0, p0, Lcom/amap/api/col/3sl/i;->b:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/i;->h:Z

    iput-object v0, p0, Lcom/amap/api/col/3sl/i;->c:Lcom/amap/api/col/3sl/i$a;

    .line 62
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/i;->d:Landroid/content/Context;

    iput-object p2, p0, Lcom/amap/api/col/3sl/i;->f:Landroid/webkit/WebView;

    .line 64
    new-instance p1, Lcom/amap/api/col/3sl/i$a;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3sl/i$a;-><init>(Lcom/amap/api/col/3sl/i;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/i;->c:Lcom/amap/api/col/3sl/i$a;

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/i;)Ljava/lang/String;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/amap/api/col/3sl/i;->g:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic a(Lcom/amap/api/location/AMapLocation;)Ljava/lang/String;
    .locals 0

    .line 25
    invoke-static {p0}, Lcom/amap/api/col/3sl/i;->b(Lcom/amap/api/location/AMapLocation;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/i;Ljava/lang/String;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/i;->b(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 9

    iget-object v0, p0, Lcom/amap/api/col/3sl/i;->b:Lcom/amap/api/location/AMapLocationClientOption;

    if-nez v0, :cond_0

    .line 122
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/i;->b:Lcom/amap/api/location/AMapLocationClientOption;

    :cond_0
    const/4 v0, 0x5

    const-wide/16 v1, 0x7530

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 129
    :try_start_0
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "to"

    .line 130
    invoke-virtual {v5, p1, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    const-string p1, "useGPS"

    .line 131
    invoke-virtual {v5, p1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-ne p1, v3, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    :try_start_1
    const-string v6, "watch"

    .line 132
    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v6, v3, :cond_2

    const/4 v4, 0x1

    :cond_2
    :try_start_2
    const-string v6, "interval"

    .line 133
    invoke-virtual {v5, v6, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const-string v6, "callback"

    const/4 v7, 0x0

    .line 134
    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 135
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_3

    iput-object v5, p0, Lcom/amap/api/col/3sl/i;->g:Ljava/lang/String;

    goto :goto_2

    :cond_3
    const-string v5, "AMap.Geolocation.cbk"

    iput-object v5, p0, Lcom/amap/api/col/3sl/i;->g:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move v8, v4

    move v4, p1

    move p1, v8

    goto :goto_1

    :catchall_1
    move v4, p1

    :catchall_2
    const/4 p1, 0x0

    :goto_1
    move v8, v4

    move v4, p1

    move p1, v8

    :goto_2
    :try_start_3
    iget-object v5, p0, Lcom/amap/api/col/3sl/i;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 144
    invoke-virtual {v5, v1, v2}, Lcom/amap/api/location/AMapLocationClientOption;->setHttpTimeOut(J)Lcom/amap/api/location/AMapLocationClientOption;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/amap/api/col/3sl/i;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 146
    sget-object v1, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {p1, v1}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)Lcom/amap/api/location/AMapLocationClientOption;

    goto :goto_3

    :cond_4
    iget-object p1, p0, Lcom/amap/api/col/3sl/i;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 148
    sget-object v1, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Battery_Saving:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {p1, v1}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)Lcom/amap/api/location/AMapLocationClientOption;

    :goto_3
    iget-object p1, p0, Lcom/amap/api/col/3sl/i;->b:Lcom/amap/api/location/AMapLocationClientOption;

    xor-int/lit8 v1, v4, 0x1

    .line 150
    invoke-virtual {p1, v1}, Lcom/amap/api/location/AMapLocationClientOption;->setOnceLocation(Z)Lcom/amap/api/location/AMapLocationClientOption;

    if-eqz v4, :cond_5

    iget-object p1, p0, Lcom/amap/api/col/3sl/i;->b:Lcom/amap/api/location/AMapLocationClientOption;

    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v0, v0

    .line 152
    invoke-virtual {p1, v0, v1}, Lcom/amap/api/location/AMapLocationClientOption;->setInterval(J)Lcom/amap/api/location/AMapLocationClientOption;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    :cond_5
    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/i;)Landroid/webkit/WebView;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/amap/api/col/3sl/i;->f:Landroid/webkit/WebView;

    return-object p0
.end method

.method private static b(Lcom/amap/api/location/AMapLocation;)Ljava/lang/String;
    .locals 5

    .line 220
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "errorInfo"

    const-string v2, "errorCode"

    if-nez p0, :cond_0

    const/4 p0, -0x1

    .line 223
    :try_start_0
    invoke-virtual {v0, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p0, "unknownError"

    .line 224
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_0

    .line 226
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v3

    if-nez v3, :cond_1

    const/4 v1, 0x0

    .line 227
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 228
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "x"

    .line 229
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "y"

    .line 230
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "precision"

    .line 231
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v3

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "type"

    .line 232
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLocationType()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "country"

    .line 233
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getCountry()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "province"

    .line 234
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getProvince()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "city"

    .line 235
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getCity()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "cityCode"

    .line 236
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getCityCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "district"

    .line 237
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getDistrict()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "adCode"

    .line 238
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getAdCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "street"

    .line 239
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getStreet()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "streetNum"

    .line 240
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getStreetNum()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "floor"

    .line 241
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getFloor()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "address"

    .line 242
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getAddress()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "result"

    .line 243
    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 245
    :cond_1
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 246
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getErrorInfo()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "locationDetail"

    .line 247
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLocationDetail()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 252
    :catchall_0
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private b(Ljava/lang/String;)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/i;->f:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/i;->f:Landroid/webkit/WebView;

    .line 195
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "javascript:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/i;->g:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "(\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\')"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/amap/api/col/3sl/i$1;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/i$1;-><init>(Lcom/amap/api/col/3sl/i;)V

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "H5LocationClient"

    const-string v1, "callbackJs()"

    .line 210
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic c(Lcom/amap/api/col/3sl/i;)Z
    .locals 0

    .line 25
    iget-boolean p0, p0, Lcom/amap/api/col/3sl/i;->h:Z

    return p0
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/i;->f:Landroid/webkit/WebView;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3sl/i;->d:Landroid/content/Context;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/i;->h:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/i;->f:Landroid/webkit/WebView;

    .line 84
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    .line 85
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/i;->f:Landroid/webkit/WebView;

    const-string v2, "AMapAndroidLoc"

    .line 86
    invoke-virtual {v0, p0, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/i;->f:Landroid/webkit/WebView;

    .line 88
    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/i;->f:Landroid/webkit/WebView;

    .line 89
    invoke-virtual {v0}, Landroid/webkit/WebView;->reload()V

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/i;->e:Lcom/amap/api/location/AMapLocationClient;

    if-nez v0, :cond_3

    .line 92
    new-instance v0, Lcom/amap/api/location/AMapLocationClient;

    iget-object v2, p0, Lcom/amap/api/col/3sl/i;->d:Landroid/content/Context;

    invoke-direct {v0, v2}, Lcom/amap/api/location/AMapLocationClient;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/i;->e:Lcom/amap/api/location/AMapLocationClient;

    iget-object v2, p0, Lcom/amap/api/col/3sl/i;->c:Lcom/amap/api/col/3sl/i$a;

    .line 93
    invoke-virtual {v0, v2}, Lcom/amap/api/location/AMapLocationClient;->setLocationListener(Lcom/amap/api/location/AMapLocationListener;)V

    :cond_3
    iput-boolean v1, p0, Lcom/amap/api/col/3sl/i;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    :goto_0
    return-void
.end method

.method public final b()V
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/i;->a:Ljava/lang/Object;

    .line 104
    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    iput-boolean v1, p0, Lcom/amap/api/col/3sl/i;->h:Z

    iget-object v1, p0, Lcom/amap/api/col/3sl/i;->e:Lcom/amap/api/location/AMapLocationClient;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v3, p0, Lcom/amap/api/col/3sl/i;->c:Lcom/amap/api/col/3sl/i$a;

    .line 107
    invoke-virtual {v1, v3}, Lcom/amap/api/location/AMapLocationClient;->unRegisterLocationListener(Lcom/amap/api/location/AMapLocationListener;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/i;->e:Lcom/amap/api/location/AMapLocationClient;

    .line 108
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    iget-object v1, p0, Lcom/amap/api/col/3sl/i;->e:Lcom/amap/api/location/AMapLocationClient;

    .line 109
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClient;->onDestroy()V

    iput-object v2, p0, Lcom/amap/api/col/3sl/i;->e:Lcom/amap/api/location/AMapLocationClient;

    :cond_0
    iput-object v2, p0, Lcom/amap/api/col/3sl/i;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 113
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final getLocation(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/i;->a:Ljava/lang/Object;

    .line 161
    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lcom/amap/api/col/3sl/i;->h:Z

    if-nez v1, :cond_0

    .line 163
    monitor-exit v0

    return-void

    .line 165
    :cond_0
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/i;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/i;->e:Lcom/amap/api/location/AMapLocationClient;

    if-eqz p1, :cond_1

    iget-object v1, p0, Lcom/amap/api/col/3sl/i;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 167
    invoke-virtual {p1, v1}, Lcom/amap/api/location/AMapLocationClient;->setLocationOption(Lcom/amap/api/location/AMapLocationClientOption;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/i;->e:Lcom/amap/api/location/AMapLocationClient;

    .line 169
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/i;->e:Lcom/amap/api/location/AMapLocationClient;

    .line 170
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->startLocation()V

    .line 172
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final stopLocation()V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/i;->h:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/i;->e:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v0, :cond_1

    .line 181
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    :cond_1
    return-void
.end method
