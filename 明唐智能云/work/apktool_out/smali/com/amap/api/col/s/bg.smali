.class public final Lcom/amap/api/col/s/bg;
.super Ljava/lang/Object;
.source "BusLineSearchCore.java"

# interfaces
.implements Lcom/amap/api/services/interfaces/IBusLineSearch;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/amap/api/services/busline/BusLineSearch$OnBusLineSearchListener;

.field private c:Lcom/amap/api/services/busline/BusLineQuery;

.field private d:Lcom/amap/api/services/busline/BusLineQuery;

.field private e:I

.field private f:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/services/busline/BusLineResult;",
            ">;"
        }
    .end annotation
.end field

.field private g:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/services/busline/BusLineQuery;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/s/bg;->f:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lcom/amap/api/col/s/bg;->g:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 48
    invoke-static {v0}, Lcom/amap/api/col/s/m;->a(Z)Lcom/amap/api/col/s/ch;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/amap/api/col/s/cf;->a(Landroid/content/Context;Lcom/amap/api/col/s/ch;)Lcom/amap/api/col/s/cg;

    move-result-object v0

    .line 49
    iget-object v1, v0, Lcom/amap/api/col/s/cg;->a:Lcom/amap/api/col/s/cf$c;

    sget-object v2, Lcom/amap/api/col/s/cf$c;->a:Lcom/amap/api/col/s/cf$c;

    if-ne v1, v2, :cond_1

    .line 53
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/s/bg;->a:Landroid/content/Context;

    .line 54
    iput-object p2, p0, Lcom/amap/api/col/s/bg;->c:Lcom/amap/api/services/busline/BusLineQuery;

    if-eqz p2, :cond_0

    .line 57
    invoke-virtual {p2}, Lcom/amap/api/services/busline/BusLineQuery;->clone()Lcom/amap/api/services/busline/BusLineQuery;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/s/bg;->d:Lcom/amap/api/services/busline/BusLineQuery;

    .line 58
    :cond_0
    invoke-static {}, Lcom/amap/api/col/s/y;->a()Lcom/amap/api/col/s/y;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/s/bg;->g:Landroid/os/Handler;

    return-void

    .line 50
    :cond_1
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

.method static synthetic a(Lcom/amap/api/col/s/bg;)Lcom/amap/api/services/busline/BusLineSearch$OnBusLineSearchListener;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/amap/api/col/s/bg;->b:Lcom/amap/api/services/busline/BusLineSearch$OnBusLineSearchListener;

    return-object p0
.end method

