.class public abstract Lcom/amap/api/col/3l/ca;
.super Lcom/amap/api/col/3l/cb;
.source "AbstractCanDeleteStateAbstract.java"


# direct methods
.method public constructor <init>(ILcom/amap/api/col/3l/ax;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3l/cb;-><init>(ILcom/amap/api/col/3l/ax;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 18
    iget-object v0, p0, Lcom/amap/api/col/3l/ca;->b:Lcom/amap/api/col/3l/ax;

    iget-object v0, v0, Lcom/amap/api/col/3l/ax;->a:Lcom/amap/api/col/3l/cb;

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/ca;->b(Lcom/amap/api/col/3l/cb;)V

    .line 19
    iget-object v0, p0, Lcom/amap/api/col/3l/ca;->b:Lcom/amap/api/col/3l/ax;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/ax;->setCompleteCode(I)V

    .line 21
    iget-object v0, p0, Lcom/amap/api/col/3l/ca;->b:Lcom/amap/api/col/3l/ax;

    iget-object v1, p0, Lcom/amap/api/col/3l/ca;->b:Lcom/amap/api/col/3l/ax;

    iget-object v1, v1, Lcom/amap/api/col/3l/ax;->a:Lcom/amap/api/col/3l/cb;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/ax;->a(Lcom/amap/api/col/3l/cb;)V

    .line 24
    iget-object v0, p0, Lcom/amap/api/col/3l/ca;->b:Lcom/amap/api/col/3l/ax;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ax;->d()V

    return-void
.end method
