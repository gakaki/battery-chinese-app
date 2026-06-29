.class public abstract Lcom/amap/api/col/3sl/cc;
.super Ljava/lang/Object;
.source "AbstractCityStateImp.java"

# interfaces
.implements Lcom/amap/api/col/3sl/cg;


# instance fields
.field protected a:I

.field protected b:Lcom/amap/api/col/3sl/ay;


# direct methods
.method public constructor <init>(ILcom/amap/api/col/3sl/ay;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/amap/api/col/3sl/cc;->a:I

    iput-object p2, p0, Lcom/amap/api/col/3sl/cc;->b:Lcom/amap/api/col/3sl/ay;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .line 70
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/cc;->b()I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    return-void
.end method

.method public a(I)V
    .locals 0

    .line 78
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/cc;->b()I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    return-void
.end method

.method public final a(Lcom/amap/api/col/3sl/cc;)Z
    .locals 1

    .line 29
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/cc;->b()I

    move-result p1

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/cc;->b()I

    move-result v0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final b()I
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/cc;->a:I

    return v0
.end method

.method public final b(Lcom/amap/api/col/3sl/cc;)V
    .locals 1

    .line 37
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/cc;->b()I

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/cc;->b()I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    return-void
.end method

.method public c()V
    .locals 1

    .line 46
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/cc;->b()I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    return-void
.end method

.method public d()V
    .locals 1

    .line 54
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/cc;->b()I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    return-void
.end method

.method public e()V
    .locals 1

    .line 62
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/cc;->b()I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    return-void
.end method

.method public f()V
    .locals 1

    .line 86
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/cc;->b()I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    return-void
.end method

.method public g()V
    .locals 1

    .line 94
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/cc;->b()I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    return-void
.end method
