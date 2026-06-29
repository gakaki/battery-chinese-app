.class public final Lcom/amap/api/col/3sl/hb;
.super Lcom/amap/api/col/3sl/fi;
.source "TruckRouteSearchHandler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/amap/api/col/3sl/fi<",
        "Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;",
        "Lcom/amap/api/services/route/TruckRouteRestult;",
        ">;"
    }
.end annotation


# instance fields
.field private final g:Ljava/lang/String;

.field private final h:Ljava/lang/String;

.field private final i:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/fi;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    const-string p1, "/direction/truck?"

    iput-object p1, p0, Lcom/amap/api/col/3sl/hb;->g:Ljava/lang/String;

    const-string p1, "|"

    iput-object p1, p0, Lcom/amap/api/col/3sl/hb;->h:Ljava/lang/String;

    const-string p1, ","

    iput-object p1, p0, Lcom/amap/api/col/3sl/hb;->i:Ljava/lang/String;

    return-void
.end method

.method private static c(Ljava/lang/String;)Lcom/amap/api/services/route/TruckRouteRestult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 91
    invoke-static {p0}, Lcom/amap/api/col/3sl/fy;->m(Ljava/lang/String;)Lcom/amap/api/services/route/TruckRouteRestult;

    move-result-object p0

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

    .line 18
    invoke-static {p1}, Lcom/amap/api/col/3sl/hb;->c(Ljava/lang/String;)Lcom/amap/api/services/route/TruckRouteRestult;

    move-result-object p1

    return-object p1
.end method

.method protected final c()Ljava/lang/String;
    .locals 3

    .line 34
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "key="

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 35
    iget-object v1, p0, Lcom/amap/api/col/3sl/hb;->e:Landroid/content/Context;

    invoke-static {v1}, Lcom/amap/api/col/3sl/ih;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 37
    iget-object v1, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v1

    if-eqz v1, :cond_5

    const-string v1, "&origin="

    .line 38
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    .line 39
    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v2

    invoke-static {v2}, Lcom/amap/api/col/3sl/fq;->a(Lcom/amap/api/services/core/LatLonPoint;)Ljava/lang/String;

    move-result-object v2

    .line 38
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 40
    iget-object v1, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getStartPoiID()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/fy;->i(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "&originid="

    .line 41
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getStartPoiID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_0
    const-string v1, "&destination="

    .line 43
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    .line 44
    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v2

    invoke-static {v2}, Lcom/amap/api/col/3sl/fq;->a(Lcom/amap/api/services/core/LatLonPoint;)Ljava/lang/String;

    move-result-object v2

    .line 43
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 45
    iget-object v1, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getDestinationPoiID()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/fy;->i(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "&destinationid="

    .line 46
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    .line 47
    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getDestinationPoiID()Ljava/lang/String;

    move-result-object v2

    .line 46
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 49
    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getOriginType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/fy;->i(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "&origintype="

    .line 50
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getOriginType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 52
    :cond_2
    iget-object v1, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getDestinationType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/fy;->i(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "&destinationtype="

    .line 53
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getDestinationType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 56
    :cond_3
    iget-object v1, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getPlateProvince()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/fy;->i(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "&province="

    .line 57
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getPlateProvince()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 60
    :cond_4
    iget-object v1, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getPlateNumber()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/fy;->i(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "&number="

    .line 61
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearch$FromAndTo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getPlateNumber()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_5
    const-string v1, "&strategy="

    .line 65
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getMode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 68
    iget-object v1, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->hasPassPoint()Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "&waypoints="

    .line 69
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getPassedPointStr()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_6
    const-string v1, "&size="

    .line 72
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getTruckSize()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v1, "&height="

    .line 73
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getTruckHeight()F

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(F)Ljava/lang/StringBuffer;

    const-string v1, "&width="

    .line 74
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getTruckWidth()F

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(F)Ljava/lang/StringBuffer;

    const-string v1, "&load="

    .line 75
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getTruckLoad()F

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(F)Ljava/lang/StringBuffer;

    const-string v1, "&weight="

    .line 76
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getTruckWeight()F

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(F)Ljava/lang/StringBuffer;

    const-string v1, "&axis="

    .line 77
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getTruckAxis()F

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(F)Ljava/lang/StringBuffer;

    .line 79
    iget-object v1, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getExtensions()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "&extensions="

    .line 80
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hb;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearch$TruckRouteQuery;->getExtensions()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_7
    const-string v1, "&extensions=base"

    .line 83
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_0
    const-string v1, "&output=json"

    .line 85
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 86
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getURL()Ljava/lang/String;
    .locals 2

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/amap/api/col/3sl/fp;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/direction/truck?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
