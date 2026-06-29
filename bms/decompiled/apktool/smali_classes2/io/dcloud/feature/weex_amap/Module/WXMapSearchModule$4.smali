.class Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$4;
.super Ljava/lang/Object;
.source "WXMapSearchModule.java"

# interfaces
.implements Lcom/amap/api/services/help/Inputtips$InputtipsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;->inputTipsSearch(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;

.field final synthetic val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

.field final synthetic val$params:Ljava/util/Map;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;Ljava/util/Map;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$params",
            "val$callback"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$4;->this$0:Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$4;->val$params:Ljava/util/Map;

    iput-object p3, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$4;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    .line 330
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetInputtips(Ljava/util/List;I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "list",
            "i"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/help/Tip;",
            ">;I)V"
        }
    .end annotation

    const/16 v0, 0x3e8

    const-string v1, "code"

    const-string v2, "type"

    if-ne p2, v0, :cond_0

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$4;->val$params:Ljava/util/Map;

    const-string v0, "success"

    .line 334
    invoke-interface {p2, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$4;->val$params:Ljava/util/Map;

    const/4 v0, 0x0

    .line 335
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$4;->this$0:Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;

    .line 336
    invoke-static {p2, p1}, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;->access$200(Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;Ljava/util/List;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object p1

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$4;->val$params:Ljava/util/Map;

    .line 337
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "count"

    invoke-interface {p2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$4;->val$params:Ljava/util/Map;

    const-string v0, "tips"

    .line 338
    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$4;->val$params:Ljava/util/Map;

    const-string v0, "fail"

    .line 340
    invoke-interface {p1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$4;->val$params:Ljava/util/Map;

    .line 341
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$4;->val$params:Ljava/util/Map;

    .line 342
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object p2

    invoke-virtual {p2}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object p2

    sget v0, Lio/dcloud/feature/weex_amap/R$string;->dcloud_feature_weex_amap_msg_search_error:I

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "message"

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$4;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    if-eqz p1, :cond_1

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$4;->val$params:Ljava/util/Map;

    .line 345
    invoke-interface {p1, p2}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method
