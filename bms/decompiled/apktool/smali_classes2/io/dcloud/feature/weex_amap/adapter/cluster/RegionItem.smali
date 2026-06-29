.class public Lio/dcloud/feature/weex_amap/adapter/cluster/RegionItem;
.super Ljava/lang/Object;
.source "RegionItem.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;


# instance fields
.field private mData:Lcom/alibaba/fastjson/JSONObject;

.field private mId:Ljava/lang/String;

.field private mLatLng:Lcom/amap/api/maps/model/LatLng;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/amap/api/maps/model/LatLng;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "id",
            "latLng",
            "data"
        }
    .end annotation

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/RegionItem;->mId:Ljava/lang/String;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/RegionItem;->mLatLng:Lcom/amap/api/maps/model/LatLng;

    iput-object p3, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/RegionItem;->mData:Lcom/alibaba/fastjson/JSONObject;

    return-void
.end method


# virtual methods
.method public getData()Lcom/alibaba/fastjson/JSONObject;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/RegionItem;->mData:Lcom/alibaba/fastjson/JSONObject;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/RegionItem;->mId:Ljava/lang/String;

    return-object v0
.end method

.method public getPosition()Lcom/amap/api/maps/model/LatLng;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/RegionItem;->mLatLng:Lcom/amap/api/maps/model/LatLng;

    return-object v0
.end method
