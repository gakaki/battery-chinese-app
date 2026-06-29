.class Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$1;
.super Landroid/util/LruCache;
.source "ClusterOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;-><init>(Lio/dcloud/feature/weex_amap/adapter/WXMapView;Lio/dcloud/feature/uniapp/UniSDKInstance;Ljava/util/LinkedHashMap;IZZLandroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/LruCache<",
        "Ljava/lang/Integer;",
        "Lcom/amap/api/maps/model/BitmapDescriptor;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            "this$0",
            "maxSize"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$1;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 96
    invoke-direct {p0, p2}, Landroid/util/LruCache;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected entryRemoved(ZLjava/lang/Integer;Lcom/amap/api/maps/model/BitmapDescriptor;Lcom/amap/api/maps/model/BitmapDescriptor;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "evicted",
            "key",
            "oldValue",
            "newValue"
        }
    .end annotation

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$1;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 98
    invoke-virtual {p3}, Lcom/amap/api/maps/model/BitmapDescriptor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-static {p1, p2}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;->access$000(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method protected bridge synthetic entryRemoved(ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            "evicted",
            "key",
            "oldValue",
            "newValue"
        }
    .end annotation

    .line 96
    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Lcom/amap/api/maps/model/BitmapDescriptor;

    check-cast p4, Lcom/amap/api/maps/model/BitmapDescriptor;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$1;->entryRemoved(ZLjava/lang/Integer;Lcom/amap/api/maps/model/BitmapDescriptor;Lcom/amap/api/maps/model/BitmapDescriptor;)V

    return-void
.end method
