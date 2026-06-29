.class final Lcom/amap/api/col/3sl/d$b;
.super Landroid/os/HandlerThread;
.source "AmapLocationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# instance fields
.field a:Lcom/amap/api/col/3sl/d;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/amap/api/col/3sl/d;)V
    .locals 0

    .line 1939
    invoke-direct {p0, p1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lcom/amap/api/col/3sl/d$b;->a:Lcom/amap/api/col/3sl/d;

    return-void
.end method


# virtual methods
.method protected final onLooperPrepared()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/d$b;->a:Lcom/amap/api/col/3sl/d;

    .line 1945
    iget-object v0, v0, Lcom/amap/api/col/3sl/d;->l:Lcom/amap/api/col/3sl/j;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/j;->a()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d$b;->a:Lcom/amap/api/col/3sl/d;

    .line 1946
    invoke-static {v0}, Lcom/amap/api/col/3sl/d;->d(Lcom/amap/api/col/3sl/d;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/g;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/utils/g;

    iget-object v0, p0, Lcom/amap/api/col/3sl/d$b;->a:Lcom/amap/api/col/3sl/d;

    .line 1948
    invoke-static {v0}, Lcom/amap/api/col/3sl/d;->e(Lcom/amap/api/col/3sl/d;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d$b;->a:Lcom/amap/api/col/3sl/d;

    if-eqz v0, :cond_0

    .line 1950
    invoke-static {v0}, Lcom/amap/api/col/3sl/d;->d(Lcom/amap/api/col/3sl/d;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/d$b;->a:Lcom/amap/api/col/3sl/d;

    .line 1951
    invoke-static {v0}, Lcom/amap/api/col/3sl/d;->d(Lcom/amap/api/col/3sl/d;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/a;->b(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/d$b;->a:Lcom/amap/api/col/3sl/d;

    .line 1952
    invoke-static {v0}, Lcom/amap/api/col/3sl/d;->d(Lcom/amap/api/col/3sl/d;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/a;->a(Landroid/content/Context;)V

    .line 1955
    :cond_0
    invoke-super {p0}, Landroid/os/HandlerThread;->onLooperPrepared()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public final run()V
    .locals 0

    .line 1965
    :try_start_0
    invoke-super {p0}, Landroid/os/HandlerThread;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
