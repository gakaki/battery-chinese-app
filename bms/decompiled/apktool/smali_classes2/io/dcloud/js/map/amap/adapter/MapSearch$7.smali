.class Lio/dcloud/js/map/amap/adapter/MapSearch$7;
.super Ljava/lang/Object;
.source "MapSearch.java"

# interfaces
.implements Lcom/amap/api/services/poisearch/PoiSearch$OnPoiSearchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/js/map/amap/adapter/MapSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;


# direct methods
.method constructor <init>(Lio/dcloud/js/map/amap/adapter/MapSearch;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$7;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 883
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
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "poiResult",
            "code"
        }
    .end annotation

    const/16 v0, 0x3e8

    const/4 v1, 0x0

    if-ne p2, v0, :cond_0

    const/4 p2, 0x0

    .line 899
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$7;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    const-string v3, "spr"

    .line 900
    invoke-static {v2, v3, v0}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$1200(Lio/dcloud/js/map/amap/adapter/MapSearch;Ljava/lang/String;Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    const-string v2, "__state__"

    int-to-double v4, p2

    .line 901
    invoke-static {v0, v3, v2, v4, v5}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;D)V

    const-string v2, "__type__"

    const-wide/16 v4, 0x0

    .line 902
    invoke-static {v0, v3, v2, v4, v5}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;D)V

    if-nez p2, :cond_2

    if-eqz p1, :cond_1

    .line 911
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiResult;->getPois()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    .line 912
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiResult;->getPageCount()I

    move-result v2

    .line 913
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiResult;->getQuery()Lcom/amap/api/services/poisearch/PoiSearch$Query;

    move-result-object v4

    invoke-virtual {v4}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getPageNum()I

    move-result v4

    .line 914
    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiResult;->getPois()Ljava/util/ArrayList;

    move-result-object p1

    goto :goto_0

    .line 916
    :cond_1
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 p2, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    :goto_0
    const-string v5, "currentNumber"

    int-to-double v6, p2

    .line 919
    invoke-static {v0, v3, v5, v6, v7}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;D)V

    const-string p2, "pageNumber"

    int-to-double v5, v2

    .line 920
    invoke-static {v0, v3, p2, v5, v6}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;D)V

    const-string p2, "pageIndex"

    int-to-double v4, v4

    .line 921
    invoke-static {v0, v3, p2, v4, v5}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;D)V

    iget-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$7;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 922
    invoke-static {p2, p1}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$1300(Lio/dcloud/js/map/amap/adapter/MapSearch;Ljava/util/ArrayList;)Lorg/json/JSONArray;

    move-result-object p1

    const-string p2, "poiList"

    .line 923
    invoke-static {v0, v3, p2, p1}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$7;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 924
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v3}, Lio/dcloud/js/map/amap/MapJsUtil;->wrapJsEvalString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v1, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$1100(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    goto :goto_3

    :cond_2
    const/16 p1, 0x1b

    const-string v2, "errorMsg"

    if-eq p2, p1, :cond_6

    const/16 p1, 0x70c

    if-ne p2, p1, :cond_3

    goto :goto_2

    :cond_3
    const/16 p1, 0x20

    if-eq p2, p1, :cond_5

    const/16 p1, 0x3e9

    if-ne p2, p1, :cond_4

    goto :goto_1

    .line 932
    :cond_4
    sget-object p1, Lio/dcloud/common/constant/DOMException;->MSG_UNKNOWN_ERROR:Ljava/lang/String;

    invoke-static {v0, v3, v2, p1}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$7;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 933
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v3}, Lio/dcloud/js/map/amap/MapJsUtil;->wrapJsEvalString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v1, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$1100(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    goto :goto_3

    :cond_5
    :goto_1
    const-string/jumbo p1, "\u7b7e\u540d\u9519\u8bef"

    .line 929
    invoke-static {v0, v3, v2, p1}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$7;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 930
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v3}, Lio/dcloud/js/map/amap/MapJsUtil;->wrapJsEvalString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v1, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$1100(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    goto :goto_3

    :cond_6
    :goto_2
    const-string p1, "network error"

    .line 926
    invoke-static {v0, v3, v2, p1}, Lio/dcloud/js/map/amap/MapJsUtil;->assignJsVar(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapSearch$7;->this$0:Lio/dcloud/js/map/amap/adapter/MapSearch;

    .line 927
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v3}, Lio/dcloud/js/map/amap/MapJsUtil;->wrapJsEvalString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v1, p2}, Lio/dcloud/js/map/amap/adapter/MapSearch;->access$1100(Lio/dcloud/js/map/amap/adapter/MapSearch;ILjava/lang/String;)V

    :goto_3
    return-void
.end method
