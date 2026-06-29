.class Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$1;
.super Ljava/lang/Object;
.source "DHMapFrameItem.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->close()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;


# direct methods
.method constructor <init>(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$1;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 731
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$1;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 734
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->onDestroy()V

    .line 735
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$1;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    invoke-static {v1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$300(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v1

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object v1

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IApp;->obtainAppId()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$1;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    iget-object v2, v2, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mUUID:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lio/dcloud/js/map/amap/JsMapManager;->removeJsMapView(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$1;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 736
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$400(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "static"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$1;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 737
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$300(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$1;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    invoke-interface {v0, v1}, Lio/dcloud/common/DHInterface/IWebview;->removeFrameItem(Lio/dcloud/common/adapter/ui/AdaFrameItem;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$1;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 739
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$300(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v0

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$1;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    invoke-interface {v0, v1}, Lio/dcloud/common/DHInterface/IFrameView;->removeFrameItem(Lio/dcloud/common/adapter/ui/AdaFrameItem;)V

    :goto_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$1;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 741
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAutoPopFromStack:Z

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$1;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    const/4 v1, 0x0

    .line 742
    invoke-static {v0, v1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$202(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;Lio/dcloud/js/map/amap/adapter/DHMapView;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$1;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 743
    invoke-static {v0, v1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$302(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;Lio/dcloud/common/DHInterface/IWebview;)Lio/dcloud/common/DHInterface/IWebview;

    return-void
.end method
