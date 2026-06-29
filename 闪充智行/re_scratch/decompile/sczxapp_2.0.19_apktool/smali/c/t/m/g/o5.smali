.class public Lc/t/m/g/o5;
.super Lc/t/m/g/z1;
.source "TML"


# instance fields
.field public f:Ljava/text/SimpleDateFormat;

.field public g:Ljava/text/SimpleDateFormat;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lc/t/m/g/z1;-><init>()V

    const-string v0, "HHmmss"

    .line 4
    invoke-static {v0}, Lc/t/m/g/c4;->b(Ljava/lang/String;)Ljava/text/SimpleDateFormat;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/o5;->f:Ljava/text/SimpleDateFormat;

    const-string v0, "yyyyMMdd-HHmmss"

    .line 5
    invoke-static {v0}, Lc/t/m/g/c4;->b(Ljava/lang/String;)Ljava/text/SimpleDateFormat;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/o5;->g:Ljava/text/SimpleDateFormat;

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

    const-wide/16 v0, 0x1388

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

    const v0, 0xa000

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

    .line 1
    invoke-super {p0}, Lc/t/m/g/z1;->i()I

    move-result v0

    return v0
.end method

.method public j()J
    .locals 2

    const-wide/32 v0, 0x19000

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

    const-string v0, "GT"

    return-object v0
.end method

.method public n()J
    .locals 2

    .line 1
    invoke-super {p0}, Lc/t/m/g/z1;->n()J

    move-result-wide v0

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
        0x3200000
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
        0x6400000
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

    const-string v0, "https://cs.map.qq.com/backflow/trajectory"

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
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/o5;->f:Ljava/text/SimpleDateFormat;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",trackid,"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/o5;->l()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",loc_"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/u5;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/u5;->e()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public w()Ljava/lang/String;
    .locals 5

    .line 1
    invoke-static {}, Lc/t/m/g/v1;->a()Lc/t/m/g/v1;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/v1;->b()Lc/t/m/g/x1;

    move-result-object v0

    .line 2
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 4
    iget-object v2, p0, Lc/t/m/g/o5;->g:Ljava/text/SimpleDateFormat;

    invoke-virtual {v2, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 6
    invoke-virtual {v0}, Lc/t/m/g/x1;->b()Lc/t/m/g/x1$a;

    move-result-object v3

    invoke-virtual {v0}, Lc/t/m/g/x1;->c()Lc/t/m/g/x1$b;

    move-result-object v4

    invoke-static {v3, v4}, Lc/t/m/g/f2;->a(Lc/t/m/g/x1$a;Lc/t/m/g/x1$b;)Ljava/lang/String;

    move-result-object v3

    .line 11
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 12
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",gnss,"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    invoke-virtual {p0}, Lc/t/m/g/o5;->l()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",a"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    invoke-virtual {p0}, Lc/t/m/g/o5;->k()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lc/t/m/g/o5;->f:Ljava/text/SimpleDateFormat;

    invoke-virtual {v3, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",baseInfo,"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/o5;->l()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/f2;->a(Lc/t/m/g/x1;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 21
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public x()Z
    .locals 2

    .line 1
    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    move-result-object v0

    const-string v1, "enable_reflow_gnss_track"

    invoke-virtual {v0, v1}, Lc/t/m/g/r0;->b(Ljava/lang/String;)Z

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
