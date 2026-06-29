.class public final Lcom/amap/api/col/s/h;
.super Lcom/amap/api/col/s/f;
.source "BusRouteSearchHandlerV2.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/amap/api/col/s/f<",
        "Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;",
        "Lcom/amap/api/services/route/BusRouteResultV2;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/s/f;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    return-void
.end method

.method private static c(Ljava/lang/String;)Lcom/amap/api/services/route/BusRouteResultV2;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 84
    invoke-static {p0}, Lcom/amap/api/col/s/v;->b(Ljava/lang/String;)Lcom/amap/api/services/route/BusRouteResultV2;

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

    .line 11
    invoke-static {p1}, Lcom/amap/api/col/s/h;->c(Ljava/lang/String;)Lcom/amap/api/services/route/BusRouteResultV2;

    move-result-object p1

    return-object p1
.end method

.method protected final a_()Ljava/lang/String;
    .locals 3

    .line 20
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "key="

    .line 21
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/amap/api/col/s/h;->e:Landroid/content/Context;

    invoke-static {v1}, Lcom/amap/api/col/s/bw;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "&origin="

    .line 23
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/amap/api/col/s/h;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    .line 24
    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/s/n;->a(Lcom/amap/api/services/core/LatLonPoint;)Ljava/lang/String;

    move-result-object v1

    .line 23
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "&destination="

    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/amap/api/col/s/h;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    .line 26
    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/s/n;->a(Lcom/amap/api/services/core/LatLonPoint;)Ljava/lang/String;

    move-result-object v1

    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 29
    iget-object v1, p0, Lcom/amap/api/col/s/h;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->getCity()Ljava/lang/String;

    move-result-object v1

    .line 30
    invoke-static {v1}, Lcom/amap/api/col/s/v;->i(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 31
    invoke-static {v1}, Lcom/amap/api/col/s/h;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "&city1="

    .line 32
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 35
    :cond_0
    iget-object v2, p0, Lcom/amap/api/col/s/h;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->getCity()Ljava/lang/String;

    move-result-object v2

    .line 36
    invoke-static {v2}, Lcom/amap/api/col/s/v;->i(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 37
    invoke-static {v1}, Lcom/amap/api/col/s/h;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "&city2="

    .line 38
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_1
    const-string v1, "&strategy="

    .line 40
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/amap/api/col/s/h;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->getMode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "&nightflag="

    .line 41
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/amap/api/col/s/h;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->getNightFlag()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v1, "&show_fields="

    .line 43
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/amap/api/col/s/h;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->getShowFields()I

    move-result v1

    invoke-static {v1}, Lcom/amap/api/col/s/n;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 44
    iget-object v1, p0, Lcom/amap/api/col/s/h;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->getOriginPoiId()Ljava/lang/String;

    move-result-object v1

    .line 45
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "&originpoi="

    .line 46
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 49
    :cond_2
    iget-object v1, p0, Lcom/amap/api/col/s/h;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->getDestinationPoiId()Ljava/lang/String;

    move-result-object v1

    .line 50
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "&destinationpoi="

    .line 51
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 54
    :cond_3
    iget-object v1, p0, Lcom/amap/api/col/s/h;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->getAd1()Ljava/lang/String;

    move-result-object v1

    .line 55
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "&ad1="

    .line 56
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 59
    :cond_4
    iget-object v1, p0, Lcom/amap/api/col/s/h;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->getAd2()Ljava/lang/String;

    move-result-object v1

    .line 60
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "&ad2="

    .line 61
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 64
    :cond_5
    iget-object v1, p0, Lcom/amap/api/col/s/h;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->getDate()Ljava/lang/String;

    move-result-object v1

    .line 65
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    const-string v2, "&date="

    .line 66
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 69
    :cond_6
    iget-object v1, p0, Lcom/amap/api/col/s/h;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->getTime()Ljava/lang/String;

    move-result-object v1

    .line 70
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "&time="

    .line 71
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_7
    const-string v1, "&AlternativeRoute="

    .line 74
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/amap/api/col/s/h;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->getAlternativeRoute()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v1, "&multiexport="

    .line 75
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/amap/api/col/s/h;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->getMultiExport()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v1, "&max_trans="

    .line 76
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/amap/api/col/s/h;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;->getMaxTrans()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v1, "&output=json"

    .line 78
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 79
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final b()Ljava/lang/String;
    .locals 2

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/amap/api/col/s/m;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/direction/transit/integrated?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
