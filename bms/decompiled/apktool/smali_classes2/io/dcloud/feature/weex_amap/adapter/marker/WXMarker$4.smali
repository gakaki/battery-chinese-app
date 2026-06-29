.class Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$4;
.super Ljava/lang/Object;
.source "WXMarker.java"

# interfaces
.implements Lcom/amap/api/maps/model/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->rotateToTranslateAnimation(Lcom/amap/api/maps/model/Marker;FJLcom/amap/api/maps/model/LatLng;ZLcom/taobao/weex/bridge/JSCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

.field final synthetic val$callback:Lcom/taobao/weex/bridge/JSCallback;

.field final synthetic val$d:Lcom/amap/api/maps/model/LatLng;

.field final synthetic val$m:Lcom/amap/api/maps/model/Marker;

.field final synthetic val$translateDuration:J


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;Lcom/amap/api/maps/model/LatLng;JLcom/amap/api/maps/model/Marker;Lcom/taobao/weex/bridge/JSCallback;)V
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
            "val$d",
            "val$translateDuration",
            "val$m",
            "val$callback"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$4;->this$0:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$4;->val$d:Lcom/amap/api/maps/model/LatLng;

    iput-wide p3, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$4;->val$translateDuration:J

    iput-object p5, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$4;->val$m:Lcom/amap/api/maps/model/Marker;

    iput-object p6, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$4;->val$callback:Lcom/taobao/weex/bridge/JSCallback;

    .line 491
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd()V
    .locals 6

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$4;->this$0:Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$4;->val$d:Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$4;->val$translateDuration:J

    iget-object v4, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$4;->val$m:Lcom/amap/api/maps/model/Marker;

    iget-object v5, p0, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker$4;->val$callback:Lcom/taobao/weex/bridge/JSCallback;

    .line 498
    invoke-static/range {v0 .. v5}, Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;->access$100(Lio/dcloud/feature/weex_amap/adapter/marker/WXMarker;Lcom/amap/api/maps/model/LatLng;JLcom/amap/api/maps/model/Marker;Lcom/taobao/weex/bridge/JSCallback;)V

    return-void
.end method

.method public onAnimationStart()V
    .locals 0

    return-void
.end method
