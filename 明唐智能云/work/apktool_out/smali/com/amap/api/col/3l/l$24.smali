.class final Lcom/amap/api/col/3l/l$24;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/l;->setLoadOfflineData(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Lcom/amap/api/col/3l/l;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/l;Z)V
    .locals 0

    .line 4589
    iput-object p1, p0, Lcom/amap/api/col/3l/l$24;->b:Lcom/amap/api/col/3l/l;

    iput-boolean p2, p0, Lcom/amap/api/col/3l/l$24;->a:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 4593
    iget-object v0, p0, Lcom/amap/api/col/3l/l$24;->b:Lcom/amap/api/col/3l/l;

    iget-object v0, v0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 4594
    iget-object v0, p0, Lcom/amap/api/col/3l/l$24;->b:Lcom/amap/api/col/3l/l;

    iget-object v0, v0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object v1, p0, Lcom/amap/api/col/3l/l$24;->b:Lcom/amap/api/col/3l/l;

    invoke-static {v1}, Lcom/amap/api/col/3l/l;->j(Lcom/amap/api/col/3l/l;)I

    move-result v1

    iget-boolean v2, p0, Lcom/amap/api/col/3l/l$24;->a:Z

    invoke-virtual {v0, v1, v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setOfflineDataEnable(IZ)V

    :cond_0
    return-void
.end method
