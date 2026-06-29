.class Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$SignClusterHandler;
.super Landroid/os/Handler;
.source "ClusterOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SignClusterHandler"
.end annotation


# static fields
.field static final CALCULATE_CLUSTER:I = 0x0

.field static final CALCULATE_REMOVE_SINGLE_CLUSTER:I = 0x2

.field static final CALCULATE_SINGLE_CLUSTER:I = 0x1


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

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$SignClusterHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 719
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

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
            "message"
        }
    .end annotation

    .line 723
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto/16 :goto_3

    .line 748
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/alibaba/fastjson/JSONArray;

    if-eqz v0, :cond_3

    .line 749
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/alibaba/fastjson/JSONArray;

    .line 750
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 751
    :goto_0
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 752
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$SignClusterHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 753
    invoke-static {v3}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->access$900(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;)Ljava/util/LinkedHashMap;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;

    if-eqz v2, :cond_1

    .line 755
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 758
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_9

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$SignClusterHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 759
    invoke-static {p1, v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->access$1100(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Ljava/util/ArrayList;)V

    goto/16 :goto_3

    .line 761
    :cond_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;

    if-eqz v0, :cond_9

    .line 762
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$SignClusterHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 763
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->access$900(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;)Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$SignClusterHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 764
    invoke-static {v0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->access$1200(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;)V

    goto :goto_3

    .line 729
    :cond_4
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Ljava/util/ArrayList;

    if-eqz v0, :cond_5

    .line 730
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/util/ArrayList;

    .line 731
    :goto_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_7

    .line 732
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$SignClusterHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 733
    invoke-static {v2}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->access$900(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;)Ljava/util/LinkedHashMap;

    move-result-object v2

    invoke-interface {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 736
    :cond_5
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;

    if-eqz v0, :cond_6

    .line 737
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$SignClusterHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 738
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->access$900(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;)Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-interface {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterItem;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 739
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 740
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object p1, v0

    goto :goto_2

    :cond_6
    const/4 p1, 0x0

    :cond_7
    :goto_2
    if-eqz p1, :cond_9

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$SignClusterHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 743
    invoke-static {v0, p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->access$1000(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Ljava/util/ArrayList;)V

    goto :goto_3

    :cond_8
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$SignClusterHandler;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 725
    invoke-static {p1}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->access$800(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;)V

    :cond_9
    :goto_3
    return-void
.end method
