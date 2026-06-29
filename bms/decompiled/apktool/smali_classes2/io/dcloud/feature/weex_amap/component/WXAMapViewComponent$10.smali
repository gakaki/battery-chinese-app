.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$10;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->updateCenter(Ljava/lang/Object;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

.field final synthetic val$latitude:Ljava/lang/Object;

.field final synthetic val$longitude:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$latitude",
            "val$longitude"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$10;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$10;->val$latitude:Ljava/lang/Object;

    iput-object p3, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$10;->val$longitude:Ljava/lang/Object;

    .line 481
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

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$10;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const/4 v0, 0x1

    .line 484
    iput-boolean v0, p1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isSetUpdate:Z

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$10;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$10;->val$latitude:Ljava/lang/Object;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$10;->val$longitude:Ljava/lang/Object;

    .line 485
    invoke-virtual {p1, v0, v1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setCenter(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method
