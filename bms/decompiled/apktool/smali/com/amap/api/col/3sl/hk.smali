.class public final Lcom/amap/api/col/3sl/hk;
.super Ljava/lang/Object;
.source "BusStationSearchCore.java"

# interfaces
.implements Lcom/amap/api/services/interfaces/IBusStationSearch;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/amap/api/services/busline/BusStationSearch$OnBusStationSearchListener;

.field private c:Lcom/amap/api/services/busline/BusStationQuery;

.field private d:Lcom/amap/api/services/busline/BusStationQuery;

.field private e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/services/busline/BusStationResult;",
            ">;"
        }
    .end annotation
.end field

.field private f:I

.field private g:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/services/busline/BusStationQuery;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/hk;->e:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 47
    invoke-static {v0}, Lcom/amap/api/col/3sl/fp;->a(Z)Lcom/amap/api/col/3sl/it;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/iq;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/ir;

    move-result-object v0

    .line 48
    iget-object v1, v0, Lcom/amap/api/col/3sl/ir;->a:Lcom/amap/api/col/3sl/iq$c;

    sget-object v2, Lcom/amap/api/col/3sl/iq$c;->a:Lcom/amap/api/col/3sl/iq$c;

    if-ne v1, v2, :cond_0

    .line 52
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/hk;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/amap/api/col/3sl/hk;->c:Lcom/amap/api/services/busline/BusStationQuery;

    .line 54
    invoke-static {}, Lcom/amap/api/col/3sl/gb;->a()Lcom/amap/api/col/3sl/gb;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/hk;->g:Landroid/os/Handler;

    return-void

    .line 49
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

.method static synthetic a(Lcom/amap/api/col/3sl/hk;)Lcom/amap/api/services/busline/BusStationSearch$OnBusStationSearchListener;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/amap/api/col/3sl/hk;->b:Lcom/amap/api/services/busline/BusStationSearch$OnBusStationSearchListener;

    return-object p0
.end method

.method private a(Lcom/amap/api/services/busline/BusStationResult;)V
    .locals 3

    .line 104
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/hk;->e:Ljava/util/ArrayList;

    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Lcom/amap/api/col/3sl/hk;->f:I

    if-gt v0, v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/col/3sl/hk;->e:Ljava/util/ArrayList;

    const/4 v2, 0x0

    .line 106
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    if-lez v1, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/hk;->e:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/amap/api/col/3sl/hk;->c:Lcom/amap/api/services/busline/BusStationQuery;

    .line 109
    invoke-virtual {v1}, Lcom/amap/api/services/busline/BusStationQuery;->getPageNumber()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method private a()Z
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/hk;->c:Lcom/amap/api/services/busline/BusStationQuery;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 188
    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/services/busline/BusStationQuery;->getQueryString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    return v1
.end method

.method private a(I)Z
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/hk;->f:I

    if-gt p1, v0, :cond_0

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/hk;)Landroid/os/Handler;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/amap/api/col/3sl/hk;->g:Landroid/os/Handler;

    return-object p0
.end method

