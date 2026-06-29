.class Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;
.super Lcom/amap/api/col/3sl/me;
.source "TileProviderInner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->getTile(Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$req:Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;

.field final synthetic val$reqTask:Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;


# direct methods
.method constructor <init>(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;Ljava/lang/String;Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;)V
    .locals 0

    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->this$0:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    iput-object p2, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->val$req:Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;

    iput-object p4, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->val$reqTask:Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;

    .line 69
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    return-void
.end method


# virtual methods
.method public runTask()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->this$0:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    .line 73
    invoke-static {v0}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->access$000(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;)Ljava/util/HashMap;

    move-result-object v0

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->this$0:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    .line 75
    invoke-static {v1}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->access$000(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;)Ljava/util/HashMap;

    move-result-object v1

    iget-object v2, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->val$key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 76
    monitor-exit v0

    return-void

    .line 78
    :cond_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->this$0:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    .line 79
    invoke-static {v0}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->access$100(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;)Lcom/amap/api/maps/model/TileProvider;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 80
    sget-object v0, Lcom/amap/api/maps/model/TileProvider;->NO_TILE:Lcom/amap/api/maps/model/Tile;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->this$0:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    .line 82
    invoke-static {v1}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->access$100(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;)Lcom/amap/api/maps/model/TileProvider;

    move-result-object v1

    instance-of v1, v1, Lcom/autonavi/base/ae/gmap/bean/TileSourceProvider;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->this$0:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    .line 83
    invoke-static {v1}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->access$100(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;)Lcom/amap/api/maps/model/TileProvider;

    move-result-object v1

    check-cast v1, Lcom/autonavi/base/ae/gmap/bean/TileSourceProvider;

    iget-object v2, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->val$req:Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;

    invoke-interface {v1, v2}, Lcom/autonavi/base/ae/gmap/bean/TileSourceProvider;->getTile(Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;)Lcom/amap/api/maps/model/Tile;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->this$0:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    .line 85
    invoke-static {v1}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->access$100(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;)Lcom/amap/api/maps/model/TileProvider;

    move-result-object v1

    iget-object v2, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->val$req:Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;

    iget v2, v2, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->x:I

    iget-object v3, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->val$req:Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;

    iget v3, v3, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->y:I

    iget-object v4, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->val$req:Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;

    iget v4, v4, Lcom/autonavi/base/ae/gmap/bean/TileSourceReq;->zoom:I

    invoke-interface {v1, v2, v3, v4}, Lcom/amap/api/maps/model/TileProvider;->getTile(III)Lcom/amap/api/maps/model/Tile;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    :goto_0
    :try_start_4
    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->this$0:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    iget-object v2, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->val$reqTask:Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;

    iget-object v3, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->val$key:Ljava/lang/String;

    .line 91
    invoke-static {v1, v0, v2, v3}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->access$200(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;Lcom/amap/api/maps/model/Tile;Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :cond_2
    return-void

    :catchall_1
    move-exception v1

    .line 78
    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->this$0:Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;

    .line 95
    sget-object v2, Lcom/amap/api/maps/model/TileProvider;->NO_TILE:Lcom/amap/api/maps/model/Tile;

    iget-object v3, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->val$reqTask:Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;

    iget-object v4, p0, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner$1;->val$key:Ljava/lang/String;

    invoke-static {v1, v2, v3, v4}, Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;->access$200(Lcom/autonavi/base/ae/gmap/bean/TileProviderInner;Lcom/amap/api/maps/model/Tile;Lcom/autonavi/base/ae/gmap/bean/TileReqTaskHandle;Ljava/lang/String;)V

    .line 96
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
