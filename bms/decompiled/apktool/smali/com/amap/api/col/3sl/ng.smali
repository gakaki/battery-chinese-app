.class public final Lcom/amap/api/col/3sl/ng;
.super Ljava/lang/Object;
.source "RssiInfoManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/ng$a;
    }
.end annotation


# static fields
.field private static volatile g:Lcom/amap/api/col/3sl/ng;

.field private static h:Ljava/lang/Object;


# instance fields
.field private a:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Lcom/amap/api/col/3sl/ng$a;",
            ">;"
        }
    .end annotation
.end field

.field private b:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Lcom/amap/api/col/3sl/ng$a;",
            ">;"
        }
    .end annotation
.end field

.field private c:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Lcom/amap/api/col/3sl/ng$a;",
            ">;"
        }
    .end annotation
.end field

.field private d:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Lcom/amap/api/col/3sl/ng$a;",
            ">;"
        }
    .end annotation
.end field

.field private e:Ljava/lang/Object;

.field private f:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/ng;->h:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ng;->e:Ljava/lang/Object;

    .line 43
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ng;->f:Ljava/lang/Object;

    .line 62
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ng;->a:Landroid/util/LongSparseArray;

    .line 63
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ng;->b:Landroid/util/LongSparseArray;

    .line 64
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ng;->c:Landroid/util/LongSparseArray;

    .line 65
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ng;->d:Landroid/util/LongSparseArray;

    return-void
.end method

.method public static a()Lcom/amap/api/col/3sl/ng;
    .locals 2

    sget-object v0, Lcom/amap/api/col/3sl/ng;->g:Lcom/amap/api/col/3sl/ng;

    if-nez v0, :cond_1

    sget-object v0, Lcom/amap/api/col/3sl/ng;->h:Ljava/lang/Object;

    .line 52
    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/ng;->g:Lcom/amap/api/col/3sl/ng;

    if-nez v1, :cond_0

    .line 54
    new-instance v1, Lcom/amap/api/col/3sl/ng;

    invoke-direct {v1}, Lcom/amap/api/col/3sl/ng;-><init>()V

    sput-object v1, Lcom/amap/api/col/3sl/ng;->g:Lcom/amap/api/col/3sl/ng;

    .line 56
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
    sget-object v0, Lcom/amap/api/col/3sl/ng;->g:Lcom/amap/api/col/3sl/ng;

    return-object v0
.end method

.method private static a(Landroid/util/LongSparseArray;J)S
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/LongSparseArray<",
            "Lcom/amap/api/col/3sl/ng$a;",
            ">;J)S"
        }
    .end annotation

    .line 183
    monitor-enter p0

    .line 184
    :try_start_0
    invoke-virtual {p0, p1, p2}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/col/3sl/ng$a;

    if-nez p1, :cond_0

    .line 186
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    .line 188
    :cond_0
    invoke-static {}, Lcom/amap/api/col/3sl/ng;->b()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/amap/api/col/3sl/ng$a;->b:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    const-wide/16 v2, 0x7fff

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int p2, v0

    int-to-short p2, p2

    .line 189
    iget-boolean p1, p1, Lcom/amap/api/col/3sl/ng$a;->c:Z

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    neg-int p1, p2

    int-to-short p2, p1

    :goto_0
    monitor-exit p0

    return p2

    :catchall_0
    move-exception p1

    .line 191
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private static a(Ljava/util/List;Landroid/util/LongSparseArray;Landroid/util/LongSparseArray;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/nf;",
            ">;",
            "Landroid/util/LongSparseArray<",
            "Lcom/amap/api/col/3sl/ng$a;",
            ">;",
            "Landroid/util/LongSparseArray<",
            "Lcom/amap/api/col/3sl/ng$a;",
            ">;)V"
        }
    .end annotation

    .line 144
    invoke-static {}, Lcom/amap/api/col/3sl/ng;->b()J

    move-result-wide v0

    .line 145
    invoke-virtual {p1}, Landroid/util/LongSparseArray;->size()I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    .line 147
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/col/3sl/nf;

    .line 148
    new-instance v2, Lcom/amap/api/col/3sl/ng$a;

    invoke-direct {v2, v3}, Lcom/amap/api/col/3sl/ng$a;-><init>(B)V

    .line 149
    invoke-interface {p1}, Lcom/amap/api/col/3sl/nf;->b()I

    move-result v4

    iput v4, v2, Lcom/amap/api/col/3sl/ng$a;->a:I

    .line 150
    iput-wide v0, v2, Lcom/amap/api/col/3sl/ng$a;->b:J

    .line 151
    iput-boolean v3, v2, Lcom/amap/api/col/3sl/ng$a;->c:Z

    .line 152
    invoke-interface {p1}, Lcom/amap/api/col/3sl/nf;->a()J

    move-result-wide v4

    invoke-virtual {p2, v4, v5, v2}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void

    .line 158
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3sl/nf;

    .line 159
    invoke-interface {v2}, Lcom/amap/api/col/3sl/nf;->a()J

    move-result-wide v4

    .line 160
    invoke-virtual {p1, v4, v5}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/amap/api/col/3sl/ng$a;

    const/4 v7, 0x1

    if-nez v6, :cond_2

    .line 162
    new-instance v6, Lcom/amap/api/col/3sl/ng$a;

    invoke-direct {v6, v3}, Lcom/amap/api/col/3sl/ng$a;-><init>(B)V

    .line 163
    invoke-interface {v2}, Lcom/amap/api/col/3sl/nf;->b()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3sl/ng$a;->a:I

    .line 164
    iput-wide v0, v6, Lcom/amap/api/col/3sl/ng$a;->b:J

    .line 165
    iput-boolean v7, v6, Lcom/amap/api/col/3sl/ng$a;->c:Z

    goto :goto_2

    .line 169
    :cond_2
    iget v8, v6, Lcom/amap/api/col/3sl/ng$a;->a:I

    invoke-interface {v2}, Lcom/amap/api/col/3sl/nf;->b()I

    move-result v9

    if-eq v8, v9, :cond_3

    .line 170
    invoke-interface {v2}, Lcom/amap/api/col/3sl/nf;->b()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3sl/ng$a;->a:I

    .line 171
    iput-wide v0, v6, Lcom/amap/api/col/3sl/ng$a;->b:J

    .line 172
    iput-boolean v7, v6, Lcom/amap/api/col/3sl/ng$a;->c:Z

    .line 177
    :cond_3
    :goto_2
    invoke-virtual {p2, v4, v5, v6}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    goto :goto_1

    :cond_4
    return-void
