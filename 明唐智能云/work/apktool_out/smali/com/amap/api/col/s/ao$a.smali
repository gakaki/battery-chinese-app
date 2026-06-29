.class final Lcom/amap/api/col/s/ao$a;
.super Ljava/lang/Object;
.source "RequestCacheWorkerCheckDistance.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/s/ao;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field a:Lcom/amap/api/services/core/LatLonPoint;

.field b:D


# direct methods
.method public constructor <init>(DDD)V
    .locals 2

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 104
    iput-object v0, p0, Lcom/amap/api/col/s/ao$a;->a:Lcom/amap/api/services/core/LatLonPoint;

    const-wide/16 v0, 0x0

    .line 105
    iput-wide v0, p0, Lcom/amap/api/col/s/ao$a;->b:D

    .line 108
    new-instance v0, Lcom/amap/api/services/core/LatLonPoint;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/amap/api/services/core/LatLonPoint;-><init>(DD)V

    iput-object v0, p0, Lcom/amap/api/col/s/ao$a;->a:Lcom/amap/api/services/core/LatLonPoint;

    .line 109
    iput-wide p5, p0, Lcom/amap/api/col/s/ao$a;->b:D

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 116
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 120
    :cond_1
    iget-object v2, p0, Lcom/amap/api/col/s/ao$a;->a:Lcom/amap/api/services/core/LatLonPoint;

    check-cast p1, Lcom/amap/api/col/s/ao$a;

    iget-object v3, p1, Lcom/amap/api/col/s/ao$a;->a:Lcom/amap/api/services/core/LatLonPoint;

    if-ne v2, v3, :cond_2

    return v0

    :cond_2
    if-eqz v2, :cond_3

    .line 126
    invoke-static {v2, v3}, Lcom/amap/api/col/s/n;->a(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)F

    move-result v2

    float-to-double v2, v2

    .line 127
    iget-wide v4, p1, Lcom/amap/api/col/s/ao$a;->b:D

    cmpg-double p1, v2, v4

    if-gtz p1, :cond_3

    return v0

    :cond_3
    :goto_0
    return v1
.end method
