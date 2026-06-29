.class Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;
.super Ljava/lang/Object;
.source "GroundMgr.java"

# interfaces
.implements Lio/dcloud/feature/uniapp/utils/bitmap/BitmapLoadCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->loadImageToIcon(Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/maps/model/GroundOverlayOptions;Lcom/amap/api/maps/model/GroundOverlay;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/dcloud/feature/uniapp/utils/bitmap/BitmapLoadCallback<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;

.field final synthetic val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

.field final synthetic val$current:Lcom/amap/api/maps/model/GroundOverlay;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$options:Lcom/amap/api/maps/model/GroundOverlayOptions;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;Lcom/amap/api/maps/model/GroundOverlay;Lcom/amap/api/maps/model/GroundOverlayOptions;Ljava/lang/String;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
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
            "val$current",
            "val$options",
            "val$id",
            "val$callback"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;->this$0:Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;->val$current:Lcom/amap/api/maps/model/GroundOverlay;

    iput-object p3, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;->val$options:Lcom/amap/api/maps/model/GroundOverlayOptions;

    iput-object p4, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;->val$id:Ljava/lang/String;

    iput-object p5, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "url",
            "throwable"
        }
    .end annotation

    .line 164
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    const-string p2, "type"

    const-string v0, "fail"

    .line 165
    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    .line 166
    invoke-interface {p2, p1}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "url",
            "result"
        }
    .end annotation

    .line 141
    invoke-static {p2}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;->val$current:Lcom/amap/api/maps/model/GroundOverlay;

    if-eqz p2, :cond_0

    .line 143
    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/GroundOverlay;->setImage(Lcom/amap/api/maps/model/BitmapDescriptor;)V

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;->val$options:Lcom/amap/api/maps/model/GroundOverlayOptions;

    if-eqz p2, :cond_2

    .line 145
    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/GroundOverlayOptions;->image(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/GroundOverlayOptions;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;->this$0:Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;

    .line 146
    invoke-static {p1}, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->access$000(Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object p1

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;->val$options:Lcom/amap/api/maps/model/GroundOverlayOptions;

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/AMap;->addGroundOverlay(Lcom/amap/api/maps/model/GroundOverlayOptions;)Lcom/amap/api/maps/model/GroundOverlay;

    move-result-object p1

    const-string p2, "type"

    if-eqz p1, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;->this$0:Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;

    .line 148
    iget-object v0, v0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->mGroundCaches:Ljava/util/HashMap;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;->val$id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    if-eqz p1, :cond_2

    .line 150
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    const-string v0, "success"

    .line 151
    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    .line 152
    invoke-interface {p2, p1}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    goto :goto_0

    .line 155
    :cond_1
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    const-string v0, "fail"

    .line 156
    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    .line 157
    invoke-interface {p2, p1}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "url",
            "result"
        }
    .end annotation

    .line 137
    check-cast p2, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr$1;->onSuccess(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void
.end method
