.class public abstract Lc/t/m/g/k3;
.super Ljava/lang/Object;
.source "TML"


# instance fields
.field public volatile a:Z

.field public final b:[B


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lc/t/m/g/k3;->a:Z

    .line 3
    new-array v0, v0, [B

    iput-object v0, p0, Lc/t/m/g/k3;->b:[B

    return-void
.end method


# virtual methods
.method public abstract a()Ljava/lang/String;
.end method

.method public b()Z
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/k3;->b:[B

    monitor-enter v0

    .line 2
    :try_start_0
    iget-boolean v1, p0, Lc/t/m/g/k3;->a:Z

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 3
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public c()V
    .locals 3

    .line 1
    iget-object v0, p0, Lc/t/m/g/k3;->b:[B

    monitor-enter v0

    .line 2
    :try_start_0
    iget-boolean v1, p0, Lc/t/m/g/k3;->a:Z

    if-nez v1, :cond_0

    .line 3
    monitor-exit v0

    return-void

    .line 5
    :cond_0
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 6
    invoke-virtual {p0}, Lc/t/m/g/k3;->a()Ljava/lang/String;

    move-result-object v1

    const-string v2, "shutdown()"

    invoke-static {v1, v2}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_1
    invoke-virtual {p0}, Lc/t/m/g/k3;->d()V

    const/4 v1, 0x0

    .line 8
    iput-boolean v1, p0, Lc/t/m/g/k3;->a:Z

    .line 9
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public abstract d()V
.end method

.method public e()I
    .locals 3

    .line 1
    iget-object v0, p0, Lc/t/m/g/k3;->b:[B

    monitor-enter v0

    .line 2
    :try_start_0
    iget-boolean v1, p0, Lc/t/m/g/k3;->a:Z

    if-eqz v1, :cond_0

    const/4 v1, -0x1

    .line 3
    monitor-exit v0

    return v1

    :cond_0
    const/4 v1, 0x1

    .line 5
    iput-boolean v1, p0, Lc/t/m/g/k3;->a:Z

    .line 6
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 7
    invoke-virtual {p0}, Lc/t/m/g/k3;->a()Ljava/lang/String;

    move-result-object v1

    const-string v2, "startup()"

    invoke-static {v1, v2}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_1
    invoke-virtual {p0}, Lc/t/m/g/k3;->f()I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 9
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public abstract f()I
.end method
