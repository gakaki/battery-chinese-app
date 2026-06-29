.class final Lcom/amap/api/col/3sl/gr;
.super Lcom/amap/api/col/3sl/gq;
.source "RequestCacheWorkerCheckDistance.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/gr$a;
    }
.end annotation


# instance fields
.field private a:D


# direct methods
.method public varargs constructor <init>([Ljava/lang/String;)V
    .locals 2

    .line 18
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/gq;-><init>([Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/gr;->a:D

    return-void
.end method


# virtual methods
.method public final a()D
    .locals 2

    iget-wide v0, p0, Lcom/amap/api/col/3sl/gr;->a:D

    return-wide v0
.end method

.method public final a(Lcom/amap/api/col/3sl/gp$a;)V
    .locals 2

    .line 97
    invoke-super {p0, p1}, Lcom/amap/api/col/3sl/gq;->a(Lcom/amap/api/col/3sl/gp$a;)V

    if-eqz p1, :cond_0

    .line 99
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/gp$a;->d()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/gr;->a:D

    :cond_0
    return-void
.end method

.method protected final a(Ljava/util/LinkedHashMap;Lcom/amap/api/col/3sl/gp$b;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashMap<",
            "Lcom/amap/api/col/3sl/gp$b;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/amap/api/col/3sl/gp$b;",
            ")Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_0

    .line 28
    :cond_0
    iget-object v1, p2, Lcom/amap/api/col/3sl/gp$b;->b:Ljava/lang/Object;

    if-nez v1, :cond_1

    .line 29
    invoke-super {p0, p1, p2}, Lcom/amap/api/col/3sl/gq;->a(Ljava/util/LinkedHashMap;Lcom/amap/api/col/3sl/gp$b;)Z

    move-result p1

    return p1

    .line 31
    :cond_1
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    .line 32
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3sl/gp$b;

    if-eqz v1, :cond_2

    .line 33
    iget-object v2, v1, Lcom/amap/api/col/3sl/gp$b;->a:Ljava/lang/String;

    if-eqz v2, :cond_2

    .line 34
    iget-object v2, v1, Lcom/amap/api/col/3sl/gp$b;->a:Ljava/lang/String;

    iget-object v3, p2, Lcom/amap/api/col/3sl/gp$b;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, v1, Lcom/amap/api/col/3sl/gp$b;->b:Ljava/lang/Object;

    instance-of v2, v2, Lcom/amap/api/col/3sl/gr$a;

    if-eqz v2, :cond_2

    .line 35
    iget-object v1, v1, Lcom/amap/api/col/3sl/gp$b;->b:Ljava/lang/Object;

    check-cast v1, Lcom/amap/api/col/3sl/gr$a;

    iget-object v2, p2, Lcom/amap/api/col/3sl/gp$b;->b:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/gr$a;->a(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_3
    :goto_0
    return v0
.end method

.method protected final b(Ljava/util/LinkedHashMap;Lcom/amap/api/col/3sl/gp$b;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashMap<",
            "Lcom/amap/api/col/3sl/gp$b;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/amap/api/col/3sl/gp$b;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_0

    .line 49
    :cond_0
    iget-object v1, p2, Lcom/amap/api/col/3sl/gp$b;->b:Ljava/lang/Object;

    if-nez v1, :cond_1

    .line 50
    invoke-super {p0, p1, p2}, Lcom/amap/api/col/3sl/gq;->b(Ljava/util/LinkedHashMap;Lcom/amap/api/col/3sl/gp$b;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 52
    :cond_1
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 53
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3sl/gp$b;

    if-eqz v2, :cond_2

    .line 54
    iget-object v3, v2, Lcom/amap/api/col/3sl/gp$b;->a:Ljava/lang/String;

    if-eqz v3, :cond_2

    .line 55
    iget-object v3, v2, Lcom/amap/api/col/3sl/gp$b;->a:Ljava/lang/String;

    iget-object v4, p2, Lcom/amap/api/col/3sl/gp$b;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, v2, Lcom/amap/api/col/3sl/gp$b;->b:Ljava/lang/Object;

    instance-of v3, v3, Lcom/amap/api/col/3sl/gr$a;

    if-eqz v3, :cond_2

    .line 56
    iget-object v3, v2, Lcom/amap/api/col/3sl/gp$b;->b:Ljava/lang/Object;

    check-cast v3, Lcom/amap/api/col/3sl/gr$a;

    iget-object v4, p2, Lcom/amap/api/col/3sl/gp$b;->b:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Lcom/amap/api/col/3sl/gr$a;->a(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 57
    invoke-virtual {p1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_3
    :goto_0
    return-object v0
.end method

.method protected final c(Ljava/util/LinkedHashMap;Lcom/amap/api/col/3sl/gp$b;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashMap<",
            "Lcom/amap/api/col/3sl/gp$b;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/amap/api/col/3sl/gp$b;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    if-nez p2, :cond_0

    goto :goto_1

    .line 70
    :cond_0
    iget-object v1, p2, Lcom/amap/api/col/3sl/gp$b;->b:Ljava/lang/Object;

    if-nez v1, :cond_1

    .line 71
    invoke-super {p0, p1, p2}, Lcom/amap/api/col/3sl/gq;->c(Ljava/util/LinkedHashMap;Lcom/amap/api/col/3sl/gp$b;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 73
    :cond_1
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 75
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3sl/gp$b;

    if-eqz v2, :cond_2

    .line 76
    iget-object v3, v2, Lcom/amap/api/col/3sl/gp$b;->a:Ljava/lang/String;

    if-eqz v3, :cond_2

    .line 77
    iget-object v3, v2, Lcom/amap/api/col/3sl/gp$b;->a:Ljava/lang/String;

    iget-object v4, p2, Lcom/amap/api/col/3sl/gp$b;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, v2, Lcom/amap/api/col/3sl/gp$b;->b:Ljava/lang/Object;

    instance-of v3, v3, Lcom/amap/api/col/3sl/gr$a;

    if-eqz v3, :cond_2

    .line 78
    iget-object v3, v2, Lcom/amap/api/col/3sl/gp$b;->b:Ljava/lang/Object;

    check-cast v3, Lcom/amap/api/col/3sl/gr$a;

    iget-object v4, p2, Lcom/amap/api/col/3sl/gp$b;->b:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Lcom/amap/api/col/3sl/gr$a;->a(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_3
    move-object v2, v0

    :goto_0
    if-eqz v2, :cond_4

    .line 86
    invoke-virtual {p1, v2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_4
    :goto_1
    return-object v0
.end method
