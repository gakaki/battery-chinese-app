.class public Lc/t/m/g/y0;
.super Lc/t/m/g/r4;
.source "TML"


# virtual methods
.method public declared-synchronized a(ZLjava/lang/String;Ljava/lang/String;JJZ)V
    .locals 0

    monitor-enter p0

    const/4 p1, 0x0

    :try_start_0
    throw p1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public a(Ljava/lang/String;Z)Z
    .locals 0

    const/4 p1, 0x0

    throw p1
.end method
