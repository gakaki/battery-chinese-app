.class public final Lcom/amap/api/col/3sl/fr;
.super Lcom/amap/api/col/3sl/fi;
.source "DistanceSearchHandler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/amap/api/col/3sl/fi<",
        "Lcom/amap/api/services/route/DistanceSearch$DistanceQuery;",
        "Lcom/amap/api/services/route/DistanceResult;",
        ">;"
    }
.end annotation


# instance fields
.field private final g:Ljava/lang/String;

.field private final h:Ljava/lang/String;

.field private final i:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/services/route/DistanceSearch$DistanceQuery;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/fi;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    const-string p1, "/distance?"

    iput-object p1, p0, Lcom/amap/api/col/3sl/fr;->g:Ljava/lang/String;

    const-string p1, "|"

    iput-object p1, p0, Lcom/amap/api/col/3sl/fr;->h:Ljava/lang/String;

    const-string p1, ","

    iput-object p1, p0, Lcom/amap/api/col/3sl/fr;->i:Ljava/lang/String;

    return-void
.end method

.method private static c(Ljava/lang/String;)Lcom/amap/api/services/route/DistanceResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 84
    invoke-static {p0}, Lcom/amap/api/col/3sl/fy;->l(Ljava/lang/String;)Lcom/amap/api/services/route/DistanceResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected final synthetic a(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 22
    invoke-static {p1}, Lcom/amap/api/col/3sl/fr;->c(Ljava/lang/String;)Lcom/amap/api/services/route/DistanceResult;

    move-result-object p1

    return-object p1
.end method

.method protected final c()Ljava/lang/String;
    .locals 10

    .line 35
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "key="

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 36
    iget-object v1, p0, Lcom/amap/api/col/3sl/fr;->e:Landroid/content/Context;

    invoke-static {v1}, Lcom/amap/api/col/3sl/ih;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 38
    iget-object v1, p0, Lcom/amap/api/col/3sl/fr;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/DistanceSearch$DistanceQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/DistanceSearch$DistanceQuery;->getOrigins()Ljava/util/List;

    move-result-object v1

    const-string v2, ","

    if-eqz v1, :cond_1

    .line 39
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_1

    const-string v3, "&origins="

    .line 40
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 41
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    .line 43
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/services/core/LatLonPoint;

    if-eqz v5, :cond_0

    .line 45
    invoke-virtual {v5}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v6

    .line 46
    invoke-virtual {v5}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v8

    .line 47
    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;

    .line 48
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 49
    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;

    if-ge v4, v3, :cond_0

    const-string v5, "|"

    .line 51
    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 56
    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/fr;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/DistanceSearch$DistanceQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/DistanceSearch$DistanceQuery;->getDestination()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 58
    invoke-virtual {v1}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v3

    .line 59
    invoke-virtual {v1}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/amap/api/col/3sl/fq;->a(D)D

    move-result-wide v5

    const-string v1, "&destination="

    .line 60
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 61
    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;

    .line 62
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 63
    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;

    :cond_2
    const-string v1, "&type="

    .line 65
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/fr;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/DistanceSearch$DistanceQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/DistanceSearch$DistanceQuery;->getType()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 66
    iget-object v1, p0, Lcom/amap/api/col/3sl/fr;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/DistanceSearch$DistanceQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/DistanceSearch$DistanceQuery;->getExtensions()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "&extensions="

    .line 67
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/fr;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/DistanceSearch$DistanceQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/DistanceSearch$DistanceQuery;->getExtensions()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_3
    const-string v1, "&extensions=base"

    .line 70
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_1
    const-string v1, "&output=json"

    .line 72
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 75
    iget-object v1, p0, Lcom/amap/api/col/3sl/fr;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/services/route/DistanceSearch$DistanceQuery;

    invoke-virtual {v1}, Lcom/amap/api/services/route/DistanceSearch$DistanceQuery;->getType()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4

    const-string v1, "&strategy="

    .line 76
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/fr;->b:Ljava/lang/Object;

    check-cast v2, Lcom/amap/api/services/route/DistanceSearch$DistanceQuery;

    invoke-virtual {v2}, Lcom/amap/api/services/route/DistanceSearch$DistanceQuery;->getMode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 79
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getURL()Ljava/lang/String;
    .locals 2

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/amap/api/col/3sl/fp;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/distance?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
