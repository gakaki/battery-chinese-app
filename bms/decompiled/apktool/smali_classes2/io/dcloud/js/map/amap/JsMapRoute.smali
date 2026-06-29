.class public Lio/dcloud/js/map/amap/JsMapRoute;
.super Lio/dcloud/js/map/amap/JsMapObject;
.source "JsMapRoute.java"

# interfaces
.implements Lio/dcloud/js/map/amap/adapter/IFJsOverlay;


# instance fields
.field private mMapRoute:Lio/dcloud/js/map/amap/adapter/MapRoute;


# direct methods
.method public constructor <init>(Lio/dcloud/common/DHInterface/IWebview;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pWebview"
        }
    .end annotation

    .line 45
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/JsMapObject;-><init>(Lio/dcloud/common/DHInterface/IWebview;)V

    .line 46
    new-instance p1, Lio/dcloud/js/map/amap/adapter/MapRoute;

    invoke-direct {p1}, Lio/dcloud/js/map/amap/adapter/MapRoute;-><init>()V

    iput-object p1, p0, Lio/dcloud/js/map/amap/JsMapRoute;->mMapRoute:Lio/dcloud/js/map/amap/adapter/MapRoute;

    return-void
.end method


# virtual methods
.method protected createObject(Lorg/json/JSONArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pJsArgs"
        }
    .end annotation

    return-void
.end method

.method public getMapOverlay()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapRoute;->mMapRoute:Lio/dcloud/js/map/amap/adapter/MapRoute;

    return-object v0
.end method

.method public onAddToMapView(Lio/dcloud/js/map/amap/adapter/DHMapView;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pMapView"
        }
    .end annotation

    .line 93
    invoke-super {p0, p1}, Lio/dcloud/js/map/amap/JsMapObject;->onAddToMapView(Lio/dcloud/js/map/amap/adapter/DHMapView;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapRoute;->mMapRoute:Lio/dcloud/js/map/amap/adapter/MapRoute;

    .line 94
    iget-object v1, p0, Lio/dcloud/js/map/amap/JsMapRoute;->mWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-virtual {v0, v1, p1}, Lio/dcloud/js/map/amap/adapter/MapRoute;->initMapRoute(Lio/dcloud/common/DHInterface/IWebview;Lio/dcloud/js/map/amap/adapter/DHMapView;)V

    return-void
.end method

.method public setPoint(Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "startp",
            "endp"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapRoute;->mMapRoute:Lio/dcloud/js/map/amap/adapter/MapRoute;

    .line 77
    invoke-virtual {v0, p1, p2}, Lio/dcloud/js/map/amap/adapter/MapRoute;->setRoute(Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)V

    return-void
.end method

.method public setRoute(Lio/dcloud/js/map/amap/JsMapPoint;Lio/dcloud/js/map/amap/JsMapPoint;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pStart",
            "pEnd"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapRoute;->mMapRoute:Lio/dcloud/js/map/amap/adapter/MapRoute;

    .line 73
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/JsMapPoint;->getMapPoint()Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object p1

    invoke-virtual {p2}, Lio/dcloud/js/map/amap/JsMapPoint;->getMapPoint()Lio/dcloud/js/map/amap/adapter/MapPoint;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lio/dcloud/js/map/amap/adapter/MapRoute;->setRoute(Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)V

    return-void
.end method

.method public setRoute(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bdRoute"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapRoute;->mMapRoute:Lio/dcloud/js/map/amap/adapter/MapRoute;

    .line 80
    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/MapRoute;->setRoute(Ljava/lang/Object;)V

    return-void
.end method

.method protected updateObject(Ljava/lang/String;Lorg/json/JSONArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pStrEvent",
            "pJsArgs"
        }
    .end annotation

    return-void
.end method
