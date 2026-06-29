.class Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$2;
.super Ljava/lang/Object;
.source "WXMapSearchModule.java"

# interfaces
.implements Lio/dcloud/common/DHInterface/ICallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;->poiSearchNearBy(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;

.field final synthetic val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

.field final synthetic val$data:Lcom/alibaba/fastjson/JSONObject;

.field final synthetic val$point:Lcom/amap/api/services/core/LatLonPoint;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;Lcom/alibaba/fastjson/JSONObject;Lcom/amap/api/services/core/LatLonPoint;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$callback",
            "val$data",
            "val$point"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$2;->this$0:Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$2;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    iput-object p3, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$2;->val$data:Lcom/alibaba/fastjson/JSONObject;

    iput-object p4, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$2;->val$point:Lcom/amap/api/services/core/LatLonPoint;

    .line 166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallBack(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pType",
            "pArgs"
        }
    .end annotation

    const/4 v0, 0x0

    if-gez p1, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$2;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    .line 170
    invoke-interface {p1, p2}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    return-object v0

    :cond_0
    if-eqz p2, :cond_1

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$2;->this$0:Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$2;->val$data:Lcom/alibaba/fastjson/JSONObject;

    const/4 v3, 0x0

    .line 174
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$2;->val$point:Lcom/amap/api/services/core/LatLonPoint;

    iget-object v6, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$2;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    invoke-static/range {v1 .. v6}, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;->access$000(Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;Lcom/alibaba/fastjson/JSONObject;ZLjava/lang/String;Lcom/amap/api/services/core/LatLonPoint;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    :cond_1
    return-object v0
.end method
