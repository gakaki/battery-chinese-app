.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$18;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setRotateEnable(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

.field final synthetic val$rotateEnable:Z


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
            "val$rotateEnable"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$18;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$18;->val$rotateEnable:Z

    .line 636
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mapView"
        }
    .end annotation

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$18;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-boolean v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$18;->val$rotateEnable:Z

    .line 639
    invoke-static {p1, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$1902(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$18;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 640
    invoke-static {p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$1300(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lcom/amap/api/maps/UiSettings;

    move-result-object p1

    iget-boolean v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$18;->val$rotateEnable:Z

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/UiSettings;->setRotateGesturesEnabled(Z)V

    return-void
.end method
