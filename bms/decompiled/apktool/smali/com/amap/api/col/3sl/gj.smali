.class public final Lcom/amap/api/col/3sl/gj;
.super Lcom/amap/api/col/3sl/gf;
.source "PoiSearchKeywordsHandlerV2.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/amap/api/col/3sl/gf<",
        "Lcom/amap/api/col/3sl/gn;",
        "Lcom/amap/api/services/poisearch/PoiResultV2;",
        ">;"
    }
.end annotation


# instance fields
.field private g:I

.field private h:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/col/3sl/gn;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/gf;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/amap/api/col/3sl/gj;->g:I

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/gj;->h:Z

    return-void
.end method

.method private a(Z)Ljava/lang/String;
    .locals 14

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "output=json"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 90
    iget-object v1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gn;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    const-string v2, "&location="

    const-string v3, "&sortrule="

    const-string v4, ","

    if-eqz v1, :cond_3

    .line 91
    iget-object v1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gn;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getShape()Ljava/lang/String;

    move-result-object v1

    const-string v5, "Bound"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz p1, :cond_0

    .line 93
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getCenter()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    .line 94
    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v5

    .line 93
    invoke-static {v5, v6}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v5

    .line 95
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getCenter()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    .line 96
    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v7

    .line 95
    invoke-static {v7, v8}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v7

    .line 97
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    const-string p1, "&radius="

    .line 99
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getRange()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 100
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->isDistanceSort()Z

    move-result p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/gj;->b(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 101
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getShape()Ljava/lang/String;

    move-result-object p1

    const-string v1, "Rectangle"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v1, "&polygon="

    if-eqz p1, :cond_2

    .line 103
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getLowerLeft()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    .line 104
    iget-object v5, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast v5, Lcom/amap/api/col/3sl/gn;

    iget-object v5, v5, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    invoke-virtual {v5}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getUpperRight()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v5

    .line 105
    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v6

    .line 106
    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v8

    .line 107
    invoke-virtual {v5}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v10

    invoke-static {v10, v11}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v10

    .line 108
    invoke-virtual {v5}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v12

    invoke-static {v12, v13}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v12

    .line 109
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v8, v9}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ";"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v12, v13}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v10, v11}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 111
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getShape()Ljava/lang/String;

    move-result-object p1

    const-string v5, "Polygon"

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 112
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getPolyGonList()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 113
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_3

    .line 114
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 115
    invoke-static {p1}, Lcom/amap/api/col/3sl/fq;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 114
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getCity()Ljava/lang/String;

    move-result-object p1

    .line 120
    invoke-static {p1}, Lcom/amap/api/col/3sl/gj;->c(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 121
    invoke-static {p1}, Lcom/amap/api/col/3sl/gj;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "&region="

    .line 122
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    :cond_4
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getQueryString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/gj;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 128
    invoke-static {p1}, Lcom/amap/api/col/3sl/gj;->c(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "&keywords="

    .line 129
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    const-string p1, "&page_size="

    .line 131
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getPageSize()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "&page_num="

    .line 132
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getPageNum()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 133
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getBuilding()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 134
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_6

    const-string p1, "&building="

    .line 135
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getBuilding()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    :cond_6
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getCategory()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/gj;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 138
    invoke-static {p1}, Lcom/amap/api/col/3sl/gj;->c(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "&types="

    .line 139
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    :cond_7
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getShowFields()Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/gj;->a(Lcom/amap/api/services/poisearch/PoiSearchV2$ShowFields;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_8

    const-string v1, "&show_fields="

    .line 143
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8
    const-string p1, "&key="

    .line 145
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->e:Landroid/content/Context;

    invoke-static {p1}, Lcom/amap/api/col/3sl/ih;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getCityLimit()Z

    move-result p1

    if-eqz p1, :cond_9

    const-string p1, "&citylimit=true"

    .line 147
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_9
    const-string p1, "&citylimit=false"

    .line 149
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    iget-boolean p1, p0, Lcom/amap/api/col/3sl/gj;->h:Z

    if-eqz p1, :cond_b

    .line 154
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->isSpecial()Z

    move-result p1

    if-eqz p1, :cond_a

    const-string p1, "&special=1"

    .line 155
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_a
    const-string p1, "&special=0"

    .line 157
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    :cond_b
    :goto_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getChannel()Ljava/lang/String;

    move-result-object p1

    .line 161
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string v1, "&channel="

    .line 162
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    :cond_c
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getPremium()Ljava/lang/String;

    move-result-object p1

    .line 166
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "&permium="

    .line 167
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    :cond_d
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    if-nez p1, :cond_e

    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getLocation()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    if-eqz p1, :cond_e

    .line 171
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->isDistanceSort()Z

    move-result p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/gj;->b(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 172
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getLocation()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v5

    .line 173
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getLocation()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v7

    invoke-static {v7, v8}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v7

    .line 174
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    :cond_e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static b(Z)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    const-string p0, "distance"

    return-object p0

    :cond_0
    const-string p0, "weight"

    return-object p0
.end method

.method private d(Ljava/lang/String;)Lcom/amap/api/services/poisearch/PoiResultV2;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    const-string v0, "PoiSearchKeywordHandler"

    .line 64
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-nez p1, :cond_0

    .line 66
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    iget-object v0, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gn;

    iget-object v0, v0, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    iget v2, p0, Lcom/amap/api/col/3sl/gj;->g:I

    invoke-static {p1, v0, v2, v1}, Lcom/amap/api/services/poisearch/PoiResultV2;->createPagedResult(Lcom/amap/api/services/poisearch/PoiSearchV2$Query;Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;ILjava/util/ArrayList;)Lcom/amap/api/services/poisearch/PoiResultV2;

    move-result-object p1

    return-object p1

    .line 69
    :cond_0
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "count"

    .line 70
    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/gj;->g:I

    .line 71
    invoke-static {v2}, Lcom/amap/api/col/3sl/fy;->d(Lorg/json/JSONObject;)Ljava/util/ArrayList;

    move-result-object v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v2, "paseJSONException"

    .line 76
    invoke-static {p1, v0, v2}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    move-exception p1

    const-string v2, "paseJSONJSONException"

    .line 73
    invoke-static {p1, v0, v2}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gn;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gn;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    iget-object v0, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gn;

    iget-object v0, v0, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    iget v2, p0, Lcom/amap/api/col/3sl/gj;->g:I

    invoke-static {p1, v0, v2, v1}, Lcom/amap/api/services/poisearch/PoiResultV2;->createPagedResult(Lcom/amap/api/services/poisearch/PoiSearchV2$Query;Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;ILjava/util/ArrayList;)Lcom/amap/api/services/poisearch/PoiResultV2;

    move-result-object p1

    return-object p1
.end method

.method private static f()Lcom/amap/api/col/3sl/gr;
    .locals 2

    .line 188
    invoke-static {}, Lcom/amap/api/col/3sl/gp;->a()Lcom/amap/api/col/3sl/gp;

    move-result-object v0

    const-string v1, "regeo"

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/gp;->a(Ljava/lang/String;)Lcom/amap/api/col/3sl/gq;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 192
    :cond_0
    check-cast v0, Lcom/amap/api/col/3sl/gr;

    return-object v0
.end method


# virtual methods
.method public final synthetic a(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 21
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/gj;->d(Ljava/lang/String;)Lcom/amap/api/services/poisearch/PoiResultV2;

    move-result-object p1

    return-object p1
.end method

.method protected final c()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 84
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/gj;->a(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected final e()Lcom/amap/api/col/3sl/gp$b;
    .locals 12

    .line 197
    new-instance v0, Lcom/amap/api/col/3sl/gp$b;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/gp$b;-><init>()V

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/gj;->h:Z

    const-string v2, "language="

    if-eqz v1, :cond_1

    .line 199
    invoke-static {}, Lcom/amap/api/col/3sl/gj;->f()Lcom/amap/api/col/3sl/gr;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 203
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/gr;->a()D

    move-result-wide v3

    goto :goto_0

    :cond_0
    const-wide/16 v3, 0x0

    :goto_0
    move-wide v10, v3

    .line 206
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 207
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/gj;->getURL()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    .line 208
    invoke-direct {p0, v3}, Lcom/amap/api/col/3sl/gj;->a(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/services/core/ServiceSettings;->getInstance()Lcom/amap/api/services/core/ServiceSettings;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/core/ServiceSettings;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/col/3sl/gp$b;->a:Ljava/lang/String;

    .line 213
    iget-object v1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gn;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getShape()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Bound"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 214
    iget-object v1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gn;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getCenter()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    .line 215
    invoke-virtual {v1}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v1

    .line 214
    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v8

    .line 216
    iget-object v1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gn;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getCenter()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    .line 217
    invoke-virtual {v1}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v1

    .line 216
    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v6

    .line 218
    new-instance v1, Lcom/amap/api/col/3sl/gr$a;

    move-object v5, v1

    invoke-direct/range {v5 .. v11}, Lcom/amap/api/col/3sl/gr$a;-><init>(DDD)V

    iput-object v1, v0, Lcom/amap/api/col/3sl/gp$b;->b:Ljava/lang/Object;

    goto :goto_1

    .line 222
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 223
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/gj;->getURL()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/gj;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 225
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/services/core/ServiceSettings;->getInstance()Lcom/amap/api/services/core/ServiceSettings;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/core/ServiceSettings;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 226
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/col/3sl/gp$b;->a:Ljava/lang/String;

    :cond_2
    :goto_1
    return-object v0
.end method

.method public final getURL()Ljava/lang/String;
    .locals 3

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/amap/api/col/3sl/fp;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/place"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 47
    iget-object v1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gn;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    if-nez v1, :cond_0

    .line 48
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/text?"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 51
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gn;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getShape()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Bound"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 52
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/around?"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/gj;->h:Z

    goto :goto_0

    .line 54
    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gn;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getShape()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Rectangle"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/amap/api/col/3sl/gj;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gn;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gn;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    .line 55
    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getShape()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Polygon"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 56
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/polygon?"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_3
    :goto_0
    return-object v0
.end method
