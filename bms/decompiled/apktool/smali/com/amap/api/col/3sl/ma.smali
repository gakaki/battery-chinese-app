.class public abstract Lcom/amap/api/col/3sl/ma;
.super Ljava/lang/Object;
.source "UpdateStrategy.java"


# instance fields
.field c:Lcom/amap/api/col/3sl/ma;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/col/3sl/ma;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/ma;->c:Lcom/amap/api/col/3sl/ma;

    return-void
.end method


# virtual methods
.method public a()I
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ma;->c:Lcom/amap/api/col/3sl/ma;

    const v1, 0x7fffffff

    if-eqz v0, :cond_0

    .line 51
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ma;->a()I

    move-result v0

    goto :goto_0

    :cond_0
    const v0, 0x7fffffff

    .line 53
    :goto_0
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method public a_(I)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ma;->c:Lcom/amap/api/col/3sl/ma;

    if-eqz v0, :cond_0

    .line 58
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/ma;->a_(I)V

    :cond_0
    return-void
.end method

.method public a_(Z)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ma;->c:Lcom/amap/api/col/3sl/ma;

    if-eqz v0, :cond_0

    .line 39
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/ma;->a_(Z)V

    :cond_0
    return-void
.end method

.method protected abstract c()Z
.end method

.method public final d()Z
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ma;->c:Lcom/amap/api/col/3sl/ma;

    if-eqz v0, :cond_0

    .line 1032
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ma;->d()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 27
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ma;->c()Z

    move-result v0

    return v0
.end method
