.class public final Lcom/amap/api/col/3sl/cl;
.super Lcom/amap/api/col/3sl/cb;
.source "WaitingStateAbstractAbstract.java"


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3sl/ay;)V
    .locals 1

    const/4 v0, 0x2

    .line 14
    invoke-direct {p0, v0, p1}, Lcom/amap/api/col/3sl/cb;-><init>(ILcom/amap/api/col/3sl/ay;)V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 2

    .line 49
    iget-object v0, p0, Lcom/amap/api/col/3sl/cl;->b:Lcom/amap/api/col/3sl/ay;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/ay;->b(I)Lcom/amap/api/col/3sl/cc;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/cl;->b(Lcom/amap/api/col/3sl/cc;)V

    .line 51
    iget-object v0, p0, Lcom/amap/api/col/3sl/cl;->b:Lcom/amap/api/col/3sl/ay;

    iget-object v1, p0, Lcom/amap/api/col/3sl/cl;->b:Lcom/amap/api/col/3sl/ay;

    invoke-virtual {v1, p1}, Lcom/amap/api/col/3sl/ay;->b(I)Lcom/amap/api/col/3sl/cc;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/ay;->a(Lcom/amap/api/col/3sl/cc;)V

    .line 54
    iget-object p1, p0, Lcom/amap/api/col/3sl/cl;->b:Lcom/amap/api/col/3sl/ay;

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/ay;->c()Lcom/amap/api/col/3sl/cc;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/cc;->h()V

    return-void
.end method

.method public final c()V
    .locals 2

    .line 29
    iget-object v0, p0, Lcom/amap/api/col/3sl/cl;->b:Lcom/amap/api/col/3sl/ay;

    iget-object v0, v0, Lcom/amap/api/col/3sl/ay;->c:Lcom/amap/api/col/3sl/cc;

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/cl;->b(Lcom/amap/api/col/3sl/cc;)V

    .line 31
    iget-object v0, p0, Lcom/amap/api/col/3sl/cl;->b:Lcom/amap/api/col/3sl/ay;

    iget-object v1, p0, Lcom/amap/api/col/3sl/cl;->b:Lcom/amap/api/col/3sl/ay;

    iget-object v1, v1, Lcom/amap/api/col/3sl/ay;->c:Lcom/amap/api/col/3sl/cc;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ay;->a(Lcom/amap/api/col/3sl/cc;)V

    .line 34
    iget-object v0, p0, Lcom/amap/api/col/3sl/cl;->b:Lcom/amap/api/col/3sl/ay;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ay;->c()Lcom/amap/api/col/3sl/cc;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cc;->h()V

    return-void
.end method

.method public final e()V
    .locals 2

    .line 39
    iget-object v0, p0, Lcom/amap/api/col/3sl/cl;->b:Lcom/amap/api/col/3sl/ay;

    iget-object v0, v0, Lcom/amap/api/col/3sl/ay;->d:Lcom/amap/api/col/3sl/cc;

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/cl;->b(Lcom/amap/api/col/3sl/cc;)V

    .line 41
    iget-object v0, p0, Lcom/amap/api/col/3sl/cl;->b:Lcom/amap/api/col/3sl/ay;

    iget-object v1, p0, Lcom/amap/api/col/3sl/cl;->b:Lcom/amap/api/col/3sl/ay;

    iget-object v1, v1, Lcom/amap/api/col/3sl/ay;->d:Lcom/amap/api/col/3sl/cc;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ay;->a(Lcom/amap/api/col/3sl/cc;)V

    .line 44
    iget-object v0, p0, Lcom/amap/api/col/3sl/cl;->b:Lcom/amap/api/col/3sl/ay;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ay;->c()Lcom/amap/api/col/3sl/cc;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cc;->h()V

    return-void
.end method

.method public final h()V
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/amap/api/col/3sl/cl;->b:Lcom/amap/api/col/3sl/ay;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ay;->k()V

    .line 23
    iget-object v0, p0, Lcom/amap/api/col/3sl/cl;->b:Lcom/amap/api/col/3sl/ay;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ay;->d()V

    return-void
.end method
