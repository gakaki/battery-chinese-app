.class Lio/dcloud/js/map/amap/JsMapView$2;
.super Lio/dcloud/common/adapter/util/PermissionUtil$StreamPermissionRequest;
.source "JsMapView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/js/map/amap/JsMapView;->updateObject(Ljava/lang/String;Lorg/json/JSONArray;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/js/map/amap/JsMapView;

.field final synthetic val$callBackId:Ljava/lang/String;

.field final synthetic val$pJsArgs:Lorg/json/JSONArray;


# direct methods
.method constructor <init>(Lio/dcloud/js/map/amap/JsMapView;Lio/dcloud/common/DHInterface/IApp;Lorg/json/JSONArray;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "app",
            "val$pJsArgs",
            "val$callBackId"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/JsMapView$2;->this$0:Lio/dcloud/js/map/amap/JsMapView;

    iput-object p3, p0, Lio/dcloud/js/map/amap/JsMapView$2;->val$pJsArgs:Lorg/json/JSONArray;

    iput-object p4, p0, Lio/dcloud/js/map/amap/JsMapView$2;->val$callBackId:Ljava/lang/String;

    .line 151
    invoke-direct {p0, p2}, Lio/dcloud/common/adapter/util/PermissionUtil$StreamPermissionRequest;-><init>(Lio/dcloud/common/DHInterface/IApp;)V

    return-void
.end method


# virtual methods
.method public onDenied(Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "streamPerName"
        }
    .end annotation

    const/16 p1, 0x16

    .line 169
    sget-object v0, Lio/dcloud/common/constant/DOMException;->MSG_GEOLOCATION_PERMISSION_ERROR:Ljava/lang/String;

    invoke-static {p1, v0}, Lio/dcloud/common/constant/DOMException;->toJSON(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapView$2;->this$0:Lio/dcloud/js/map/amap/JsMapView;

    .line 170
    iget-object v1, p1, Lio/dcloud/js/map/amap/JsMapView;->mWebview:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v2, p0, Lio/dcloud/js/map/amap/JsMapView$2;->val$callBackId:Ljava/lang/String;

    sget v4, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    return-void
.end method

.method public onGranted(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "streamPerName"
        }
    .end annotation

    const-string v0, "LOCATION"

    .line 154
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapView$2;->val$pJsArgs:Lorg/json/JSONArray;

    .line 155
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    const/4 v0, 0x1

    if-le p1, v0, :cond_0

    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapView$2;->val$pJsArgs:Lorg/json/JSONArray;

    .line 156
    invoke-static {p1, v0}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONArray;I)Ljava/lang/String;

    move-result-object p1

    .line 157
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/JsMapView$2;->this$0:Lio/dcloud/js/map/amap/JsMapView;

    iget-object v1, v1, Lio/dcloud/js/map/amap/JsMapView;->mWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-virtual {v0, v1, p1}, Lio/dcloud/js/map/amap/JsMapManager;->findWebviewByUuid(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)Lio/dcloud/common/DHInterface/IWebview;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapView$2;->this$0:Lio/dcloud/js/map/amap/JsMapView;

    .line 159
    invoke-static {v0}, Lio/dcloud/js/map/amap/JsMapView;->access$000(Lio/dcloud/js/map/amap/JsMapView;)Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/JsMapView$2;->val$callBackId:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->getUserLocation(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object p1, p0, Lio/dcloud/js/map/amap/JsMapView$2;->this$0:Lio/dcloud/js/map/amap/JsMapView;

    .line 163
    invoke-static {p1}, Lio/dcloud/js/map/amap/JsMapView;->access$000(Lio/dcloud/js/map/amap/JsMapView;)Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/js/map/amap/JsMapView$2;->this$0:Lio/dcloud/js/map/amap/JsMapView;

    iget-object v0, v0, Lio/dcloud/js/map/amap/JsMapView;->mWebview:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v1, p0, Lio/dcloud/js/map/amap/JsMapView$2;->val$callBackId:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->getUserLocation(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V

    :cond_1
    return-void
.end method
