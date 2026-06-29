.class public final Lcom/amap/api/col/3l/bh;
.super Ljava/lang/Object;
.source "TaskManager.java"


# static fields
.field private static a:Lcom/amap/api/col/3l/bh;


# instance fields
.field private b:Lcom/amap/api/col/3l/jd;

.field private c:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/amap/api/col/3l/je;",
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

    iput-object v0, p0, Lcom/amap/api/col/3l/bh;->c:Ljava/util/LinkedHashMap;

    const/4 v0, 0x1

    .line 211
    iput-boolean v0, p0, Lcom/amap/api/col/3l/bh;->d:Z

    .line 81
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/bh;->b:Lcom/amap/api/col/3l/jd;

    if-nez v0, :cond_0

    .line 82
    invoke-static {}, Lcom/amap/api/col/3l/jd;->c()Lcom/amap/api/col/3l/jd;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/bh;->b:Lcom/amap/api/col/3l/jd;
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

.method public static a()Lcom/amap/api/col/3l/bh;
    .locals 1

    .line 41
    invoke-static {}, Lcom/amap/api/col/3l/bh;->c()Lcom/amap/api/col/3l/bh;

    move-result-object v0

    return-object v0
.end method

.method private static declared-synchronized c()Lcom/amap/api/col/3l/bh;
    .locals 3

    const-class v0, Lcom/amap/api/col/3l/bh;

    monitor-enter v0

    .line 56
    :try_start_0
    sget-object v1, Lcom/amap/api/col/3l/bh;->a:Lcom/amap/api/col/3l/bh;

    if-nez v1, :cond_0

    .line 57
    new-instance v1, Lcom/amap/api/col/3l/bh;

    invoke-direct {v1}, Lcom/amap/api/col/3l/bh;-><init>()V

    sput-object v1, Lcom/amap/api/col/3l/bh;->a:Lcom/amap/api/col/3l/bh;

    goto :goto_0

    .line 59
    :cond_0
    sget-object v1, Lcom/amap/api/col/3l/bh;->a:Lcom/amap/api/col/3l/bh;

    iget-object v1, v1, Lcom/amap/api/col/3l/bh;->b:Lcom/amap/api/col/3l/jd;

    if-nez v1, :cond_1

    .line 60
    sget-object v1, Lcom/amap/api/col/3l/bh;->a:Lcom/amap/api/col/3l/bh;

    .line 61
    invoke-static {}, Lcom/amap/api/col/3l/jd;->b()Lcom/amap/api/col/3l/jd;

    move-result-object v2

    iput-object v2, v1, Lcom/amap/api/col/3l/bh;->b:Lcom/amap/api/col/3l/jd;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 65
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 67
    :cond_1
    :goto_0
    sget-object v1, Lcom/amap/api/col/3l/bh;->a:Lcom/amap/api/col/3l/bh;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit v0

    return-object v1

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private d()V
    .locals 3

    .line 99
    iget-object v0, p0, Lcom/amap/api/col/3l/bh;->c:Ljava/util/LinkedHashMap;

    monitor-enter v0

    .line 100
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/bh;->c:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    if-gtz v1, :cond_0

    .line 101
    monitor-exit v0

    return-void

    .line 103
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/bh;->c:Ljava/util/LinkedHashMap;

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

    check-cast v2, Lcom/amap/api/col/3l/bd;

    .line 109
    invoke-virtual {v2}, Lcom/amap/api/col/3l/bd;->a()V

    goto :goto_0

    .line 111
    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3l/bh;->c:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    .line 112
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static e()V
    .locals 1

    const/4 v0, 0x0

    .line 178
    sput-object v0, Lcom/amap/api/col/3l/bh;->a:Lcom/amap/api/col/3l/bh;

    return-void
.end method


