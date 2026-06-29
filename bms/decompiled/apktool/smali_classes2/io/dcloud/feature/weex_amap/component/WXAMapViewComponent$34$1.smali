.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34$1;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;->execute(Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$1"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;

    .line 980
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMyLocationChange(Landroid/location/Location;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "location"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;

    .line 983
    iget-object v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;

    iget-object v1, v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$3000(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Landroid/location/Location;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$3100(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Landroid/location/Location;Landroid/location/Location;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;

    .line 984
    iget-object v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$3002(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Landroid/location/Location;)Landroid/location/Location;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;

    .line 985
    iget-object v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const-string v1, "userlocationchange"

    invoke-static {v0, v1, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$500(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
