.class final Lcom/amap/api/col/3sl/m$33;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/m;->setIndoorBuildingInfo(Lcom/amap/api/maps/model/IndoorBuildingInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/m;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$33;->a:Lcom/amap/api/col/3sl/m;

    .line 5378
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$33;->a:Lcom/amap/api/col/3sl/m;

    .line 5382
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$33;->a:Lcom/amap/api/col/3sl/m;

    .line 5383
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$33;->a:Lcom/amap/api/col/3sl/m;

    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->j(Lcom/amap/api/col/3sl/m;)I

    move-result v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/m$33;->a:Lcom/amap/api/col/3sl/m;

    iget-object v2, v2, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    iget-object v2, v2, Lcom/amap/api/col/3sl/av;->activeFloorName:Ljava/lang/String;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$33;->a:Lcom/amap/api/col/3sl/m;

    iget-object v3, v3, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    iget v3, v3, Lcom/amap/api/col/3sl/av;->activeFloorIndex:I

    iget-object v4, p0, Lcom/amap/api/col/3sl/m$33;->a:Lcom/amap/api/col/3sl/m;

    iget-object v4, v4, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    iget-object v4, v4, Lcom/amap/api/col/3sl/av;->poiid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setIndoorBuildingToBeActive(ILjava/lang/String;ILjava/lang/String;)V

    :cond_0
    return-void
.end method
