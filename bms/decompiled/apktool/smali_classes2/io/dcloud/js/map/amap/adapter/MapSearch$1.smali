.class Lio/dcloud/js/map/amap/adapter/MapSearch$1;
.super Landroid/os/Handler;
.source "MapSearch.java"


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

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$1;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 95
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "msg"
        }
    .end annotation

    .line 98
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 99
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x2710

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 101
    :cond_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;

    .line 102
    iget-object v0, p1, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->pStart:Ljava/lang/Object;

    instance-of v0, v0, Lcom/amap/api/services/core/LatLonPoint;

    if-eqz v0, :cond_4

    iget-object v0, p1, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->pEnd:Ljava/lang/Object;

    instance-of v0, v0, Lcom/amap/api/services/core/LatLonPoint;

    if-eqz v0, :cond_4

    .line 103
    iget v0, p1, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->type:I

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$1;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 111
    iget-object v1, p1, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->pStart:Ljava/lang/Object;

    iget-object v2, p1, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->startCity:Ljava/lang/String;

    iget-object v3, p1, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->pEnd:Ljava/lang/Object;

    iget-object p1, p1, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->endCity:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, p1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->walkingSearch(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$1;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 108
    iget-object v1, p1, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->pStart:Ljava/lang/Object;

    iget-object v2, p1, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->startCity:Ljava/lang/String;

    iget-object v3, p1, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->pEnd:Ljava/lang/Object;

    iget-object p1, p1, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->endCity:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, p1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->drivingSearch(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$1;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 105
    iget-object v1, p1, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->pStart:Ljava/lang/Object;

    iget-object v2, p1, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->pEnd:Ljava/lang/Object;

    iget-object p1, p1, Lio/dcloud/js/map/amap/adapter/AMapSearchResultData;->endCity:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->transitSearch(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method
