.class public Lcom/amap/api/col/3sl/bo;
.super Ljava/lang/Object;
.source "OfflineDBOperation.java"


# static fields
.field private static volatile a:Lcom/amap/api/col/3sl/bo;

.field private static b:Lcom/amap/api/col/3sl/kg;


# instance fields
.field private c:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/bo;->c:Landroid/content/Context;

    .line 36
    invoke-static {p1}, Lcom/amap/api/col/3sl/bo;->b(Landroid/content/Context;)Lcom/amap/api/col/3sl/kg;

    move-result-object p1

    sput-object p1, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/amap/api/col/3sl/bo;
    .locals 2

    sget-object v0, Lcom/amap/api/col/3sl/bo;->a:Lcom/amap/api/col/3sl/bo;

    if-nez v0, :cond_1

    const-class v0, Lcom/amap/api/col/3sl/bo;

    .line 25
    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/bo;->a:Lcom/amap/api/col/3sl/bo;

    if-nez v1, :cond_0

    .line 27
    new-instance v1, Lcom/amap/api/col/3sl/bo;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/bo;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/amap/api/col/3sl/bo;->a:Lcom/amap/api/col/3sl/bo;

    .line 29
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    sget-object p0, Lcom/amap/api/col/3sl/bo;->a:Lcom/amap/api/col/3sl/bo;

    return-object p0
.end method

