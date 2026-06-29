.class Lio/dcloud/js/geolocation/amap/AMapGeoManager$2;
.super Ljava/lang/Object;
.source "AMapGeoManager.java"

# interfaces
.implements Lcom/amap/api/location/AMapLocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/js/geolocation/amap/AMapGeoManager;->startLocating(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;ZIIZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/js/geolocation/amap/AMapGeoManager;

.field final synthetic val$continuous:Z

.field final synthetic val$isDLGeo:Z

.field final synthetic val$pCallbackId:Ljava/lang/String;

.field final synthetic val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;


# direct methods
.method constructor <init>(Lio/dcloud/js/geolocation/amap/AMapGeoManager;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;ZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$pWebViewImpl",
            "val$pCallbackId",
            "val$isDLGeo",
            "val$continuous"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager$2;->this$0:Lio/dcloud/js/geolocation/amap/AMapGeoManager;

    iput-object p2, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    iput-object p3, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager$2;->val$pCallbackId:Ljava/lang/String;

    iput-boolean p4, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager$2;->val$isDLGeo:Z

    iput-boolean p5, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager$2;->val$continuous:Z

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Lcom/amap/api/location/AMapLocation;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "aMapLocation"
        }
    .end annotation

    .line 170
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAddress()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 171
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAddress()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAddress()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "record_address"

    invoke-static {v1, v0}, Lio/dcloud/common/DHInterface/FeatureMessageDispatcher;->dispatchMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_1
    iget-object v2, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager$2;->this$0:Lio/dcloud/js/geolocation/amap/AMapGeoManager;

    iget-object v4, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v5, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager$2;->val$pCallbackId:Ljava/lang/String;

    iget-boolean v6, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager$2;->val$isDLGeo:Z

    iget-boolean v7, p0, Lio/dcloud/js/geolocation/amap/AMapGeoManager$2;->val$continuous:Z

    move-object v3, p1

    .line 173
    invoke-static/range {v2 .. v7}, Lio/dcloud/js/geolocation/amap/AMapGeoManager;->access$100(Lio/dcloud/js/geolocation/amap/AMapGeoManager;Lcom/amap/api/location/AMapLocation;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;ZZ)V

    return-void
.end method
