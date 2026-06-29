.class public Lc/t/m/g/m5;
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

    .line 17
    invoke-super {p0, p1}, Lc/t/m/g/z1;->a(Lc/t/m/g/z1$a;)V

    return-void
.end method

.method public a(Ljava/lang/String;)Z
    .locals 0

    .line 18
    invoke-super {p0, p1}, Lc/t/m/g/z1;->a(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public a([B)[B
    .locals 4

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

    move-result-object p1

    .line 7
    invoke-static {p1}, Lc/t/m/g/b5;->a([B)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 8
    sget-object p1, Lc/t/m/g/r3;->a:[B

    return-object p1

    .line 11
    :cond_1
    array-length v0, p1

    .line 12
    invoke-static {v0}, Lc/t/m/g/v3;->a(I)[B

    move-result-object v1

    const/4 v2, 0x4

    add-int/2addr v0, v2

    .line 13
    new-array v0, v0, [B

    const/4 v3, 0x0

    .line 14
    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 15
    array-length v1, p1

    invoke-static {p1, v3, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0

    .line 16
    :cond_2
    :goto_0
    sget-object p1, Lc/t/m/g/r3;->a:[B

    return-object p1
.end method

.method public b()J
    .locals 2

    const-wide/32 v0, 0x493e0

    return-wide v0
.end method

.method public c()J
    .locals 2

    const-wide/32 v0, 0xf731400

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

    const-wide/32 v0, 0x1f400000

    return-wide v0
.end method

.method public i()I
    .locals 1

    const/4 v0, 0x6

    return v0
.end method

.method public j()J
    .locals 2

    const-wide/32 v0, 0x96000

    return-wide v0
.end method

.method public k()Ljava/lang/String;
    .locals 1

    const-string v0, "&#"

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

    const-string v0, "Gmsbf"

    return-object v0
.end method

.method public n()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public o()Lc/t/m/g/z1$c;
    .locals 1

    .line 1
    sget-object v0, Lc/t/m/g/z1$c;->a:Lc/t/m/g/z1$c;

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
        0x0
        0xa00000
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
        0x0
        0x12c00000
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
    sget-object v0, Lc/t/m/g/z1$b;->c:Lc/t/m/g/z1$b;

    return-object v0
.end method

.method public t()Ljava/lang/String;
    .locals 1

    const-string v0, "https://cs.map.qq.com/atta?type=5&multi=1&merge=1"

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
    .locals 1

    .line 1
    invoke-super {p0}, Lc/t/m/g/z1;->v()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public w()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "a,"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lc/t/m/g/b8;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",7.6.1.3.official_1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public x()Z
    .locals 2

    .line 1
    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    move-result-object v0

    const-string v1, "enable_gnss_reflow"

    invoke-virtual {v0, v1}, Lc/t/m/g/r0;->b(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public y()Z
    .locals 1

    .line 1
    invoke-super {p0}, Lc/t/m/g/z1;->y()Z

    move-result v0

    return v0
.end method

.method public z()V
    .locals 0

    .line 1
    invoke-super {p0}, Lc/t/m/g/z1;->z()V

    return-void
.end method
