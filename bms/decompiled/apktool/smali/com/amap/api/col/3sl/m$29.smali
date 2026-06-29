.class final Lcom/amap/api/col/3sl/m$29;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/m;->setTrafficStyleWithTexture([BLcom/amap/api/maps/model/MyTrafficStyle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:[B

.field final synthetic b:Lcom/amap/api/maps/model/MyTrafficStyle;

.field final synthetic c:Lcom/amap/api/col/3sl/m;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m;[BLcom/amap/api/maps/model/MyTrafficStyle;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$29;->c:Lcom/amap/api/col/3sl/m;

    iput-object p2, p0, Lcom/amap/api/col/3sl/m$29;->a:[B

    iput-object p3, p0, Lcom/amap/api/col/3sl/m$29;->b:Lcom/amap/api/maps/model/MyTrafficStyle;

    .line 4800
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$29;->c:Lcom/amap/api/col/3sl/m;

    .line 4804
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$29;->c:Lcom/amap/api/col/3sl/m;

    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->j(Lcom/amap/api/col/3sl/m;)I

    move-result v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/m$29;->a:[B

    iget-object v3, p0, Lcom/amap/api/col/3sl/m$29;->b:Lcom/amap/api/maps/model/MyTrafficStyle;

    invoke-virtual {v0, v1, v2, v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setTrafficStyleWithTexture(I[BLcom/amap/api/maps/model/MyTrafficStyle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 4806
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
