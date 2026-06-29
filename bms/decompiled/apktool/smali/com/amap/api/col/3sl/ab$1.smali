.class final Lcom/amap/api/col/3sl/ab$1;
.super Lcom/amap/api/col/3sl/me;
.source "GlOverlayLayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/ab;->getAMapResource(Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;

.field final synthetic b:Lcom/amap/api/col/3sl/ab;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/ab;Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/ab$1;->b:Lcom/amap/api/col/3sl/ab;

    iput-object p2, p0, Lcom/amap/api/col/3sl/ab$1;->a:Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;

    .line 611
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 4

    .line 615
    :try_start_0
    new-instance v0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider$AMap3DModelRequest;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ab$1;->a:Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;

    invoke-virtual {v1}, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider$AMap3DModelRequest;-><init>(Ljava/lang/String;)V

    .line 616
    invoke-virtual {v0}, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider$AMap3DModelRequest;->makeHttpRequestWithInterrupted()[B

    move-result-object v0

    .line 618
    new-instance v1, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;

    invoke-direct {v1}, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;-><init>()V

    .line 619
    invoke-virtual {v1, v0}, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->setData([B)V

    .line 620
    array-length v0, v0

    int-to-long v2, v0

    invoke-virtual {v1, v2, v3}, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->setSize(J)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ab$1;->a:Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;

    .line 621
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->getResourceType()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;->setResourceType(I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ab$1;->a:Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;

    .line 623
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->getCallback()Lcom/autonavi/base/ae/gmap/ResourceCallback;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/ResourceCallback;->callSuccess(Lcom/autonavi/base/ae/gmap/AMapAppResourceItem;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 625
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    iget-object v1, p0, Lcom/amap/api/col/3sl/ab$1;->a:Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;

    .line 626
    invoke-virtual {v1}, Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;->getCallback()Lcom/autonavi/base/ae/gmap/ResourceCallback;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/autonavi/base/ae/gmap/ResourceCallback;->callFailed(Ljava/lang/String;)V

    return-void
.end method