# virtual methods
.method public final a(Lcom/amap/api/col/3l/bg;)V
    .locals 3

    .line 122
    iget-object v0, p0, Lcom/amap/api/col/3l/bh;->c:Ljava/util/LinkedHashMap;

    monitor-enter v0

    .line 123
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/bh;->c:Ljava/util/LinkedHashMap;

    .line 124
    invoke-interface {p1}, Lcom/amap/api/col/3l/bg;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3l/bd;

    if-nez v1, :cond_0

    .line 129
    monitor-exit v0

    return-void

    .line 132
    :cond_0
    invoke-virtual {v1}, Lcom/amap/api/col/3l/bd;->a()V

    .line 133
    iget-object v1, p0, Lcom/amap/api/col/3l/bh;->c:Ljava/util/LinkedHashMap;

    invoke-interface {p1}, Lcom/amap/api/col/3l/bg;->b()Ljava/lang/String;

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

.method public final a(Lcom/amap/api/col/3l/bg;Landroid/content/Context;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fi;
        }
    .end annotation

    .line 155
    iget-object v0, p0, Lcom/amap/api/col/3l/bh;->c:Ljava/util/LinkedHashMap;

    invoke-interface {p1}, Lcom/amap/api/col/3l/bg;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 156
    new-instance v0, Lcom/amap/api/col/3l/bd;

    move-object v1, p1

    check-cast v1, Lcom/amap/api/col/3l/bx;

    .line 157
    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const/4 v2, 0x0

    invoke-direct {v0, v1, p2, v2}, Lcom/amap/api/col/3l/bd;-><init>(Lcom/amap/api/col/3l/bx;Landroid/content/Context;B)V

    .line 159
    iget-object p2, p0, Lcom/amap/api/col/3l/bh;->c:Ljava/util/LinkedHashMap;

    monitor-enter p2

    .line 163
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/bh;->c:Ljava/util/LinkedHashMap;

    invoke-interface {p1}, Lcom/amap/api/col/3l/bg;->b()Ljava/lang/String;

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

    .line 166
    :cond_0
    :goto_0
    iget-object p2, p0, Lcom/amap/api/col/3l/bh;->b:Lcom/amap/api/col/3l/jd;

    iget-object v0, p0, Lcom/amap/api/col/3l/bh;->c:Ljava/util/LinkedHashMap;

    invoke-interface {p1}, Lcom/amap/api/col/3l/bg;->b()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/col/3l/je;

    invoke-virtual {p2, p1}, Lcom/amap/api/col/3l/jd;->a(Lcom/amap/api/col/3l/je;)V

    return-void
.end method

.method public final b()V
    .locals 1

    .line 171
    invoke-direct {p0}, Lcom/amap/api/col/3l/bh;->d()V

    .line 172
    iget-object v0, p0, Lcom/amap/api/col/3l/bh;->b:Lcom/amap/api/col/3l/jd;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/jd;->e()V

    const/4 v0, 0x0

    .line 173
    iput-object v0, p0, Lcom/amap/api/col/3l/bh;->b:Lcom/amap/api/col/3l/jd;

    .line 174
    invoke-static {}, Lcom/amap/api/col/3l/bh;->e()V

    return-void
.end method

.method public final b(Lcom/amap/api/col/3l/bg;)V
    .locals 2

    .line 187
    iget-object v0, p0, Lcom/amap/api/col/3l/bh;->c:Ljava/util/LinkedHashMap;

    .line 188
    invoke-interface {p1}, Lcom/amap/api/col/3l/bg;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/col/3l/bd;

    if-eqz v0, :cond_0

    .line 191
    iget-object v1, p0, Lcom/amap/api/col/3l/bh;->c:Ljava/util/LinkedHashMap;

    monitor-enter v1

    .line 192
    :try_start_0
    invoke-virtual {v0}, Lcom/amap/api/col/3l/bd;->b()V

    .line 193
    iget-object v0, p0, Lcom/amap/api/col/3l/bh;->c:Ljava/util/LinkedHashMap;

    invoke-interface {p1}, Lcom/amap/api/col/3l/bg;->b()Ljava/lang/String;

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
