.class public Lc/t/m/g/k5;
.super Lc/t/m/g/z1;
.source "TML"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lc/t/m/g/z1;-><init>()V

    return-void
.end method


# virtual methods
.method public A()Z
    .locals 1

    .line 1
    invoke-super {p0}, Lc/t/m/g/z1;->A()Z

    move-result v0

    return v0
.end method

.method public a()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-super {p0}, Lc/t/m/g/z1;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public a(Lc/t/m/g/z1$a;)V
    .locals 0

    .line 20
    invoke-super {p0, p1}, Lc/t/m/g/z1;->a(Lc/t/m/g/z1$a;)V

    return-void
.end method

.method public a(Ljava/lang/String;)Z
    .locals 0

    .line 21
    invoke-super {p0, p1}, Lc/t/m/g/z1;->a(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public a([B)[B
    .locals 6

    .line 2
    invoke-static {}, Lc/t/m/g/v5;->c()Lc/t/m/g/v5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/v5;->b()Lc/t/m/g/h3;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 3
    invoke-static {p1}, Lc/t/m/g/b5;->a([B)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 6
    invoke-interface {v0, p1, v1}, Lc/t/m/g/h3;->a([BZ)[B

    move-result-object v0

    .line 7
    invoke-static {v0}, Lc/t/m/g/b5;->a([B)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 8
    sget-object p1, Lc/t/m/g/r3;->a:[B

    return-object p1

    .line 11
    :cond_1
    array-length v1, v0

    .line 12
    invoke-static {v1}, Lc/t/m/g/v3;->a(I)[B

    move-result-object v2

    const/4 v3, 0x4

    add-int/2addr v1, v3

    .line 13
    new-array v4, v1, [B

    const/4 v5, 0x0

    .line 14
    invoke-static {v2, v5, v4, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 15
    array-length v2, v0

    invoke-static {v0, v5, v4, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "CoreLog,[src,enc]=["

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CBUF"

    .line 18
    invoke-static {v0, p1}, Lc/t/m/g/u4;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v4

    .line 19
    :cond_2
    :goto_0
    sget-object p1, Lc/t/m/g/r3;->a:[B

    return-object p1
.end method

.method public b()J
    .locals 2

    const-wide/32 v0, 0x124f80

    return-wide v0
.end method

.method public c()J
    .locals 2

    const-wide/32 v0, 0x337f9800

    return-wide v0
.end method

.method public d()Lc/t/m/g/v2;
    .locals 1

    .line 1
    invoke-super {p0}, Lc/t/m/g/z1;->d()Lc/t/m/g/v2;

    move-result-object v0

    return-object v0
.end method

.method public e()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-super {p0}, Lc/t/m/g/z1;->e()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public f()I
    .locals 1

    const v0, 0xc800

    return v0
.end method

.method public g()I
    .locals 1

    .line 1
    invoke-super {p0}, Lc/t/m/g/z1;->g()I

    move-result v0

    return v0
.end method

.method public h()J
    .locals 2

    const-wide/32 v0, 0x3200000

    return-wide v0
.end method

.method public i()I
    .locals 1

    const/4 v0, 0x5

    return v0
.end method

.method public j()J
    .locals 2

    const-wide/32 v0, 0x19000

    return-wide v0
.end method

.method public k()Ljava/lang/String;
    .locals 1

    const-string v0, "$"

    return-object v0
.end method

.method public l()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-super {p0}, Lc/t/m/g/z1;->l()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public m()Ljava/lang/String;
    .locals 1

    const-string v0, "CoreLog"

    return-object v0
.end method

.method public n()J
    .locals 2

    const-wide/32 v0, 0x6400000

    return-wide v0
.end method

.method public o()Lc/t/m/g/z1$c;
    .locals 1

    .line 1
    sget-object v0, Lc/t/m/g/z1$c;->c:Lc/t/m/g/z1$c;

    return-object v0
.end method

.method public p()[J
    .locals 1

    const/4 v0, 0x2

    .line 1
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x19000
        0x6400000
    .end array-data
.end method

.method public q()[J
    .locals 1

    const/4 v0, 0x2

    .line 1
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0xa00000
        0x1f400000
    .end array-data
.end method

.method public r()J
    .locals 2

    .line 1
    invoke-super {p0}, Lc/t/m/g/z1;->r()J

    move-result-wide v0

    return-wide v0
.end method

.method public s()Lc/t/m/g/z1$b;
    .locals 1

    .line 1
    sget-object v0, Lc/t/m/g/z1$b;->b:Lc/t/m/g/z1$b;

    return-object v0
.end method

.method public t()Ljava/lang/String;
    .locals 1

    const-string v0, "https://cs.map.qq.com/atta?type=1&multi=1"

    return-object v0
.end method

.method public u()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-super {p0}, Lc/t/m/g/z1;->u()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public v()Ljava/lang/String;
    .locals 5

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LOC_CORE,"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lc/t/m/g/b8;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :try_start_0
    const-string v1, "CoreLogHeader"

    .line 3
    invoke-static {v1, v0}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    invoke-static {}, Lc/t/m/g/l5;->k()Lc/t/m/g/l5;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "SYSTEM"

    :try_start_1
    invoke-static {}, Lc/t/m/g/b8;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lc/t/m/g/l5;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    invoke-static {}, Lc/t/m/g/l5;->k()Lc/t/m/g/l5;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v2, "PERMISSION"

    :try_start_2
    invoke-static {}, Lc/t/m/g/s4;->a()Lc/t/m/g/s4;

    move-result-object v3

    invoke-static {}, Lc/t/m/g/x3;->a()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v3, v4}, Lc/t/m/g/s4;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lc/t/m/g/l5;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object v0

    :catchall_0
    move-exception v1

    .line 7
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "ReflowCoreLogConfig"

    const-string v3, "insertBufferHeaderEveryTime error."

    invoke-static {v2, v3, v1}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-object v0
.end method

.method public w()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-super {p0}, Lc/t/m/g/z1;->w()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public x()Z
    .locals 2

    .line 1
    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    move-result-object v0

    const-string v1, "start_core_log"

    invoke-virtual {v0, v1}, Lc/t/m/g/r0;->b(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->startCoreLog:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public y()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public z()V
    .locals 0

    .line 1
    invoke-super {p0}, Lc/t/m/g/z1;->z()V

    return-void
.end method
