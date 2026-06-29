.class Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;
.super Ljava/lang/Object;
.source "TileProviderInner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->finishDownload(Lcom/amap/api/maps/model/Tile;Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$reqTask:Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;

.field final synthetic val$tile:Lcom/amap/api/maps/model/Tile;


# direct methods
.method constructor <init>(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;Ljava/lang/String;Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;Lcom/amap/api/maps/model/Tile;)V
    .locals 0

    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;->this$0:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    iput-object p2, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;->val$reqTask:Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;

    iput-object p4, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;->val$tile:Lcom/amap/api/maps/model/Tile;

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;->this$0:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    .line 124
    invoke-static {v0}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->access$000(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;)Ljava/util/HashMap;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;->this$0:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    .line 125
    invoke-static {v1}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->access$000(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;)Ljava/util/HashMap;

    move-result-object v1

    iget-object v2, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;->val$key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 126
    monitor-exit v0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;->this$0:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    .line 129
    invoke-static {v1}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->access$000(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;)Ljava/util/HashMap;

    move-result-object v1

    iget-object v2, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;->val$key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;->this$0:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    .line 132
    invoke-static {v1}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->access$000(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;)Ljava/util/HashMap;

    move-result-object v1

    iget-object v4, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;->val$key:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 134
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_2

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;->val$reqTask:Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;

    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;->val$tile:Lcom/amap/api/maps/model/Tile;

    .line 136
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;->finish(Lcom/amap/api/maps/model/Tile;)V

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;->this$0:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    const-string v1, "finishTileReqTask"

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$2;->val$reqTask:Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;

    aput-object v4, v2, v3

    .line 137
    invoke-static {v0, v1, v2}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->access$300(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-void

    :catchall_0
    move-exception v1

    .line 134
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
