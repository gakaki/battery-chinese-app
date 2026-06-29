.class Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$3;
.super Ljava/lang/Object;
.source "WXMapSearchModule.java"

# interfaces
.implements Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;->searchPOI(Lcom/alibaba/fastjson/JSONObject;ZLjava/lang/String;Lcom/amap/api/services/core/LatLonPoint;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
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

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$3;->this$0:Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$3;->val$params:Ljava/util/Map;

    iput-object p3, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$3;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    .line 230
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPoiItemSearched(Lcom/amap/api/services/core/PoiItem;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "poiItem",
            "i"
        }
    .end annotation

    return-void
.end method

.method public onPoiSearched(Lcom/amap/api/services/poisearch/PoiResult;I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "result",
            "i"
        }
    .end annotation

    const/16 v0, 0x3e8

    if-eq p2, v0, :cond_2

    const/16 p1, 0x3e9

    const-string v0, "message"

    const-string v1, "fail"

    const-string v2, "type"

    if-eq p2, p1, :cond_1

    const/16 p1, 0x70c

    if-eq p2, p1, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$3;->val$params:Ljava/util/Map;

    .line 259
    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$3;->val$params:Ljava/util/Map;

    .line 260
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object v2

    invoke-virtual {v2}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lio/dcloud/feature/weex_amap/R$string;->dcloud_feature_weex_amap_msg_unknown_reason:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " errorCode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$3;->val$params:Ljava/util/Map;

    .line 249
    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$3;->val$params:Ljava/util/Map;

    .line 250
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object p2

    invoke-virtual {p2}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object p2

    sget v1, Lio/dcloud/feature/weex_amap/R$string;->dcloud_feature_weex_amap_msg_network_error:I

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$3;->val$params:Ljava/util/Map;

    .line 254
    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$3;->val$params:Ljava/util/Map;

    .line 255
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object p2

    invoke-virtual {p2}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object p2

    sget v1, Lio/dcloud/feature/weex_amap/R$string;->dcloud_feature_weex_amap_msg_key_invalid:I

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    if-eqz p1, :cond_3

    .line 235
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiResult;->getQuery()Lcom/amap/api/services/poisearch/PoiSearch$Query;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 236
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiResult;->getPois()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    .line 237
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiResult;->getPageCount()I

    move-result v0

    .line 238
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiResult;->getQuery()Lcom/amap/api/services/poisearch/PoiSearch$Query;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getPageNum()I

    move-result v1

    .line 239
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiResult;->getPois()Ljava/util/ArrayList;

    move-result-object p1

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$3;->val$params:Ljava/util/Map;

    const-string v3, "currentNumber"

    .line 240
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v2, v3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$3;->val$params:Ljava/util/Map;

    const-string v2, "pageNumber"

    .line 241
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$3;->val$params:Ljava/util/Map;

    const-string v0, "pageIndex"

    .line 242
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$3;->this$0:Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;

    .line 243
    invoke-static {p2, p1}, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;->access$100(Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;Ljava/util/ArrayList;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object p1

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$3;->val$params:Ljava/util/Map;

    const-string v0, "poiList"

    .line 244
    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    :goto_0
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$3;->val$callback:Lio/dcloud/feature/uniapp/bridge/UniJSCallback;

    if-eqz p1, :cond_4

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$3;->val$params:Ljava/util/Map;

    .line 265
    invoke-interface {p1, p2}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    :cond_4
    return-void
.end method
