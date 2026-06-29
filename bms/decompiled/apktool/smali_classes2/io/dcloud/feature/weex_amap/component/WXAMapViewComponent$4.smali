.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lcom/amap/api/maps/AMap$OnMapLoadedListener;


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

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 282
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMapLoaded()V
    .locals 4

    const-string v0, "WXAMapViewComponent"

    const-string v1, "Map loaded"

    .line 285
    invoke-static {v0, v1}, Lio/dcloud/feature/uniapp/utils/UniLogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 286
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$300(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 287
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    move-result-object v0

    new-instance v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4$1;

    invoke-direct {v1, p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4$1;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4;)V

    const-wide/16 v2, 0x10

    invoke-virtual {v0, v1, v2, v3}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const-string v1, "updated"

    const/4 v2, 0x0

    .line 293
    invoke-static {v0, v1, v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$500(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
