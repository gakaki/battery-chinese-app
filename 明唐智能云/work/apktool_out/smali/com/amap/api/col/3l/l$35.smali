.class final Lcom/amap/api/col/3l/l$35;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/l;->destroy()V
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

    .line 5847
    iput-object p1, p0, Lcom/amap/api/col/3l/l$35;->a:Lcom/amap/api/col/3l/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 5853
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l$35;->a:Lcom/amap/api/col/3l/l;

    iget-object v1, p0, Lcom/amap/api/col/3l/l$35;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v1}, Lcom/amap/api/col/3l/l;->j(Lcom/amap/api/col/3l/l;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/l;->destroySurface(I)V

    .line 5855
    iget-object v0, p0, Lcom/amap/api/col/3l/l$35;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->g(Lcom/amap/api/col/3l/l;)Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5856
    iget-object v0, p0, Lcom/amap/api/col/3l/l$35;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->g(Lcom/amap/api/col/3l/l;)Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    move-result-object v0

    invoke-interface {v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 5860
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 5861
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method
