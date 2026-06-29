.class public abstract Lcom/amap/api/col/3sl/cb;
.super Lcom/amap/api/col/3sl/cc;
.source "AbstractCanDeleteStateAbstract.java"


# direct methods
.method public constructor <init>(ILcom/amap/api/col/3sl/ay;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/cc;-><init>(ILcom/amap/api/col/3sl/ay;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 18
    iget-object v0, p0, Lcom/amap/api/col/3sl/cb;->b:Lcom/amap/api/col/3sl/ay;

    iget-object v0, v0, Lcom/amap/api/col/3sl/ay;->a:Lcom/amap/api/col/3sl/cc;

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/cb;->b(Lcom/amap/api/col/3sl/cc;)V

    .line 19
    iget-object v0, p0, Lcom/amap/api/col/3sl/cb;->b:Lcom/amap/api/col/3sl/ay;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ay;->setCompleteCode(I)V

    .line 21
    iget-object v0, p0, Lcom/amap/api/col/3sl/cb;->b:Lcom/amap/api/col/3sl/ay;

    iget-object v1, p0, Lcom/amap/api/col/3sl/cb;->b:Lcom/amap/api/col/3sl/ay;

    iget-object v1, v1, Lcom/amap/api/col/3sl/ay;->a:Lcom/amap/api/col/3sl/cc;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ay;->a(Lcom/amap/api/col/3sl/cc;)V

    .line 24
    iget-object v0, p0, Lcom/amap/api/col/3sl/cb;->b:Lcom/amap/api/col/3sl/ay;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ay;->d()V

    return-void
.end method
