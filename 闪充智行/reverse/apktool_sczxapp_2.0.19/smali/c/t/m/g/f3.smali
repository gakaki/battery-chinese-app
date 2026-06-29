.class public Lc/t/m/g/f3;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Lc/t/m/g/h3;


# instance fields
.field public a:Lc/t/m/g/x0;

.field public b:Lc/t/m/g/d3;

.field public c:Lc/t/m/g/g3;

.field public final d:Lc/t/m/g/e5;


# direct methods
.method public constructor <init>(Lc/t/m/g/g3;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lc/t/m/g/f3;->c:Lc/t/m/g/g3;

    .line 3
    new-instance v0, Lc/t/m/g/e5;

    invoke-interface {p1}, Lc/t/m/g/g3;->e()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lc/t/m/g/f3;->c:Lc/t/m/g/g3;

    invoke-interface {v1}, Lc/t/m/g/g3;->d()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lc/t/m/g/e5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lc/t/m/g/f3;->d:Lc/t/m/g/e5;

    .line 4
    new-instance p1, Lc/t/m/g/f3$a;

    invoke-direct {p1, p0}, Lc/t/m/g/f3$a;-><init>(Lc/t/m/g/f3;)V

    .line 20
    new-instance v0, Lc/t/m/g/x0;

    iget-object v1, p0, Lc/t/m/g/f3;->c:Lc/t/m/g/g3;

    invoke-interface {v1}, Lc/t/m/g/g3;->f()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lc/t/m/g/x0;-><init>(Ljava/lang/String;Lc/t/m/g/x0$c;)V

    iput-object v0, p0, Lc/t/m/g/f3;->a:Lc/t/m/g/x0;

    .line 21
    iget-object p1, p0, Lc/t/m/g/f3;->c:Lc/t/m/g/g3;

    invoke-interface {p1}, Lc/t/m/g/g3;->a()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lc/t/m/g/f3;->c:Lc/t/m/g/g3;

    invoke-interface {v1}, Lc/t/m/g/g3;->b()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lc/t/m/g/f3;->c:Lc/t/m/g/g3;

    invoke-interface {v2}, Lc/t/m/g/g3;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Lc/t/m/g/x0;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    iget-object p1, p0, Lc/t/m/g/f3;->a:Lc/t/m/g/x0;

    iget-object v0, p0, Lc/t/m/g/f3;->c:Lc/t/m/g/g3;

    invoke-interface {v0}, Lc/t/m/g/g3;->g()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lc/t/m/g/x0;->a(J)V

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/f3;)Lc/t/m/g/d3;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/f3;->b:Lc/t/m/g/d3;

    return-object p0
.end method


# virtual methods
.method public a([BLjava/lang/String;)V
    .locals 2

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setPubKey version "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CommEncryptRsaAes"

    invoke-static {v1, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    iget-object v0, p0, Lc/t/m/g/f3;->d:Lc/t/m/g/e5;

    invoke-virtual {v0, p1, p2}, Lc/t/m/g/e5;->a([BLjava/lang/String;)V

    return-void
.end method

.method public a([BZ)[B
    .locals 1

    const/16 v0, 0x10

    .line 4
    invoke-static {v0}, Lc/t/m/g/i4;->a(I)[B

    move-result-object v0

    invoke-virtual {p0, p1, v0, p2}, Lc/t/m/g/f3;->a([B[BZ)[B

    move-result-object p1

    return-object p1
.end method

.method public a([B[B)[B
    .locals 1

    .line 5
    iget-object v0, p0, Lc/t/m/g/f3;->d:Lc/t/m/g/e5;

    invoke-virtual {v0, p1, p2}, Lc/t/m/g/e5;->a([B[B)[B

    move-result-object p1

    return-object p1
.end method

.method public a([B[BZ)[B
    .locals 1

    .line 6
    iget-object v0, p0, Lc/t/m/g/f3;->d:Lc/t/m/g/e5;

    invoke-virtual {v0, p1, p2, p3}, Lc/t/m/g/e5;->a([B[BZ)[B

    move-result-object p1

    return-object p1
.end method
