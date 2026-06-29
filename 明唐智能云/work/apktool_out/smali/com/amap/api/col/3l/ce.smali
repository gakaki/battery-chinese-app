.class public final Lcom/amap/api/col/3l/ce;
.super Lcom/amap/api/col/3l/ca;
.source "ErrorStateAbstractAbstract.java"


# direct methods
.method public constructor <init>(ILcom/amap/api/col/3l/ax;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3l/ca;-><init>(ILcom/amap/api/col/3l/ax;)V

    return-void
.end method


# virtual methods
.method public final c()V
    .locals 2

    .line 27
    iget-object v0, p0, Lcom/amap/api/col/3l/ce;->b:Lcom/amap/api/col/3l/ax;

    iget-object v0, v0, Lcom/amap/api/col/3l/ax;->b:Lcom/amap/api/col/3l/cb;

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/ce;->b(Lcom/amap/api/col/3l/cb;)V

    .line 29
    iget-object v0, p0, Lcom/amap/api/col/3l/ce;->b:Lcom/amap/api/col/3l/ax;

    iget-object v1, p0, Lcom/amap/api/col/3l/ce;->b:Lcom/amap/api/col/3l/ax;

    iget-object v1, v1, Lcom/amap/api/col/3l/ax;->b:Lcom/amap/api/col/3l/cb;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/ax;->a(Lcom/amap/api/col/3l/cb;)V

    .line 32
    iget-object v0, p0, Lcom/amap/api/col/3l/ce;->b:Lcom/amap/api/col/3l/ax;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ax;->d()V

    .line 35
    iget-object v0, p0, Lcom/amap/api/col/3l/ce;->b:Lcom/amap/api/col/3l/ax;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ax;->c()Lcom/amap/api/col/3l/cb;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3l/cb;->h()V

    return-void
.end method

.method public final h()V
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/amap/api/col/3l/ce;->b:Lcom/amap/api/col/3l/ax;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ax;->e()V

    return-void
.end method
