.class public Lio/dcloud/feature/weex_amap/adapter/cluster/CustomClusterRender;
.super Ljava/lang/Object;
.source "CustomClusterRender.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterRender;


# instance fields
.field mClusterData:Lcom/alibaba/fastjson/JSONObject;

.field mClusterId:Ljava/lang/String;

.field mMarkerId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "clusterId",
            "markerId",
            "data"
        }
    .end annotation

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/CustomClusterRender;->mMarkerId:Ljava/lang/String;

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/CustomClusterRender;->mClusterId:Ljava/lang/String;

    iput-object p3, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/CustomClusterRender;->mClusterData:Lcom/alibaba/fastjson/JSONObject;

    return-void
.end method


# virtual methods
.method public getClusterId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/CustomClusterRender;->mClusterId:Ljava/lang/String;

    return-object v0
.end method

.method public getMarkerData()Lcom/alibaba/fastjson/JSONObject;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/CustomClusterRender;->mClusterData:Lcom/alibaba/fastjson/JSONObject;

    return-object v0
.end method

.method public getMarkerId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/CustomClusterRender;->mMarkerId:Ljava/lang/String;

    return-object v0
.end method
