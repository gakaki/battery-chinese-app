.class public abstract Lcom/amap/api/col/3l/db;
.super Lcom/amap/api/col/3l/id;
.source "AbstractAMapRequest.java"


# instance fields
.field protected isPostFlag:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Lcom/amap/api/col/3l/id;-><init>()V

    const/4 v0, 0x1

    .line 21
    iput-boolean v0, p0, Lcom/amap/api/col/3l/db;->isPostFlag:Z

    return-void
.end method


# virtual methods
.method public getParams()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method protected makeHttpRequest()[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fi;
        }
    .end annotation

    .line 55
    invoke-virtual {p0}, Lcom/amap/api/col/3l/db;->makeHttpRequestNeedHeader()Lcom/amap/api/col/3l/ie;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 57
    iget-object v0, v0, Lcom/amap/api/col/3l/ie;->a:[B

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method protected makeHttpRequestNeedHeader()Lcom/amap/api/col/3l/ie;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fi;
        }
    .end annotation

    .line 31
    sget-object v0, Lcom/amap/api/col/3l/ab;->a:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 32
    sget-object v0, Lcom/amap/api/col/3l/ab;->a:Landroid/content/Context;

    invoke-static {}, Lcom/amap/api/col/3l/dx;->a()Lcom/amap/api/col/3l/fu;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/fr;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;)Lcom/amap/api/col/3l/fs;

    move-result-object v0

    .line 33
    iget-object v0, v0, Lcom/amap/api/col/3l/fs;->a:Lcom/amap/api/col/3l/fr$c;

    sget-object v1, Lcom/amap/api/col/3l/fr$c;->a:Lcom/amap/api/col/3l/fr$c;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 37
    :cond_0
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->getProtocol()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/amap/api/col/3l/id$c;->a:Lcom/amap/api/col/3l/id$c;

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/amap/api/col/3l/id$c;->b:Lcom/amap/api/col/3l/id$c;

    :goto_0
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/db;->setHttpProtocol(Lcom/amap/api/col/3l/id$c;)V

    .line 38
    invoke-static {}, Lcom/amap/api/col/3l/ic;->c()Lcom/amap/api/col/3l/ic;

    .line 40
    iget-boolean v0, p0, Lcom/amap/api/col/3l/db;->isPostFlag:Z

    if-eqz v0, :cond_2

    .line 41
    invoke-static {p0}, Lcom/amap/api/col/3l/ic;->a(Lcom/amap/api/col/3l/id;)Lcom/amap/api/col/3l/ie;

    move-result-object v0

    goto :goto_1

    .line 43
    :cond_2
    invoke-static {p0}, Lcom/amap/api/col/3l/ic;->e(Lcom/amap/api/col/3l/id;)Lcom/amap/api/col/3l/ie;

    move-result-object v0

    :goto_1
    return-object v0
.end method

.method public makeHttpRequestWithInterrupted()[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fi;
        }
    .end annotation

    .line 68
    sget-object v0, Lcom/amap/api/col/3l/id$a;->b:Lcom/amap/api/col/3l/id$a;

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/db;->setDegradeAbility(Lcom/amap/api/col/3l/id$a;)V

    .line 69
    invoke-virtual {p0}, Lcom/amap/api/col/3l/db;->makeHttpRequest()[B

    move-result-object v0

    return-object v0
.end method
