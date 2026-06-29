.class final Lcom/amap/api/col/3sl/m$35;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/m;->destroy()V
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

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$35;->a:Lcom/amap/api/col/3sl/m;

    .line 5863
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$35;->a:Lcom/amap/api/col/3sl/m;

    .line 5868
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->g(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m$35;->a:Lcom/amap/api/col/3sl/m;

    .line 5869
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->g(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    move-result-object v0

    invoke-interface {v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->destroy()V

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$35;->a:Lcom/amap/api/col/3sl/m;

    .line 5872
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->j(Lcom/amap/api/col/3sl/m;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/m;->destroySurface(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5874
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 5875
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method
