.class public final Lcom/amap/api/col/3sl/gi;
.super Lcom/amap/api/col/3sl/gf;
.source "PoiSearchKeywordsHandler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/amap/api/col/3sl/gf<",
        "Lcom/amap/api/col/3sl/gm;",
        "Lcom/amap/api/services/poisearch/PoiResult;",
        ">;"
    }
.end annotation


# instance fields
.field private g:I

.field private h:Z

.field private i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/SuggestionCity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/col/3sl/gm;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/gf;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/amap/api/col/3sl/gi;->g:I

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/gi;->h:Z

    .line 32
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/gi;->i:Ljava/util/List;

    .line 33
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/gi;->j:Ljava/util/List;

    return-void
.end method

.method private a(Z)Ljava/lang/String;
    .locals 14

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "output=json"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 120
    iget-object v1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gm;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    const-string v2, "&location="

    const-string v3, "&sortrule="

    const-string v4, ","

    if-eqz v1, :cond_3

    .line 121
    iget-object v1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gm;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;->getShape()Ljava/lang/String;

    move-result-object v1

    const-string v5, "Bound"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz p1, :cond_0

    .line 123
    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;->getCenter()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    .line 124
    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v5

    .line 123
    invoke-static {v5, v6}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v5

    .line 125
    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;->getCenter()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    .line 126
    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v7

    .line 125
    invoke-static {v7, v8}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v7

    .line 127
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

    .line 129
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;->getRange()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 130
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;->isDistanceSort()Z

    move-result p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/gi;->b(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 131
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;->getShape()Ljava/lang/String;

    move-result-object p1

    const-string v1, "Rectangle"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v1, "&polygon="

    if-eqz p1, :cond_2

    .line 133
    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;->getLowerLeft()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    .line 134
    iget-object v5, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v5, Lcom/amap/api/col/3sl/gm;

    iget-object v5, v5, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    invoke-virtual {v5}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;->getUpperRight()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v5

    .line 135
    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v6

    .line 136
    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v8

    .line 137
    invoke-virtual {v5}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v10

    invoke-static {v10, v11}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v10

    .line 138
    invoke-virtual {v5}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v12

    invoke-static {v12, v13}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v12

    .line 139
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

    .line 141
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;->getShape()Ljava/lang/String;

    move-result-object p1

    const-string v5, "Polygon"

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 142
    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;->getPolyGonList()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 143
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_3

    .line 144
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 145
    invoke-static {p1}, Lcom/amap/api/col/3sl/fq;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 144
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getCity()Ljava/lang/String;

    move-result-object p1

    .line 150
    invoke-static {p1}, Lcom/amap/api/col/3sl/gi;->c(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 151
    invoke-static {p1}, Lcom/amap/api/col/3sl/gi;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "&city="

    .line 152
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    :cond_4
    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getQueryString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/gi;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 158
    invoke-static {p1}, Lcom/amap/api/col/3sl/gi;->c(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "&keywords="

    .line 159
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    const-string p1, "&offset="

    .line 161
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getPageSize()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "&page="

    .line 162
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getPageNum()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 163
    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getBuilding()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 164
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_6

    const-string p1, "&building="

    .line 165
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getBuilding()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    :cond_6
    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getCategory()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/gi;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 168
    invoke-static {p1}, Lcom/amap/api/col/3sl/gi;->c(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "&types="

    .line 169
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    :cond_7
    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getExtensions()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/gi;->c(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_8

    const-string p1, "&extensions="

    .line 172
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getExtensions()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_8
    const-string p1, "&extensions=base"

    .line 175
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    const-string p1, "&key="

    .line 177
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->e:Landroid/content/Context;

    invoke-static {p1}, Lcom/amap/api/col/3sl/ih;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 178
    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getCityLimit()Z

    move-result p1

    if-eqz p1, :cond_9

    const-string p1, "&citylimit=true"

    .line 179
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_9
    const-string p1, "&citylimit=false"

    .line 181
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    :goto_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->isRequireSubPois()Z

    move-result p1

    if-eqz p1, :cond_a

    const-string p1, "&children=1"

    .line 184
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_a
    const-string p1, "&children=0"

    .line 186
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_3
    iget-boolean p1, p0, Lcom/amap/api/col/3sl/gi;->h:Z

    if-eqz p1, :cond_c

    .line 191
    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->isSpecial()Z

    move-result p1

    if-eqz p1, :cond_b

    const-string p1, "&special=1"

    .line 192
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    :cond_b
    const-string p1, "&special=0"

    .line 194
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    :cond_c
    :goto_4
    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    if-nez p1, :cond_d

    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getLocation()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    if-eqz p1, :cond_d

    .line 199
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->isDistanceSort()Z

    move-result p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/gi;->b(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getLocation()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v5

    .line 201
    iget-object p1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/gm;

    iget-object p1, p1, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    invoke-virtual {p1}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getLocation()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v7

    invoke-static {v7, v8}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v7

    .line 202
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 204
    :cond_d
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

.method private d(Ljava/lang/String;)Lcom/amap/api/services/poisearch/PoiResult;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "suggestion"

    const-string v3, "PoiSearchKeywordHandler"

    .line 79
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    if-nez v0, :cond_0

    .line 81
    iget-object v0, v1, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gm;

    iget-object v4, v0, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    iget-object v0, v1, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gm;

    iget-object v5, v0, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    iget-object v6, v1, Lcom/amap/api/col/3sl/gi;->i:Ljava/util/List;

    iget-object v7, v1, Lcom/amap/api/col/3sl/gi;->j:Ljava/util/List;

    iget-object v0, v1, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gm;

    iget-object v0, v0, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    .line 82
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getPageSize()I

    move-result v8

    iget v9, v1, Lcom/amap/api/col/3sl/gi;->g:I

    .line 81
    invoke-static/range {v4 .. v10}, Lcom/amap/api/services/poisearch/PoiResult;->createPagedResult(Lcom/amap/api/services/poisearch/PoiSearch$Query;Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;Ljava/util/List;Ljava/util/List;IILjava/util/ArrayList;)Lcom/amap/api/services/poisearch/PoiResult;

    move-result-object v0

    return-object v0

    .line 85
    :cond_0
    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "count"

    .line 86
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iput v0, v1, Lcom/amap/api/col/3sl/gi;->g:I

    .line 87
    invoke-static {v4}, Lcom/amap/api/col/3sl/fy;->c(Lorg/json/JSONObject;)Ljava/util/ArrayList;

    move-result-object v10

    .line 88
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 89
    iget-object v0, v1, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gm;

    iget-object v11, v0, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    iget-object v0, v1, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gm;

    iget-object v12, v0, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    iget-object v13, v1, Lcom/amap/api/col/3sl/gi;->i:Ljava/util/List;

    iget-object v14, v1, Lcom/amap/api/col/3sl/gi;->j:Ljava/util/List;

    iget-object v0, v1, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gm;

    iget-object v0, v0, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    .line 90
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getPageSize()I

    move-result v15

    iget v0, v1, Lcom/amap/api/col/3sl/gi;->g:I

    move/from16 v16, v0

    move-object/from16 v17, v10

    .line 89
    invoke-static/range {v11 .. v17}, Lcom/amap/api/services/poisearch/PoiResult;->createPagedResult(Lcom/amap/api/services/poisearch/PoiSearch$Query;Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;Ljava/util/List;Ljava/util/List;IILjava/util/ArrayList;)Lcom/amap/api/services/poisearch/PoiResult;

    move-result-object v0

    return-object v0

    .line 92
    :cond_1
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_2

    .line 94
    iget-object v0, v1, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gm;

    iget-object v11, v0, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    iget-object v0, v1, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gm;

    iget-object v12, v0, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    iget-object v13, v1, Lcom/amap/api/col/3sl/gi;->i:Ljava/util/List;

    iget-object v14, v1, Lcom/amap/api/col/3sl/gi;->j:Ljava/util/List;

    iget-object v0, v1, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gm;

    iget-object v0, v0, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    .line 95
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getPageSize()I

    move-result v15

    iget v0, v1, Lcom/amap/api/col/3sl/gi;->g:I

    move/from16 v16, v0

    move-object/from16 v17, v10

    .line 94
    invoke-static/range {v11 .. v17}, Lcom/amap/api/services/poisearch/PoiResult;->createPagedResult(Lcom/amap/api/services/poisearch/PoiSearch$Query;Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;Ljava/util/List;Ljava/util/List;IILjava/util/ArrayList;)Lcom/amap/api/services/poisearch/PoiResult;

    move-result-object v0

    return-object v0

    .line 97
    :cond_2
    invoke-static {v0}, Lcom/amap/api/col/3sl/fy;->a(Lorg/json/JSONObject;)Ljava/util/ArrayList;

    move-result-object v2

    iput-object v2, v1, Lcom/amap/api/col/3sl/gi;->j:Ljava/util/List;

    .line 99
    invoke-static {v0}, Lcom/amap/api/col/3sl/fy;->b(Lorg/json/JSONObject;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, v1, Lcom/amap/api/col/3sl/gi;->i:Ljava/util/List;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v2, "paseJSONException"

    .line 105
    invoke-static {v0, v3, v2}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    move-exception v0

    const-string v2, "paseJSONJSONException"

    .line 102
    invoke-static {v0, v3, v2}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    move-object/from16 v17, v10

    .line 108
    iget-object v0, v1, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gm;

    iget-object v11, v0, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    iget-object v0, v1, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gm;

    iget-object v12, v0, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    iget-object v13, v1, Lcom/amap/api/col/3sl/gi;->i:Ljava/util/List;

    iget-object v14, v1, Lcom/amap/api/col/3sl/gi;->j:Ljava/util/List;

    iget-object v0, v1, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v0, Lcom/amap/api/col/3sl/gm;

    iget-object v0, v0, Lcom/amap/api/col/3sl/gm;->a:Lcom/amap/api/services/poisearch/PoiSearch$Query;

    .line 109
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearch$Query;->getPageSize()I

    move-result v15

    iget v0, v1, Lcom/amap/api/col/3sl/gi;->g:I

    move/from16 v16, v0

    .line 108
    invoke-static/range {v11 .. v17}, Lcom/amap/api/services/poisearch/PoiResult;->createPagedResult(Lcom/amap/api/services/poisearch/PoiSearch$Query;Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;Ljava/util/List;Ljava/util/List;IILjava/util/ArrayList;)Lcom/amap/api/services/poisearch/PoiResult;

    move-result-object v0

    return-object v0
.end method

.method private static f()Lcom/amap/api/col/3sl/gr;
    .locals 2

    .line 216
    invoke-static {}, Lcom/amap/api/col/3sl/gp;->a()Lcom/amap/api/col/3sl/gp;

    move-result-object v0

    const-string v1, "regeo"

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/gp;->a(Ljava/lang/String;)Lcom/amap/api/col/3sl/gq;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 220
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

    .line 25
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/gi;->d(Ljava/lang/String;)Lcom/amap/api/services/poisearch/PoiResult;

    move-result-object p1

    return-object p1
.end method

.method protected final c()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 114
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/gi;->a(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected final e()Lcom/amap/api/col/3sl/gp$b;
    .locals 12

    .line 225
    new-instance v0, Lcom/amap/api/col/3sl/gp$b;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/gp$b;-><init>()V

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/gi;->h:Z

    const-string v2, "language="

    if-eqz v1, :cond_1

    .line 227
    invoke-static {}, Lcom/amap/api/col/3sl/gi;->f()Lcom/amap/api/col/3sl/gr;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 231
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/gr;->a()D

    move-result-wide v3

    goto :goto_0

    :cond_0
    const-wide/16 v3, 0x0

    :goto_0
    move-wide v10, v3

    .line 234
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 235
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/gi;->getURL()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    .line 236
    invoke-direct {p0, v3}, Lcom/amap/api/col/3sl/gi;->a(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 237
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/services/core/ServiceSettings;->getInstance()Lcom/amap/api/services/core/ServiceSettings;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/core/ServiceSettings;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 238
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/col/3sl/gp$b;->a:Ljava/lang/String;

    .line 241
    iget-object v1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gm;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;->getShape()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Bound"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 242
    iget-object v1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gm;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;->getCenter()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    .line 243
    invoke-virtual {v1}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v1

    .line 242
    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v8

    .line 244
    iget-object v1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gm;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;->getCenter()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    .line 245
    invoke-virtual {v1}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v1

    .line 244
    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v6

    .line 246
    new-instance v1, Lcom/amap/api/col/3sl/gr$a;

    move-object v5, v1

    invoke-direct/range {v5 .. v11}, Lcom/amap/api/col/3sl/gr$a;-><init>(DDD)V

    iput-object v1, v0, Lcom/amap/api/col/3sl/gp$b;->b:Ljava/lang/Object;

    goto :goto_1

    .line 250
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 251
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/gi;->getURL()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 252
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/gi;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 253
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/services/core/ServiceSettings;->getInstance()Lcom/amap/api/services/core/ServiceSettings;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/core/ServiceSettings;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 254
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/col/3sl/gp$b;->a:Ljava/lang/String;

    :cond_2
    :goto_1
    return-object v0
.end method

.method public final getURL()Ljava/lang/String;
    .locals 3

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/amap/api/col/3sl/fp;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/place"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 62
    iget-object v1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gm;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    if-nez v1, :cond_0

    .line 63
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/text?"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 66
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gm;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;->getShape()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Bound"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 67
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/around?"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/gi;->h:Z

    goto :goto_0

    .line 69
    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gm;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;->getShape()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Rectangle"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/amap/api/col/3sl/gi;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gm;

    iget-object v1, v1, Lcom/amap/api/col/3sl/gm;->b:Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;

    .line 70
    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearch$SearchBound;->getShape()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Polygon"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 71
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
