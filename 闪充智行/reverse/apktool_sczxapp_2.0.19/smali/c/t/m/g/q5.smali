.class public Lc/t/m/g/q5;
.super Lc/t/m/g/z1;
.source "TML"


# static fields
.field public static g:Ljava/text/SimpleDateFormat;


# instance fields
.field public final f:Ljava/util/Date;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "yyyyMMdd-HHmmss"

    .line 1
    invoke-static {v0}, Lc/t/m/g/c4;->b(Ljava/lang/String;)Ljava/text/SimpleDateFormat;

    move-result-object v0

    sput-object v0, Lc/t/m/g/q5;->g:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lc/t/m/g/z1;-><init>()V

    .line 81
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, p0, Lc/t/m/g/q5;->f:Ljava/util/Date;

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

.method public C()Ljava/lang/String;
    .locals 1

    const-string v0, "1\t"

    return-object v0
.end method

.method public D()Ljava/lang/String;
    .locals 5

    .line 1
    invoke-static {}, Lc/t/m/g/v1;->a()Lc/t/m/g/v1;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/v1;->b()Lc/t/m/g/x1;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Lc/t/m/g/x1;->c()Lc/t/m/g/x1$b;

    move-result-object v1

    .line 3
    invoke-virtual {v0}, Lc/t/m/g/x1;->b()Lc/t/m/g/x1$a;

    move-result-object v0

    .line 4
    iget-object v2, p0, Lc/t/m/g/q5;->f:Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/util/Date;->setTime(J)V

    .line 5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 6
    sget-object v3, Lc/t/m/g/q5;->g:Ljava/text/SimpleDateFormat;

    iget-object v4, p0, Lc/t/m/g/q5;->f:Ljava/util/Date;

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x2c

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 7
    invoke-interface {v1}, Lc/t/m/g/x1$b;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 8
    invoke-static {}, Lc/t/m/g/u5;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 9
    invoke-static {}, Lc/t/m/g/u5;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 10
    invoke-interface {v0}, Lc/t/m/g/x1$a;->e()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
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

    .line 6
    invoke-super {p0, p1}, Lc/t/m/g/z1;->a(Lc/t/m/g/z1$a;)V

    return-void
.end method

.method public a(Ljava/lang/String;)Z
    .locals 0

    .line 7
    invoke-super {p0, p1}, Lc/t/m/g/z1;->a(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public a([B)[B
    .locals 2

    .line 2
    invoke-static {}, Lc/t/m/g/h6;->a()Lc/t/m/g/h3;

    move-result-object v0

    const/4 v1, 0x1

    .line 3
    invoke-interface {v0, p1, v1}, Lc/t/m/g/h3;->a([BZ)[B

    move-result-object p1

    .line 4
    invoke-static {p1}, Lc/t/m/g/b5;->a([B)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5
    sget-object p1, Lc/t/m/g/r3;->a:[B

    :cond_0
    return-object p1
.end method

.method public b()J
    .locals 2

    const-wide/32 v0, 0x124f80

    return-wide v0
.end method

.method public c()J
    .locals 2

    const-wide/32 v0, 0x5265c00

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

    const-string v0, "Stat"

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

    const-string v0, "https://cs.map.qq.com/backflow/trajectory_uni"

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

    const-string v0, "head:"

    .line 1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lc/t/m/g/q5;->C()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Stat,"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/q5;->D()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ReflowStatisticsLogConfig"

    .line 3
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    invoke-static {}, Lc/t/m/g/r5;->k()Lc/t/m/g/r5;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, "SYSTEM"

    :try_start_1
    invoke-static {}, Lc/t/m/g/b8;->c()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lc/t/m/g/r5;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v1

    :catchall_0
    move-exception v0

    .line 6
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "insertBufferHeaderEveryTime error."

    invoke-static {v2, v3, v0}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-object v1
.end method

.method public w()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-super {p0}, Lc/t/m/g/z1;->w()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public x()Z
    .locals 1

    .line 1
    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/o8;->b()Z

    move-result v0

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
