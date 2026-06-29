.class public Lio/dcloud/js/map/amap/overlay/TraceOverlay;
.super Ljava/lang/Object;
.source "TraceOverlay.java"


# static fields
.field public static final TRACE_STATUS_FAILURE:I = 0x3

.field public static final TRACE_STATUS_FINISH:I = 0x2

.field public static final TRACE_STATUS_PREPARE:I = 0x4

.field public static final TRACE_STATUS_PROCESSING:I = 0x1


# instance fields
.field private mAMap:Lcom/amap/api/maps/AMap;

.field private mDistance:I

.field private mOption:Lcom/amap/api/maps/model/PolylineOptions;

.field private mPolyline:Lcom/amap/api/maps/model/Polyline;

.field private mTraceStatus:I

.field private mTracedList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;"
        }
    .end annotation
.end field

.field private mWaitTime:I


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/AMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "amap"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mTracedList:Ljava/util/List;

    const/4 v0, 0x4

    iput v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mTraceStatus:I

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    .line 37
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->options()Lcom/amap/api/maps/model/PolylineOptions;

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/maps/AMap;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "amap",
            "lines"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/maps/AMap;",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mTracedList:Ljava/util/List;

    const/4 v0, 0x4

    iput v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mTraceStatus:I

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    .line 30
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->options()Lcom/amap/api/maps/model/PolylineOptions;

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mOption:Lcom/amap/api/maps/model/PolylineOptions;

    .line 31
    invoke-virtual {v0, p2}, Lcom/amap/api/maps/model/PolylineOptions;->addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/PolylineOptions;

    iget-object p2, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mOption:Lcom/amap/api/maps/model/PolylineOptions;

    .line 32
    invoke-virtual {p1, p2}, Lcom/amap/api/maps/AMap;->addPolyline(Lcom/amap/api/maps/model/PolylineOptions;)Lcom/amap/api/maps/model/Polyline;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mPolyline:Lcom/amap/api/maps/model/Polyline;

    return-void
.end method

.method private options()Lcom/amap/api/maps/model/PolylineOptions;
    .locals 2

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mOption:Lcom/amap/api/maps/model/PolylineOptions;

    if-nez v0, :cond_0

    .line 81
    new-instance v0, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mOption:Lcom/amap/api/maps/model/PolylineOptions;

    const-string v1, "tracelinetexture.png"

    .line 83
    invoke-static {v1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromAsset(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v1

    .line 82
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->setCustomTexture(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/PolylineOptions;

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mOption:Lcom/amap/api/maps/model/PolylineOptions;

    const/high16 v1, 0x42200000    # 40.0f

    .line 84
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mOption:Lcom/amap/api/maps/model/PolylineOptions;

    return-object v0
.end method


# virtual methods
.method public add(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "segments"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 41
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mTracedList:Ljava/util/List;

    .line 44
    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 45
    invoke-direct {p0}, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->options()Lcom/amap/api/maps/model/PolylineOptions;

    iget-object p1, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mPolyline:Lcom/amap/api/maps/model/Polyline;

    if-nez p1, :cond_1

    iget-object p1, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mOption:Lcom/amap/api/maps/model/PolylineOptions;

    .line 47
    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->addPolyline(Lcom/amap/api/maps/model/PolylineOptions;)Lcom/amap/api/maps/model/Polyline;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mPolyline:Lcom/amap/api/maps/model/Polyline;

    :cond_1
    iget-object p1, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mPolyline:Lcom/amap/api/maps/model/Polyline;

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mTracedList:Ljava/util/List;

    .line 49
    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/Polyline;->setPoints(Ljava/util/List;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public getDistance()I
    .locals 1

    iget v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mDistance:I

    return v0
.end method

.method public getTraceStatus()I
    .locals 1

    iget v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mTraceStatus:I

    return v0
.end method

.method public getWaitTime()I
    .locals 1

    iget v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mWaitTime:I

    return v0
.end method

.method public remove()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mPolyline:Lcom/amap/api/maps/model/Polyline;

    if-eqz v0, :cond_0

    .line 54
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Polyline;->remove()V

    :cond_0
    return-void
.end method

.method public setDistance(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mDistance"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mDistance:I

    return-void
.end method

.method public setProperCamera(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "lists"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)V"
        }
    .end annotation

    .line 59
    invoke-static {}, Lcom/amap/api/maps/model/LatLngBounds;->builder()Lcom/amap/api/maps/model/LatLngBounds$Builder;

    move-result-object v0

    if-eqz p1, :cond_2

    .line 60
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 63
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/LatLng;

    .line 64
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    goto :goto_0

    .line 67
    :cond_1
    :try_start_0
    invoke-virtual {v0}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->build()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mAMap:Lcom/amap/api/maps/AMap;

    const/16 v1, 0x14

    .line 68
    invoke-static {p1, v1}, Lcom/amap/api/maps/CameraUpdateFactory;->newLatLngBounds(Lcom/amap/api/maps/model/LatLngBounds;I)Lcom/amap/api/maps/CameraUpdate;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/AMap;->moveCamera(Lcom/amap/api/maps/CameraUpdate;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 70
    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->printStackTrace()V

    :cond_2
    :goto_1
    return-void
.end method

.method public setTraceStatus(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mTraceStatus"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mTraceStatus:I

    return-void
.end method

.method public setWaitTime(I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mWaitTime"
        }
    .end annotation

    iput p1, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mWaitTime:I

    return-void
.end method

.method public zoopToSpan()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->mOption:Lcom/amap/api/maps/model/PolylineOptions;

    .line 75
    invoke-virtual {v0}, Lcom/amap/api/maps/model/PolylineOptions;->getPoints()Ljava/util/List;

    move-result-object v0

    .line 76
    invoke-virtual {p0, v0}, Lio/dcloud/js/map/amap/overlay/TraceOverlay;->setProperCamera(Ljava/util/List;)V

    return-void
.end method
