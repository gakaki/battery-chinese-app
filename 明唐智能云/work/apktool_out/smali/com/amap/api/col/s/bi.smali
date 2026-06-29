.class public final Lcom/amap/api/col/s/bi;
.super Ljava/lang/Object;
.source "CloudSearchCore.java"

# interfaces
.implements Lcom/amap/api/services/interfaces/ICloudSearch;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/amap/api/services/cloud/CloudSearch$OnCloudSearchListener;

.field private c:Lcom/amap/api/services/cloud/CloudSearch$Query;

.field private d:I

.field private e:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/amap/api/services/cloud/CloudResult;",
            ">;"
        }
    .end annotation
.end field

.field private f:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 57
    invoke-static {v0}, Lcom/amap/api/col/s/m;->a(Z)Lcom/amap/api/col/s/ch;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/amap/api/col/s/cf;->a(Landroid/content/Context;Lcom/amap/api/col/s/ch;)Lcom/amap/api/col/s/cg;

    move-result-object v0

    .line 58
    iget-object v1, v0, Lcom/amap/api/col/s/cg;->a:Lcom/amap/api/col/s/cf$c;

    sget-object v2, Lcom/amap/api/col/s/cf$c;->a:Lcom/amap/api/col/s/cf$c;

    if-ne v1, v2, :cond_0

    .line 62
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/s/bi;->a:Landroid/content/Context;

    .line 63
    invoke-static {}, Lcom/amap/api/col/s/y;->a()Lcom/amap/api/col/s/y;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/s/bi;->f:Landroid/os/Handler;

    return-void

    .line 59
    :cond_0
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    iget-object v1, v0, Lcom/amap/api/col/s/cg;->b:Ljava/lang/String;

    const/4 v2, 0x1

    iget-object v3, v0, Lcom/amap/api/col/s/cg;->b:Ljava/lang/String;

    iget-object v0, v0, Lcom/amap/api/col/s/cg;->a:Lcom/amap/api/col/s/cf$c;

    invoke-virtual {v0}, Lcom/amap/api/col/s/cf$c;->a()I

    move-result v0

    invoke-direct {p1, v1, v2, v3, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    throw p1
.end method

.method static synthetic a(Lcom/amap/api/col/s/bi;Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/services/cloud/CloudItemDetail;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 39
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/s/bi;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/services/cloud/CloudItemDetail;

    move-result-object p0

    return-object p0
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/services/cloud/CloudItemDetail;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    const-string v0, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    if-eqz p1, :cond_2

    .line 149
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    if-eqz p2, :cond_1

    .line 152
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v0, 0x0

    .line 157
    :try_start_0
    new-instance v1, Lcom/amap/api/col/s/ai;

    invoke-direct {v1, p1, p2}, Lcom/amap/api/col/s/ai;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    new-instance p1, Lcom/amap/api/col/s/k;

    iget-object p2, p0, Lcom/amap/api/col/s/bi;->a:Landroid/content/Context;

    invoke-direct {p1, p2, v1}, Lcom/amap/api/col/s/k;-><init>(Landroid/content/Context;Lcom/amap/api/col/s/ai;)V

    .line 161
    invoke-virtual {p1}, Lcom/amap/api/col/s/k;->c()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/cloud/CloudItemDetail;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p1

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string p2, "CloudSearch"

    const-string v1, "searchCloudDetail"

    .line 163
    invoke-static {p1, p2, v1}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    instance-of p2, p1, Lcom/amap/api/services/core/AMapException;

    if-nez p2, :cond_0

    .line 167
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-object v0

    .line 165
    :cond_0
    check-cast p1, Lcom/amap/api/services/core/AMapException;

    throw p1

    .line 153
    :cond_1
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 150
    :cond_2
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private a(I)Lcom/amap/api/services/cloud/CloudResult;
    .locals 1

    .line 223
    invoke-direct {p0, p1}, Lcom/amap/api/col/s/bi;->b(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 226
    iget-object v0, p0, Lcom/amap/api/col/s/bi;->e:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/cloud/CloudResult;

    return-object p1

    .line 224
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "page out of range"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic a(Lcom/amap/api/col/s/bi;Lcom/amap/api/services/cloud/CloudSearch$Query;)Lcom/amap/api/services/cloud/CloudResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 39
    invoke-direct {p0, p1}, Lcom/amap/api/col/s/bi;->a(Lcom/amap/api/services/cloud/CloudSearch$Query;)Lcom/amap/api/services/cloud/CloudResult;

    move-result-object p0

    return-object p0
.end method

.method private a(Lcom/amap/api/services/cloud/CloudSearch$Query;)Lcom/amap/api/services/cloud/CloudResult;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 80
    :try_start_0
    invoke-static {p1}, Lcom/amap/api/col/s/bi;->b(Lcom/amap/api/services/cloud/CloudSearch$Query;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 83
    iget-object v1, p0, Lcom/amap/api/col/s/bi;->c:Lcom/amap/api/services/cloud/CloudSearch$Query;

    invoke-virtual {p1, v1}, Lcom/amap/api/services/cloud/CloudSearch$Query;->queryEquals(Lcom/amap/api/services/cloud/CloudSearch$Query;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 84
    iput v1, p0, Lcom/amap/api/col/s/bi;->d:I

    .line 85
    invoke-virtual {p1}, Lcom/amap/api/services/cloud/CloudSearch$Query;->clone()Lcom/amap/api/services/cloud/CloudSearch$Query;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/s/bi;->c:Lcom/amap/api/services/cloud/CloudSearch$Query;

    .line 86
    iget-object v1, p0, Lcom/amap/api/col/s/bi;->e:Ljava/util/HashMap;

    if-eqz v1, :cond_0

    .line 87
    iget-object v1, p0, Lcom/amap/api/col/s/bi;->e:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 91
    :cond_0
    iget v1, p0, Lcom/amap/api/col/s/bi;->d:I

    if-nez v1, :cond_1

    .line 92
    new-instance v1, Lcom/amap/api/col/s/l;

    iget-object v2, p0, Lcom/amap/api/col/s/bi;->a:Landroid/content/Context;

    invoke-direct {v1, v2, p1}, Lcom/amap/api/col/s/l;-><init>(Landroid/content/Context;Lcom/amap/api/services/cloud/CloudSearch$Query;)V

    .line 93
    invoke-virtual {v1}, Lcom/amap/api/col/s/l;->c()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/cloud/CloudResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 94
    :try_start_1
    invoke-direct {p0, v1, p1}, Lcom/amap/api/col/s/bi;->a(Lcom/amap/api/services/cloud/CloudResult;Lcom/amap/api/services/cloud/CloudSearch$Query;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_0

    .line 96
    :cond_1
    :try_start_2
    invoke-virtual {p1}, Lcom/amap/api/services/cloud/CloudSearch$Query;->getPageNum()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/amap/api/col/s/bi;->a(I)Lcom/amap/api/services/cloud/CloudResult;

    move-result-object v0

    if-nez v0, :cond_3

    .line 98
    new-instance v1, Lcom/amap/api/col/s/l;

    iget-object v2, p0, Lcom/amap/api/col/s/bi;->a:Landroid/content/Context;

    invoke-direct {v1, v2, p1}, Lcom/amap/api/col/s/l;-><init>(Landroid/content/Context;Lcom/amap/api/services/cloud/CloudSearch$Query;)V

    .line 99
    invoke-virtual {v1}, Lcom/amap/api/col/s/l;->c()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/services/cloud/CloudResult;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 100
    :try_start_3
    iget-object v0, p0, Lcom/amap/api/col/s/bi;->e:Ljava/util/HashMap;

    invoke-virtual {p1}, Lcom/amap/api/services/cloud/CloudSearch$Query;->getPageNum()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    .line 81
    :cond_2
    :try_start_4
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    const-string v1, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    invoke-direct {p1, v1}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p1

    :goto_0
    const-string v1, "CloudSearch"

    const-string v2, "searchCloud"

    .line 104
    invoke-static {p1, v1, v2}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    instance-of v1, p1, Lcom/amap/api/services/core/AMapException;

    if-nez v1, :cond_4

    .line 108
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    move-object v1, v0

    :goto_1
    return-object v1

    .line 106
    :cond_4
    check-cast p1, Lcom/amap/api/services/core/AMapException;

    throw p1
.end method

.method static synthetic a(Lcom/amap/api/col/s/bi;)Lcom/amap/api/services/cloud/CloudSearch$OnCloudSearchListener;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/amap/api/col/s/bi;->b:Lcom/amap/api/services/cloud/CloudSearch$OnCloudSearchListener;

    return-object p0
.end method

.method private a(Lcom/amap/api/services/cloud/CloudResult;Lcom/amap/api/services/cloud/CloudSearch$Query;)V
    .locals 2

    .line 217
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/s/bi;->e:Ljava/util/HashMap;

    .line 218
    iget v1, p0, Lcom/amap/api/col/s/bi;->d:I

    if-lez v1, :cond_0

    .line 219
    invoke-virtual {p2}, Lcom/amap/api/services/cloud/CloudSearch$Query;->getPageNum()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/s/bi;)Landroid/os/Handler;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/amap/api/col/s/bi;->f:Landroid/os/Handler;

    return-object p0
.end method

.method private b(I)Z
    .locals 1

    .line 230
    iget v0, p0, Lcom/amap/api/col/s/bi;->d:I

    if-gt p1, v0, :cond_0

    if-lez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private static b(Lcom/amap/api/services/cloud/CloudSearch$Query;)Z
    .locals 8

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 237
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/services/cloud/CloudSearch$Query;->getTableID()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/s/n;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    invoke-virtual {p0}, Lcom/amap/api/services/cloud/CloudSearch$Query;->getBound()Lcom/amap/api/services/cloud/CloudSearch$SearchBound;

    move-result-object v1

    if-nez v1, :cond_1

    goto/16 :goto_2

    .line 240
    :cond_1
    invoke-virtual {p0}, Lcom/amap/api/services/cloud/CloudSearch$Query;->getBound()Lcom/amap/api/services/cloud/CloudSearch$SearchBound;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/amap/api/services/cloud/CloudSearch$Query;->getBound()Lcom/amap/api/services/cloud/CloudSearch$SearchBound;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/cloud/CloudSearch$SearchBound;->getShape()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Bound"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 241
    invoke-virtual {p0}, Lcom/amap/api/services/cloud/CloudSearch$Query;->getBound()Lcom/amap/api/services/cloud/CloudSearch$SearchBound;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/cloud/CloudSearch$SearchBound;->getCenter()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    if-nez v1, :cond_2

    return v0

    .line 245
    :cond_2
    invoke-virtual {p0}, Lcom/amap/api/services/cloud/CloudSearch$Query;->getBound()Lcom/amap/api/services/cloud/CloudSearch$SearchBound;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {p0}, Lcom/amap/api/services/cloud/CloudSearch$Query;->getBound()Lcom/amap/api/services/cloud/CloudSearch$SearchBound;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/cloud/CloudSearch$SearchBound;->getShape()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Rectangle"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 246
    invoke-virtual {p0}, Lcom/amap/api/services/cloud/CloudSearch$Query;->getBound()Lcom/amap/api/services/cloud/CloudSearch$SearchBound;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/cloud/CloudSearch$SearchBound;->getLowerLeft()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    .line 247
    invoke-virtual {p0}, Lcom/amap/api/services/cloud/CloudSearch$Query;->getBound()Lcom/amap/api/services/cloud/CloudSearch$SearchBound;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/services/cloud/CloudSearch$SearchBound;->getUpperRight()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v2

    if-eqz v1, :cond_4

    if-nez v2, :cond_3

    goto :goto_0

    .line 251
    :cond_3
    invoke-virtual {v1}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v3

    invoke-virtual {v2}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v5

    cmpl-double v7, v3, v5

    if-gez v7, :cond_4

    .line 252
    invoke-virtual {v1}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v3

    invoke-virtual {v2}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v1

    cmpl-double v5, v3, v1

    if-ltz v5, :cond_5

    :cond_4
    :goto_0
    return v0

    .line 257
    :cond_5
    invoke-virtual {p0}, Lcom/amap/api/services/cloud/CloudSearch$Query;->getBound()Lcom/amap/api/services/cloud/CloudSearch$SearchBound;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {p0}, Lcom/amap/api/services/cloud/CloudSearch$Query;->getBound()Lcom/amap/api/services/cloud/CloudSearch$SearchBound;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/services/cloud/CloudSearch$SearchBound;->getShape()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Polygon"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 258
    invoke-virtual {p0}, Lcom/amap/api/services/cloud/CloudSearch$Query;->getBound()Lcom/amap/api/services/cloud/CloudSearch$SearchBound;

    move-result-object p0

    invoke-virtual {p0}, Lcom/amap/api/services/cloud/CloudSearch$SearchBound;->getPolyGonList()Ljava/util/List;

    move-result-object p0

    const/4 v1, 0x0

    .line 259
    :goto_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_7

    .line 260
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_6

    return v0

    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_7
    const/4 p0, 0x1

    return p0

    :cond_8
    :goto_2
    return v0
.end method


# virtual methods
.method public final searchCloudAsyn(Lcom/amap/api/services/cloud/CloudSearch$Query;)V
    .locals 2

    .line 122
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/s/ax;->a()Lcom/amap/api/col/s/ax;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/s/bi$1;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/s/bi$1;-><init>(Lcom/amap/api/col/s/bi;Lcom/amap/api/services/cloud/CloudSearch$Query;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/s/ax;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 143
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final searchCloudDetailAsyn(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 181
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/s/ax;->a()Lcom/amap/api/col/s/ax;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/s/bi$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/amap/api/col/s/bi$2;-><init>(Lcom/amap/api/col/s/bi;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/s/ax;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 202
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setOnCloudSearchListener(Lcom/amap/api/services/cloud/CloudSearch$OnCloudSearchListener;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/amap/api/col/s/bi;->b:Lcom/amap/api/services/cloud/CloudSearch$OnCloudSearchListener;

    return-void
.end method
