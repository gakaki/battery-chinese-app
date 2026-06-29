.class Lio/dcloud/js/map/amap/adapter/MapSearch$3;
.super Ljava/lang/Object;
.source "MapSearch.java"

# interfaces
.implements Lio/dcloud/common/DHInterface/ICallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/js/map/amap/adapter/MapSearch;->poiSearchInbounds(Ljava/lang/String;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

.field final synthetic val$index:Ljava/lang/String;

.field final synthetic val$pKeyCode:Ljava/lang/String;

.field final synthetic val$ptLB:Lio/dcloud/js/map/amap/adapter/MapPoint;

.field final synthetic val$ptRT:Lio/dcloud/js/map/amap/adapter/MapPoint;


# direct methods
.method constructor <init>(Lio/dcloud/js/map/amap/adapter/MapSearch;Ljava/lang/String;Ljava/lang/String;Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/js/map/amap/adapter/MapPoint;)V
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
            "val$pKeyCode",
            "val$index",
            "val$ptLB",
            "val$ptRT"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$3;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    iput-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$3;->val$pKeyCode:Ljava/lang/String;

    iput-object p3, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$3;->val$index:Ljava/lang/String;

    iput-object p4, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$3;->val$ptLB:Lio/dcloud/js/map/amap/adapter/MapPoint;

    iput-object p5, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$3;->val$ptRT:Lio/dcloud/js/map/amap/adapter/MapPoint;

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallBack(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 2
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

    if-eqz p2, :cond_0

    .line 247
    :try_start_0
    check-cast p2, Ljava/lang/String;

    .line 248
    new-instance p1, Lcom/amap/api/services/poisearch/PoiSearch$Query;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$3;->val$pKeyCode:Ljava/lang/String;

    const-string v1, ""

    invoke-direct {p1, v0, v1, p2}, Lcom/amap/api/services/poisearch/PoiSearch$Query;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$3;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 249
    invoke-static {p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$000(Lio/dcloud/js/map/amap/adapter/MapSearch;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->setPageSize(I)V

    iget-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$3;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$3;->val$index:Ljava/lang/String;

    const/4 v1, 0x0

    .line 250
    invoke-static {v0, v1}, Lio/dcloud/common/util/PdrUtil;->parseInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {p2, v0}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$102(Lio/dcloud/js/map/amap/adapter/MapSearch;I)I

    iget-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$3;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 251
    invoke-static {p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$100(Lio/dcloud/js/map/amap/adapter/MapSearch;)I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->setPageNum(I)V

    .line 252
    new-instance p2, Lcom/amap/api/services/poisearch/PoiSearch;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$3;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$200(Lio/dcloud/js/map/amap/adapter/MapSearch;)Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v0

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Lcom/amap/api/services/poisearch/PoiSearch;-><init>(Landroid/content/Context;Lcom/amap/api/services/poisearch/PoiSearch$Query;)V

    .line 253
    new-instance p1, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$3;->val$ptLB:Lio/dcloud/js/map/amap/adapter/MapPoint;

    invoke-virtual {v0}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLngPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$3;->val$ptRT:Lio/dcloud/js/map/amap/adapter/MapPoint;

    invoke-virtual {v1}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLngPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;-><init>(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)V

    invoke-virtual {p2, p1}, Lcom/amap/api/services/poisearch/PoiSearch;->setBound(Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$3;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 254
    iget-object p1, p1, Lio/dcloud/js/map/amap/adapter/MapSearch;->mPoiSearchListener:Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;

    invoke-virtual {p2, p1}, Lcom/amap/api/services/poisearch/PoiSearch;->setOnPoiSearchListener(Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;)V

    .line 255
    invoke-virtual {p2}, Lcom/amap/api/services/poisearch/PoiSearch;->searchPOIAsyn()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 257
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method
