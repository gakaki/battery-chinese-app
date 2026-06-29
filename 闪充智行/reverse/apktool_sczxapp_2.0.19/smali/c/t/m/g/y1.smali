.class public abstract Lc/t/m/g/y1;
.super Lc/t/m/g/k3;
.source "TML"


# instance fields
.field public final c:Lc/t/m/g/z1;

.field public d:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lc/t/m/g/k3;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lc/t/m/g/y1;->d:Z

    .line 5
    invoke-virtual {p0}, Lc/t/m/g/y1;->g()Lc/t/m/g/z1;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/y1;->c:Lc/t/m/g/z1;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Reflow"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lc/t/m/g/y1;->c:Lc/t/m/g/z1;

    invoke-virtual {v1}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "Pro"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public d()V
    .locals 2

    .line 1
    invoke-static {}, Lc/t/m/g/v1;->a()Lc/t/m/g/v1;

    move-result-object v0

    invoke-virtual {p0}, Lc/t/m/g/y1;->h()Lc/t/m/g/z1;

    move-result-object v1

    invoke-virtual {v1}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/t/m/g/v1;->b(Ljava/lang/String;)V

    return-void
.end method

.method public e()I
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/y1;->c:Lc/t/m/g/z1;

    invoke-virtual {v0}, Lc/t/m/g/z1;->x()Z

    move-result v0

    iput-boolean v0, p0, Lc/t/m/g/y1;->d:Z

    .line 2
    invoke-super {p0}, Lc/t/m/g/k3;->e()I

    move-result v0

    return v0
.end method

.method public f()I
    .locals 2

    .line 1
    invoke-static {}, Lc/t/m/g/v1;->a()Lc/t/m/g/v1;

    move-result-object v0

    invoke-virtual {p0}, Lc/t/m/g/y1;->h()Lc/t/m/g/z1;

    move-result-object v1

    invoke-virtual {v0, v1}, Lc/t/m/g/v1;->a(Lc/t/m/g/z1;)I

    const/4 v0, 0x0

    return v0
.end method

.method public abstract g()Lc/t/m/g/z1;
.end method

.method public h()Lc/t/m/g/z1;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/y1;->c:Lc/t/m/g/z1;

    return-object v0
.end method

.method public i()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lc/t/m/g/y1;->d:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lc/t/m/g/k3;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
