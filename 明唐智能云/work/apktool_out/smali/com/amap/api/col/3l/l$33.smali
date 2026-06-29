.class final Lcom/amap/api/col/3l/l$33;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/l;->setIndoorBuildingInfo(Lcom/amap/api/maps/model/IndoorBuildingInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/l;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/l;)V
    .locals 0

    .line 5361
    iput-object p1, p0, Lcom/amap/api/col/3l/l$33;->a:Lcom/amap/api/col/3l/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 5365
    iget-object v0, p0, Lcom/amap/api/col/3l/l$33;->a:Lcom/amap/api/col/3l/l;

    iget-object v0, v0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 5366
    iget-object v0, p0, Lcom/amap/api/col/3l/l$33;->a:Lcom/amap/api/col/3l/l;

    iget-object v0, v0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object v1, p0, Lcom/amap/api/col/3l/l$33;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v1}, Lcom/amap/api/col/3l/l;->j(Lcom/amap/api/col/3l/l;)I

    move-result v1

    iget-object v2, p0, Lcom/amap/api/col/3l/l$33;->a:Lcom/amap/api/col/3l/l;

    iget-object v2, v2, Lcom/amap/api/col/3l/l;->c:Lcom/amap/api/col/3l/au;

    iget-object v2, v2, Lcom/amap/api/col/3l/au;->activeFloorName:Ljava/lang/String;

    iget-object v3, p0, Lcom/amap/api/col/3l/l$33;->a:Lcom/amap/api/col/3l/l;

    iget-object v3, v3, Lcom/amap/api/col/3l/l;->c:Lcom/amap/api/col/3l/au;

    iget v3, v3, Lcom/amap/api/col/3l/au;->activeFloorIndex:I

    iget-object v4, p0, Lcom/amap/api/col/3l/l$33;->a:Lcom/amap/api/col/3l/l;

    iget-object v4, v4, Lcom/amap/api/col/3l/l;->c:Lcom/amap/api/col/3l/au;

    iget-object v4, v4, Lcom/amap/api/col/3l/au;->poiid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setIndoorBuildingToBeActive(ILjava/lang/String;ILjava/lang/String;)V

    :cond_0
    return-void
.end method
