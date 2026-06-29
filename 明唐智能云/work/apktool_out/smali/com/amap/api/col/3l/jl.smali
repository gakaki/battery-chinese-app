.class public final Lcom/amap/api/col/3l/jl;
.super Ljava/lang/Object;
.source "CellCollector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/jl$a;
    }
.end annotation


# instance fields
.field private a:Lcom/amap/api/col/3l/kl;

.field private b:Lcom/amap/api/col/3l/kl;

.field private c:Lcom/amap/api/col/3l/kr;

.field private d:Lcom/amap/api/col/3l/jl$a;

.field private final e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/col/3l/kl;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Lcom/amap/api/col/3l/jl$a;

    invoke-direct {v0}, Lcom/amap/api/col/3l/jl$a;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/jl;->d:Lcom/amap/api/col/3l/jl$a;

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/amap/api/col/3l/jl;->e:Ljava/util/List;

    return-void
.end method

.method private a(Lcom/amap/api/col/3l/jl$a;)V
    .locals 4

    .line 150
    iget-object v0, p0, Lcom/amap/api/col/3l/jl;->e:Ljava/util/List;

    monitor-enter v0

    .line 151
    :try_start_0
    iget-object p1, p1, Lcom/amap/api/col/3l/jl$a;->f:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3l/kl;

    if-eqz v1, :cond_0

    .line 152
    iget-boolean v2, v1, Lcom/amap/api/col/3l/kl;->h:Z

    if-eqz v2, :cond_0

    .line 153
    invoke-virtual {v1}, Lcom/amap/api/col/3l/kl;->a()Lcom/amap/api/col/3l/kl;

    move-result-object v1

    .line 154
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/amap/api/col/3l/kl;->e:J

    .line 155
    invoke-direct {p0, v1}, Lcom/amap/api/col/3l/jl;->a(Lcom/amap/api/col/3l/kl;)V

    goto :goto_0

    .line 158
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3l/jl;->d:Lcom/amap/api/col/3l/jl$a;

    iget-object p1, p1, Lcom/amap/api/col/3l/jl$a;->g:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 159
    iget-object p1, p0, Lcom/amap/api/col/3l/jl;->d:Lcom/amap/api/col/3l/jl$a;

    iget-object p1, p1, Lcom/amap/api/col/3l/jl$a;->g:Ljava/util/List;

    iget-object v1, p0, Lcom/amap/api/col/3l/jl;->e:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 160
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private a(Lcom/amap/api/col/3l/kl;)V
    .locals 9

    if-nez p1, :cond_0

    return-void

    .line 179
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/jl;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    .line 181
    iget-object v0, p0, Lcom/amap/api/col/3l/jl;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_1
    const-wide v1, 0x7fffffffffffffffL

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/4 v5, -0x1

    :goto_0
    if-ge v3, v0, :cond_4

    .line 186
    iget-object v6, p0, Lcom/amap/api/col/3l/jl;->e:Ljava/util/List;

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/amap/api/col/3l/kl;

    .line 187
    invoke-virtual {p1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 189
    iget v3, p1, Lcom/amap/api/col/3l/kl;->c:I

    iget v5, v6, Lcom/amap/api/col/3l/kl;->c:I

    if-eq v3, v5, :cond_5

    .line 190
    iget v3, p1, Lcom/amap/api/col/3l/kl;->c:I

    int-to-long v7, v3

    iput-wide v7, v6, Lcom/amap/api/col/3l/kl;->e:J

    .line 191
    iget v3, p1, Lcom/amap/api/col/3l/kl;->c:I

    iput v3, v6, Lcom/amap/api/col/3l/kl;->c:I

    goto :goto_1

    .line 195
    :cond_2
    iget-wide v7, v6, Lcom/amap/api/col/3l/kl;->e:J

    invoke-static {v1, v2, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    .line 196
    iget-wide v6, v6, Lcom/amap/api/col/3l/kl;->e:J

    cmp-long v8, v1, v6

    if-nez v8, :cond_3

    move v5, v3

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    move v4, v5

    :cond_5
    :goto_1
    if-ltz v4, :cond_7

    const/4 v3, 0x3

    if-ge v0, v3, :cond_6

    .line 205
    iget-object v0, p0, Lcom/amap/api/col/3l/jl;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 207
    :cond_6
    iget-wide v5, p1, Lcom/amap/api/col/3l/kl;->e:J

    cmp-long v3, v5, v1

    if-lez v3, :cond_7

    if-ge v4, v0, :cond_7

    .line 208
    iget-object v0, p0, Lcom/amap/api/col/3l/jl;->e:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 209
    iget-object v0, p0, Lcom/amap/api/col/3l/jl;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    return-void
.end method

.method private a(Lcom/amap/api/col/3l/kr;)Z
    .locals 5

    .line 128
    iget v0, p1, Lcom/amap/api/col/3l/kr;->g:F

    const/high16 v1, 0x41200000    # 10.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/high16 v0, 0x44fa0000    # 2000.0f

    goto :goto_0

    .line 130
    :cond_0
    iget v0, p1, Lcom/amap/api/col/3l/kr;->g:F

    const/high16 v1, 0x40000000    # 2.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    const/high16 v0, 0x43fa0000    # 500.0f

    goto :goto_0

    :cond_1
    const/high16 v0, 0x42c80000    # 100.0f

    .line 140
    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3l/jl;->c:Lcom/amap/api/col/3l/kr;

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3l/kr;->a(Lcom/amap/api/col/3l/kq;)D

    move-result-wide v1

    float-to-double v3, v0

    cmpl-double p1, v1, v3

    if-lez p1, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method final a(Lcom/amap/api/col/3l/kr;ZBLjava/lang/String;Ljava/util/List;)Lcom/amap/api/col/3l/jl$a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/col/3l/kr;",
            "ZB",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3l/kl;",
            ">;)",
            "Lcom/amap/api/col/3l/jl$a;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 52
    iget-object p1, p0, Lcom/amap/api/col/3l/jl;->d:Lcom/amap/api/col/3l/jl$a;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/jl$a;->a()V

    return-object v0

    .line 58
    :cond_0
    iget-object p2, p0, Lcom/amap/api/col/3l/jl;->d:Lcom/amap/api/col/3l/jl$a;

    invoke-virtual {p2, p3, p4, p5}, Lcom/amap/api/col/3l/jl$a;->a(BLjava/lang/String;Ljava/util/List;)V

    .line 61
    iget-object p2, p0, Lcom/amap/api/col/3l/jl;->d:Lcom/amap/api/col/3l/jl$a;

    iget-object p2, p2, Lcom/amap/api/col/3l/jl$a;->c:Lcom/amap/api/col/3l/kl;

    if-nez p2, :cond_1

    return-object v0

    .line 68
    :cond_1
    iget-object p2, p0, Lcom/amap/api/col/3l/jl;->c:Lcom/amap/api/col/3l/kr;

    if-eqz p2, :cond_3

    .line 70
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/jl;->a(Lcom/amap/api/col/3l/kr;)Z

    move-result p2

    if-nez p2, :cond_3

    iget-object p2, p0, Lcom/amap/api/col/3l/jl;->d:Lcom/amap/api/col/3l/jl$a;

    iget-object p2, p2, Lcom/amap/api/col/3l/jl$a;->d:Lcom/amap/api/col/3l/kl;

    iget-object p3, p0, Lcom/amap/api/col/3l/jl;->a:Lcom/amap/api/col/3l/kl;

    .line 71
    invoke-static {p2, p3}, Lcom/amap/api/col/3l/jl$a;->a(Lcom/amap/api/col/3l/kl;Lcom/amap/api/col/3l/kl;)Z

    move-result p2

    if-eqz p2, :cond_3

    iget-object p2, p0, Lcom/amap/api/col/3l/jl;->d:Lcom/amap/api/col/3l/jl$a;

    iget-object p2, p2, Lcom/amap/api/col/3l/jl$a;->e:Lcom/amap/api/col/3l/kl;

    iget-object p3, p0, Lcom/amap/api/col/3l/jl;->b:Lcom/amap/api/col/3l/kl;

    .line 72
    invoke-static {p2, p3}, Lcom/amap/api/col/3l/jl$a;->a(Lcom/amap/api/col/3l/kl;Lcom/amap/api/col/3l/kl;)Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p2, 0x1

    :goto_1
    if-eqz p2, :cond_4

    .line 105
    iget-object p2, p0, Lcom/amap/api/col/3l/jl;->d:Lcom/amap/api/col/3l/jl$a;

    iget-object p2, p2, Lcom/amap/api/col/3l/jl$a;->d:Lcom/amap/api/col/3l/kl;

    iput-object p2, p0, Lcom/amap/api/col/3l/jl;->a:Lcom/amap/api/col/3l/kl;

    .line 106
    iget-object p2, p0, Lcom/amap/api/col/3l/jl;->d:Lcom/amap/api/col/3l/jl$a;

    iget-object p2, p2, Lcom/amap/api/col/3l/jl$a;->e:Lcom/amap/api/col/3l/kl;

    iput-object p2, p0, Lcom/amap/api/col/3l/jl;->b:Lcom/amap/api/col/3l/kl;

    .line 107
    iput-object p1, p0, Lcom/amap/api/col/3l/jl;->c:Lcom/amap/api/col/3l/kr;

    .line 108
    iget-object p1, p0, Lcom/amap/api/col/3l/jl;->d:Lcom/amap/api/col/3l/jl$a;

    iget-object p1, p1, Lcom/amap/api/col/3l/jl$a;->f:Ljava/util/List;

    invoke-static {p1}, Lcom/amap/api/col/3l/kh;->a(Ljava/util/List;)V

    .line 109
    iget-object p1, p0, Lcom/amap/api/col/3l/jl;->d:Lcom/amap/api/col/3l/jl$a;

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/jl;->a(Lcom/amap/api/col/3l/jl$a;)V

    .line 110
    iget-object p1, p0, Lcom/amap/api/col/3l/jl;->d:Lcom/amap/api/col/3l/jl$a;

    return-object p1

    :cond_4
    return-object v0
.end method
