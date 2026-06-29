.class public final Lcom/amap/api/col/3sl/hs;
.super Ljava/lang/Object;
.source "PoiSearchCoreV2.java"

# interfaces
.implements Lcom/amap/api/services/interfaces/IPoiSearchV2;


# static fields
.field private static i:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/amap/api/services/poisearch/PoiResultV2;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

.field private b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

.field private c:Landroid/content/Context;

.field private d:Lcom/amap/api/services/poisearch/PoiSearchV2$OnPoiSearchListener;

.field private e:Ljava/lang/String;

.field private f:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

.field private g:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

.field private h:I

.field private j:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/services/poisearch/PoiSearchV2$Query;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "zh-CN"

    iput-object v0, p0, Lcom/amap/api/col/3sl/hs;->e:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/hs;->j:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 68
    invoke-static {v0}, Lcom/amap/api/col/3sl/fp;->a(Z)Lcom/amap/api/col/3sl/it;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/iq;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/ir;

    move-result-object v0

    .line 69
    iget-object v1, v0, Lcom/amap/api/col/3sl/ir;->a:Lcom/amap/api/col/3sl/iq$c;

    sget-object v2, Lcom/amap/api/col/3sl/iq$c;->a:Lcom/amap/api/col/3sl/iq$c;

    if-ne v1, v2, :cond_0

    .line 73
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/hs;->c:Landroid/content/Context;

    .line 74
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3sl/hs;->setQuery(Lcom/amap/api/services/poisearch/PoiSearchV2$Query;)V

    .line 75
    invoke-static {}, Lcom/amap/api/col/3sl/gb;->a()Lcom/amap/api/col/3sl/gb;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/hs;->j:Landroid/os/Handler;

    return-void

    .line 70
    :cond_0
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    iget-object p2, v0, Lcom/amap/api/col/3sl/ir;->b:Ljava/lang/String;

    iget-object v1, v0, Lcom/amap/api/col/3sl/ir;->b:Ljava/lang/String;

    iget-object v0, v0, Lcom/amap/api/col/3sl/ir;->a:Lcom/amap/api/col/3sl/iq$c;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/iq$c;->a()I

    move-result v0

    const/4 v2, 0x1

    invoke-direct {p1, p2, v2, v1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    throw p1
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/hs;)Landroid/os/Handler;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/amap/api/col/3sl/hs;->j:Landroid/os/Handler;

    return-object p0
.end method

.method private a(I)Lcom/amap/api/services/poisearch/PoiResultV2;
    .locals 1

    .line 375
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/hs;->b(I)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/amap/api/col/3sl/hs;->i:Ljava/util/HashMap;

    .line 378
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/poisearch/PoiResultV2;

    return-object p1

    .line 376
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "page out of range"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private a(Lcom/amap/api/services/poisearch/PoiResultV2;)V
    .locals 2

    .line 363
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/hs;->i:Ljava/util/HashMap;

    iget-object v0, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/amap/api/col/3sl/hs;->h:I

    if-lez v1, :cond_1

    .line 370
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getPageNum()I

    move-result v0

    if-le v1, v0, :cond_1

    sget-object v0, Lcom/amap/api/col/3sl/hs;->i:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    .line 371
    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getPageNum()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    return-void
.end method

.method private a()Z
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 112
    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getQueryString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    .line 113
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getCategory()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/hs;)Lcom/amap/api/services/poisearch/PoiSearchV2$OnPoiSearchListener;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/amap/api/col/3sl/hs;->d:Lcom/amap/api/services/poisearch/PoiSearchV2$OnPoiSearchListener;

    return-object p0
.end method

.method private b()Z
    .locals 3

    .line 121
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/hs;->getBound()Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 125
    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getShape()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Bound"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    return v1
.end method

.method private b(I)Z
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/hs;->h:I

    if-gt p1, v0, :cond_0

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private c()Z
    .locals 8

    .line 137
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/hs;->getBound()Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 139
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getShape()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Bound"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 140
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getCenter()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    if-nez v0, :cond_7

    return v2

    .line 143
    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getShape()Ljava/lang/String;

    move-result-object v1

    const-string v3, "Polygon"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 144
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getPolyGonList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 145
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 148
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_7

    .line 149
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return v2

    .line 153
    :cond_4
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getShape()Ljava/lang/String;

    move-result-object v1

    const-string v3, "Rectangle"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 154
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getLowerLeft()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    .line 155
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->getUpperRight()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    if-eqz v1, :cond_6

    if-nez v0, :cond_5

    goto :goto_2

    .line 159
    :cond_5
    invoke-virtual {v1}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v3

    invoke-virtual {v0}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v5

    cmpl-double v7, v3, v5

    if-gez v7, :cond_6

    .line 160
    invoke-virtual {v1}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v3

    invoke-virtual {v0}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v0

    cmpl-double v5, v3, v0

    if-ltz v5, :cond_7

    :cond_6
    :goto_2
    return v2

    :cond_7
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public final getBound()Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/hs;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    return-object v0
.end method

