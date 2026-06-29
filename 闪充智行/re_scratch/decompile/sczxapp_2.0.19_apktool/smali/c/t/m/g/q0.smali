.class public Lc/t/m/g/q0;
.super Lc/t/m/g/k3;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/q0$b;,
        Lc/t/m/g/q0$c;
    }
.end annotation


# static fields
.field public static volatile g:Lc/t/m/g/q0; = null

.field public static h:Landroid/content/Context; = null

.field public static i:Z = true


# instance fields
.field public volatile c:Z

.field public volatile d:Lc/t/m/g/v2;

.field public volatile e:Landroid/os/Handler;

.field public volatile f:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lc/t/m/g/k3;-><init>()V

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lc/t/m/g/q0;->c:Z

    .line 7
    sget-object v0, Lc/t/m/g/v2;->a:Lc/t/m/g/v2;

    iput-object v0, p0, Lc/t/m/g/q0;->d:Lc/t/m/g/v2;

    .line 14
    sget-object v0, Lc/t/m/g/q0;->h:Landroid/content/Context;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    return-void

    .line 15
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Please invoke initial(context,...) first when app started!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic a(Lc/t/m/g/q0;)J
    .locals 2

    .line 2
    invoke-virtual {p0}, Lc/t/m/g/q0;->h()J

    move-result-wide v0

    return-wide v0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 4
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 7
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lc/t/m/g/q0;->h:Landroid/content/Context;

    .line 8
    invoke-static {p0}, Lc/t/m/g/x3;->a(Landroid/content/Context;)V

    .line 9
    invoke-static {p1}, Lc/t/m/g/s0;->a(Ljava/lang/String;)V

    .line 10
    invoke-static {p1, p2}, Lc/t/m/g/r0;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 11
    sput-boolean p0, Lc/t/m/g/q0;->i:Z

    .line 13
    new-instance p0, Lc/t/m/g/q0$a;

    invoke-direct {p0}, Lc/t/m/g/q0$a;-><init>()V

    invoke-static {p0}, Lc/t/m/g/h5;->a(Lc/t/m/g/r4;)V

    return-void

    .line 14
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "context cannot be null!"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static a(Ljava/lang/String;)V
    .locals 0

    .line 15
    invoke-static {p0}, Lc/t/m/g/r0;->f(Ljava/lang/String;)V

    return-void
.end method

