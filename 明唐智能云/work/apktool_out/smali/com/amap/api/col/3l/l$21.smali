.class final Lcom/amap/api/col/3l/l$21;
.super Lcom/amap/api/col/3l/l$a;
.source "AMapDelegateImp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/l;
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

    .line 782
    iput-object p1, p0, Lcom/amap/api/col/3l/l$21;->a:Lcom/amap/api/col/3l/l;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l$a;-><init>(B)V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 785
    invoke-super {p0}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 787
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l$21;->a:Lcom/amap/api/col/3l/l;

    iget-object v1, p0, Lcom/amap/api/col/3l/l$21;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v1}, Lcom/amap/api/col/3l/l;->l(Lcom/amap/api/col/3l/l;)I

    move-result v1

    iget-object v2, p0, Lcom/amap/api/col/3l/l$21;->a:Lcom/amap/api/col/3l/l;

    invoke-static {v2}, Lcom/amap/api/col/3l/l;->m(Lcom/amap/api/col/3l/l;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3l/l;->setCenterToPixel(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 789
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
