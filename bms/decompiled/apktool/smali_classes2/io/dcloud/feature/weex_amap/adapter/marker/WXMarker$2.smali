.class Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$2;
.super Ljava/lang/Object;
.source "WXMarker.java"

# interfaces
.implements Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$MoveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->moveAlongMarker(Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lcom/alibaba/fastjson/JSONObject;Lcom/taobao/weex/bridge/JSCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

.field final synthetic val$callback:Lcom/taobao/weex/bridge/JSCallback;

.field final synthetic val$params:Ljava/util/Map;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;Lcom/taobao/weex/bridge/JSCallback;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$callback",
            "val$params"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$2;->this$0:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$2;->val$callback:Lcom/taobao/weex/bridge/JSCallback;

    iput-object p3, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$2;->val$params:Ljava/util/Map;

    .line 387
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public move(D)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmpg-double v2, p1, v0

    if-gtz v2, :cond_1

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$2;->val$callback:Lcom/taobao/weex/bridge/JSCallback;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$2;->val$params:Ljava/util/Map;

    const-string p2, "type"

    const-string v0, "success"

    .line 392
    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$2;->val$callback:Lcom/taobao/weex/bridge/JSCallback;

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$2;->val$params:Ljava/util/Map;

    .line 393
    invoke-interface {p1, p2}, Lcom/taobao/weex/bridge/JSCallback;->invoke(Ljava/lang/Object;)V

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$2;->this$0:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    .line 395
    iget-object p1, p1, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->mSmoothMarker:Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/utils/overlay/MovingPointOverlay;->setMoveListener(Lcom/amap/api/maps/utils/overlay/MovingPointOverlay$MoveListener;)V

    :cond_1
    return-void
.end method
