.class public Lc/t/m/g/v1;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static volatile e:Lc/t/m/g/v1;


# instance fields
.field public a:Lc/t/m/g/x1;

.field public final b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lc/t/m/g/a2;",
            ">;"
        }
    .end annotation
.end field

.field public volatile c:Z

.field public final d:Landroid/content/BroadcastReceiver;


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput-object v0, p0, Lc/t/m/g/v1;->a:Lc/t/m/g/x1;

    .line 17
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lc/t/m/g/v1;->b:Ljava/util/Map;

    const/4 v0, 0x0

    .line 160
    iput-boolean v0, p0, Lc/t/m/g/v1;->c:Z

    .line 204
    new-instance v0, Lc/t/m/g/v1$a;

    invoke-direct {v0, p0}, Lc/t/m/g/v1$a;-><init>(Lc/t/m/g/v1;)V

    iput-object v0, p0, Lc/t/m/g/v1;->d:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method public static a()Lc/t/m/g/v1;
    .locals 2

    .line 2
    sget-object v0, Lc/t/m/g/v1;->e:Lc/t/m/g/v1;

    if-nez v0, :cond_1

    .line 3
    const-class v0, Lc/t/m/g/v1;

    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lc/t/m/g/v1;->e:Lc/t/m/g/v1;

    if-nez v1, :cond_0

    .line 5
    new-instance v1, Lc/t/m/g/v1;

    invoke-direct {v1}, Lc/t/m/g/v1;-><init>()V

    sput-object v1, Lc/t/m/g/v1;->e:Lc/t/m/g/v1;

    .line 7
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 9
    :cond_1
    :goto_0
    sget-object v0, Lc/t/m/g/v1;->e:Lc/t/m/g/v1;

    return-object v0
.end method

.method public static synthetic a(Lc/t/m/g/v1;)Ljava/util/Map;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/v1;->b:Ljava/util/Map;

    return-object p0
.end method


