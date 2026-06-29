.class final Lcom/amap/api/col/3l/d$b;
.super Landroid/os/HandlerThread;
.source "AmapLocationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# instance fields
.field a:Lcom/amap/api/col/3l/d;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/amap/api/col/3l/d;)V
    .locals 0

    .line 1832
    invoke-direct {p0, p1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 1830
    iput-object p1, p0, Lcom/amap/api/col/3l/d$b;->a:Lcom/amap/api/col/3l/d;

    .line 1833
    iput-object p2, p0, Lcom/amap/api/col/3l/d$b;->a:Lcom/amap/api/col/3l/d;

    return-void
.end method


# virtual methods
.method protected final onLooperPrepared()V
    .locals 1

    .line 1838
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/d$b;->a:Lcom/amap/api/col/3l/d;

    iget-object v0, v0, Lcom/amap/api/col/3l/d;->j:Lcom/amap/api/col/3l/j;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/j;->a()V

    .line 1839
    iget-object v0, p0, Lcom/amap/api/col/3l/d$b;->a:Lcom/amap/api/col/3l/d;

    invoke-static {v0}, Lcom/amap/api/col/3l/d;->c(Lcom/amap/api/col/3l/d;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/f;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/utils/f;

    .line 1841
    iget-object v0, p0, Lcom/amap/api/col/3l/d$b;->a:Lcom/amap/api/col/3l/d;

    invoke-static {v0}, Lcom/amap/api/col/3l/d;->d(Lcom/amap/api/col/3l/d;)V

    .line 1843
    iget-object v0, p0, Lcom/amap/api/col/3l/d$b;->a:Lcom/amap/api/col/3l/d;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/d$b;->a:Lcom/amap/api/col/3l/d;

    invoke-static {v0}, Lcom/amap/api/col/3l/d;->c(Lcom/amap/api/col/3l/d;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1844
    iget-object v0, p0, Lcom/amap/api/col/3l/d$b;->a:Lcom/amap/api/col/3l/d;

    invoke-static {v0}, Lcom/amap/api/col/3l/d;->c(Lcom/amap/api/col/3l/d;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/a;->b(Landroid/content/Context;)V

    .line 1845
    iget-object v0, p0, Lcom/amap/api/col/3l/d$b;->a:Lcom/amap/api/col/3l/d;

    invoke-static {v0}, Lcom/amap/api/col/3l/d;->c(Lcom/amap/api/col/3l/d;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/a;->a(Landroid/content/Context;)V

    .line 1848
    :cond_0
    invoke-super {p0}, Landroid/os/HandlerThread;->onLooperPrepared()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public final run()V
    .locals 0

    .line 1858
    :try_start_0
    invoke-super {p0}, Landroid/os/HandlerThread;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
