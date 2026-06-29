.class public final Lcom/amap/api/col/3sl/cj;
.super Lcom/amap/api/col/3sl/cb;
.source "PauseStateAbstractAbstract.java"


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3sl/ay;)V
    .locals 1

    const/4 v0, 0x3

    .line 15
    invoke-direct {p0, v0, p1}, Lcom/amap/api/col/3sl/cb;-><init>(ILcom/amap/api/col/3sl/ay;)V

    return-void
.end method


# virtual methods
.method public final d()V
    .locals 2

    .line 30
    iget-object v0, p0, Lcom/amap/api/col/3sl/cj;->b:Lcom/amap/api/col/3sl/ay;

    iget-object v0, v0, Lcom/amap/api/col/3sl/ay;->b:Lcom/amap/api/col/3sl/cc;

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/cj;->b(Lcom/amap/api/col/3sl/cc;)V

    .line 32
    iget-object v0, p0, Lcom/amap/api/col/3sl/cj;->b:Lcom/amap/api/col/3sl/ay;

    iget-object v1, p0, Lcom/amap/api/col/3sl/cj;->b:Lcom/amap/api/col/3sl/ay;

    iget-object v1, v1, Lcom/amap/api/col/3sl/ay;->b:Lcom/amap/api/col/3sl/cc;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ay;->a(Lcom/amap/api/col/3sl/cc;)V

    .line 34
    iget-object v0, p0, Lcom/amap/api/col/3sl/cj;->b:Lcom/amap/api/col/3sl/ay;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ay;->c()Lcom/amap/api/col/3sl/cc;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cc;->h()V

    return-void
.end method

.method public final h()V
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/amap/api/col/3sl/cj;->b:Lcom/amap/api/col/3sl/ay;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ay;->d()V

    .line 24
    iget-object v0, p0, Lcom/amap/api/col/3sl/cj;->b:Lcom/amap/api/col/3sl/ay;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ay;->l()V

    return-void
.end method
