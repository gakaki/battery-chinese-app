.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lcom/amap/api/maps/AMap$OnCameraChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->initMap()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 384
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCameraChange(Lcom/amap/api/maps/model/CameraPosition;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cameraPosition"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 387
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 388
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->onCameraChange(Lcom/amap/api/maps/model/CameraPosition;)V

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 390
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$800(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;

    move-result-object v0

    iget-object v1, p1, Lcom/amap/api/maps/model/CameraPosition;->target:Lcom/amap/api/maps/model/LatLng;

    iget-wide v1, v1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-object v3, p1, Lcom/amap/api/maps/model/CameraPosition;->target:Lcom/amap/api/maps/model/LatLng;

    iget-wide v3, v3, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-virtual {v0, v1, v2, v3, v4}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;->update(DD)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 391
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$900(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$300(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 392
    iget-boolean v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mDragged:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const-string v1, "gesture"

    .line 393
    iput-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mCameraType:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const-string v1, "update"

    .line 395
    iput-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mCameraType:Ljava/lang/String;

    :goto_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 397
    iget p1, p1, Lcom/amap/api/maps/model/CameraPosition;->zoom:F

    invoke-static {v0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$1002(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;F)F

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const/4 v0, 0x1

    .line 398
    invoke-static {p1, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$902(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const-string v0, "regionchange"

    const-string v1, "begin"

    .line 399
    invoke-static {p1, v0, v1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$500(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    return-void
.end method

.method public onCameraChangeFinish(Lcom/amap/api/maps/model/CameraPosition;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cameraPosition"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 405
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$900(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$300(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 406
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 407
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->onCameraChangeFinish(Lcom/amap/api/maps/model/CameraPosition;)V

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 409
    invoke-static {v0, v1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$902(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 410
    iget-boolean v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isSetUpdate:Z

    if-eqz v0, :cond_1

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const-string v0, "update"

    .line 411
    iput-object v0, p1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mCameraType:Ljava/lang/String;

    goto :goto_0

    .line 412
    :cond_1
    iget p1, p1, Lcom/amap/api/maps/model/CameraPosition;->zoom:F

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$1000(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)F

    move-result v0

    cmpl-float p1, p1, v0

    if-eqz p1, :cond_2

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const-string v0, "scale"

    .line 413
    iput-object v0, p1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mCameraType:Ljava/lang/String;

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const-string v0, "drag"

    .line 415
    iput-object v0, p1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mCameraType:Ljava/lang/String;

    :goto_0
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const-string v0, "regionchange"

    const-string v2, "end"

    .line 417
    invoke-static {p1, v0, v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$500(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_3
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 419
    iput-boolean v1, p1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isSetUpdate:Z

    return-void
.end method
