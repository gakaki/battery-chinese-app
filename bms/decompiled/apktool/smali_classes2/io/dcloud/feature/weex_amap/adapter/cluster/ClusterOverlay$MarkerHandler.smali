.class Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MarkerHandler;
.super Landroid/os/Handler;
.source "ClusterOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MarkerHandler"
.end annotation


# static fields
.field static final ADD_CLUSTER_LIST:I = 0x0

.field static final ADD_SINGLE_CLUSTER:I = 0x1

.field static final UPDATE_SINGLE_CLUSTER:I = 0x2

.field static final UPDATE_SINGLE_CLUSTER_RENDER:I = 0x3


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Landroid/os/Looper;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            "this$0",
            "looper"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MarkerHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 677
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "message"
        }
    .end annotation

    .line 682
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 700
    :cond_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MarkerHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 701
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->access$500(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getMarker()Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MarkerHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 702
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->access$600(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MarkerHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    invoke-static {v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->access$700(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;)Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->updateClusterForRender(Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lio/dcloud/feature/uniapp/UniSDKInstance;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MarkerHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 703
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->access$500(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;->getMarker()Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 694
    :cond_1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MarkerHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 695
    invoke-static {v0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->access$300(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MarkerHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 696
    invoke-static {v0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->access$400(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Ljava/lang/Object;)V

    goto :goto_0

    .line 689
    :cond_2
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MarkerHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 690
    invoke-static {v0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->access$200(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Lio/dcloud/feature/weex_amap/adapter/cluster/Cluster;)V

    goto :goto_0

    .line 684
    :cond_3
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/util/LinkedHashMap;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MarkerHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 685
    invoke-static {v0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->access$100(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Ljava/util/LinkedHashMap;)V

    :goto_0
    return-void
.end method
