.class public Lcom/amap/api/col/3sl/gp;
.super Ljava/lang/Object;
.source "RequestCacheControl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/gp$a;,
        Lcom/amap/api/col/3sl/gp$b;,
        Lcom/amap/api/col/3sl/gp$c;
    }
.end annotation


# static fields
.field private static volatile a:Lcom/amap/api/col/3sl/gp;


# instance fields
.field private b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/amap/api/col/3sl/gq;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/gp;->b:Ljava/util/HashMap;

    return-void
.end method

.method public static a()Lcom/amap/api/col/3sl/gp;
    .locals 2

    sget-object v0, Lcom/amap/api/col/3sl/gp;->a:Lcom/amap/api/col/3sl/gp;

    if-nez v0, :cond_1

    const-class v0, Lcom/amap/api/col/3sl/gp;

    .line 20
    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/gp;->a:Lcom/amap/api/col/3sl/gp;

    if-nez v1, :cond_0

    .line 22
    new-instance v1, Lcom/amap/api/col/3sl/gp;

    invoke-direct {v1}, Lcom/amap/api/col/3sl/gp;-><init>()V

    sput-object v1, Lcom/amap/api/col/3sl/gp;->a:Lcom/amap/api/col/3sl/gp;

    .line 24
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/amap/api/col/3sl/gp;->a:Lcom/amap/api/col/3sl/gp;

    return-object v0
.end method


# virtual methods
.method public final a(Lcom/amap/api/col/3sl/gp$b;)Lcom/amap/api/col/3sl/gp$c;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/gp;->b:Ljava/util/HashMap;

    .line 49
    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3sl/gq;

    if-eqz v2, :cond_1

    .line 51
    invoke-virtual {v2, p1}, Lcom/amap/api/col/3sl/gq;->a(Lcom/amap/api/col/3sl/gp$b;)Lcom/amap/api/col/3sl/gp$c;

    move-result-object v2

    if-eqz v2, :cond_1

    return-object v2

    :cond_2
    return-object v0
.end method

.method public final declared-synchronized a(Ljava/lang/String;)Lcom/amap/api/col/3sl/gq;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/gp;->b:Ljava/util/HashMap;

    .line 32
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/col/3sl/gq;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final a(Lcom/amap/api/col/3sl/gp$a;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/gp;->b:Ljava/util/HashMap;

    .line 90
    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3sl/gq;

    if-eqz v1, :cond_1

    .line 92
    invoke-virtual {v1, p1}, Lcom/amap/api/col/3sl/gq;->a(Lcom/amap/api/col/3sl/gp$a;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final a(Lcom/amap/api/col/3sl/gp$b;Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/gp;->b:Ljava/util/HashMap;

    .line 61
    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3sl/gq;

    if-eqz v1, :cond_0

    .line 63
    invoke-virtual {v1, p1, p2}, Lcom/amap/api/col/3sl/gq;->a(Lcom/amap/api/col/3sl/gp$b;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final a(Ljava/lang/String;Lcom/amap/api/col/3sl/gp$a;)V
    .locals 1

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/gp;->b:Ljava/util/HashMap;

    .line 101
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/col/3sl/gq;

    if-eqz p1, :cond_1

    .line 103
    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/gq;->a(Lcom/amap/api/col/3sl/gp$a;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final declared-synchronized a(Ljava/lang/String;Lcom/amap/api/col/3sl/gq;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/gp;->b:Ljava/util/HashMap;

    .line 37
    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 39
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final b(Lcom/amap/api/col/3sl/gp$b;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/gp;->b:Ljava/util/HashMap;

    .line 76
    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3sl/gq;

    if-eqz v2, :cond_1

    .line 78
    invoke-virtual {v2, p1}, Lcom/amap/api/col/3sl/gq;->b(Lcom/amap/api/col/3sl/gp$b;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_2
    return v0
.end method