.method private static a(Ljava/util/List;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/bl;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 250
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 251
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 252
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3sl/bl;

    .line 253
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/bl;->a()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private declared-synchronized a(Ljava/lang/String;IJ[J[J)V
    .locals 10

    monitor-enter p0

    .line 341
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/bo;->b()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 342
    monitor-exit p0

    return-void

    .line 354
    :cond_0
    :try_start_1
    new-instance v0, Lcom/amap/api/col/3sl/bk;

    const/4 v1, 0x0

    aget-wide v6, p5, v1

    aget-wide v8, p6, v1

    move-object v1, v0

    move-object v2, p1

    move-wide v3, p3

    move v5, p2

    invoke-direct/range {v1 .. v9}, Lcom/amap/api/col/3sl/bk;-><init>(Ljava/lang/String;JIJJ)V

    .line 358
    invoke-static {p1}, Lcom/amap/api/col/3sl/bk;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    .line 359
    invoke-virtual {v2, v0, v1}, Lcom/amap/api/col/3sl/kg;->a(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 362
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    if-eqz p1, :cond_2

    .line 132
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    .line 134
    invoke-static {p0}, Lcom/amap/api/col/3sl/bl;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    .line 135
    const-class v2, Lcom/amap/api/col/3sl/bl;

    invoke-virtual {v1, v0, v2}, Lcom/amap/api/col/3sl/kg;->b(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v1

    .line 137
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    sget-object v1, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    .line 138
    const-class v2, Lcom/amap/api/col/3sl/bl;

    invoke-virtual {v1, v0, v2}, Lcom/amap/api/col/3sl/kg;->a(Ljava/lang/String;Ljava/lang/Class;)V

    :cond_0
    const-string v0, ";"

    .line 140
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 141
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 142
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 143
    new-instance v4, Lcom/amap/api/col/3sl/bl;

    invoke-direct {v4, p0, v3}, Lcom/amap/api/col/3sl/bl;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    .line 147
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/kg;->a(Ljava/util/List;)V

    :cond_2
    return-void
.end method

.method private static b(Landroid/content/Context;)Lcom/amap/api/col/3sl/kg;
    .locals 2

    .line 43
    :try_start_0
    new-instance v0, Lcom/amap/api/col/3sl/kg;

    invoke-static {}, Lcom/amap/api/col/3sl/bn;->a()Lcom/amap/api/col/3sl/bn;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/3sl/kg;-><init>(Landroid/content/Context;Lcom/amap/api/col/3sl/kf;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string v0, "OfflineDB"

    const-string v1, "getDB"

    .line 45
    invoke-static {p0, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private b()Z
    .locals 1

    sget-object v0, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/bo;->c:Landroid/content/Context;

    .line 56
    invoke-static {v0}, Lcom/amap/api/col/3sl/bo;->b(Landroid/content/Context;)Lcom/amap/api/col/3sl/kg;

    move-result-object v0

    sput-object v0, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    :cond_0
    sget-object v0, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    return v0

    :cond_1
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public final declared-synchronized a(Ljava/lang/String;)Lcom/amap/api/col/3sl/bj;
    .locals 3

    monitor-enter p0

    .line 93
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/bo;->b()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 94
    monitor-exit p0

    return-object v1

    .line 96
    :cond_0
    :try_start_1
    invoke-static {p1}, Lcom/amap/api/col/3sl/bj;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    .line 97
    const-class v2, Lcom/amap/api/col/3sl/bj;

    invoke-virtual {v0, p1, v2}, Lcom/amap/api/col/3sl/kg;->b(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object p1

    .line 98
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    .line 99
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/col/3sl/bj;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    .line 102
    :cond_1
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final a()Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/col/3sl/bj;",
            ">;"
        }
    .end annotation

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 71
    invoke-direct {p0}, Lcom/amap/api/col/3sl/bo;->b()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    sget-object v1, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    .line 76
    const-class v2, Lcom/amap/api/col/3sl/bj;

    const-string v3, ""

    invoke-virtual {v1, v3, v2}, Lcom/amap/api/col/3sl/kg;->b(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v1

    .line 78
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3sl/bj;

    .line 79
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public final declared-synchronized a(Lcom/amap/api/col/3sl/bj;)V
    .locals 2

    monitor-enter p0

    .line 111
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/bo;->b()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 112
    monitor-exit p0

    return-void

    .line 116
    :cond_0
    :try_start_1
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/bj;->h()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/bj;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    .line 117
    invoke-virtual {v1, p1, v0}, Lcom/amap/api/col/3sl/kg;->a(Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/bj;->a()Ljava/lang/String;

    move-result-object v0

    .line 121
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/bj;->e()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/bo;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 122
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final a(Ljava/lang/String;IJJJ)V
    .locals 9

    .line 318
    invoke-direct {p0}, Lcom/amap/api/col/3sl/bo;->b()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x5

    new-array v6, v0, [J

    const/4 v1, 0x0

    aput-wide p5, v6, v1

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    aput-wide v3, v6, v2

    const/4 v5, 0x2

    aput-wide v3, v6, v5

    const/4 v7, 0x3

    aput-wide v3, v6, v7

    const/4 v8, 0x4

    aput-wide v3, v6, v8

    new-array v0, v0, [J

    aput-wide p7, v0, v1

    aput-wide v3, v0, v2

    aput-wide v3, v0, v5

    aput-wide v3, v0, v7

    aput-wide v3, v0, v8

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    move-object v7, v0

    .line 323
    invoke-direct/range {v1 .. v7}, Lcom/amap/api/col/3sl/bo;->a(Ljava/lang/String;IJ[J[J)V

    return-void
.end method

.method public final declared-synchronized b(Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 191
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 192
    invoke-direct {p0}, Lcom/amap/api/col/3sl/bo;->b()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 193
    monitor-exit p0

    return-object v0

    .line 196
    :cond_0
    :try_start_1
    invoke-static {p1}, Lcom/amap/api/col/3sl/bl;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    .line 197
    const-class v2, Lcom/amap/api/col/3sl/bl;

    invoke-virtual {v1, p1, v2}, Lcom/amap/api/col/3sl/kg;->b(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object p1

    .line 199
    invoke-static {p1}, Lcom/amap/api/col/3sl/bo;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 200
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized b(Lcom/amap/api/col/3sl/bj;)V
    .locals 3

    monitor-enter p0

    .line 294
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/bo;->b()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 295
    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    sget-object v0, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    .line 297
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/bj;->h()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/bm;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/amap/api/col/3sl/bm;

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3sl/kg;->a(Ljava/lang/String;Ljava/lang/Class;)V

    sget-object v0, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    .line 299
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/bj;->e()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/bl;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/amap/api/col/3sl/bl;

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3sl/kg;->a(Ljava/lang/String;Ljava/lang/Class;)V

    sget-object v0, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    .line 301
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/bj;->e()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/bk;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-class v1, Lcom/amap/api/col/3sl/bk;

    invoke-virtual {v0, p1, v1}, Lcom/amap/api/col/3sl/kg;->a(Ljava/lang/String;Ljava/lang/Class;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 303
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized c(Ljava/lang/String;)V
    .locals 3

    monitor-enter p0

    .line 277
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/bo;->b()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 278
    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    sget-object v0, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    .line 280
    invoke-static {p1}, Lcom/amap/api/col/3sl/bm;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/amap/api/col/3sl/bm;

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3sl/kg;->a(Ljava/lang/String;Ljava/lang/Class;)V

    sget-object v0, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    .line 282
    invoke-static {p1}, Lcom/amap/api/col/3sl/bl;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/amap/api/col/3sl/bl;

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3sl/kg;->a(Ljava/lang/String;Ljava/lang/Class;)V

    sget-object v0, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    .line 284
    invoke-static {p1}, Lcom/amap/api/col/3sl/bk;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-class v1, Lcom/amap/api/col/3sl/bk;

    invoke-virtual {v0, p1, v1}, Lcom/amap/api/col/3sl/kg;->a(Ljava/lang/String;Ljava/lang/Class;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 286
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized d(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    monitor-enter p0

    .line 424
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/bo;->b()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 425
    monitor-exit p0

    return-object v1

    .line 427
    :cond_0
    :try_start_1
    invoke-static {p1}, Lcom/amap/api/col/3sl/bm;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/amap/api/col/3sl/bo;->b:Lcom/amap/api/col/3sl/kg;

    .line 428
    const-class v2, Lcom/amap/api/col/3sl/bm;

    invoke-virtual {v0, p1, v2}, Lcom/amap/api/col/3sl/kg;->b(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object p1

    .line 429
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    .line 430
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/col/3sl/bm;

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/bm;->d()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 433
    :cond_1
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
