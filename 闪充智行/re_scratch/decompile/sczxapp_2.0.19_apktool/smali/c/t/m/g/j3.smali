.class public abstract Lc/t/m/g/j3;
.super Lc/t/m/g/k3;
.source "TML"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lc/t/m/g/k3;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/os/Looper;)I
    .locals 3

    .line 1
    iget-object v0, p0, Lc/t/m/g/k3;->b:[B

    monitor-enter v0

    .line 2
    :try_start_0
    iget-boolean v1, p0, Lc/t/m/g/k3;->a:Z

    if-eqz v1, :cond_0

    const/4 p1, -0x1

    .line 3
    monitor-exit v0

    return p1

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
    invoke-virtual {p0, p1}, Lc/t/m/g/j3;->b(Landroid/os/Looper;)I

    move-result p1

    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    .line 9
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public abstract b(Landroid/os/Looper;)I
.end method

.method public e()I
    .locals 1

    .line 1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {p0, v0}, Lc/t/m/g/j3;->a(Landroid/os/Looper;)I

    move-result v0

    return v0
.end method

.method public f()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
