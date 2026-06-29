.class public final Lcom/amap/api/col/3l/f;
.super Ljava/lang/Object;
.source "ApsServiceCore.java"


# instance fields
.field a:Lcom/amap/api/col/3l/e;

.field b:Landroid/content/Context;

.field c:Landroid/os/Messenger;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 51
    iput-object v0, p0, Lcom/amap/api/col/3l/f;->a:Lcom/amap/api/col/3l/e;

    .line 52
    iput-object v0, p0, Lcom/amap/api/col/3l/f;->b:Landroid/content/Context;

    .line 53
    iput-object v0, p0, Lcom/amap/api/col/3l/f;->c:Landroid/os/Messenger;

    .line 55
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/f;->b:Landroid/content/Context;

    .line 56
    new-instance p1, Lcom/amap/api/col/3l/e;

    iget-object v0, p0, Lcom/amap/api/col/3l/f;->b:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/amap/api/col/3l/e;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/f;->a:Lcom/amap/api/col/3l/e;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/amap/api/col/3l/f;->a:Lcom/amap/api/col/3l/e;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/e;->b(Landroid/content/Intent;)V

    .line 61
    iget-object v0, p0, Lcom/amap/api/col/3l/f;->a:Lcom/amap/api/col/3l/e;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/e;->a(Landroid/content/Intent;)V

    .line 62
    new-instance p1, Landroid/os/Messenger;

    iget-object v0, p0, Lcom/amap/api/col/3l/f;->a:Lcom/amap/api/col/3l/e;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/e;->b()Landroid/os/Handler;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/f;->c:Landroid/os/Messenger;

    .line 63
    invoke-virtual {p1}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object p1

    return-object p1
.end method

.method public final a()V
    .locals 3

    .line 69
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3l/e;->d()V

    .line 70
    iget-object v0, p0, Lcom/amap/api/col/3l/f;->a:Lcom/amap/api/col/3l/e;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/amap/api/col/3l/e;->j:J

    .line 71
    iget-object v0, p0, Lcom/amap/api/col/3l/f;->a:Lcom/amap/api/col/3l/e;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->a()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/amap/api/col/3l/e;->k:J

    .line 72
    iget-object v0, p0, Lcom/amap/api/col/3l/f;->a:Lcom/amap/api/col/3l/e;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/e;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ApsServiceCore"

    const-string v2, "onCreate"

    .line 75
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final b()V
    .locals 3

    .line 90
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/f;->a:Lcom/amap/api/col/3l/e;

    if-eqz v0, :cond_0

    .line 91
    iget-object v0, p0, Lcom/amap/api/col/3l/f;->a:Lcom/amap/api/col/3l/e;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/e;->b()Landroid/os/Handler;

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

    .line 94
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
