.class public final Lcom/amap/api/col/3sl/bi;
.super Ljava/lang/Object;
.source "TaskManager.java"


# static fields
.field private static a:Lcom/amap/api/col/3sl/bi;


# instance fields
.field private b:Lcom/amap/api/col/3sl/md;

.field private c:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/amap/api/col/3sl/me;",
            ">;"
        }
    .end annotation
.end field

.field private d:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/bi;->c:Ljava/util/LinkedHashMap;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/bi;->d:Z

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/bi;->b:Lcom/amap/api/col/3sl/md;

    if-nez v0, :cond_0

    .line 82
    invoke-static {}, Lcom/amap/api/col/3sl/md;->c()Lcom/amap/api/col/3sl/md;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/bi;->b:Lcom/amap/api/col/3sl/md;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 87
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static a()Lcom/amap/api/col/3sl/bi;
    .locals 1

    .line 41
    invoke-static {}, Lcom/amap/api/col/3sl/bi;->c()Lcom/amap/api/col/3sl/bi;

    move-result-object v0

    return-object v0
.end method

.method private static declared-synchronized c()Lcom/amap/api/col/3sl/bi;
    .locals 3

    const-class v0, Lcom/amap/api/col/3sl/bi;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/bi;->a:Lcom/amap/api/col/3sl/bi;

    if-nez v1, :cond_0

    .line 57
    new-instance v1, Lcom/amap/api/col/3sl/bi;

    invoke-direct {v1}, Lcom/amap/api/col/3sl/bi;-><init>()V

    sput-object v1, Lcom/amap/api/col/3sl/bi;->a:Lcom/amap/api/col/3sl/bi;

    goto :goto_0

    .line 59
    :cond_0
    iget-object v2, v1, Lcom/amap/api/col/3sl/bi;->b:Lcom/amap/api/col/3sl/md;

    if-nez v2, :cond_1

    .line 61
    invoke-static {}, Lcom/amap/api/col/3sl/md;->b()Lcom/amap/api/col/3sl/md;

    move-result-object v2

    iput-object v2, v1, Lcom/amap/api/col/3sl/bi;->b:Lcom/amap/api/col/3sl/md;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 65
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_0
    sget-object v1, Lcom/amap/api/col/3sl/bi;->a:Lcom/amap/api/col/3sl/bi;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 67
    monitor-exit v0

    return-object v1

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private d()V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/bi;->c:Ljava/util/LinkedHashMap;

    .line 99
    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/bi;->c:Ljava/util/LinkedHashMap;

    .line 100
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    if-gtz v1, :cond_0

    .line 101
    monitor-exit v0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/bi;->c:Ljava/util/LinkedHashMap;

    .line 103
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 104
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 105
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 106
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 108
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3sl/be;

    .line 109
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/be;->a()V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/bi;->c:Ljava/util/LinkedHashMap;

    .line 111
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    .line 112
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method private static e()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/amap/api/col/3sl/bi;->a:Lcom/amap/api/col/3sl/bi;

    return-void
.end method


# virtual methods
.method public final a(Lcom/amap/api/col/3sl/bh;)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/bi;->c:Ljava/util/LinkedHashMap;

    .line 122
    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/bi;->c:Ljava/util/LinkedHashMap;

    .line 124
    invoke-interface {p1}, Lcom/amap/api/col/3sl/bh;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3sl/be;

    if-nez v1, :cond_0

    .line 129
    monitor-exit v0

    return-void

    .line 132
    :cond_0
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/be;->a()V

    iget-object v1, p0, Lcom/amap/api/col/3sl/bi;->c:Ljava/util/LinkedHashMap;

    .line 133
    invoke-interface {p1}, Lcom/amap/api/col/3sl/bh;->b()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final a(Lcom/amap/api/col/3sl/bh;Landroid/content/Context;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3sl/ig;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/bi;->c:Ljava/util/LinkedHashMap;

    .line 155
    invoke-interface {p1}, Lcom/amap/api/col/3sl/bh;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 156
    new-instance v0, Lcom/amap/api/col/3sl/be;

    move-object v1, p1

    check-cast v1, Lcom/amap/api/col/3sl/by;

    .line 157
    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const/4 v2, 0x0

    invoke-direct {v0, v1, p2, v2}, Lcom/amap/api/col/3sl/be;-><init>(Lcom/amap/api/col/3sl/by;Landroid/content/Context;B)V

    iget-object p2, p0, Lcom/amap/api/col/3sl/bi;->c:Ljava/util/LinkedHashMap;

    .line 159
    monitor-enter p2

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/bi;->c:Ljava/util/LinkedHashMap;

    .line 163
    invoke-interface {p1}, Lcom/amap/api/col/3sl/bh;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    monitor-exit p2

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    :goto_0
    iget-object p2, p0, Lcom/amap/api/col/3sl/bi;->b:Lcom/amap/api/col/3sl/md;

    iget-object v0, p0, Lcom/amap/api/col/3sl/bi;->c:Ljava/util/LinkedHashMap;

    .line 166
    invoke-interface {p1}, Lcom/amap/api/col/3sl/bh;->b()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/col/3sl/me;

    invoke-virtual {p2, p1}, Lcom/amap/api/col/3sl/md;->a(Lcom/amap/api/col/3sl/me;)V

    return-void
.end method

.method public final b()V
    .locals 1

    .line 171
    invoke-direct {p0}, Lcom/amap/api/col/3sl/bi;->d()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/bi;->b:Lcom/amap/api/col/3sl/md;

    .line 172
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/md;->e()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/bi;->b:Lcom/amap/api/col/3sl/md;

    .line 174
    invoke-static {}, Lcom/amap/api/col/3sl/bi;->e()V

    return-void
.end method

.method public final b(Lcom/amap/api/col/3sl/bh;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/bi;->c:Ljava/util/LinkedHashMap;

    .line 188
    invoke-interface {p1}, Lcom/amap/api/col/3sl/bh;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/col/3sl/be;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/amap/api/col/3sl/bi;->c:Ljava/util/LinkedHashMap;

    .line 191
    monitor-enter v1

    .line 192
    :try_start_0
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/be;->b()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/bi;->c:Ljava/util/LinkedHashMap;

    .line 193
    invoke-interface {p1}, Lcom/amap/api/col/3sl/bh;->b()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    return-void
.end method
