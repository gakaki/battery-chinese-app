.class public final Lcom/amap/api/col/3l/ck;
.super Lcom/amap/api/col/3l/ca;
.source "WaitingStateAbstractAbstract.java"


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3l/ax;)V
    .locals 1

    const/4 v0, 0x2

    .line 14
    invoke-direct {p0, v0, p1}, Lcom/amap/api/col/3l/ca;-><init>(ILcom/amap/api/col/3l/ax;)V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 2

    .line 49
    iget-object v0, p0, Lcom/amap/api/col/3l/ck;->b:Lcom/amap/api/col/3l/ax;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/ax;->b(I)Lcom/amap/api/col/3l/cb;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/ck;->b(Lcom/amap/api/col/3l/cb;)V

    .line 51
    iget-object v0, p0, Lcom/amap/api/col/3l/ck;->b:Lcom/amap/api/col/3l/ax;

    iget-object v1, p0, Lcom/amap/api/col/3l/ck;->b:Lcom/amap/api/col/3l/ax;

    invoke-virtual {v1, p1}, Lcom/amap/api/col/3l/ax;->b(I)Lcom/amap/api/col/3l/cb;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/ax;->a(Lcom/amap/api/col/3l/cb;)V

    .line 54
    iget-object p1, p0, Lcom/amap/api/col/3l/ck;->b:Lcom/amap/api/col/3l/ax;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/ax;->c()Lcom/amap/api/col/3l/cb;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/col/3l/cb;->h()V

    return-void
.end method

.method public final c()V
    .locals 2

    .line 29
    iget-object v0, p0, Lcom/amap/api/col/3l/ck;->b:Lcom/amap/api/col/3l/ax;

    iget-object v0, v0, Lcom/amap/api/col/3l/ax;->c:Lcom/amap/api/col/3l/cb;

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/ck;->b(Lcom/amap/api/col/3l/cb;)V

    .line 31
    iget-object v0, p0, Lcom/amap/api/col/3l/ck;->b:Lcom/amap/api/col/3l/ax;

    iget-object v1, p0, Lcom/amap/api/col/3l/ck;->b:Lcom/amap/api/col/3l/ax;

    iget-object v1, v1, Lcom/amap/api/col/3l/ax;->c:Lcom/amap/api/col/3l/cb;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/ax;->a(Lcom/amap/api/col/3l/cb;)V

    .line 34
    iget-object v0, p0, Lcom/amap/api/col/3l/ck;->b:Lcom/amap/api/col/3l/ax;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ax;->c()Lcom/amap/api/col/3l/cb;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3l/cb;->h()V

    return-void
.end method

.method public final e()V
    .locals 2

    .line 39
    iget-object v0, p0, Lcom/amap/api/col/3l/ck;->b:Lcom/amap/api/col/3l/ax;

    iget-object v0, v0, Lcom/amap/api/col/3l/ax;->d:Lcom/amap/api/col/3l/cb;

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/ck;->b(Lcom/amap/api/col/3l/cb;)V

    .line 41
    iget-object v0, p0, Lcom/amap/api/col/3l/ck;->b:Lcom/amap/api/col/3l/ax;

    iget-object v1, p0, Lcom/amap/api/col/3l/ck;->b:Lcom/amap/api/col/3l/ax;

    iget-object v1, v1, Lcom/amap/api/col/3l/ax;->d:Lcom/amap/api/col/3l/cb;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/ax;->a(Lcom/amap/api/col/3l/cb;)V

    .line 44
    iget-object v0, p0, Lcom/amap/api/col/3l/ck;->b:Lcom/amap/api/col/3l/ax;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ax;->c()Lcom/amap/api/col/3l/cb;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3l/cb;->h()V

    return-void
.end method

.method public final h()V
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/amap/api/col/3l/ck;->b:Lcom/amap/api/col/3l/ax;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ax;->k()V

    .line 23
    iget-object v0, p0, Lcom/amap/api/col/3l/ck;->b:Lcom/amap/api/col/3l/ax;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ax;->d()V

    return-void
.end method
