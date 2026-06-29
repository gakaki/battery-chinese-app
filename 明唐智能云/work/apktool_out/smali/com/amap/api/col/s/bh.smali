.class public final Lcom/amap/api/col/s/bh;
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

    iput-object v0, p0, Lcom/amap/api/col/s/bh;->e:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 47
    invoke-static {v0}, Lcom/amap/api/col/s/m;->a(Z)Lcom/amap/api/col/s/ch;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/amap/api/col/s/cf;->a(Landroid/content/Context;Lcom/amap/api/col/s/ch;)Lcom/amap/api/col/s/cg;

    move-result-object v0

    .line 48
    iget-object v1, v0, Lcom/amap/api/col/s/cg;->a:Lcom/amap/api/col/s/cf$c;

    sget-object v2, Lcom/amap/api/col/s/cf$c;->a:Lcom/amap/api/col/s/cf$c;

    if-ne v1, v2, :cond_0

    .line 52
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/s/bh;->a:Landroid/content/Context;

    .line 53
    iput-object p2, p0, Lcom/amap/api/col/s/bh;->c:Lcom/amap/api/services/busline/BusStationQuery;

    .line 54
    invoke-static {}, Lcom/amap/api/col/s/y;->a()Lcom/amap/api/col/s/y;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/s/bh;->g:Landroid/os/Handler;

    return-void

    .line 49
    :cond_0
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    iget-object p2, v0, Lcom/amap/api/col/s/cg;->b:Ljava/lang/String;

    const/4 v1, 0x1

    iget-object v2, v0, Lcom/amap/api/col/s/cg;->b:Ljava/lang/String;

    iget-object v0, v0, Lcom/amap/api/col/s/cg;->a:Lcom/amap/api/col/s/cf$c;

    invoke-virtual {v0}, Lcom/amap/api/col/s/cf$c;->a()I

    move-result v0

    invoke-direct {p1, p2, v1, v2, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    throw p1
.end method

.method static synthetic a(Lcom/amap/api/col/s/bh;)Lcom/amap/api/services/busline/BusStationSearch$OnBusStationSearchListener;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/amap/api/col/s/bh;->b:Lcom/amap/api/services/busline/BusStationSearch$OnBusStationSearchListener;

    return-object p0
.end method

.method private a(Lcom/amap/api/services/busline/BusStationResult;)V
    .locals 3

    .line 104
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/s/bh;->e:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 105
    :goto_0
    iget v1, p0, Lcom/amap/api/col/s/bh;->f:I

    if-gt v0, v1, :cond_0

    .line 106
    iget-object v1, p0, Lcom/amap/api/col/s/bh;->e:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    if-lez v1, :cond_1

    .line 109
    iget-object v0, p0, Lcom/amap/api/col/s/bh;->e:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/amap/api/col/s/bh;->c:Lcom/amap/api/services/busline/BusStationQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/busline/BusStationQuery;->getPageNumber()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method private a()Z
    .locals 2

    .line 185
    iget-object v0, p0, Lcom/amap/api/col/s/bh;->c:Lcom/amap/api/services/busline/BusStationQuery;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 188
    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/services/busline/BusStationQuery;->getQueryString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/s/n;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    return v1
.end method

.method private a(I)Z
    .locals 1

    .line 113
    iget v0, p0, Lcom/amap/api/col/s/bh;->f:I

    if-gt p1, v0, :cond_0

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic b(Lcom/amap/api/col/s/bh;)Landroid/os/Handler;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/amap/api/col/s/bh;->g:Landroid/os/Handler;

    return-object p0
.end method

.method private b(I)Lcom/amap/api/services/busline/BusStationResult;
    .locals 1

    .line 117
    invoke-direct {p0, p1}, Lcom/amap/api/col/s/bh;->a(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 120
    iget-object v0, p0, Lcom/amap/api/col/s/bh;->e:Ljava/util/ArrayList;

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

    .line 181
    iget-object v0, p0, Lcom/amap/api/col/s/bh;->c:Lcom/amap/api/services/busline/BusStationQuery;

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

    .line 69
    :try_start_0
    iget-object v2, p0, Lcom/amap/api/col/s/bh;->a:Landroid/content/Context;

    invoke-static {v2}, Lcom/amap/api/col/s/w;->a(Landroid/content/Context;)Lcom/amap/api/col/s/w;

    .line 70
    invoke-direct {p0}, Lcom/amap/api/col/s/bh;->a()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 73
    iget-object v2, p0, Lcom/amap/api/col/s/bh;->c:Lcom/amap/api/services/busline/BusStationQuery;

    iget-object v3, p0, Lcom/amap/api/col/s/bh;->d:Lcom/amap/api/services/busline/BusStationQuery;

    invoke-virtual {v2, v3}, Lcom/amap/api/services/busline/BusStationQuery;->weakEquals(Lcom/amap/api/services/busline/BusStationQuery;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 74
    iget-object v2, p0, Lcom/amap/api/col/s/bh;->c:Lcom/amap/api/services/busline/BusStationQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/busline/BusStationQuery;->clone()Lcom/amap/api/services/busline/BusStationQuery;

    move-result-object v2

    iput-object v2, p0, Lcom/amap/api/col/s/bh;->d:Lcom/amap/api/services/busline/BusStationQuery;

    const/4 v2, 0x0

    .line 75
    iput v2, p0, Lcom/amap/api/col/s/bh;->f:I

    .line 76
    iget-object v2, p0, Lcom/amap/api/col/s/bh;->e:Ljava/util/ArrayList;

    if-eqz v2, :cond_0

    .line 77
    iget-object v2, p0, Lcom/amap/api/col/s/bh;->e:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 80
    :cond_0
    iget v2, p0, Lcom/amap/api/col/s/bh;->f:I

    if-nez v2, :cond_1

    .line 81
    new-instance v2, Lcom/amap/api/col/s/i;

    iget-object v3, p0, Lcom/amap/api/col/s/bh;->a:Landroid/content/Context;

    iget-object v4, p0, Lcom/amap/api/col/s/bh;->c:Lcom/amap/api/services/busline/BusStationQuery;

    invoke-direct {v2, v3, v4}, Lcom/amap/api/col/s/i;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    .line 82
    invoke-virtual {v2}, Lcom/amap/api/col/s/i;->c()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/services/busline/BusStationResult;

    .line 83
    invoke-virtual {v2}, Lcom/amap/api/services/busline/BusStationResult;->getPageCount()I

    move-result v3

    iput v3, p0, Lcom/amap/api/col/s/bh;->f:I

    .line 84
    invoke-direct {p0, v2}, Lcom/amap/api/col/s/bh;->a(Lcom/amap/api/services/busline/BusStationResult;)V

    goto :goto_0

    .line 86
    :cond_1
    iget-object v2, p0, Lcom/amap/api/col/s/bh;->c:Lcom/amap/api/services/busline/BusStationQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/busline/BusStationQuery;->getPageNumber()I

    move-result v2

    invoke-direct {p0, v2}, Lcom/amap/api/col/s/bh;->b(I)Lcom/amap/api/services/busline/BusStationResult;

    move-result-object v2

    if-nez v2, :cond_2

    .line 88
    new-instance v2, Lcom/amap/api/col/s/i;

    iget-object v3, p0, Lcom/amap/api/col/s/bh;->a:Landroid/content/Context;

    iget-object v4, p0, Lcom/amap/api/col/s/bh;->c:Lcom/amap/api/services/busline/BusStationQuery;

    invoke-direct {v2, v3, v4}, Lcom/amap/api/col/s/i;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    .line 89
    invoke-virtual {v2}, Lcom/amap/api/col/s/i;->c()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/services/busline/BusStationResult;

    .line 90
    iget-object v3, p0, Lcom/amap/api/col/s/bh;->e:Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/amap/api/col/s/bh;->c:Lcom/amap/api/services/busline/BusStationQuery;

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
    invoke-static {v2, v1, v0}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0

    :catch_0
    move-exception v2

    .line 95
    invoke-static {v2, v1, v0}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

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
    invoke-static {}, Lcom/amap/api/col/s/ax;->a()Lcom/amap/api/col/s/ax;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/s/bh$1;

    invoke-direct {v1, p0}, Lcom/amap/api/col/s/bh$1;-><init>(Lcom/amap/api/col/s/bh;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/s/ax;->a(Ljava/lang/Runnable;)V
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

    .line 130
    iput-object p1, p0, Lcom/amap/api/col/s/bh;->b:Lcom/amap/api/services/busline/BusStationSearch$OnBusStationSearchListener;

    return-void
.end method

.method public final setQuery(Lcom/amap/api/services/busline/BusStationQuery;)V
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/amap/api/col/s/bh;->c:Lcom/amap/api/services/busline/BusStationQuery;

    invoke-virtual {p1, v0}, Lcom/amap/api/services/busline/BusStationQuery;->weakEquals(Lcom/amap/api/services/busline/BusStationQuery;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 171
    iput-object p1, p0, Lcom/amap/api/col/s/bh;->c:Lcom/amap/api/services/busline/BusStationQuery;

    :cond_0
    return-void
.end method