.method public final getLanguage()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/hs;->e:Ljava/lang/String;

    return-object v0
.end method

.method public final getQuery()Lcom/amap/api/services/poisearch/PoiSearchV2$Query;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    return-object v0
.end method

.method public final searchPOI()Lcom/amap/api/services/poisearch/PoiResultV2;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/hs;->c:Landroid/content/Context;

    .line 178
    invoke-static {v0}, Lcom/amap/api/col/3sl/fz;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/fz;

    .line 179
    invoke-direct {p0}, Lcom/amap/api/col/3sl/hs;->b()Z

    move-result v0
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    if-nez v0, :cond_1

    :try_start_1
    invoke-direct {p0}, Lcom/amap/api/col/3sl/hs;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 180
    :cond_0
    new-instance v0, Lcom/amap/api/services/core/AMapException;

    invoke-direct {v0, v1}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 182
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/hs;->c()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    if-eqz v0, :cond_9

    iget-object v1, p0, Lcom/amap/api/col/3sl/hs;->f:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    .line 190
    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->queryEquals(Lcom/amap/api/services/poisearch/PoiSearchV2$Query;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/hs;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    if-eqz v0, :cond_3

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    iget-object v1, p0, Lcom/amap/api/col/3sl/hs;->f:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    .line 191
    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->queryEquals(Lcom/amap/api/services/poisearch/PoiSearchV2$Query;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/amap/api/col/3sl/hs;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    iget-object v1, p0, Lcom/amap/api/col/3sl/hs;->g:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    :cond_3
    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/col/3sl/hs;->h:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    .line 193
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->clone()Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/hs;->f:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    iget-object v0, p0, Lcom/amap/api/col/3sl/hs;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    if-eqz v0, :cond_4

    .line 195
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->clone()Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/hs;->g:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    :cond_4
    sget-object v0, Lcom/amap/api/col/3sl/hs;->i:Ljava/util/HashMap;

    if-eqz v0, :cond_5

    .line 198
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_5
    iget-object v0, p0, Lcom/amap/api/col/3sl/hs;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    if-eqz v0, :cond_6

    .line 203
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;->clone()Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    move-result-object v0

    goto :goto_1

    :cond_6
    const/4 v0, 0x0

    .line 207
    :goto_1
    invoke-static {}, Lcom/amap/api/col/3sl/gs;->a()Lcom/amap/api/col/3sl/gs;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {v2}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getQueryString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/gs;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    .line 210
    invoke-static {}, Lcom/amap/api/col/3sl/gs;->a()Lcom/amap/api/col/3sl/gs;

    move-result-object v2

    iget-object v3, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {v3}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getPageNum()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/amap/api/col/3sl/gs;->k(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->setPageNum(I)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    .line 211
    invoke-static {}, Lcom/amap/api/col/3sl/gs;->a()Lcom/amap/api/col/3sl/gs;

    move-result-object v2

    iget-object v3, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    invoke-virtual {v3}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getPageSize()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/amap/api/col/3sl/gs;->l(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->setPageSize(I)V

    iget v1, p0, Lcom/amap/api/col/3sl/hs;->h:I

    if-nez v1, :cond_7

    .line 214
    new-instance v1, Lcom/amap/api/col/3sl/gj;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hs;->c:Landroid/content/Context;

    new-instance v3, Lcom/amap/api/col/3sl/gn;

    iget-object v4, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    .line 215
    invoke-virtual {v4}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->clone()Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    move-result-object v4

    invoke-direct {v3, v4, v0}, Lcom/amap/api/col/3sl/gn;-><init>(Lcom/amap/api/services/poisearch/PoiSearchV2$Query;Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;)V

    invoke-direct {v1, v2, v3}, Lcom/amap/api/col/3sl/gj;-><init>(Landroid/content/Context;Lcom/amap/api/col/3sl/gn;)V

    .line 216
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/gj;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/poisearch/PoiResultV2;

    .line 217
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/hs;->a(Lcom/amap/api/services/poisearch/PoiResultV2;)V

    goto :goto_2

    :cond_7
    iget-object v1, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    .line 219
    invoke-virtual {v1}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getPageNum()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/amap/api/col/3sl/hs;->a(I)Lcom/amap/api/services/poisearch/PoiResultV2;

    move-result-object v1

    if-nez v1, :cond_8

    .line 221
    new-instance v1, Lcom/amap/api/col/3sl/gj;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hs;->c:Landroid/content/Context;

    new-instance v3, Lcom/amap/api/col/3sl/gn;

    iget-object v4, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    .line 222
    invoke-virtual {v4}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->clone()Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    move-result-object v4

    invoke-direct {v3, v4, v0}, Lcom/amap/api/col/3sl/gn;-><init>(Lcom/amap/api/services/poisearch/PoiSearchV2$Query;Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;)V

    invoke-direct {v1, v2, v3}, Lcom/amap/api/col/3sl/gj;-><init>(Landroid/content/Context;Lcom/amap/api/col/3sl/gn;)V

    .line 223
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/gj;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/poisearch/PoiResultV2;

    sget-object v1, Lcom/amap/api/col/3sl/hs;->i:Ljava/util/HashMap;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    .line 224
    invoke-virtual {v2}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->getPageNum()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_8
    move-object v0, v1

    :goto_2
    return-object v0

    .line 186
    :cond_9
    new-instance v0, Lcom/amap/api/services/core/AMapException;

    invoke-direct {v0, v1}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 183
    :cond_a
    new-instance v0, Lcom/amap/api/services/core/AMapException;

    invoke-direct {v0, v1}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception v0

    const-string v1, "PoiSearch"

    const-string v2, "searchPOI"

    .line 229
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    new-instance v1, Lcom/amap/api/services/core/AMapException;

    invoke-virtual {v0}, Lcom/amap/api/services/core/AMapException;->getErrorMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final searchPOIAsyn()V
    .locals 2

    .line 243
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/ha;->a()Lcom/amap/api/col/3sl/ha;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3sl/hs$1;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/hs$1;-><init>(Lcom/amap/api/col/3sl/hs;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ha;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 268
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final searchPOIId(Ljava/lang/String;)Lcom/amap/api/services/core/PoiItemV2;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/hs;->c:Landroid/content/Context;

    .line 279
    invoke-static {v0}, Lcom/amap/api/col/3sl/fz;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/fz;

    iget-object v0, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    if-eqz v0, :cond_0

    .line 282
    invoke-virtual {v0}, Lcom/amap/api/services/poisearch/PoiSearchV2$Query;->clone()Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 284
    :goto_0
    new-instance v1, Lcom/amap/api/col/3sl/gh;

    iget-object v2, p0, Lcom/amap/api/col/3sl/hs;->c:Landroid/content/Context;

    invoke-direct {v1, v2, p1, v0}, Lcom/amap/api/col/3sl/gh;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/amap/api/services/poisearch/PoiSearchV2$Query;)V

    .line 285
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/gh;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/core/PoiItemV2;

    return-object p1
.end method

.method public final searchPOIIdAsyn(Ljava/lang/String;)V
    .locals 2

    .line 293
    invoke-static {}, Lcom/amap/api/col/3sl/ha;->a()Lcom/amap/api/col/3sl/ha;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3sl/hs$2;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3sl/hs$2;-><init>(Lcom/amap/api/col/3sl/hs;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ha;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final setBound(Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hs;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    return-void
.end method

.method public final setLanguage(Ljava/lang/String;)V
    .locals 1

    const-string v0, "en"

    .line 94
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iput-object v0, p0, Lcom/amap/api/col/3sl/hs;->e:Ljava/lang/String;

    return-void

    :cond_0
    const-string p1, "zh-CN"

    iput-object p1, p0, Lcom/amap/api/col/3sl/hs;->e:Ljava/lang/String;

    return-void
.end method

.method public final setOnPoiSearchListener(Lcom/amap/api/services/poisearch/PoiSearchV2$OnPoiSearchListener;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hs;->d:Lcom/amap/api/services/poisearch/PoiSearchV2$OnPoiSearchListener;

    return-void
.end method

.method public final setQuery(Lcom/amap/api/services/poisearch/PoiSearchV2$Query;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hs;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    return-void
.end method
