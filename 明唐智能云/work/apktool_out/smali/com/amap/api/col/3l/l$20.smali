.class final Lcom/amap/api/col/3l/l$20;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/l;->clear(Z)V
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

    .line 4326
    iput-object p1, p0, Lcom/amap/api/col/3l/l$20;->a:Lcom/amap/api/col/3l/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 4330
    iget-object v0, p0, Lcom/amap/api/col/3l/l$20;->a:Lcom/amap/api/col/3l/l;

    iget-object v0, v0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l$20;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->a(Lcom/amap/api/col/3l/l;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    .line 4331
    iget-object v0, p0, Lcom/amap/api/col/3l/l$20;->a:Lcom/amap/api/col/3l/l;

    iget-object v0, v0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object v1, p0, Lcom/amap/api/col/3l/l$20;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v1}, Lcom/amap/api/col/3l/l;->j(Lcom/amap/api/col/3l/l;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->removeNativeAllOverlay(I)V

    :cond_0
    return-void
.end method