.end method

.method private static b()J
    .locals 2

    .line 195
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method


# virtual methods
.method final a(J)S
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ng;->a:Landroid/util/LongSparseArray;

    .line 109
    invoke-static {v0, p1, p2}, Lcom/amap/api/col/3sl/ng;->a(Landroid/util/LongSparseArray;J)S

    move-result p1

    return p1
.end method

.method final a(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/nf;",
            ">;)V"
        }
    .end annotation

    .line 88
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ng;->e:Ljava/lang/Object;

    .line 92
    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/ng;->a:Landroid/util/LongSparseArray;

    iget-object v2, p0, Lcom/amap/api/col/3sl/ng;->b:Landroid/util/LongSparseArray;

    .line 93
    invoke-static {p1, v1, v2}, Lcom/amap/api/col/3sl/ng;->a(Ljava/util/List;Landroid/util/LongSparseArray;Landroid/util/LongSparseArray;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/ng;->a:Landroid/util/LongSparseArray;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ng;->b:Landroid/util/LongSparseArray;

    iput-object v1, p0, Lcom/amap/api/col/3sl/ng;->a:Landroid/util/LongSparseArray;

    iput-object p1, p0, Lcom/amap/api/col/3sl/ng;->b:Landroid/util/LongSparseArray;

    .line 97
    invoke-virtual {p1}, Landroid/util/LongSparseArray;->clear()V

    .line 98
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method final b(J)S
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ng;->c:Landroid/util/LongSparseArray;

    .line 140
    invoke-static {v0, p1, p2}, Lcom/amap/api/col/3sl/ng;->a(Landroid/util/LongSparseArray;J)S

    move-result p1

    return p1
.end method

.method final b(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/nf;",
            ">;)V"
        }
    .end annotation

    .line 119
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ng;->f:Ljava/lang/Object;

    .line 123
    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/ng;->c:Landroid/util/LongSparseArray;

    iget-object v2, p0, Lcom/amap/api/col/3sl/ng;->d:Landroid/util/LongSparseArray;

    .line 124
    invoke-static {p1, v1, v2}, Lcom/amap/api/col/3sl/ng;->a(Ljava/util/List;Landroid/util/LongSparseArray;Landroid/util/LongSparseArray;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/ng;->c:Landroid/util/LongSparseArray;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ng;->d:Landroid/util/LongSparseArray;

    iput-object v1, p0, Lcom/amap/api/col/3sl/ng;->c:Landroid/util/LongSparseArray;

    iput-object p1, p0, Lcom/amap/api/col/3sl/ng;->d:Landroid/util/LongSparseArray;

    .line 128
    invoke-virtual {p1}, Landroid/util/LongSparseArray;->clear()V

    .line 129
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
