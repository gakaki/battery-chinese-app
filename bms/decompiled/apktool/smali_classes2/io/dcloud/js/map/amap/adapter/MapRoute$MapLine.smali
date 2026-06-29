.class public Lio/dcloud/js/map/amap/adapter/MapRoute$MapLine;
.super Ljava/lang/Object;
.source "MapRoute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/js/map/amap/adapter/MapRoute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "MapLine"
.end annotation


# instance fields
.field public options:Lcom/amap/api/maps/model/PolylineOptions;

.field final synthetic this$0:Lio/dcloud/js/map/amap/adapter/MapRoute;


# direct methods
.method public constructor <init>(Lio/dcloud/js/map/amap/adapter/MapRoute;Lcom/amap/api/maps/MapView;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0
        }
        names = {
            "this$0",
            "mapview",
            "pStartPos",
            "pEndPos"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapRoute$MapLine;->this$0:Lio/dcloud/js/map/amap/adapter/MapRoute;

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 162
    new-instance p1, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {p1}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapRoute$MapLine;->options:Lcom/amap/api/maps/model/PolylineOptions;

    const/4 p2, 0x2

    new-array p2, p2, [Lcom/amap/api/maps/model/LatLng;

    const/4 v0, 0x0

    .line 163
    invoke-virtual {p3}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLng()Lcom/amap/api/maps/model/LatLng;

    move-result-object p3

    aput-object p3, p2, v0

    const/4 p3, 0x1

    invoke-virtual {p4}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLng()Lcom/amap/api/maps/model/LatLng;

    move-result-object p4

    aput-object p4, p2, p3

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/PolylineOptions;->add([Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/PolylineOptions;

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapRoute$MapLine;->options:Lcom/amap/api/maps/model/PolylineOptions;

    const/high16 p2, -0x10000

    .line 164
    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/PolylineOptions;->color(I)Lcom/amap/api/maps/model/PolylineOptions;

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapRoute$MapLine;->options:Lcom/amap/api/maps/model/PolylineOptions;

    const/high16 p2, 0x41200000    # 10.0f

    .line 165
    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    return-void
.end method