.method public static a(Ljava/util/HashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 3
    invoke-static {p0}, Lc/t/m/g/r0;->a(Ljava/util/HashMap;)V

    return-void
.end method

.method public static synthetic a(Z)Z
    .locals 0

    .line 1
    sput-boolean p0, Lc/t/m/g/q0;->i:Z

    return p0
.end method

.method public static synthetic b(Lc/t/m/g/q0;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/q0;->j()V

    return-void
.end method

.method public static synthetic c(Lc/t/m/g/q0;)Lc/t/m/g/v2;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/q0;->d:Lc/t/m/g/v2;

    return-object p0
.end method

.method public static synthetic d(Lc/t/m/g/q0;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lc/t/m/g/q0;->c:Z

    return p0
.end method

.method public static synthetic e(Lc/t/m/g/q0;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/q0;->f:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic g()Z
    .locals 1

    .line 1
    sget-boolean v0, Lc/t/m/g/q0;->i:Z

    return v0
.end method

.method public static declared-synchronized i()Lc/t/m/g/q0;
    .locals 3

    const-class v0, Lc/t/m/g/q0;

    monitor-enter v0

    .line 1
    :try_start_0
    sget-object v1, Lc/t/m/g/q0;->g:Lc/t/m/g/q0;

    if-nez v1, :cond_1

    .line 2
    const-class v1, Lc/t/m/g/q0;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 3
    :try_start_1
    sget-object v2, Lc/t/m/g/q0;->g:Lc/t/m/g/q0;

    if-nez v2, :cond_0

    .line 4
    new-instance v2, Lc/t/m/g/q0;

    invoke-direct {v2}, Lc/t/m/g/q0;-><init>()V

    sput-object v2, Lc/t/m/g/q0;->g:Lc/t/m/g/q0;

    .line 6
    :cond_0
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v2

    .line 8
    :cond_1
    :goto_0
    sget-object v1, Lc/t/m/g/q0;->g:Lc/t/m/g/q0;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v0

    return-object v1

    :catchall_1
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 1

    const-string v0, "TxCC"

    return-object v0
.end method

.method public final a(J)V
    .locals 5

    .line 21
    iget-object v0, p0, Lc/t/m/g/q0;->e:Landroid/os/Handler;

    if-nez v0, :cond_0

    return-void

    .line 22
    :cond_0
    iget-object v0, p0, Lc/t/m/g/q0;->e:Landroid/os/Handler;

    new-instance v1, Lc/t/m/g/q0$c;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lc/t/m/g/q0$c;-><init>(Lc/t/m/g/q0;Lc/t/m/g/q0$a;)V

    const-wide/16 v2, 0x0

    cmp-long v4, p1, v2

    if-gez v4, :cond_1

    move-wide p1, v2

    :cond_1
    invoke-static {v0, v1, p1, p2}, Lc/t/m/g/n4;->a(Landroid/os/Handler;Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    :try_start_0
    const-string v0, "SET_CC_USE_HTTPS"

    .line 16
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 17
    invoke-static {p2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lc/t/m/g/q0;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 20
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "set setting data["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "] error."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TxCC"

    invoke-static {p2, p1, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 0

    .line 2
    iput-object p1, p0, Lc/t/m/g/q0;->f:Ljava/lang/String;

    return-void
.end method

.method public d()V
    .locals 4

    const-string v0, "TxCC"

    .line 2
    :try_start_0
    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    move-result-object v1

    invoke-virtual {v1}, Lc/t/m/g/r0;->f()V

    const-string v1, "shutdown:pull immediately"

    .line 3
    invoke-static {v0, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    iget-object v1, p0, Lc/t/m/g/q0;->e:Landroid/os/Handler;

    invoke-static {v1}, Lc/t/m/g/n4;->b(Landroid/os/Handler;)V

    const-wide/16 v1, 0x0

    .line 6
    invoke-virtual {p0, v1, v2}, Lc/t/m/g/q0;->a(J)V

    const-string v1, "th_loc_extra"

    const-wide/16 v2, 0x64

    .line 7
    invoke-static {v1, v2, v3}, Lc/t/m/g/l4;->a(Ljava/lang/String;J)V

    const/4 v1, 0x0

    .line 8
    iput-object v1, p0, Lc/t/m/g/q0;->e:Landroid/os/Handler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v1

    const-string v2, "shutdown error."

    .line 10
    invoke-static {v0, v2, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public f()I
    .locals 2

    const-string v0, "th_loc_extra"

    .line 1
    invoke-static {v0}, Lc/t/m/g/l4;->c(Ljava/lang/String;)Landroid/os/HandlerThread;

    move-result-object v0

    .line 2
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lc/t/m/g/q0;->e:Landroid/os/Handler;

    const-wide/16 v0, 0x1388

    .line 3
    invoke-virtual {p0, v0, v1}, Lc/t/m/g/q0;->a(J)V

    const/4 v0, 0x0

    return v0
.end method

.method public final h()J
    .locals 6

    .line 1
    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    move-result-object v0

    const-string v1, "cc_req_interval"

    .line 2
    invoke-virtual {v0, v1}, Lc/t/m/g/r0;->d(Ljava/lang/String;)J

    move-result-wide v0

    .line 3
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getDelayTime->cc interval: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ", maxInterval: cc_req_interval"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TxCC"

    invoke-static {v3, v2}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/32 v4, 0x5265c00

    cmp-long v2, v0, v4

    if-lez v2, :cond_0

    move-wide v0, v4

    :cond_0
    const-wide/32 v4, 0x1b7740

    cmp-long v2, v0, v4

    if-gez v2, :cond_1

    move-wide v0, v4

    .line 14
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "getDelayTime->getDelayTime: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-wide v0
.end method

.method public final j()V
    .locals 6

    .line 1
    const-string v0, "TxCC"

    .line 0
    const-string v1, "schedule : locVer["

    .line 1
    :try_start_0
    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    move-result-object v2

    const-string v3, "cc_version"

    invoke-virtual {v2, v3}, Lc/t/m/g/r0;->c(Ljava/lang/String;)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    const-wide/32 v3, 0xa4cb80

    goto :goto_0

    .line 8
    :cond_0
    invoke-virtual {p0}, Lc/t/m/g/q0;->h()J

    move-result-wide v3

    .line 10
    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "],delayTime["

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    invoke-virtual {p0, v3, v4}, Lc/t/m/g/q0;->a(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v1

    const-string v2, "startSchedule error."

    .line 13
    invoke-static {v0, v2, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
