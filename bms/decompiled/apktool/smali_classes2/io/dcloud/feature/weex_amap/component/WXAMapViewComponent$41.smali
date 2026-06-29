.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->on(Ljava/lang/String;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

.field final synthetic val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

.field final synthetic val$event:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/lang/String;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$event",
            "val$callback"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;->val$event:Ljava/lang/String;

    iput-object p3, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    .line 1406
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "mapView"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;->val$event:Ljava/lang/String;

    .line 1409
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    const-string v1, "markerClusterCreate"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "markerClusterClick"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1441
    :cond_0
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$2;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$2;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V

    invoke-virtual {p1, v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->setClusterClickListener(Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterClickListener;)V

    goto :goto_0

    .line 1411
    :cond_1
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$1;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41$1;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V

    invoke-virtual {p1, v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->setClusterCreateListener(Lio/dcloud/feature/weex_amap/adapter/cluster/OnClusterCreateListener;)V

    :goto_0
    return-void
.end method
