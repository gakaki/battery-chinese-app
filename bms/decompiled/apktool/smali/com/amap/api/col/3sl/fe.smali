.class public final Lcom/amap/api/col/3sl/fe;
.super Lcom/amap/api/col/3sl/fi;
.source "AutoTPoiSearchHandler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/amap/api/col/3sl/fi<",
        "Lcom/amap/api/services/auto/AutoTSearch$Query;",
        "Lcom/amap/api/services/auto/AutoTChargeStationResult;",
        ">;"
    }
.end annotation


# instance fields
.field private g:Lcom/amap/api/col/3sl/fd;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/services/auto/AutoTSearch$Query;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/fi;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/amap/api/col/3sl/fe;->g:Lcom/amap/api/col/3sl/fd;

    .line 25
    new-instance p2, Lcom/amap/api/col/3sl/fd;

    invoke-direct {p2, p1}, Lcom/amap/api/col/3sl/fd;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/amap/api/col/3sl/fe;->g:Lcom/amap/api/col/3sl/fd;

    return-void
.end method

.method private static c(Ljava/lang/String;)Lcom/amap/api/services/auto/AutoTChargeStationResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 104
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 105
    invoke-static {v0}, Lcom/amap/api/col/3sl/ff;->a(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/AutoTChargeStationResult;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 108
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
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
    invoke-static {p1}, Lcom/amap/api/col/3sl/fe;->c(Ljava/lang/String;)Lcom/amap/api/services/auto/AutoTChargeStationResult;

    move-result-object p1

    return-object p1
.end method

.method protected final c()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/fe;->g:Lcom/amap/api/col/3sl/fd;

    .line 30
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/fd;->a()Ljava/lang/String;

    move-result-object v0

    .line 31
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 32
    iget-object v0, p0, Lcom/amap/api/col/3sl/fe;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getAdCode()Ljava/lang/String;

    move-result-object v0

    .line 33
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "&adcode="

    .line 34
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/amap/api/col/3sl/fe;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/fe;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getCity()Ljava/lang/String;

    move-result-object v0

    .line 37
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "&city="

    .line 38
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/amap/api/col/3sl/fe;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/fe;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getDataType()Ljava/lang/String;

    move-result-object v0

    .line 41
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "&data_type="

    .line 42
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/amap/api/col/3sl/fe;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/fe;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getGeoObj()Ljava/lang/String;

    move-result-object v0

    .line 45
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "&geoobj="

    .line 46
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/amap/api/col/3sl/fe;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/fe;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getKeywords()Ljava/lang/String;

    move-result-object v0

    .line 49
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "&keywords="

    .line 50
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/amap/api/col/3sl/fe;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    const-string v0, "&pagenum="

    .line 53
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/amap/api/col/3sl/fe;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getPageNum()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "&pagesize="

    .line 54
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/amap/api/col/3sl/fe;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getPageSize()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "&qii="

    .line 55
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/amap/api/col/3sl/fe;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->isQii()Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 56
    iget-object v0, p0, Lcom/amap/api/col/3sl/fe;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getQueryType()Ljava/lang/String;

    move-result-object v0

    .line 57
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "&query_type="

    .line 58
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/amap/api/col/3sl/fe;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    const-string v0, "&range="

    .line 60
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/amap/api/col/3sl/fe;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getRange()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 61
    iget-object v0, p0, Lcom/amap/api/col/3sl/fe;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    if-eqz v0, :cond_6

    const-string v2, "&longitude="

    .line 63
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, "&latitude="

    .line 64
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 66
    :cond_6
    iget-object v0, p0, Lcom/amap/api/col/3sl/fe;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getUserLoc()Ljava/lang/String;

    move-result-object v0

    .line 67
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "&user_loc="

    .line 68
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/amap/api/col/3sl/fe;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    :cond_7
    iget-object v0, p0, Lcom/amap/api/col/3sl/fe;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getUserCity()Ljava/lang/String;

    move-result-object v0

    .line 71
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_8

    const-string v2, "&user_city="

    .line 72
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/amap/api/col/3sl/fe;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    :cond_8
    iget-object v0, p0, Lcom/amap/api/col/3sl/fe;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getFilterBox()Lcom/amap/api/services/auto/AutoTSearch$FilterBox;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 76
    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->getRetainState()Ljava/lang/String;

    move-result-object v2

    .line 77
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_9

    const-string v3, "&retain_state="

    .line 78
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/amap/api/col/3sl/fe;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    :cond_9
    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->getCheckedLevel()Ljava/lang/String;

    move-result-object v2

    .line 81
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_a

    const-string v3, "&checked_level="

    .line 82
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/amap/api/col/3sl/fe;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    :cond_a
    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->getClassifyV2Data()Ljava/lang/String;

    move-result-object v2

    .line 85
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_b

    const-string v3, "&classify_v2_data="

    .line 86
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/amap/api/col/3sl/fe;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    :cond_b
    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->getClassifyV2Level2Data()Ljava/lang/String;

    move-result-object v2

    .line 89
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c

    const-string v3, "&classify_v2_level2_data="

    .line 90
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/amap/api/col/3sl/fe;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    :cond_c
    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->getClassifyV2Level3Data()Ljava/lang/String;

    move-result-object v0

    .line 93
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_d

    const-string v2, "&classify_v2_level3_data="

    .line 94
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/amap/api/col/3sl/fe;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    :cond_d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getURL()Ljava/lang/String;
    .locals 4

    .line 116
    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 117
    iget-object v1, p0, Lcom/amap/api/col/3sl/fe;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getAccessKey()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/fg;->a(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "POST"

    .line 118
    iget-object v2, p0, Lcom/amap/api/col/3sl/fe;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v2}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getSecretKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/amap/api/col/3sl/fg;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 120
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/amap/api/col/3sl/fp;->f()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/ws/mapapi/poi/infolite/auto?"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&Signature="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 124
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method