.method private b(I)Lcom/amap/api/services/busline/BusStationResult;
    .locals 1

    .line 117
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/hk;->a(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/hk;->e:Ljava/util/ArrayList;

    .line 120
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/busline/BusStationResult;

    return-object p1

    .line 118
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "page out of range"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final getQuery()Lcom/amap/api/services/busline/BusStationQuery;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/hk;->c:Lcom/amap/api/services/busline/BusStationQuery;

    return-object v0
.end method

.method public final searchBusStation()Lcom/amap/api/services/busline/BusStationResult;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    const-string v0, "searchBusStation"

    const-string v1, "BusStationSearch"

    :try_start_0
    iget-object v2, p0, Lcom/amap/api/col/3sl/hk;->a:Landroid/content/Context;

    .line 69
    invoke-static {v2}, Lcom/amap/api/col/3sl/fz;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/fz;

    .line 70
    invoke-direct {p0}, Lcom/amap/api/col/3sl/hk;->a()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/amap/api/col/3sl/hk;->c:Lcom/amap/api/services/busline/BusStationQuery;

    iget-object v3, p0, Lcom/amap/api/col/3sl/hk;->d:Lcom/amap/api/services/busline/BusStationQuery;

    .line 73
    invoke-virtual {v2, v3}, Lcom/amap/api/services/busline/BusStationQuery;->weakEquals(Lcom/amap/api/services/busline/BusStationQuery;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/amap/api/col/3sl/hk;->c:Lcom/amap/api/services/busline/BusStationQuery;

    .line 74
    invoke-virtual {v2}, Lcom/amap/api/services/busline/BusStationQuery;->clone()Lcom/amap/api/services/busline/BusStationQuery;

    move-result-object v2

    iput-object v2, p0, Lcom/amap/api/col/3sl/hk;->d:Lcom/amap/api/services/busline/BusStationQuery;

    const/4 v2, 0x0

    iput v2, p0, Lcom/amap/api/col/3sl/hk;->f:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/hk;->e:Ljava/util/ArrayList;

    if-eqz v2, :cond_0

    .line 77
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    :cond_0
    iget v2, p0, Lcom/amap/api/col/3sl/hk;->f:I

    if-nez v2, :cond_1

    .line 81
    new-instance v2, Lcom/amap/api/col/3sl/fl;

    iget-object v3, p0, Lcom/amap/api/col/3sl/hk;->a:Landroid/content/Context;

    iget-object v4, p0, Lcom/amap/api/col/3sl/hk;->c:Lcom/amap/api/services/busline/BusStationQuery;

    invoke-direct {v2, v3, v4}, Lcom/amap/api/col/3sl/fl;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    .line 82
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/fl;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/services/busline/BusStationResult;

    .line 83
    invoke-virtual {v2}, Lcom/amap/api/services/busline/BusStationResult;->getPageCount()I

    move-result v3

    iput v3, p0, Lcom/amap/api/col/3sl/hk;->f:I

    .line 84
    invoke-direct {p0, v2}, Lcom/amap/api/col/3sl/hk;->a(Lcom/amap/api/services/busline/BusStationResult;)V

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/amap/api/col/3sl/hk;->c:Lcom/amap/api/services/busline/BusStationQuery;

    .line 86
    invoke-virtual {v2}, Lcom/amap/api/services/busline/BusStationQuery;->getPageNumber()I

    move-result v2

    invoke-direct {p0, v2}, Lcom/amap/api/col/3sl/hk;->b(I)Lcom/amap/api/services/busline/BusStationResult;

    move-result-object v2

    if-nez v2, :cond_2

    .line 88
    new-instance v2, Lcom/amap/api/col/3sl/fl;

    iget-object v3, p0, Lcom/amap/api/col/3sl/hk;->a:Landroid/content/Context;

    iget-object v4, p0, Lcom/amap/api/col/3sl/hk;->c:Lcom/amap/api/services/busline/BusStationQuery;

    invoke-direct {v2, v3, v4}, Lcom/amap/api/col/3sl/fl;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    .line 89
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/fl;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/services/busline/BusStationResult;

    iget-object v3, p0, Lcom/amap/api/col/3sl/hk;->e:Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/amap/api/col/3sl/hk;->c:Lcom/amap/api/services/busline/BusStationQuery;

    .line 90
    invoke-virtual {v4}, Lcom/amap/api/services/busline/BusStationQuery;->getPageNumber()I

    move-result v4

    invoke-virtual {v3, v4, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_2
    :goto_0
    return-object v2

    .line 71
    :cond_3
    new-instance v2, Lcom/amap/api/services/core/AMapException;

    const-string v3, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    invoke-direct {v2, v3}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v2

    .line 98
    invoke-static {v2, v1, v0}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0

    :catch_0
    move-exception v2

    .line 95
    invoke-static {v2, v1, v0}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    new-instance v0, Lcom/amap/api/services/core/AMapException;

    invoke-virtual {v2}, Lcom/amap/api/services/core/AMapException;->getErrorMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final searchBusStationAsyn()V
    .locals 2

    .line 140
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/ha;->a()Lcom/amap/api/col/3sl/ha;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3sl/hk$1;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/hk$1;-><init>(Lcom/amap/api/col/3sl/hk;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ha;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 160
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setOnBusStationSearchListener(Lcom/amap/api/services/busline/BusStationSearch$OnBusStationSearchListener;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hk;->b:Lcom/amap/api/services/busline/BusStationSearch$OnBusStationSearchListener;

    return-void
.end method

.method public final setQuery(Lcom/amap/api/services/busline/BusStationQuery;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/hk;->c:Lcom/amap/api/services/busline/BusStationQuery;

    .line 170
    invoke-virtual {p1, v0}, Lcom/amap/api/services/busline/BusStationQuery;->weakEquals(Lcom/amap/api/services/busline/BusStationQuery;)Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/amap/api/col/3sl/hk;->c:Lcom/amap/api/services/busline/BusStationQuery;

    :cond_0
    return-void
.end method
