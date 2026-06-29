.class final Lcom/amap/api/col/3sl/m$16;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/m;->a(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Z

.field final synthetic c:Lcom/amap/api/col/3sl/m;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m;IZ)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$16;->c:Lcom/amap/api/col/3sl/m;

    iput p2, p0, Lcom/amap/api/col/3sl/m$16;->a:I

    iput-boolean p3, p0, Lcom/amap/api/col/3sl/m$16;->b:Z

    .line 3194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$16;->c:Lcom/amap/api/col/3sl/m;

    .line 3198
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v1, p0, Lcom/amap/api/col/3sl/m$16;->a:I

    iget-boolean v2, p0, Lcom/amap/api/col/3sl/m$16;->b:Z

    invoke-virtual {v0, v1, v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setBuildingEnable(IZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3200
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
