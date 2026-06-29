.class final Lcom/amap/api/col/3sl/m$44;
.super Lcom/amap/api/col/3sl/m$a;
.source "AMapDelegateImp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/m;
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

    iput-object p1, p0, Lcom/amap/api/col/3sl/m$44;->a:Lcom/amap/api/col/3sl/m;

    const/4 p1, 0x0

    .line 837
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m$a;-><init>(B)V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 840
    invoke-super {p0}, Lcom/amap/api/col/3sl/m$a;->run()V

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m$44;->a:Lcom/amap/api/col/3sl/m;

    .line 842
    iget-boolean v1, p0, Lcom/amap/api/col/3sl/m$44;->c:Z

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/m;->setRoadArrowEnable(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 844
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
