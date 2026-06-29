.class public Lcom/amap/api/col/3sl/dw;
.super Ljava/lang/Object;
.source "ThreadUtil.java"


# static fields
.field private static volatile b:Lcom/amap/api/col/3sl/dw;


# instance fields
.field private a:Lcom/amap/api/col/3sl/md;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/dw;->a:Lcom/amap/api/col/3sl/md;

    const-string v0, "AMapThreadUtil"

    .line 44
    invoke-static {v0}, Lcom/amap/api/col/3sl/dx;->a(Ljava/lang/String;)Lcom/amap/api/col/3sl/md;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/dw;->a:Lcom/amap/api/col/3sl/md;

    return-void
.end method

.method public static a()Lcom/amap/api/col/3sl/dw;
    .locals 2

    sget-object v0, Lcom/amap/api/col/3sl/dw;->b:Lcom/amap/api/col/3sl/dw;

    if-nez v0, :cond_1

    const-class v0, Lcom/amap/api/col/3sl/dw;

    .line 19
    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/dw;->b:Lcom/amap/api/col/3sl/dw;

    if-nez v1, :cond_0

    .line 21
    new-instance v1, Lcom/amap/api/col/3sl/dw;

    invoke-direct {v1}, Lcom/amap/api/col/3sl/dw;-><init>()V

    sput-object v1, Lcom/amap/api/col/3sl/dw;->b:Lcom/amap/api/col/3sl/dw;

    .line 23
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/amap/api/col/3sl/dw;->b:Lcom/amap/api/col/3sl/dw;

    return-object v0
.end method

.method public static b()V
    .locals 2

    sget-object v0, Lcom/amap/api/col/3sl/dw;->b:Lcom/amap/api/col/3sl/dw;

    if-eqz v0, :cond_1

    :try_start_0
    sget-object v0, Lcom/amap/api/col/3sl/dw;->b:Lcom/amap/api/col/3sl/dw;

    .line 32
    iget-object v0, v0, Lcom/amap/api/col/3sl/dw;->a:Lcom/amap/api/col/3sl/md;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/amap/api/col/3sl/dw;->b:Lcom/amap/api/col/3sl/dw;

    .line 33
    iget-object v0, v0, Lcom/amap/api/col/3sl/dw;->a:Lcom/amap/api/col/3sl/md;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/md;->e()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 36
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    sget-object v0, Lcom/amap/api/col/3sl/dw;->b:Lcom/amap/api/col/3sl/dw;

    const/4 v1, 0x0

    .line 38
    iput-object v1, v0, Lcom/amap/api/col/3sl/dw;->a:Lcom/amap/api/col/3sl/md;

    sput-object v1, Lcom/amap/api/col/3sl/dw;->b:Lcom/amap/api/col/3sl/dw;

    :cond_1
    return-void
.end method

.method public static b(Lcom/amap/api/col/3sl/me;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 60
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/me;->cancelTask()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 62
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    return-void
.end method


# virtual methods
.method public final a(Lcom/amap/api/col/3sl/me;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/dw;->a:Lcom/amap/api/col/3sl/md;

    .line 51
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/md;->a(Lcom/amap/api/col/3sl/me;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 53
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method
