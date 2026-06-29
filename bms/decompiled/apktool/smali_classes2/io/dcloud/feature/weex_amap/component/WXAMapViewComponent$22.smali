.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$22;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setEnablePoi(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

.field final synthetic val$isEnable:Z


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$isEnable"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$22;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$22;->val$isEnable:Z

    .line 696
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mapView"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$22;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-boolean v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$22;->val$isEnable:Z

    .line 699
    invoke-static {v0, v1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$2102(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z

    .line 700
    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object p1

    iget-boolean v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$22;->val$isEnable:Z

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->showMapText(Z)V

    return-void
.end method
