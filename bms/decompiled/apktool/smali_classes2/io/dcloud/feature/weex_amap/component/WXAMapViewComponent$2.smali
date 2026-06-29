.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$2;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lcom/taobao/weex/WXSDKInstance$FrameViewEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;-><init>(Lio/dcloud/feature/uniapp/UniSDKInstance;Lio/dcloud/feature/uniapp/ui/component/AbsVContainer;Lio/dcloud/feature/uniapp/ui/action/AbsComponentData;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$2;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShowAnimationEnd()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$2;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const/4 v1, 0x1

    .line 177
    invoke-static {v0, v1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$102(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$2;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 178
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$2;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 179
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->setVisibility(I)V

    const-string v0, "WXAMapViewComponent"

    const-string v1, "Map VISIBLE"

    .line 180
    invoke-static {v0, v1}, Lio/dcloud/feature/uniapp/utils/UniLogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$2;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 183
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/dcloud/feature/uniapp/UniSDKInstance;->removeFrameViewEventListener(Lcom/taobao/weex/WXSDKInstance$FrameViewEventListener;)V

    return-void
.end method
