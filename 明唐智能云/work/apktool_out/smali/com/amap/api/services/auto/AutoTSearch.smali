.class public Lcom/amap/api/services/auto/AutoTSearch;
.super Ljava/lang/Object;
.source "AutoTSearch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/services/auto/AutoTSearch$OnChargeStationListener;,
        Lcom/amap/api/services/auto/AutoTSearch$Query;,
        Lcom/amap/api/services/auto/AutoTSearch$FilterBox;
    }
.end annotation


# instance fields
.field private a:Lcom/amap/api/services/interfaces/IAutoTSearch;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch;->a:Lcom/amap/api/services/interfaces/IAutoTSearch;

    if-nez v0, :cond_1

    .line 26
    :try_start_0
    new-instance v0, Lcom/amap/api/col/s/bf;

    invoke-direct {v0, p1}, Lcom/amap/api/col/s/bf;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch;->a:Lcom/amap/api/services/interfaces/IAutoTSearch;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 28
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 29
    instance-of v0, p1, Lcom/amap/api/services/core/AMapException;

    if-nez v0, :cond_0

    goto :goto_0

    .line 30
    :cond_0
    check-cast p1, Lcom/amap/api/services/core/AMapException;

    throw p1

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public searchChargeStation()Lcom/amap/api/services/auto/AutoTChargeStationResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch;->a:Lcom/amap/api/services/interfaces/IAutoTSearch;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 60
    :cond_0
    invoke-interface {v0}, Lcom/amap/api/services/interfaces/IAutoTSearch;->searchChargeStation()Lcom/amap/api/services/auto/AutoTChargeStationResult;

    move-result-object v0

    return-object v0
.end method

.method public searchChargeStationAsync()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch;->a:Lcom/amap/api/services/interfaces/IAutoTSearch;

    if-nez v0, :cond_0

    return-void

    .line 73
    :cond_0
    invoke-interface {v0}, Lcom/amap/api/services/interfaces/IAutoTSearch;->searchChargeStationAsync()V

    return-void
.end method

.method public setChargeStationListener(Lcom/amap/api/services/auto/AutoTSearch$OnChargeStationListener;)V
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch;->a:Lcom/amap/api/services/interfaces/IAutoTSearch;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 90
    :cond_1
    invoke-interface {v0, p1}, Lcom/amap/api/services/interfaces/IAutoTSearch;->setChargeStationListener(Lcom/amap/api/services/auto/AutoTSearch$OnChargeStationListener;)V

    return-void
.end method

.method public setQuery(Lcom/amap/api/services/auto/AutoTSearch$Query;)V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch;->a:Lcom/amap/api/services/interfaces/IAutoTSearch;

    if-nez v0, :cond_0

    return-void

    .line 46
    :cond_0
    invoke-interface {v0, p1}, Lcom/amap/api/services/interfaces/IAutoTSearch;->setQuery(Lcom/amap/api/services/auto/AutoTSearch$Query;)V

    return-void
.end method
