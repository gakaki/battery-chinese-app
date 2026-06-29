.class public final Lcom/amap/api/col/3l/kh;
.super Ljava/lang/Object;
.source "RssiManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/kh$b;,
        Lcom/amap/api/col/3l/kh$a;
    }
.end annotation


# direct methods
.method public static a(II)J
    .locals 4

    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    const/16 p0, 0x20

    shl-long/2addr v0, p0

    int-to-long p0, p1

    and-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method public static declared-synchronized a(J)S
    .locals 2

    const-class v0, Lcom/amap/api/col/3l/kh;

    monitor-enter v0

    .line 76
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3l/kg;->a()Lcom/amap/api/col/3l/kg;

    move-result-object v1

    invoke-virtual {v1, p0, p1}, Lcom/amap/api/col/3l/kg;->a(J)S

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized a(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3l/kl;",
            ">;)V"
        }
    .end annotation

    const-class v0, Lcom/amap/api/col/3l/kh;

    monitor-enter v0

    if-eqz p0, :cond_6

    .line 26
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    .line 29
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 30
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3l/kl;

    .line 31
    instance-of v3, v2, Lcom/amap/api/col/3l/kn;

    if-eqz v3, :cond_2

    .line 32
    check-cast v2, Lcom/amap/api/col/3l/kn;

    .line 33
    new-instance v3, Lcom/amap/api/col/3l/kh$a;

    iget v4, v2, Lcom/amap/api/col/3l/kn;->j:I

    iget v5, v2, Lcom/amap/api/col/3l/kn;->k:I

    iget v2, v2, Lcom/amap/api/col/3l/kn;->c:I

    invoke-direct {v3, v4, v5, v2}, Lcom/amap/api/col/3l/kh$a;-><init>(III)V

    .line 34
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 35
    :cond_2
    instance-of v3, v2, Lcom/amap/api/col/3l/ko;

    if-eqz v3, :cond_3

    .line 36
    check-cast v2, Lcom/amap/api/col/3l/ko;

    .line 37
    new-instance v3, Lcom/amap/api/col/3l/kh$a;

    iget v4, v2, Lcom/amap/api/col/3l/ko;->j:I

    iget v5, v2, Lcom/amap/api/col/3l/ko;->k:I

    iget v2, v2, Lcom/amap/api/col/3l/ko;->c:I

    invoke-direct {v3, v4, v5, v2}, Lcom/amap/api/col/3l/kh$a;-><init>(III)V

    .line 38
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 39
    :cond_3
    instance-of v3, v2, Lcom/amap/api/col/3l/kp;

    if-eqz v3, :cond_4

    .line 40
    check-cast v2, Lcom/amap/api/col/3l/kp;

    .line 41
    new-instance v3, Lcom/amap/api/col/3l/kh$a;

    iget v4, v2, Lcom/amap/api/col/3l/kp;->j:I

    iget v5, v2, Lcom/amap/api/col/3l/kp;->k:I

    iget v2, v2, Lcom/amap/api/col/3l/kp;->c:I

    invoke-direct {v3, v4, v5, v2}, Lcom/amap/api/col/3l/kh$a;-><init>(III)V

    .line 42
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 43
    :cond_4
    instance-of v3, v2, Lcom/amap/api/col/3l/km;

    if-eqz v3, :cond_1

    .line 44
    check-cast v2, Lcom/amap/api/col/3l/km;

    .line 45
    new-instance v3, Lcom/amap/api/col/3l/kh$a;

    iget v4, v2, Lcom/amap/api/col/3l/km;->k:I

    iget v5, v2, Lcom/amap/api/col/3l/km;->l:I

    iget v2, v2, Lcom/amap/api/col/3l/km;->c:I

    invoke-direct {v3, v4, v5, v2}, Lcom/amap/api/col/3l/kh$a;-><init>(III)V

    .line 46
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 50
    :cond_5
    invoke-static {}, Lcom/amap/api/col/3l/kg;->a()Lcom/amap/api/col/3l/kg;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/amap/api/col/3l/kg;->a(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 27
    :cond_6
    :goto_1
    monitor-exit v0

    return-void
.end method

.method public static declared-synchronized b(J)S
    .locals 2

    const-class v0, Lcom/amap/api/col/3l/kh;

    monitor-enter v0

    .line 85
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3l/kg;->a()Lcom/amap/api/col/3l/kg;

    move-result-object v1

    invoke-virtual {v1, p0, p1}, Lcom/amap/api/col/3l/kg;->b(J)S

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized b(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3l/ks;",
            ">;)V"
        }
    .end annotation

    const-class v0, Lcom/amap/api/col/3l/kh;

    monitor-enter v0

    if-eqz p0, :cond_2

    .line 59
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 62
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 63
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3l/ks;

    .line 64
    new-instance v3, Lcom/amap/api/col/3l/kh$b;

    iget-wide v4, v2, Lcom/amap/api/col/3l/ks;->a:J

    iget v2, v2, Lcom/amap/api/col/3l/ks;->c:I

    invoke-direct {v3, v4, v5, v2}, Lcom/amap/api/col/3l/kh$b;-><init>(JI)V

    .line 65
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 67
    :cond_1
    invoke-static {}, Lcom/amap/api/col/3l/kg;->a()Lcom/amap/api/col/3l/kg;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/amap/api/col/3l/kg;->b(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 60
    :cond_2
    :goto_1
    monitor-exit v0

    return-void
.end method
