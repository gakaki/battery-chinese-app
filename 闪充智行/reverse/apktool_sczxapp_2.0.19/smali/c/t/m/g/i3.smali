.class public abstract Lc/t/m/g/i3;
.super Lc/t/m/g/l3;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/i3$a;
    }
.end annotation


# instance fields
.field public volatile c:Landroid/os/HandlerThread;

.field public volatile d:Lc/t/m/g/i3$a;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lc/t/m/g/l3;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lc/t/m/g/i3;->c:Landroid/os/HandlerThread;

    .line 3
    iput-object v0, p0, Lc/t/m/g/i3;->d:Lc/t/m/g/i3$a;

    return-void
.end method


# virtual methods
.method public a(J)V
    .locals 3

    .line 1
    iget-object v0, p0, Lc/t/m/g/l3;->b:[B

    monitor-enter v0

    .line 3
    :try_start_0
    iget-boolean v1, p0, Lc/t/m/g/l3;->a:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    .line 4
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_1

    .line 6
    :cond_0
    :try_start_2
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 7
    invoke-virtual {p0}, Lc/t/m/g/l3;->a()Ljava/lang/String;

    move-result-object v1

    const-string v2, "shutdown()"

    invoke-static {v1, v2}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_1
    invoke-virtual {p0}, Lc/t/m/g/l3;->c()V

    .line 9
    invoke-virtual {p0, p1, p2}, Lc/t/m/g/i3;->b(J)V

    const/4 p1, 0x0

    .line 10
    iput-boolean p1, p0, Lc/t/m/g/l3;->a:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    .line 12
    :try_start_3
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 13
    invoke-virtual {p0}, Lc/t/m/g/l3;->a()Ljava/lang/String;

    move-result-object p2

    const-string v1, "shutdown error."

    invoke-static {p2, v1, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 15
    :cond_2
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public abstract a(Landroid/os/Message;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public a(IJ)Z
    .locals 2

    .line 16
    iget-object v0, p0, Lc/t/m/g/l3;->b:[B

    monitor-enter v0

    .line 17
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/i3;->d:Lc/t/m/g/i3$a;

    invoke-static {v1, p1, p2, p3}, Lc/t/m/g/n4;->a(Landroid/os/Handler;IJ)Z

    move-result p1

    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    .line 18
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public a(Landroid/os/Message;J)Z
    .locals 2

    .line 19
    iget-object v0, p0, Lc/t/m/g/l3;->b:[B

    monitor-enter v0

    .line 20
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/i3;->d:Lc/t/m/g/i3$a;

    invoke-static {v1, p1, p2, p3}, Lc/t/m/g/n4;->a(Landroid/os/Handler;Landroid/os/Message;J)Z

    move-result p1

    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    .line 21
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public b(Landroid/os/Looper;)I
    .locals 5

    const-string v0, "th_"

    .line 1
    iget-object v1, p0, Lc/t/m/g/l3;->b:[B

    monitor-enter v1

    .line 2
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/l3;->b()Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_0

    .line 3
    monitor-exit v1

    return v3

    :cond_0
    const/4 v2, 0x1

    .line 5
    iput-boolean v2, p0, Lc/t/m/g/l3;->a:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 7
    :try_start_1
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 8
    invoke-virtual {p0}, Lc/t/m/g/l3;->a()Ljava/lang/String;

    move-result-object v2

    const-string v4, "startup()"

    invoke-static {v2, v4}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-nez p1, :cond_2

    .line 10
    new-instance p1, Landroid/os/HandlerThread;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lc/t/m/g/l3;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lc/t/m/g/i3;->c:Landroid/os/HandlerThread;

    .line 11
    iget-object p1, p0, Lc/t/m/g/i3;->c:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 14
    new-instance p1, Lc/t/m/g/i3$a;

    iget-object v0, p0, Lc/t/m/g/i3;->c:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lc/t/m/g/i3$a;-><init>(Lc/t/m/g/i3;Landroid/os/Looper;)V

    iput-object p1, p0, Lc/t/m/g/i3;->d:Lc/t/m/g/i3$a;

    goto :goto_0

    .line 16
    :cond_2
    new-instance v0, Lc/t/m/g/i3$a;

    invoke-direct {v0, p0, p1}, Lc/t/m/g/i3$a;-><init>(Lc/t/m/g/i3;Landroid/os/Looper;)V

    iput-object v0, p0, Lc/t/m/g/i3;->d:Lc/t/m/g/i3$a;

    .line 18
    :goto_0
    iget-object p1, p0, Lc/t/m/g/i3;->d:Lc/t/m/g/i3$a;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/t/m/g/l3;->a(Landroid/os/Looper;)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v1

    return p1

    :catchall_0
    move-exception p1

    .line 20
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 21
    invoke-virtual {p0}, Lc/t/m/g/l3;->a()Ljava/lang/String;

    move-result-object v0

    const-string v2, "startup error."

    invoke-static {v0, v2, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 22
    :cond_3
    monitor-exit v1

    return v3

    :catchall_1
    move-exception p1

    .line 24
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method public final b(J)V
    .locals 3

    .line 25
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/i3;->c:Landroid/os/HandlerThread;

    iget-object v1, p0, Lc/t/m/g/i3;->d:Lc/t/m/g/i3$a;

    const/4 v2, 0x0

    invoke-static {v0, v1, p1, p2, v2}, Lc/t/m/g/m4;->a(Landroid/os/HandlerThread;Landroid/os/Handler;JZ)V

    const/4 p1, 0x0

    .line 29
    iput-object p1, p0, Lc/t/m/g/i3;->c:Landroid/os/HandlerThread;

    .line 30
    iput-object p1, p0, Lc/t/m/g/i3;->d:Lc/t/m/g/i3$a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 32
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 33
    invoke-virtual {p0}, Lc/t/m/g/l3;->a()Ljava/lang/String;

    move-result-object p2

    const-string v0, "shutdown thread error."

    invoke-static {p2, v0, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public d()Landroid/os/Handler;
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/l3;->b:[B

    monitor-enter v0

    .line 2
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/i3;->d:Lc/t/m/g/i3$a;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 3
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public e()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 1
    invoke-virtual {p0, v0, v1}, Lc/t/m/g/i3;->a(J)V

    return-void
.end method

.method public f()I
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, v0}, Lc/t/m/g/i3;->b(Landroid/os/Looper;)I

    move-result v0

    return v0
.end method
