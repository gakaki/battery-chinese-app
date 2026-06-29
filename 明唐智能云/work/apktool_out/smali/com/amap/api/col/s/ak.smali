.class public final Lcom/amap/api/col/s/ak;
.super Ljava/lang/Object;
.source "QueryInternalV2.java"


# instance fields
.field public a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

.field public b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;


# direct methods
.method public constructor <init>(Lcom/amap/api/services/poisearch/PoiSearchV2$Query;Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/amap/api/col/s/ak;->a:Lcom/amap/api/services/poisearch/PoiSearchV2$Query;

    .line 12
    iput-object p2, p0, Lcom/amap/api/col/s/ak;->b:Lcom/amap/api/services/poisearch/PoiSearchV2$SearchBound;

    return-void
.end method
