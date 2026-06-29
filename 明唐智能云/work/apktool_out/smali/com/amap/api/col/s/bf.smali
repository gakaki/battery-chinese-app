.class public final Lcom/amap/api/col/s/bf;
.super Ljava/lang/Object;
.source "AutoTSearchCore.java"

# interfaces
.implements Lcom/amap/api/services/interfaces/IAutoTSearch;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/os/Handler;

.field private c:Lcom/amap/api/services/auto/AutoTSearch$Query;

.field private d:Lcom/amap/api/services/auto/AutoTSearch$OnChargeStationListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput-object v0, p0, Lcom/amap/api/col/s/bf;->b:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 33
    invoke-static {v0}, Lcom/amap/api/col/s/m;->a(Z)Lcom/amap/api/col/s/ch;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/amap/api/col/s/cf;->a(Landroid/content/Context;Lcom/amap/api/col/s/ch;)Lcom/amap/api/col/s/cg;

    move-result-object v0

    .line 34
    iget-object v1, v0, Lcom/amap/api/col/s/cg;->a:Lcom/amap/api/col/s/cf$c;

    sget-object v2, Lcom/amap/api/col/s/cf$c;->a:Lcom/amap/api/col/s/cf$c;

    if-ne v1, v2, :cond_0

    .line 38
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/s/bf;->a:Landroid/content/Context;

    .line 39
    invoke-static {}, Lcom/amap/api/col/s/y;->a()Lcom/amap/api/col/s/y;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/s/bf;->b:Landroid/os/Handler;

    return-void

    .line 35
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

.method static synthetic a(Lcom/amap/api/col/s/bf;)Landroid/os/Handler;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/amap/api/col/s/bf;->b:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic b(Lcom/amap/api/col/s/bf;)Lcom/amap/api/services/auto/AutoTSearch$OnChargeStationListener;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/amap/api/col/s/bf;->d:Lcom/amap/api/services/auto/AutoTSearch$OnChargeStationListener;

    return-object p0
.end method


# virtual methods
.method public final searchChargeStation()Lcom/amap/api/services/auto/AutoTChargeStationResult;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 55
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/s/bf;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/s/w;->a(Landroid/content/Context;)Lcom/amap/api/col/s/w;

    .line 56
    iget-object v0, p0, Lcom/amap/api/col/s/bf;->c:Lcom/amap/api/services/auto/AutoTSearch$Query;

    if-eqz v0, :cond_0

    .line 60
    new-instance v0, Lcom/amap/api/col/s/b;

    iget-object v1, p0, Lcom/amap/api/col/s/bf;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/amap/api/col/s/bf;->c:Lcom/amap/api/services/auto/AutoTSearch$Query;

    invoke-virtual {v2}, Lcom/amap/api/services/auto/AutoTSearch$Query;->clone()Lcom/amap/api/services/auto/AutoTSearch$Query;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/amap/api/col/s/b;-><init>(Landroid/content/Context;Lcom/amap/api/services/auto/AutoTSearch$Query;)V

    .line 61
    invoke-virtual {v0}, Lcom/amap/api/col/s/b;->c()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/auto/AutoTChargeStationResult;

    return-object v0

    .line 57
    :cond_0
    new-instance v0, Lcom/amap/api/services/core/AMapException;

    const-string v1, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    invoke-direct {v0, v1}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    .line 63
    new-instance v1, Lcom/amap/api/services/core/AMapException;

    invoke-virtual {v0}, Lcom/amap/api/services/core/AMapException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final searchChargeStationAsync()V
    .locals 2

    .line 70
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/s/ax;->a()Lcom/amap/api/col/s/ax;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/s/bf$1;

    invoke-direct {v1, p0}, Lcom/amap/api/col/s/bf$1;-><init>(Lcom/amap/api/col/s/bf;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/s/ax;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 95
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public final setChargeStationListener(Lcom/amap/api/services/auto/AutoTSearch$OnChargeStationListener;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/amap/api/col/s/bf;->d:Lcom/amap/api/services/auto/AutoTSearch$OnChargeStationListener;

    return-void
.end method

.method public final setQuery(Lcom/amap/api/services/auto/AutoTSearch$Query;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/amap/api/col/s/bf;->c:Lcom/amap/api/services/auto/AutoTSearch$Query;

    return-void
.end method
