.class final Lcom/amap/api/col/3l/l$44;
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

    .line 842
    iput-object p1, p0, Lcom/amap/api/col/3l/l$44;->a:Lcom/amap/api/col/3l/l;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l$a;-><init>(B)V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 845
    invoke-super {p0}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 847
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l$44;->a:Lcom/amap/api/col/3l/l;

    iget-boolean v1, p0, Lcom/amap/api/col/3l/l$44;->c:Z

    iget v2, p0, Lcom/amap/api/col/3l/l$44;->g:I

    iget v3, p0, Lcom/amap/api/col/3l/l$44;->h:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/amap/api/col/3l/l;->setNaviLabelEnable(ZII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 849
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
