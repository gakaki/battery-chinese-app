.class public Lio/dcloud/feature/weex_amap/adapter/MapAbsMgr;
.super Ljava/lang/Object;
.source "MapAbsMgr.java"


# instance fields
.field protected mInstance:Lcom/taobao/weex/WXSDKInstance;

.field protected mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;


# direct methods
.method public constructor <init>(Lcom/taobao/weex/WXSDKInstance;Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "instance",
            "map"
        }
    .end annotation

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/MapAbsMgr;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/MapAbsMgr;->mMap:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    return-void
.end method
