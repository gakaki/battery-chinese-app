.class final Lcom/amap/api/col/3sl/jx$1;
.super Lcom/amap/api/col/3sl/me;
.source "SDKLogHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/jx;->a(Lcom/amap/api/col/3sl/it;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/it;

.field final synthetic b:Z

.field final synthetic c:Lcom/amap/api/col/3sl/jx;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/jx;Lcom/amap/api/col/3sl/it;Z)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/jx$1;->c:Lcom/amap/api/col/3sl/jx;

    iput-object p2, p0, Lcom/amap/api/col/3sl/jx$1;->a:Lcom/amap/api/col/3sl/it;

    iput-boolean p3, p0, Lcom/amap/api/col/3sl/jx$1;->b:Z

    .line 212
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 2

    .line 216
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/jx$1;->a:Lcom/amap/api/col/3sl/it;

    .line 217
    invoke-static {v1}, Lcom/amap/api/col/3sl/jv;->a(Lcom/amap/api/col/3sl/it;)V

    .line 218
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/jx$1;->b:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/jx$1;->c:Lcom/amap/api/col/3sl/jx;

    .line 222
    invoke-static {v0}, Lcom/amap/api/col/3sl/jx;->a(Lcom/amap/api/col/3sl/jx;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/jy;->a(Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_0
    return-void

    :catchall_0
    move-exception v1

    .line 218
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    .line 225
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
