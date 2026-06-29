.class public final Lcom/amap/api/col/3sl/fv;
.super Lcom/amap/api/col/3sl/fi;
.source "DriveRouteSearchHandlerV2.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/amap/api/col/3sl/fi<",
        "Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;",
        "Lcom/amap/api/services/route/DriveRouteResultV2;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/fi;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    return-void
.end method

.method private static c(Ljava/lang/String;)Lcom/amap/api/services/route/DriveRouteResultV2;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 87
    invoke-static {p0}, Lcom/amap/api/col/3sl/fy;->d(Ljava/lang/String;)Lcom/amap/api/services/route/DriveRouteResultV2;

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

    .line 12
    invoke-static {p1}, Lcom/amap/api/col/3sl/fv;->c(Ljava/lang/String;)Lcom/amap/api/services/route/DriveRouteResultV2;

    move-result-object p1

    return-object p1
.end method

.method protected final c()Ljava/lang/String;
    .locals 4

    .line 22
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "key="

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 23
    iget-object v1, p0, Lcom/amap/api/col/3sl/fv;->e:Landroid/content/Context;

    invoke-static {v1}, Lcom/amap/api/col/3sl/ih;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 24
    iget-object v1, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    move-result-object v1

    if-eqz v1, :cond_3

    const-string v1, "&origin="

    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    .line 26
    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v2

    invoke-static {v2}, Lcom/amap/api/col/3sl/fq;->a(Lcom/amap/api/services/core/LatLonPoint;)Ljava/lang/String;

    move-result-object v2

    .line 25
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 27
    iget-object v1, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getStartPoiID()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/fy;->i(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "&origin_id="

    .line 28
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getStartPoiID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_0
    const-string v1, "&destination="

    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    .line 31
    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v2

    invoke-static {v2}, Lcom/amap/api/col/3sl/fq;->a(Lcom/amap/api/services/core/LatLonPoint;)Ljava/lang/String;

    move-result-object v2

    .line 30
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 32
    iget-object v1, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getDestinationPoiID()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/fy;->i(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "&destination_id="

    .line 33
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    .line 34
    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getDestinationPoiID()Ljava/lang/String;

    move-result-object v2

    .line 33
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 36
    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getOriginType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/fy;->i(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "&origin_type="

    .line 37
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getOriginType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 40
    :cond_2
    iget-object v1, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getPlateNumber()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/fy;->i(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "&plate="

    .line 41
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getPlateNumber()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_3
    const-string v1, "&strategy="

    .line 45
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v3, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v3}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getMode()Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    move-result-object v3

    invoke-virtual {v3}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->getValue()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 47
    iget-object v1, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getShowFields()I

    move-result v1

    const-string v2, "&show_fields="

    .line 48
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-static {v1}, Lcom/amap/api/col/3sl/fq;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 50
    iget-object v1, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getNewEnergy()Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 52
    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;->buildParam()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "&force_new_version=true"

    .line 54
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_4
    const-string v1, "&ferry="

    .line 57
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->isUseFerry()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v1, "&cartype="

    .line 58
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v3, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v3}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getCarType()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 60
    iget-object v1, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->hasPassPoint()Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "&waypoints="

    .line 61
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getPassedPointStr()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 63
    :cond_5
    iget-object v1, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->hasAvoidpolygons()Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "&avoidpolygons="

    .line 64
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getAvoidpolygonsStr()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 66
    :cond_6
    iget-object v1, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->hasAvoidRoad()Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v1, "&avoidroad="

    .line 68
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    .line 69
    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getAvoidRoad()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/amap/api/col/3sl/fv;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 68
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_7
    const-string v1, "&output=json&geometry=false"

    .line 74
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 79
    iget-object v1, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getExclude()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_8

    const-string v1, "&exclude="

    .line 80
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/fv;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getExclude()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 82
    :cond_8
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getURL()Ljava/lang/String;
    .locals 2

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/amap/api/col/3sl/fp;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/direction/driving?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
