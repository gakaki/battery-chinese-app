.class public Lc/t/m/g/x6;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/x6$a;
    }
.end annotation


# instance fields
.field public a:Lc/t/m/g/x6$a;

.field public b:Landroid/os/HandlerThread;

.field public c:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/x6;)Lc/t/m/g/x6$a;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/x6;->a:Lc/t/m/g/x6$a;

    return-object p0
.end method

.method public static synthetic b(Lc/t/m/g/x6;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lc/t/m/g/x6;->c:Z

    return p0
.end method


# virtual methods
.method public a()V
    .locals 2

    .line 19
    iget-boolean v0, p0, Lc/t/m/g/x6;->c:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lc/t/m/g/x6;->c:Z

    .line 23
    iget-object v0, p0, Lc/t/m/g/x6;->a:Lc/t/m/g/x6$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 24
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 25
    iput-object v1, p0, Lc/t/m/g/x6;->a:Lc/t/m/g/x6$a;

    .line 27
    :cond_1
    iget-object v0, p0, Lc/t/m/g/x6;->b:Landroid/os/HandlerThread;

    if-eqz v0, :cond_2

    .line 28
    iput-object v1, p0, Lc/t/m/g/x6;->b:Landroid/os/HandlerThread;

    :cond_2
    :goto_0
    return-void
.end method

.method public a(I)V
    .locals 3

    .line 29
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ThreadPool Status: AliveThreadCount:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    invoke-static {}, Lc/t/m/g/h5;->b()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ActiveThreadCount:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    invoke-static {p1}, Lc/t/m/g/h5;->a(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", QueSize:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    invoke-static {p1}, Lc/t/m/g/h5;->g(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", MaxCostTime:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    invoke-static {p1}, Lc/t/m/g/h5;->e(I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", AvgCostTime:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    invoke-static {p1}, Lc/t/m/g/h5;->b(I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", CompletedTaskCount:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    invoke-static {p1}, Lc/t/m/g/h5;->d(I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", TaskCount:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    invoke-static {p1}, Lc/t/m/g/h5;->i(I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", MaxQueWaitTime:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    invoke-static {p1}, Lc/t/m/g/h5;->f(I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", AvgQueWaitTime:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    invoke-static {p1}, Lc/t/m/g/h5;->c(I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ThreadPoolUtil"

    .line 39
    invoke-static {v0, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public a(Landroid/os/Looper;)V
    .locals 2

    .line 2
    iget-boolean v0, p0, Lc/t/m/g/x6;->c:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Lc/t/m/g/x6;->c:Z

    .line 6
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    const-string v1, "TxThreadPoolManger"

    if-eqz v0, :cond_1

    const-string v0, "TxThreadPoolManger startup"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_1
    iget-object v0, p0, Lc/t/m/g/x6;->a:Lc/t/m/g/x6$a;

    if-nez v0, :cond_4

    if-eqz p1, :cond_2

    .line 9
    new-instance v0, Lc/t/m/g/x6$a;

    invoke-direct {v0, p0, p1}, Lc/t/m/g/x6$a;-><init>(Lc/t/m/g/x6;Landroid/os/Looper;)V

    iput-object v0, p0, Lc/t/m/g/x6;->a:Lc/t/m/g/x6$a;

    goto :goto_0

    .line 11
    :cond_2
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "thread-thPoolMange"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lc/t/m/g/x6;->b:Landroid/os/HandlerThread;

    .line 12
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 13
    iget-object p1, p0, Lc/t/m/g/x6;->b:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    .line 14
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "thpHandler create on thread-thPoolMange thread"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    :cond_3
    new-instance v0, Lc/t/m/g/x6$a;

    invoke-direct {v0, p0, p1}, Lc/t/m/g/x6$a;-><init>(Lc/t/m/g/x6;Landroid/os/Looper;)V

    iput-object v0, p0, Lc/t/m/g/x6;->a:Lc/t/m/g/x6$a;

    .line 18
    :cond_4
    :goto_0
    iget-object p1, p0, Lc/t/m/g/x6;->a:Lc/t/m/g/x6$a;

    const/16 v0, 0x3e9

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method
