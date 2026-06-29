.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$3;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setHostLayoutParams(Landroid/widget/FrameLayout;IIIIII)V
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

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$3;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 236
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$3;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 239
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$3;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 240
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$100(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$3;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/feature/uniapp/UniSDKInstance;->isFrameViewShow()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$3;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 241
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->setVisibility(I)V

    :cond_1
    return-void
.end method
