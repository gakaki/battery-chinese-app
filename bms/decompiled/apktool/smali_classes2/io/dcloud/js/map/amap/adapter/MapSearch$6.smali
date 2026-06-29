.class Lio/dcloud/js/map/amap/adapter/MapSearch$6;
.super Ljava/lang/Object;
.source "MapSearch.java"

# interfaces
.implements Lcom/amap/api/services/route/RouteSearch$OnRouteSearchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/js/map/amap/adapter/MapSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;


# direct methods
.method constructor <init>(Lio/dcloud/js/map/amap/adapter/MapSearch;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 759
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private route_callback_js(Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;IILorg/json/JSONArray;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "sPoint",
            "ePoint",
            "routeNumber",
            "state",
            "routeList"
        }
    .end annotation

    .line 857
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    const-string v2, "srr"

    .line 858
    invoke-static {v1, v2, v0}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$900(Lio/dcloud/js/map/amap/adapter/MapSearch;Ljava/lang/String;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    const-string v1, "__state__"

    int-to-double v3, p4

    .line 859
    invoke-static {v0, v2, v1, v3, v4}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;D)V

    const-string p4, "__type__"

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    .line 860
    invoke-static {v0, v2, p4, v3, v4}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;D)V

    iget-object p4, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    const-string v1, "startPosition"

    .line 861
    invoke-static {p4, p1, v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$1000(Lio/dcloud/js/map/amap/adapter/MapSearch;Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lio/dcloud/js/map/amap/MapJsUtil;->wrapJsEvalString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p4, 0x0

    invoke-static {v0, v2, v1, p1, p4}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    const-string v1, "endPosition"

    .line 862
    invoke-static {p1, p2, v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$1000(Lio/dcloud/js/map/amap/adapter/MapSearch;Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lio/dcloud/js/map/amap/MapJsUtil;->wrapJsEvalString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v2, v1, p1, p4}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string p1, "routeNumber"

    int-to-double p2, p3

    .line 863
    invoke-static {v0, v2, p1, p2, p3}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;D)V

    const-string p1, "routeList"

    .line 864
    invoke-static {v0, v2, p1, p5}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 865
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v2}, Lio/dcloud/js/map/amap/MapJsUtil;->wrapJsEvalString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x1

    invoke-static {p1, p3, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$1100(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onBusRouteSearched(Lcom/amap/api/services/route/BusRouteResult;I)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "busRouteResult",
            "iError"
        }
    .end annotation

    const/16 v0, 0x3e8

    if-ne p2, v0, :cond_0

    const/4 p2, 0x0

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    move v4, p2

    :goto_0
    if-nez v4, :cond_2

    if-eqz p1, :cond_1

    .line 828
    invoke-virtual {p1}, Lcom/amap/api/services/route/BusRouteResult;->getPaths()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 829
    invoke-virtual {p1}, Lcom/amap/api/services/route/BusRouteResult;->getPaths()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_1

    .line 830
    invoke-virtual {p1}, Lcom/amap/api/services/route/BusRouteResult;->getPaths()Ljava/util/List;

    move-result-object p2

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 831
    invoke-virtual {p1}, Lcom/amap/api/services/route/BusRouteResult;->getStartPos()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    invoke-static {v0, v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$500(Lio/dcloud/js/map/amap/adapter/MapSearch;Lcom/amap/api/services/core/LatLonPoint;)Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object v1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 832
    invoke-virtual {p1}, Lcom/amap/api/services/route/BusRouteResult;->getTargetPos()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    invoke-static {v0, p1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$500(Lio/dcloud/js/map/amap/adapter/MapSearch;Lcom/amap/api/services/core/LatLonPoint;)Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object v2

    .line 833
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    invoke-static {p1, p2, v1, v2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$800(Lio/dcloud/js/map/amap/adapter/MapSearch;Ljava/util/List;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Lorg/json/JSONArray;

    move-result-object v5

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->route_callback_js(Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;IILorg/json/JSONArray;)V

    goto :goto_3

    :cond_1
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    const/4 p2, -0x1

    const-string/jumbo v0, "\u5bf9\u4e0d\u8d77\uff0c\u6ca1\u6709\u641c\u7d22\u5230\u76f8\u5173\u6570\u636e\uff01"

    .line 836
    invoke-static {p1, p2, v0}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$400(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    goto :goto_3

    :cond_2
    const/16 p1, 0x1b

    if-eq v4, p1, :cond_6

    const/16 p1, 0x70c

    if-ne v4, p1, :cond_3

    goto :goto_2

    :cond_3
    const/16 p1, 0x20

    if-eq v4, p1, :cond_5

    const/16 p1, 0x3e9

    if-ne v4, p1, :cond_4

    goto :goto_1

    :cond_4
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 843
    sget-object p2, Lio/dcloud/common/constant/DOMException;->MSG_UNKNOWN_ERROR:Ljava/lang/String;

    invoke-static {p1, v4, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$400(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    goto :goto_3

    :cond_5
    :goto_1
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    const-string/jumbo p2, "\u7b7e\u540d\u9519\u8bef"

    .line 841
    invoke-static {p1, v4, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$400(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    goto :goto_3

    :cond_6
    :goto_2
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    const-string p2, "network error"

    .line 839
    invoke-static {p1, v4, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$400(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    :goto_3
    return-void
.end method

.method public onDriveRouteSearched(Lcom/amap/api/services/route/DriveRouteResult;I)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "driveRouteResult",
            "iError"
        }
    .end annotation

    const/16 v0, 0x3e8

    if-ne p2, v0, :cond_0

    const/4 p2, 0x0

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    move v4, p2

    :goto_0
    if-nez v4, :cond_2

    if-eqz p1, :cond_1

    .line 801
    invoke-virtual {p1}, Lcom/amap/api/services/route/DriveRouteResult;->getPaths()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 802
    invoke-virtual {p1}, Lcom/amap/api/services/route/DriveRouteResult;->getPaths()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_1

    .line 803
    invoke-virtual {p1}, Lcom/amap/api/services/route/DriveRouteResult;->getPaths()Ljava/util/List;

    move-result-object p2

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 804
    invoke-virtual {p1}, Lcom/amap/api/services/route/DriveRouteResult;->getStartPos()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    invoke-static {v0, v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$500(Lio/dcloud/js/map/amap/adapter/MapSearch;Lcom/amap/api/services/core/LatLonPoint;)Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object v1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 805
    invoke-virtual {p1}, Lcom/amap/api/services/route/DriveRouteResult;->getTargetPos()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    invoke-static {v0, p1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$500(Lio/dcloud/js/map/amap/adapter/MapSearch;Lcom/amap/api/services/core/LatLonPoint;)Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object v2

    .line 806
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    invoke-static {p1, p2, v1, v2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$700(Lio/dcloud/js/map/amap/adapter/MapSearch;Ljava/util/List;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Lorg/json/JSONArray;

    move-result-object v5

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->route_callback_js(Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;IILorg/json/JSONArray;)V

    goto :goto_3

    :cond_1
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    const/4 p2, -0x1

    const-string/jumbo v0, "\u5bf9\u4e0d\u8d77\uff0c\u6ca1\u6709\u641c\u7d22\u5230\u76f8\u5173\u6570\u636e\uff01"

    .line 809
    invoke-static {p1, p2, v0}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$400(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    goto :goto_3

    :cond_2
    const/16 p1, 0x1b

    if-eq v4, p1, :cond_6

    const/16 p1, 0x70c

    if-ne v4, p1, :cond_3

    goto :goto_2

    :cond_3
    const/16 p1, 0x20

    if-eq v4, p1, :cond_5

    const/16 p1, 0x3e9

    if-ne v4, p1, :cond_4

    goto :goto_1

    :cond_4
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 816
    sget-object p2, Lio/dcloud/common/constant/DOMException;->MSG_UNKNOWN_ERROR:Ljava/lang/String;

    invoke-static {p1, v4, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$400(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    goto :goto_3

    :cond_5
    :goto_1
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    const-string/jumbo p2, "\u7b7e\u540d\u9519\u8bef"

    .line 814
    invoke-static {p1, v4, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$400(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    goto :goto_3

    :cond_6
    :goto_2
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    const-string p2, "network error"

    .line 812
    invoke-static {p1, v4, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$400(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    :goto_3
    return-void
.end method

.method public onRideRouteSearched(Lcom/amap/api/services/route/RideRouteResult;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "rideRouteResult",
            "i"
        }
    .end annotation

    return-void
.end method

.method public onWalkRouteSearched(Lcom/amap/api/services/route/WalkRouteResult;I)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "walkRouteResult",
            "iError"
        }
    .end annotation

    const/16 v0, 0x3e8

    if-ne p2, v0, :cond_0

    const/4 p2, 0x0

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    move v4, p2

    :goto_0
    if-nez v4, :cond_2

    if-eqz p1, :cond_1

    .line 769
    invoke-virtual {p1}, Lcom/amap/api/services/route/WalkRouteResult;->getPaths()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 770
    invoke-virtual {p1}, Lcom/amap/api/services/route/WalkRouteResult;->getPaths()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_1

    .line 771
    invoke-virtual {p1}, Lcom/amap/api/services/route/WalkRouteResult;->getPaths()Ljava/util/List;

    move-result-object p2

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 772
    invoke-virtual {p1}, Lcom/amap/api/services/route/WalkRouteResult;->getStartPos()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    invoke-static {v0, v1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$500(Lio/dcloud/js/map/amap/adapter/MapSearch;Lcom/amap/api/services/core/LatLonPoint;)Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object v1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 773
    invoke-virtual {p1}, Lcom/amap/api/services/route/WalkRouteResult;->getTargetPos()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    invoke-static {v0, p1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$500(Lio/dcloud/js/map/amap/adapter/MapSearch;Lcom/amap/api/services/core/LatLonPoint;)Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object v2

    .line 774
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    invoke-static {p1, p2, v1, v2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$600(Lio/dcloud/js/map/amap/adapter/MapSearch;Ljava/util/List;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)Lorg/json/JSONArray;

    move-result-object v5

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->route_callback_js(Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;IILorg/json/JSONArray;)V

    goto :goto_3

    :cond_1
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    const/4 p2, -0x1

    const-string/jumbo v0, "\u5bf9\u4e0d\u8d77\uff0c\u6ca1\u6709\u641c\u7d22\u5230\u76f8\u5173\u6570\u636e\uff01"

    .line 777
    invoke-static {p1, p2, v0}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$400(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    goto :goto_3

    :cond_2
    const/16 p1, 0x1b

    if-eq v4, p1, :cond_6

    const/16 p1, 0x70c

    if-ne v4, p1, :cond_3

    goto :goto_2

    :cond_3
    const/16 p1, 0x20

    if-eq v4, p1, :cond_5

    const/16 p1, 0x3e9

    if-ne v4, p1, :cond_4

    goto :goto_1

    :cond_4
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 784
    sget-object p2, Lio/dcloud/common/constant/DOMException;->MSG_UNKNOWN_ERROR:Ljava/lang/String;

    invoke-static {p1, v4, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$400(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    goto :goto_3

    :cond_5
    :goto_1
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    const-string/jumbo p2, "\u7b7e\u540d\u9519\u8bef"

    .line 782
    invoke-static {p1, v4, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$400(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    goto :goto_3

    :cond_6
    :goto_2
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$6;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    const-string p2, "network error"

    .line 780
    invoke-static {p1, v4, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$400(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    :goto_3
    return-void
.end method
