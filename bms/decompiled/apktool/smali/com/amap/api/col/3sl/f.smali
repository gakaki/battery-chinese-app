.class public final Lcom/amap/api/col/3sl/f;
.super Ljava/lang/Object;
.source "ApsServiceCore.java"


# instance fields
.field a:Lcom/amap/api/col/3sl/e;

.field b:Landroid/content/Context;

.field c:Landroid/os/Messenger;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/f;->a:Lcom/amap/api/col/3sl/e;

    iput-object v0, p0, Lcom/amap/api/col/3sl/f;->b:Landroid/content/Context;

    iput-object v0, p0, Lcom/amap/api/col/3sl/f;->c:Landroid/os/Messenger;

    .line 62
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/f;->b:Landroid/content/Context;

    .line 63
    new-instance p1, Lcom/amap/api/col/3sl/e;

    iget-object v0, p0, Lcom/amap/api/col/3sl/f;->b:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/amap/api/col/3sl/e;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/f;->a:Lcom/amap/api/col/3sl/e;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/f;->a:Lcom/amap/api/col/3sl/e;

    .line 67
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/e;->b(Landroid/content/Intent;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/f;->a:Lcom/amap/api/col/3sl/e;

    .line 68
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/e;->a(Landroid/content/Intent;)V

    .line 69
    new-instance p1, Landroid/os/Messenger;

    iget-object v0, p0, Lcom/amap/api/col/3sl/f;->a:Lcom/amap/api/col/3sl/e;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/e;->b()Landroid/os/Handler;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/f;->c:Landroid/os/Messenger;

    .line 70
    invoke-virtual {p1}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object p1

    return-object p1
.end method

.method public final a()V
    .locals 3

    .line 76
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/e;->e()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/f;->a:Lcom/amap/api/col/3sl/e;

    .line 77
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/amap/api/col/3sl/e;->j:J

    iget-object v0, p0, Lcom/amap/api/col/3sl/f;->a:Lcom/amap/api/col/3sl/e;

    .line 78
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->a()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/amap/api/col/3sl/e;->k:J

    iget-object v0, p0, Lcom/amap/api/col/3sl/f;->a:Lcom/amap/api/col/3sl/e;

    .line 79
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/e;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ApsServiceCore"

    const-string v2, "onCreate"

    .line 82
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final b()I
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/f;->a:Lcom/amap/api/col/3sl/e;

    if-eqz v0, :cond_0

    .line 89
    iget-object v0, v0, Lcom/amap/api/col/3sl/e;->n:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isSelfStartServiceEnable()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x2

    return v0

    :cond_0
    const/4 v0, 0x3

    return v0
.end method

.method public final c()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/f;->a:Lcom/amap/api/col/3sl/e;

    if-eqz v0, :cond_0

    .line 101
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/e;->b()Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ApsServiceCore"

    const-string v2, "onDestroy"

    .line 104
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
