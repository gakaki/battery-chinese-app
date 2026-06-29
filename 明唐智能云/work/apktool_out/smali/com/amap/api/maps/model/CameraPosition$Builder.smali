.class public final Lcom/amap/api/maps/model/CameraPosition$Builder;
.super Ljava/lang/Object;
.source "CameraPosition.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/maps/model/CameraPosition;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private bearing:F

.field private target:Lcom/amap/api/maps/model/LatLng;

.field private tilt:F

.field private zoom:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 223
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/maps/model/CameraPosition;)V
    .locals 2

    .line 232
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 234
    iget-object v0, p1, Lcom/amap/api/maps/model/CameraPosition;->target:Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {p0, v0}, Lcom/amap/api/maps/model/CameraPosition$Builder;->target(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object v0

    iget v1, p1, Lcom/amap/api/maps/model/CameraPosition;->bearing:F

    .line 235
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->bearing(F)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object v0

    iget v1, p1, Lcom/amap/api/maps/model/CameraPosition;->tilt:F

    .line 236
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->tilt(F)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object v0

    iget p1, p1, Lcom/amap/api/maps/model/CameraPosition;->zoom:F

    .line 237
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->zoom(F)Lcom/amap/api/maps/model/CameraPosition$Builder;

    return-void
.end method


# virtual methods
.method public final bearing(F)Lcom/amap/api/maps/model/CameraPosition$Builder;
    .locals 0

    .line 284
    iput p1, p0, Lcom/amap/api/maps/model/CameraPosition$Builder;->bearing:F

    return-object p0
.end method

.method public final build()Lcom/amap/api/maps/model/CameraPosition;
    .locals 7

    const-string v0, "CameraPosition"

    const/4 v1, 0x0

    .line 297
    :try_start_0
    iget-object v2, p0, Lcom/amap/api/maps/model/CameraPosition$Builder;->target:Lcom/amap/api/maps/model/LatLng;

    if-nez v2, :cond_0

    const-string v2, "target is null"

    .line 298
    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 301
    :cond_0
    new-instance v2, Lcom/amap/api/maps/model/CameraPosition;

    iget-object v3, p0, Lcom/amap/api/maps/model/CameraPosition$Builder;->target:Lcom/amap/api/maps/model/LatLng;

    iget v4, p0, Lcom/amap/api/maps/model/CameraPosition$Builder;->zoom:F

    iget v5, p0, Lcom/amap/api/maps/model/CameraPosition$Builder;->tilt:F

    iget v6, p0, Lcom/amap/api/maps/model/CameraPosition$Builder;->bearing:F

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/amap/api/maps/model/CameraPosition;-><init>(Lcom/amap/api/maps/model/LatLng;FFF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception v2

    const-string v3, "build"

    .line 304
    invoke-static {v2, v0, v3}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public final target(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/CameraPosition$Builder;
    .locals 0

    .line 248
    iput-object p1, p0, Lcom/amap/api/maps/model/CameraPosition$Builder;->target:Lcom/amap/api/maps/model/LatLng;

    return-object p0
.end method

.method public final tilt(F)Lcom/amap/api/maps/model/CameraPosition$Builder;
    .locals 0

    .line 272
    iput p1, p0, Lcom/amap/api/maps/model/CameraPosition$Builder;->tilt:F

    return-object p0
.end method

.method public final zoom(F)Lcom/amap/api/maps/model/CameraPosition$Builder;
    .locals 0

    .line 260
    iput p1, p0, Lcom/amap/api/maps/model/CameraPosition$Builder;->zoom:F

    return-object p0
.end method
