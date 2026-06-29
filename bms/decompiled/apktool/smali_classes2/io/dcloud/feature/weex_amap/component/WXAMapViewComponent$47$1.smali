.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;->onSuccess(Ljava/lang/String;Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

.field final synthetic val$result:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$1",
            "val$result"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->val$result:Landroid/graphics/Bitmap;

    .line 1660
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

    .line 1663
    iget-object v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$3200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lcom/amap/api/maps/model/MyLocationStyle;

    move-result-object v0

    const-string v1, "type"

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->val$result:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

    iget-object v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

    iget-object v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->val$result:Landroid/graphics/Bitmap;

    .line 1664
    invoke-static {v0}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

    .line 1665
    iget-object v2, v2, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$3200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lcom/amap/api/maps/model/MyLocationStyle;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/amap/api/maps/model/MyLocationStyle;->myLocationIcon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MyLocationStyle;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

    .line 1666
    iget-object v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v0

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

    iget-object v2, v2, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$3200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lcom/amap/api/maps/model/MyLocationStyle;

    move-result-object v2

    const/4 v3, 0x5

    invoke-virtual {v2, v3}, Lcom/amap/api/maps/model/MyLocationStyle;->myLocationType(I)Lcom/amap/api/maps/model/MyLocationStyle;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/AMap;->setMyLocationStyle(Lcom/amap/api/maps/model/MyLocationStyle;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

    .line 1667
    iget-object v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;->val$params:Ljava/util/Map;

    const-string v2, "success"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

    .line 1668
    iget-object v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

    .line 1669
    iget-object v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

    iget-object v1, v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;->val$params:Ljava/util/Map;

    invoke-interface {v0, v1}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

    .line 1672
    iget-object v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;->val$params:Ljava/util/Map;

    const-string v2, "fail"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

    .line 1673
    iget-object v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;->val$params:Ljava/util/Map;

    const-string v1, "msg"

    const-string v2, "unknown error"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

    .line 1674
    iget-object v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

    .line 1675
    iget-object v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

    iget-object v1, v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;->val$params:Ljava/util/Map;

    invoke-interface {v0, v1}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method
