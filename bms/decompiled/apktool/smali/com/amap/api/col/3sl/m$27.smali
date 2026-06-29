.class final Lcom/amap/api/col/3sl/m$27;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/m;->setNaviLabelEnable(ZII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:I

.field final synthetic c:I

.field final synthetic d:Lcom/amap/api/col/3sl/m;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m;ZII)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$27;->d:Lcom/amap/api/col/3sl/m;

    iput-boolean p2, p0, Lcom/amap/api/col/3sl/m$27;->a:Z

    iput p3, p0, Lcom/amap/api/col/3sl/m$27;->b:I

    iput p4, p0, Lcom/amap/api/col/3sl/m$27;->c:I

    .line 4742
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$27;->d:Lcom/amap/api/col/3sl/m;

    .line 4746
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m$27;->d:Lcom/amap/api/col/3sl/m;

    invoke-static {v1}, Lcom/amap/api/col/3sl/m;->j(Lcom/amap/api/col/3sl/m;)I

    move-result v1

    iget-boolean v2, p0, Lcom/amap/api/col/3sl/m$27;->a:Z

    iget v3, p0, Lcom/amap/api/col/3sl/m$27;->b:I

    iget v4, p0, Lcom/amap/api/col/3sl/m$27;->c:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setNaviLabelEnable(IZII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 4748
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
