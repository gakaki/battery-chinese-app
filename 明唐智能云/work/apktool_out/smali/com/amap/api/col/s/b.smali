.class public final Lcom/amap/api/col/s/b;
.super Lcom/amap/api/col/s/f;
.source "AutoTPoiSearchHandler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/amap/api/col/s/f<",
        "Lcom/amap/api/services/auto/AutoTSearch$Query;",
        "Lcom/amap/api/services/auto/AutoTChargeStationResult;",
        ">;"
    }
.end annotation


# instance fields
.field private g:Lcom/amap/api/col/s/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/services/auto/AutoTSearch$Query;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/s/f;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    const/4 p2, 0x0

    .line 19
    iput-object p2, p0, Lcom/amap/api/col/s/b;->g:Lcom/amap/api/col/s/a;

    .line 23
    new-instance p2, Lcom/amap/api/col/s/a;

    invoke-direct {p2, p1}, Lcom/amap/api/col/s/a;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/amap/api/col/s/b;->g:Lcom/amap/api/col/s/a;

    return-void
.end method

.method private static c(Ljava/lang/String;)Lcom/amap/api/services/auto/AutoTChargeStationResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 63
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 64
    invoke-static {v0}, Lcom/amap/api/col/s/c;->a(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/AutoTChargeStationResult;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 67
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

    .line 17
    invoke-static {p1}, Lcom/amap/api/col/s/b;->c(Ljava/lang/String;)Lcom/amap/api/services/auto/AutoTChargeStationResult;

    move-result-object p1

    return-object p1
.end method

.method protected final a_()Ljava/lang/String;
    .locals 4

    .line 28
    iget-object v0, p0, Lcom/amap/api/col/s/b;->g:Lcom/amap/api/col/s/a;

    invoke-virtual {v0}, Lcom/amap/api/col/s/a;->a()Ljava/lang/String;

    move-result-object v0

    .line 29
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "&adcode="

    .line 30
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/amap/api/col/s/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getAdCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&city="

    .line 31
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/amap/api/col/s/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getCity()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&data_type="

    .line 32
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/amap/api/col/s/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getDataType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&geoobj="

    .line 33
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/amap/api/col/s/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getGeoObj()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&keywords="

    .line 34
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/amap/api/col/s/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getKeywords()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&pagenum="

    .line 36
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/amap/api/col/s/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getPageNum()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "&pagesize="

    .line 37
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/amap/api/col/s/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getPageSize()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "&qii="

    .line 38
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/amap/api/col/s/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->isQii()Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "&query_type="

    .line 39
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/amap/api/col/s/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getQueryType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&range="

    .line 40
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/amap/api/col/s/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getRange()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 41
    iget-object v0, p0, Lcom/amap/api/col/s/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getLatLonPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v2, "&longitude="

    .line 43
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, "&latitude="

    .line 44
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    :cond_0
    const-string v0, "&user_loc="

    .line 46
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/amap/api/col/s/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getUserLoc()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&user_city="

    .line 47
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/amap/api/col/s/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getUserCity()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    iget-object v0, p0, Lcom/amap/api/col/s/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getFilterBox()Lcom/amap/api/services/auto/AutoTSearch$FilterBox;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v2, "&retain_state="

    .line 50
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->getRetainState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&checked_level="

    .line 51
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->getCheckedLevel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&classify_v2_data="

    .line 52
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->getClassifyV2Data()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&classify_v2_level2_data="

    .line 53
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->getClassifyV2Level2Data()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&classify_v2_level3_data="

    .line 54
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->getClassifyV2Level3Data()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final b()Ljava/lang/String;
    .locals 4

    .line 75
    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 76
    iget-object v1, p0, Lcom/amap/api/col/s/b;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v1}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getAccessKey()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/s/d;->a(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "POST"

    .line 77
    iget-object v2, p0, Lcom/amap/api/col/s/b;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v2}, Lcom/amap/api/services/auto/AutoTSearch$Query;->getSecretKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/amap/api/col/s/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 79
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/amap/api/col/s/m;->f()Ljava/lang/String;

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

    .line 83
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method
