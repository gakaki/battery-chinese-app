.class public Lc/t/m/g/r;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static volatile c:Lc/t/m/g/r;


# instance fields
.field public a:[B

.field public b:Lc/t/m/g/f0;


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    new-array v0, v0, [B

    iput-object v0, p0, Lc/t/m/g/r;->a:[B

    const/4 v0, 0x0

    .line 3
    iput-object v0, p0, Lc/t/m/g/r;->b:Lc/t/m/g/f0;

    .line 6
    invoke-static {p1}, Lc/t/m/g/x3;->a(Landroid/content/Context;)V

    .line 7
    invoke-static {p1}, Lc/t/m/g/l0;->a(Landroid/content/Context;)V

    .line 8
    new-instance p1, Lc/t/m/g/f0;

    invoke-direct {p1}, Lc/t/m/g/f0;-><init>()V

    iput-object p1, p0, Lc/t/m/g/r;->b:Lc/t/m/g/f0;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lc/t/m/g/r;
    .locals 3

    const-string v0, "context is null."

    .line 1
    sget-object v1, Lc/t/m/g/r;->c:Lc/t/m/g/r;

    if-nez v1, :cond_3

    .line 2
    const-class v1, Lc/t/m/g/r;

    monitor-enter v1

    .line 3
    :try_start_0
    sget-object v2, Lc/t/m/g/r;->c:Lc/t/m/g/r;

    if-nez v2, :cond_2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 4
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    .line 8
    new-instance v0, Lc/t/m/g/r;

    invoke-direct {v0, p0}, Lc/t/m/g/r;-><init>(Landroid/content/Context;)V

    sput-object v0, Lc/t/m/g/r;->c:Lc/t/m/g/r;

    goto :goto_1

    .line 9
    :cond_1
    new-instance p0, Ljava/lang/NullPointerException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lc/t/m/g/r;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 13
    :cond_2
    :goto_1
    monitor-exit v1

    goto :goto_2

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 15
    :cond_3
    :goto_2
    sget-object p0, Lc/t/m/g/r;->c:Lc/t/m/g/r;

    return-object p0
.end method

.method public static a()Ljava/lang/String;
    .locals 3

    .line 24
    :try_start_0
    sget-boolean v0, Lc/t/m/g/m0;->a:Z

    if-eqz v0, :cond_0

    .line 25
    invoke-static {}, Lcom/tencent/tencentmap/lbssdk/service/ar;->h()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 28
    :catchall_0
    :cond_0
    const-string v0, ""

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "1.0.3_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static a(I)Ljava/lang/String;
    .locals 0

    .line 23
    invoke-static {p0}, Lc/t/m/g/j0;->a(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a(Lc/t/m/g/s;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 16
    iget-object v0, p0, Lc/t/m/g/r;->a:[B

    monitor-enter v0

    .line 17
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/r;->b:Lc/t/m/g/f0;

    invoke-virtual {v1, p1}, Lc/t/m/g/f0;->a(Lc/t/m/g/s;)V

    .line 18
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 19
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "listener cannot be null."

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 20
    iget-object v0, p0, Lc/t/m/g/r;->a:[B

    monitor-enter v0

    .line 21
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/r;->b:Lc/t/m/g/f0;

    invoke-virtual {v1, p1, p2}, Lc/t/m/g/f0;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    .line 22
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public b()V
    .locals 4

    .line 1
    iget-object v0, p0, Lc/t/m/g/r;->a:[B

    monitor-enter v0

    .line 2
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/r;->b:Lc/t/m/g/f0;

    const-wide/16 v2, 0xc8

    invoke-virtual {v1, v2, v3}, Lc/t/m/g/i3;->a(J)V

    const-string v1, "th_loc_calculate"

    .line 3
    invoke-static {v1, v2, v3}, Lc/t/m/g/l4;->a(Ljava/lang/String;J)V

    .line 4
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public b(Lc/t/m/g/s;)V
    .locals 2

    .line 5
    iget-object v0, p0, Lc/t/m/g/r;->a:[B

    monitor-enter v0

    .line 6
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/r;->b:Lc/t/m/g/f0;

    invoke-virtual {v1, p1}, Lc/t/m/g/f0;->b(Lc/t/m/g/s;)V

    .line 7
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public c()I
    .locals 3

    .line 1
    iget-object v0, p0, Lc/t/m/g/r;->a:[B

    monitor-enter v0

    :try_start_0
    const-string v1, "th_loc_calculate"

    .line 2
    invoke-static {v1}, Lc/t/m/g/l4;->c(Ljava/lang/String;)Landroid/os/HandlerThread;

    move-result-object v1

    .line 4
    iget-object v2, p0, Lc/t/m/g/r;->b:Lc/t/m/g/f0;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v2, v1}, Lc/t/m/g/f0;->b(Landroid/os/Looper;)I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 5
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
