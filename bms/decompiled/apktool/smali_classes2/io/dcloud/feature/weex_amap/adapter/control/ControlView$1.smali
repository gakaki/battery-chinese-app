.class Lio/dcloud/feature/weex_amap/adapter/control/ControlView$1;
.super Ljava/lang/Object;
.source "ControlView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->loadIcon()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/adapter/control/ControlView;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/adapter/control/ControlView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView$1;->this$0:Lio/dcloud/feature/weex_amap/adapter/control/ControlView;

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "v"
        }
    .end annotation

    .line 91
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 92
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView$1;->this$0:Lio/dcloud/feature/weex_amap/adapter/control/ControlView;

    .line 93
    iget-object v1, v1, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->id:Ljava/lang/String;

    invoke-static {v1}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->getId(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "controlId"

    invoke-virtual {v0, v2, v1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "detail"

    .line 94
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView$1;->this$0:Lio/dcloud/feature/weex_amap/adapter/control/ControlView;

    .line 95
    invoke-static {v0}, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->access$100(Lio/dcloud/feature/weex_amap/adapter/control/ControlView;)Lcom/taobao/weex/WXSDKInstance;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView$1;->this$0:Lio/dcloud/feature/weex_amap/adapter/control/ControlView;

    invoke-static {v1}, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->access$000(Lio/dcloud/feature/weex_amap/adapter/control/ControlView;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "controltap"

    invoke-virtual {v0, v1, v2, p1}, Lcom/taobao/weex/WXSDKInstance;->fireEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method
