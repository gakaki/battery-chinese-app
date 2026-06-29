.class final Lcom/amap/api/col/3sl/m$17;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/m;->b(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:I

.field final synthetic c:Lcom/amap/api/col/3sl/m;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/m;ZI)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$17;->c:Lcom/amap/api/col/3sl/m;

    iput-boolean p2, p0, Lcom/amap/api/col/3sl/m$17;->a:Z

    iput p3, p0, Lcom/amap/api/col/3sl/m$17;->b:I

    .line 3221
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$17;->c:Lcom/amap/api/col/3sl/m;

    .line 3224
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m$17;->a:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$17;->c:Lcom/amap/api/col/3sl/m;

    .line 3229
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v2, p0, Lcom/amap/api/col/3sl/m$17;->b:I

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setAllContentEnable(IZ)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$17;->c:Lcom/amap/api/col/3sl/m;

    .line 3232
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v2, p0, Lcom/amap/api/col/3sl/m$17;->b:I

    invoke-virtual {v0, v2, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setAllContentEnable(IZ)V

    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$17;->c:Lcom/amap/api/col/3sl/m;

    .line 3236
    iget-object v0, v0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v2, p0, Lcom/amap/api/col/3sl/m$17;->b:I

    invoke-virtual {v0, v2, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setSimple3DEnable(IZ)V

    :cond_1
    return-void
.end method