# virtual methods
.method public declared-synchronized a(Lc/t/m/g/z1;)I
    .locals 3

    const-string v0, "registerReflow:"

    monitor-enter p0

    .line 12
    :try_start_0
    invoke-virtual {p0, p1}, Lc/t/m/g/v1;->b(Lc/t/m/g/z1;)I

    move-result v1

    .line 14
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p1, :cond_0

    const-string p1, "null"

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", regCode="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", mapSize="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lc/t/m/g/v1;->b:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Reflow"

    .line 15
    invoke-static {v0, p1}, Lc/t/m/g/u4;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "DataReflowMgr"

    invoke-static {v0, p1}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized a(Ljava/lang/String;)Lc/t/m/g/w1;
    .locals 1

    monitor-enter p0

    .line 33
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/v1;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lc/t/m/g/w1;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized a(Lc/t/m/g/x1;)V
    .locals 1

    monitor-enter p0

    .line 10
    :try_start_0
    iput-object p1, p0, Lc/t/m/g/v1;->a:Lc/t/m/g/x1;

    .line 11
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "DataReflowMgr"

    const-string v0, "init()"

    invoke-static {p1, v0}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized a(Ljava/lang/String;Lc/t/m/g/w1$a;J)V
    .locals 2

    const-string v0, "forceUpload:"

    monitor-enter p0

    .line 20
    :try_start_0
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DataReflowMgr"

    invoke-static {v1, v0}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const-string v0, "All"

    .line 22
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 23
    iget-object p1, p0, Lc/t/m/g/v1;->b:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 24
    iget-object v1, p0, Lc/t/m/g/v1;->b:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc/t/m/g/w1;

    if-eqz v0, :cond_1

    .line 26
    invoke-interface {v0, p2, p3, p4}, Lc/t/m/g/w1;->a(Lc/t/m/g/w1$a;J)V

    goto :goto_0

    .line 30
    :cond_2
    invoke-virtual {p0, p1}, Lc/t/m/g/v1;->a(Ljava/lang/String;)Lc/t/m/g/w1;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 32
    invoke-interface {p1, p2, p3, p4}, Lc/t/m/g/w1;->a(Lc/t/m/g/w1$a;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    monitor-enter p0

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    .line 17
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Lc/t/m/g/v1;->a(Ljava/lang/String;)Lc/t/m/g/w1;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 19
    invoke-interface {p1, p2}, Lc/t/m/g/w1;->a(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_2
    :goto_0
    monitor-exit p0

    return-void
.end method

.method public final b(Lc/t/m/g/z1;)I
    .locals 3

    const-string v0, "tx_loc_reflow"

    .line 34
    iget-object v1, p0, Lc/t/m/g/v1;->a:Lc/t/m/g/x1;

    if-nez v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    if-nez p1, :cond_1

    const-string v1, ""

    goto :goto_0

    .line 37
    :cond_1
    invoke-virtual {p1}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v1

    .line 38
    :goto_0
    invoke-static {v1}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_8

    const-string v2, "All"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    const-string v2, "^[A-Z][a-zA-Z0-9]*$"

    .line 39
    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 43
    :cond_2
    invoke-virtual {p1}, Lc/t/m/g/z1;->x()Z

    move-result v1

    if-nez v1, :cond_3

    const/4 p1, 0x3

    return p1

    .line 46
    :cond_3
    iget-object v1, p0, Lc/t/m/g/v1;->b:Ljava/util/Map;

    invoke-virtual {p1}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 p1, 0x4

    return p1

    .line 50
    :cond_4
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/v1;->b:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 51
    invoke-virtual {p0}, Lc/t/m/g/v1;->d()V

    :cond_5
    const/4 v1, 0x0

    .line 53
    iput-object v1, p1, Lc/t/m/g/z1;->a:Ljava/lang/String;

    .line 54
    new-instance v1, Lc/t/m/g/a2;

    invoke-direct {v1, p1}, Lc/t/m/g/a2;-><init>(Lc/t/m/g/z1;)V

    .line 56
    invoke-static {v0}, Lc/t/m/g/l4;->a(Ljava/lang/String;)Landroid/os/HandlerThread;

    move-result-object v2

    if-nez v2, :cond_6

    .line 58
    invoke-static {v0}, Lc/t/m/g/l4;->c(Ljava/lang/String;)Landroid/os/HandlerThread;

    move-result-object v2

    .line 60
    :cond_6
    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v1, v0}, Lc/t/m/g/i3;->b(Landroid/os/Looper;)I

    .line 62
    invoke-static {}, Lc/t/m/g/y4;->c()Lc/t/m/g/y4$a;

    move-result-object v0

    invoke-virtual {v1, v0}, Lc/t/m/g/a2;->a(Lc/t/m/g/y4$a;)V

    .line 64
    iget-object v0, p0, Lc/t/m/g/v1;->b:Ljava/util/Map;

    invoke-virtual {p1}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x0

    return p1

    :catchall_0
    move-exception v0

    .line 66
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v1

    if-eqz v1, :cond_7

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "register "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " error."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "DataReflowMgr"

    invoke-static {v1, p1, v0}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_7
    const/4 p1, 0x5

    return p1

    :cond_8
    :goto_1
    const/4 p1, 0x2

    return p1
.end method

.method public declared-synchronized b()Lc/t/m/g/x1;
    .locals 1

    monitor-enter p0

    .line 33
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/v1;->a:Lc/t/m/g/x1;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized b(Ljava/lang/String;)V
    .locals 3

    monitor-enter p0

    if-eqz p1, :cond_7

    .line 1
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/v1;->a:Lc/t/m/g/x1;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    :try_start_1
    const-string v0, "All"

    .line 5
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 6
    iget-object v0, p0, Lc/t/m/g/v1;->b:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 7
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 8
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 9
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/t/m/g/a2;

    if-eqz v1, :cond_1

    .line 11
    invoke-virtual {v1}, Lc/t/m/g/i3;->e()V

    .line 13
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 16
    :cond_2
    iget-object v0, p0, Lc/t/m/g/v1;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc/t/m/g/a2;

    if-eqz v0, :cond_3

    .line 18
    invoke-virtual {v0}, Lc/t/m/g/i3;->e()V

    .line 20
    :cond_3
    iget-object v0, p0, Lc/t/m/g/v1;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    :cond_4
    iget-object v0, p0, Lc/t/m/g/v1;->b:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 24
    invoke-virtual {p0}, Lc/t/m/g/v1;->c()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 27
    :try_start_2
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "DataReflowMgr"

    const-string v2, "unregisterReflow() error."

    invoke-static {v1, v2, v0}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 30
    :cond_5
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unregisterReflow:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", mapSize="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lc/t/m/g/v1;->b:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Reflow"

    .line 31
    invoke-static {v0, p1}, Lc/t/m/g/u4;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "DataReflowMgr"

    invoke-static {v0, p1}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_6
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1

    :cond_7
    :goto_2
    monitor-exit p0

    return-void
.end method

.method public final c()V
    .locals 5

    const-string v0, "DataReflowMgr"

    const-string v1, "tx_loc_reflow"

    .line 1
    iget-boolean v2, p0, Lc/t/m/g/v1;->c:Z

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 4
    iput-boolean v2, p0, Lc/t/m/g/v1;->c:Z

    .line 7
    :try_start_0
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "shutdownInner()"

    invoke-static {v0, v3}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    :cond_1
    invoke-static {v1}, Lc/t/m/g/l4;->a(Ljava/lang/String;)Landroid/os/HandlerThread;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 11
    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Thread;

    aput-object v3, v4, v2

    invoke-static {v4}, Lc/t/m/g/i5;->b([Ljava/lang/Thread;)V

    .line 13
    :cond_2
    invoke-static {v1}, Lc/t/m/g/l4;->b(Ljava/lang/String;)V

    .line 15
    iget-object v1, p0, Lc/t/m/g/v1;->a:Lc/t/m/g/x1;

    invoke-virtual {v1}, Lc/t/m/g/x1;->a()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lc/t/m/g/v1;->d:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v1

    .line 17
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 18
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "shutdownInner() error."

    invoke-static {v0, v2, v1}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public final d()V
    .locals 4

    const-string v0, "DataReflowMgr"

    .line 1
    iget-boolean v1, p0, Lc/t/m/g/v1;->c:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 4
    iput-boolean v1, p0, Lc/t/m/g/v1;->c:Z

    .line 6
    :try_start_0
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "startInner()"

    invoke-static {v0, v2}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string v2, "tx_loc_reflow"

    .line 7
    invoke-static {v2}, Lc/t/m/g/l4;->c(Ljava/lang/String;)Landroid/os/HandlerThread;

    move-result-object v2

    .line 8
    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Thread;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v1}, Lc/t/m/g/i5;->a([Ljava/lang/Thread;)V

    .line 10
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 11
    iget-object v2, p0, Lc/t/m/g/v1;->a:Lc/t/m/g/x1;

    invoke-virtual {v2}, Lc/t/m/g/x1;->a()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lc/t/m/g/v1;->d:Landroid/content/BroadcastReceiver;

    invoke-virtual {v2, v3, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v1

    .line 13
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "startInner() error."

    invoke-static {v0, v2, v1}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-void
.end method
