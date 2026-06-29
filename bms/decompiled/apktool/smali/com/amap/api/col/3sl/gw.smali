.class public final Lcom/amap/api/col/3sl/gw;
.super Lcom/amap/api/col/3sl/fi;
.source "RoutePOISearchHandler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/amap/api/col/3sl/fi<",
        "Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;",
        "Lcom/amap/api/services/routepoisearch/RoutePOISearchResult;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/fi;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    return-void
.end method

.method private c(Ljava/lang/String;)Lcom/amap/api/services/routepoisearch/RoutePOISearchResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 88
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 90
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 91
    invoke-static {v1}, Lcom/amap/api/col/3sl/fy;->k(Lorg/json/JSONObject;)Ljava/util/ArrayList;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 94
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 96
    :goto_0
    new-instance p1, Lcom/amap/api/services/routepoisearch/RoutePOISearchResult;

    iget-object v1, p0, Lcom/amap/api/col/3sl/gw;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;

    invoke-direct {p1, v0, v1}, Lcom/amap/api/services/routepoisearch/RoutePOISearchResult;-><init>(Ljava/util/ArrayList;Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;)V

    return-object p1
.end method


# virtual methods
.method protected final synthetic a(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 21
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/gw;->c(Ljava/lang/String;)Lcom/amap/api/services/routepoisearch/RoutePOISearchResult;

    move-result-object p1

    return-object p1
.end method

.method protected final c()Ljava/lang/String;
    .locals 5

    .line 28
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "key="

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 29
    iget-object v1, p0, Lcom/amap/api/col/3sl/gw;->e:Landroid/content/Context;

    invoke-static {v1}, Lcom/amap/api/col/3sl/ih;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "&range="

    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/amap/api/col/3sl/gw;->b:Ljava/lang/Object;

    check-cast v3, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;

    invoke-virtual {v3}, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;->getRange()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, ""

    .line 33
    :try_start_0
    sget-object v2, Lcom/amap/api/col/3sl/gw$1;->a:[I

    iget-object v3, p0, Lcom/amap/api/col/3sl/gw;->b:Ljava/lang/Object;

    check-cast v3, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;

    invoke-virtual {v3}, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;->getSearchType()Lcom/amap/api/services/routepoisearch/RoutePOISearch$RoutePOISearchType;

    move-result-object v3

    invoke-virtual {v3}, Lcom/amap/api/services/routepoisearch/RoutePOISearch$RoutePOISearchType;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v1, "100000"

    goto :goto_0

    :pswitch_1
    const-string v1, "050000"

    goto :goto_0

    :pswitch_2
    const-string v1, "011100"

    goto :goto_0

    :pswitch_3
    const-string v1, "180300"

    goto :goto_0

    :pswitch_4
    const-string v1, "010300"

    goto :goto_0

    :pswitch_5
    const-string v1, "200300"

    goto :goto_0

    :pswitch_6
    const-string v1, "160300"

    goto :goto_0

    :pswitch_7
    const-string v1, "030000"

    goto :goto_0

    :pswitch_8
    const-string v1, "010100"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 69
    :goto_0
    iget-object v2, p0, Lcom/amap/api/col/3sl/gw;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;->getPolylines()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/amap/api/col/3sl/gw;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;->getPolylines()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_0

    const-string v2, "&polyline="

    .line 70
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    iget-object v3, p0, Lcom/amap/api/col/3sl/gw;->b:Ljava/lang/Object;

    check-cast v3, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;

    invoke-virtual {v3}, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;->getPolylines()Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lcom/amap/api/col/3sl/fq;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_0
    const-string v2, "&origin="

    .line 72
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    iget-object v3, p0, Lcom/amap/api/col/3sl/gw;->b:Ljava/lang/Object;

    check-cast v3, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;

    invoke-virtual {v3}, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v3

    invoke-static {v3}, Lcom/amap/api/col/3sl/fq;->a(Lcom/amap/api/services/core/LatLonPoint;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "&destination="

    .line 73
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    iget-object v3, p0, Lcom/amap/api/col/3sl/gw;->b:Ljava/lang/Object;

    check-cast v3, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;

    invoke-virtual {v3}, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v3

    invoke-static {v3}, Lcom/amap/api/col/3sl/fq;->a(Lcom/amap/api/services/core/LatLonPoint;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "&strategy="

    .line 74
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/amap/api/col/3sl/gw;->b:Ljava/lang/Object;

    check-cast v4, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;

    invoke-virtual {v4}, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;->getMode()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 77
    :goto_1
    iget-object v2, p0, Lcom/amap/api/col/3sl/gw;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/routepoisearch/RoutePOISearchQuery;->getChannel()Ljava/lang/String;

    move-result-object v2

    .line 78
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "&channel="

    .line 79
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_1
    const-string v2, "&types="

    .line 82
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 83
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final getURL()Ljava/lang/String;
    .locals 2

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/amap/api/col/3sl/fp;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/place/route?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
