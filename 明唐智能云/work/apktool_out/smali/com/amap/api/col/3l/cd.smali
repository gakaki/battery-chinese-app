.class public final Lcom/amap/api/col/3l/cd;
.super Lcom/amap/api/col/3l/cb;
.source "DefaultStateAbstract.java"


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3l/ax;)V
    .locals 1

    const/4 v0, 0x6

    .line 15
    invoke-direct {p0, v0, p1}, Lcom/amap/api/col/3l/cb;-><init>(ILcom/amap/api/col/3l/ax;)V

    return-void
.end method


# virtual methods
.method public final h()V
    .locals 2

    .line 20
    iget-object v0, p0, Lcom/amap/api/col/3l/cd;->b:Lcom/amap/api/col/3l/ax;

    iget-object v0, v0, Lcom/amap/api/col/3l/ax;->b:Lcom/amap/api/col/3l/cb;

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/cd;->b(Lcom/amap/api/col/3l/cb;)V

    .line 22
    iget-object v0, p0, Lcom/amap/api/col/3l/cd;->b:Lcom/amap/api/col/3l/ax;

    iget-object v1, p0, Lcom/amap/api/col/3l/cd;->b:Lcom/amap/api/col/3l/ax;

    iget-object v1, v1, Lcom/amap/api/col/3l/ax;->b:Lcom/amap/api/col/3l/cb;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/ax;->a(Lcom/amap/api/col/3l/cb;)V

    .line 25
    iget-object v0, p0, Lcom/amap/api/col/3l/cd;->b:Lcom/amap/api/col/3l/ax;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ax;->d()V

    .line 28
    iget-object v0, p0, Lcom/amap/api/col/3l/cd;->b:Lcom/amap/api/col/3l/ax;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ax;->c()Lcom/amap/api/col/3l/cb;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3l/cb;->h()V

    return-void
.end method
