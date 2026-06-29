.class Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$1;
.super Ljava/lang/Object;
.source "WXMarker.java"

# interfaces
.implements Lio/dcloud/feature/uniapp/utils/bitmap/BitmapLoadCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->loadImageToIcon(Landroid/net/Uri;IILcom/amap/api/maps/model/MarkerOptions;Lcom/alibaba/fastjson/JSONObject;)V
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
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

.field final synthetic val$m:Lcom/alibaba/fastjson/JSONObject;

.field final synthetic val$options:Lcom/amap/api/maps/model/MarkerOptions;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;Lcom/amap/api/maps/model/MarkerOptions;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$options",
            "val$m"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$1;->this$0:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$1;->val$options:Lcom/amap/api/maps/model/MarkerOptions;

    iput-object p3, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$1;->val$m:Lcom/alibaba/fastjson/JSONObject;

    .line 264
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0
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

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$1;->this$0:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$1;->val$options:Lcom/amap/api/maps/model/MarkerOptions;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$1;->val$m:Lcom/alibaba/fastjson/JSONObject;

    .line 267
    invoke-static {p1, p2, v0, v1}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->access$000(Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;Landroid/graphics/Bitmap;Lcom/amap/api/maps/model/MarkerOptions;Lcom/alibaba/fastjson/JSONObject;)V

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

    .line 264
    check-cast p2, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$1;->onSuccess(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void
.end method
