.class public Lc/t/m/g/h6;
.super Ljava/lang/Object;
.source "TML"


# direct methods
.method public static declared-synchronized a()Lc/t/m/g/h3;
    .locals 3

    const-class v0, Lc/t/m/g/h6;

    monitor-enter v0

    :try_start_0
    const-string v1, "LAZYPOSMTENCRY"

    const/4 v2, 0x0

    .line 1
    invoke-static {v1, v2}, Lc/t/m/g/z3;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/t/m/g/h3;

    if-nez v1, :cond_0

    .line 3
    invoke-static {}, Lc/t/m/g/p2;->a()Lc/t/m/g/p2;

    move-result-object v1

    sget-object v2, Lc/t/m/g/g3$a;->d:Lc/t/m/g/g3$a;

    invoke-virtual {v1, v2}, Lc/t/m/g/p2;->a(Lc/t/m/g/g3$a;)Lc/t/m/g/h3;

    move-result-object v1

    const-string v2, "LAZYPOSMTENCRY"

    .line 4
    invoke-static {v2, v1}, Lc/t/m/g/z3;->b(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