.method private a(Lcom/amap/api/services/busline/BusLineResult;)V
    .locals 3

    .line 106
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/s/bg;->f:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 107
    :goto_0
    iget v1, p0, Lcom/amap/api/col/s/bg;->e:I

    if-ge v0, v1, :cond_0

    .line 108
    iget-object v1, p0, Lcom/amap/api/col/s/bg;->f:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    if-ltz v1, :cond_1

    .line 110
    iget-object v0, p0, Lcom/amap/api/col/s/bg;->c:Lcom/amap/api/services/busline/BusLineQuery;

    invoke-virtual {v0}, Lcom/amap/api/services/busline/BusLineQuery;->getPageNumber()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/amap/api/col/s/bg;->a(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 111
    iget-object v0, p0, Lcom/amap/api/col/s/bg;->f:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/amap/api/col/s/bg;->c:Lcom/amap/api/services/busline/BusLineQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/busline/BusLineQuery;->getPageNumber()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method private a()Z
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/amap/api/col/s/bg;->c:Lcom/amap/api/services/busline/BusLineQuery;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 191
    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/services/busline/BusLineQuery;->getQueryString()Ljava/lang/String;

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

    .line 115
    iget v0, p0, Lcom/amap/api/col/s/bg;->e:I

    if-ge p1, v0, :cond_0

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic b(Lcom/amap/api/col/s/bg;)Landroid/os/Handler;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/amap/api/col/s/bg;->g:Landroid/os/Handler;

    return-object p0
.end method

.method private b(I)Lcom/amap/api/services/busline/BusLineResult;
    .locals 1

    .line 119
    invoke-direct {p0, p1}, Lcom/amap/api/col/s/bg;->a(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 122
    iget-object v0, p0, Lcom/amap/api/col/s/bg;->f:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/busline/BusLineResult;

    return-object p1

    .line 120
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "page out of range"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final getQuery()Lcom/amap/api/services/busline/BusLineQuery;
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/amap/api/col/s/bg;->c:Lcom/amap/api/services/busline/BusLineQuery;

    return-object v0
.end method

.method public final searchBusLine()Lcom/amap/api/services/busline/BusLineResult;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 74
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/s/bg;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/s/w;->a(Landroid/content/Context;)Lcom/amap/api/col/s/w;

    .line 76
    iget-object v0, p0, Lcom/amap/api/col/s/bg;->d:Lcom/amap/api/services/busline/BusLineQuery;

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/amap/api/col/s/bg;->a()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 79
    iget-object v0, p0, Lcom/amap/api/col/s/bg;->c:Lcom/amap/api/services/busline/BusLineQuery;

    iget-object v1, p0, Lcom/amap/api/col/s/bg;->d:Lcom/amap/api/services/busline/BusLineQuery;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/busline/BusLineQuery;->weakEquals(Lcom/amap/api/services/busline/BusLineQuery;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 80
    iget-object v0, p0, Lcom/amap/api/col/s/bg;->c:Lcom/amap/api/services/busline/BusLineQuery;

    invoke-virtual {v0}, Lcom/amap/api/services/busline/BusLineQuery;->clone()Lcom/amap/api/services/busline/BusLineQuery;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/s/bg;->d:Lcom/amap/api/services/busline/BusLineQuery;

    const/4 v0, 0x0

    .line 81
    iput v0, p0, Lcom/amap/api/col/s/bg;->e:I

    .line 82
    iget-object v0, p0, Lcom/amap/api/col/s/bg;->f:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 83
    iget-object v0, p0, Lcom/amap/api/col/s/bg;->f:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 86
    :cond_0
    iget v0, p0, Lcom/amap/api/col/s/bg;->e:I

    if-nez v0, :cond_1

    .line 87
    new-instance v0, Lcom/amap/api/col/s/i;

    iget-object v1, p0, Lcom/amap/api/col/s/bg;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/amap/api/col/s/bg;->c:Lcom/amap/api/services/busline/BusLineQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/busline/BusLineQuery;->clone()Lcom/amap/api/services/busline/BusLineQuery;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/amap/api/col/s/i;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    .line 88
    invoke-virtual {v0}, Lcom/amap/api/col/s/i;->c()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/busline/BusLineResult;

    .line 89
    invoke-direct {p0, v0}, Lcom/amap/api/col/s/bg;->a(Lcom/amap/api/services/busline/BusLineResult;)V

    goto :goto_0

    .line 91
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/s/bg;->c:Lcom/amap/api/services/busline/BusLineQuery;

    invoke-virtual {v0}, Lcom/amap/api/services/busline/BusLineQuery;->getPageNumber()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/amap/api/col/s/bg;->b(I)Lcom/amap/api/services/busline/BusLineResult;

    move-result-object v0

    if-nez v0, :cond_2

    .line 93
    new-instance v0, Lcom/amap/api/col/s/i;

    iget-object v1, p0, Lcom/amap/api/col/s/bg;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/amap/api/col/s/bg;->c:Lcom/amap/api/services/busline/BusLineQuery;

    invoke-direct {v0, v1, v2}, Lcom/amap/api/col/s/i;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    .line 94
    invoke-virtual {v0}, Lcom/amap/api/col/s/i;->c()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/busline/BusLineResult;

    .line 95
    iget-object v1, p0, Lcom/amap/api/col/s/bg;->f:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/amap/api/col/s/bg;->c:Lcom/amap/api/services/busline/BusLineQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/busline/BusLineQuery;->getPageNumber()I

    move-result v2

    invoke-virtual {v1, v2, v0}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_2
    :goto_0
    return-object v0

    .line 77
    :cond_3
    new-instance v0, Lcom/amap/api/services/core/AMapException;

    const-string v1, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    invoke-direct {v0, v1}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    const-string v1, "BusLineSearch"

    const-string v2, "searchBusLine"

    .line 100
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    new-instance v1, Lcom/amap/api/services/core/AMapException;

    invoke-virtual {v0}, Lcom/amap/api/services/core/AMapException;->getErrorMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final searchBusLineAsyn()V
    .locals 2

    .line 142
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/s/ax;->a()Lcom/amap/api/col/s/ax;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/s/bg$1;

    invoke-direct {v1, p0}, Lcom/amap/api/col/s/bg$1;-><init>(Lcom/amap/api/col/s/bg;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/s/ax;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 162
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setOnBusLineSearchListener(Lcom/amap/api/services/busline/BusLineSearch$OnBusLineSearchListener;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/amap/api/col/s/bg;->b:Lcom/amap/api/services/busline/BusLineSearch$OnBusLineSearchListener;

    return-void
.end method

.method public final setQuery(Lcom/amap/api/services/busline/BusLineQuery;)V
    .locals 1

    .line 172
    iget-object v0, p0, Lcom/amap/api/col/s/bg;->c:Lcom/amap/api/services/busline/BusLineQuery;

    invoke-virtual {v0, p1}, Lcom/amap/api/services/busline/BusLineQuery;->weakEquals(Lcom/amap/api/services/busline/BusLineQuery;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 173
    iput-object p1, p0, Lcom/amap/api/col/s/bg;->c:Lcom/amap/api/services/busline/BusLineQuery;

    .line 174
    invoke-virtual {p1}, Lcom/amap/api/services/busline/BusLineQuery;->clone()Lcom/amap/api/services/busline/BusLineQuery;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/s/bg;->d:Lcom/amap/api/services/busline/BusLineQuery;

    :cond_0
    return-void
.end method
