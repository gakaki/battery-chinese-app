.class final Lcom/amap/api/col/3l/l$27;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/l;->setNaviLabelEnable(ZII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:I

.field final synthetic c:I

.field final synthetic d:Lcom/amap/api/col/3l/l;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/l;ZII)V
    .locals 0

    .line 4725
    iput-object p1, p0, Lcom/amap/api/col/3l/l$27;->d:Lcom/amap/api/col/3l/l;

    iput-boolean p2, p0, Lcom/amap/api/col/3l/l$27;->a:Z

    iput p3, p0, Lcom/amap/api/col/3l/l$27;->b:I

    iput p4, p0, Lcom/amap/api/col/3l/l$27;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 4729
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l$27;->d:Lcom/amap/api/col/3l/l;

    iget-object v0, v0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object v1, p0, Lcom/amap/api/col/3l/l$27;->d:Lcom/amap/api/col/3l/l;

    invoke-static {v1}, Lcom/amap/api/col/3l/l;->j(Lcom/amap/api/col/3l/l;)I

    move-result v1

    iget-boolean v2, p0, Lcom/amap/api/col/3l/l$27;->a:Z

    iget v3, p0, Lcom/amap/api/col/3l/l$27;->b:I

    iget v4, p0, Lcom/amap/api/col/3l/l$27;->c:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setNaviLabelEnable(IZII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 4731
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
