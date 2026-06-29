.class public final Lcom/amap/api/col/3sl/ml;
.super Ljava/lang/Object;
.source "CellCollector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/ml$a;
    }
.end annotation


# instance fields
.field private a:Lcom/amap/api/col/3sl/nl;

.field private b:Lcom/amap/api/col/3sl/nl;

.field private c:Lcom/amap/api/col/3sl/nr;

.field private d:Lcom/amap/api/col/3sl/ml$a;

.field private final e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/nl;",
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
    new-instance v0, Lcom/amap/api/col/3sl/ml$a;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/ml$a;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ml;->d:Lcom/amap/api/col/3sl/ml$a;

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ml;->e:Ljava/util/List;

    return-void
.end method

.method private a(Lcom/amap/api/col/3sl/ml$a;)V
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/ml;->e:Ljava/util/List;

    .line 150
    monitor-enter v0

    .line 151
    :try_start_0
    iget-object p1, p1, Lcom/amap/api/col/3sl/ml$a;->f:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3sl/nl;

    if-eqz v1, :cond_0

    .line 152
    iget-boolean v2, v1, Lcom/amap/api/col/3sl/nl;->h:Z

    if-eqz v2, :cond_0

    .line 153
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/nl;->a()Lcom/amap/api/col/3sl/nl;

    move-result-object v1

    .line 154
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/amap/api/col/3sl/nl;->e:J

    .line 155
    invoke-direct {p0, v1}, Lcom/amap/api/col/3sl/ml;->a(Lcom/amap/api/col/3sl/nl;)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/ml;->d:Lcom/amap/api/col/3sl/ml$a;

    .line 158
    iget-object p1, p1, Lcom/amap/api/col/3sl/ml$a;->g:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/ml;->d:Lcom/amap/api/col/3sl/ml$a;

    .line 159
    iget-object p1, p1, Lcom/amap/api/col/3sl/ml$a;->g:Ljava/util/List;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ml;->e:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 160
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method private a(Lcom/amap/api/col/3sl/nl;)V
    .locals 9

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ml;->e:Ljava/util/List;

    .line 179
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ml;->e:Ljava/util/List;

    .line 181
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_1
    const/4 v1, -0x1

    const-wide v2, 0x7fffffffffffffffL

    const/4 v4, 0x0

    const/4 v5, -0x1

    :goto_0
    if-ge v4, v0, :cond_4

    iget-object v6, p0, Lcom/amap/api/col/3sl/ml;->e:Ljava/util/List;

    .line 186
    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/amap/api/col/3sl/nl;

    .line 187
    invoke-virtual {p1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 189
    iget v4, p1, Lcom/amap/api/col/3sl/nl;->c:I

    iget v5, v6, Lcom/amap/api/col/3sl/nl;->c:I

    if-eq v4, v5, :cond_5

    .line 190
    iget v4, p1, Lcom/amap/api/col/3sl/nl;->c:I

    int-to-long v4, v4

    iput-wide v4, v6, Lcom/amap/api/col/3sl/nl;->e:J

    .line 191
    iget v4, p1, Lcom/amap/api/col/3sl/nl;->c:I

    iput v4, v6, Lcom/amap/api/col/3sl/nl;->c:I

    goto :goto_1

    .line 195
    :cond_2
    iget-wide v7, v6, Lcom/amap/api/col/3sl/nl;->e:J

    invoke-static {v2, v3, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    .line 196
    iget-wide v6, v6, Lcom/amap/api/col/3sl/nl;->e:J

    cmp-long v8, v2, v6

    if-nez v8, :cond_3

    move v5, v4

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    move v1, v5

    :cond_5
    :goto_1
    if-ltz v1, :cond_7

    const/4 v4, 0x3

    if-ge v0, v4, :cond_6

    iget-object v0, p0, Lcom/amap/api/col/3sl/ml;->e:Ljava/util/List;

    .line 205
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 207
    :cond_6
    iget-wide v4, p1, Lcom/amap/api/col/3sl/nl;->e:J

    cmp-long v6, v4, v2

    if-lez v6, :cond_7

    if-ge v1, v0, :cond_7

    iget-object v0, p0, Lcom/amap/api/col/3sl/ml;->e:Ljava/util/List;

    .line 208
    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    iget-object v0, p0, Lcom/amap/api/col/3sl/ml;->e:Ljava/util/List;

    .line 209
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    return-void
.end method

.method private a(Lcom/amap/api/col/3sl/nr;)Z
    .locals 5

    .line 128
    iget v0, p1, Lcom/amap/api/col/3sl/nr;->g:F

    const/high16 v1, 0x41200000    # 10.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/high16 v0, 0x44fa0000    # 2000.0f

    goto :goto_0

    .line 130
    :cond_0
    iget v0, p1, Lcom/amap/api/col/3sl/nr;->g:F

    const/high16 v1, 0x40000000    # 2.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    const/high16 v0, 0x43fa0000    # 500.0f

    goto :goto_0

    :cond_1
    const/high16 v0, 0x42c80000    # 100.0f

    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/ml;->c:Lcom/amap/api/col/3sl/nr;

    .line 140
    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/nr;->a(Lcom/amap/api/col/3sl/nq;)D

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
.method final a(Lcom/amap/api/col/3sl/nr;ZBLjava/lang/String;Ljava/util/List;)Lcom/amap/api/col/3sl/ml$a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/col/3sl/nr;",
            "ZB",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/nl;",
            ">;)",
            "Lcom/amap/api/col/3sl/ml$a;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/amap/api/col/3sl/ml;->d:Lcom/amap/api/col/3sl/ml$a;

    .line 52
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/ml$a;->a()V

    return-object v0

    :cond_0
    iget-object p2, p0, Lcom/amap/api/col/3sl/ml;->d:Lcom/amap/api/col/3sl/ml$a;

    .line 58
    invoke-virtual {p2, p3, p4, p5}, Lcom/amap/api/col/3sl/ml$a;->a(BLjava/lang/String;Ljava/util/List;)V

    iget-object p2, p0, Lcom/amap/api/col/3sl/ml;->d:Lcom/amap/api/col/3sl/ml$a;

    .line 61
    iget-object p2, p2, Lcom/amap/api/col/3sl/ml$a;->c:Lcom/amap/api/col/3sl/nl;

    if-nez p2, :cond_1

    return-object v0

    :cond_1
    iget-object p2, p0, Lcom/amap/api/col/3sl/ml;->c:Lcom/amap/api/col/3sl/nr;

    if-eqz p2, :cond_3

    .line 70
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/ml;->a(Lcom/amap/api/col/3sl/nr;)Z

    move-result p2

    if-nez p2, :cond_3

    iget-object p2, p0, Lcom/amap/api/col/3sl/ml;->d:Lcom/amap/api/col/3sl/ml$a;

    iget-object p2, p2, Lcom/amap/api/col/3sl/ml$a;->d:Lcom/amap/api/col/3sl/nl;

    iget-object p3, p0, Lcom/amap/api/col/3sl/ml;->a:Lcom/amap/api/col/3sl/nl;

    .line 71
    invoke-static {p2, p3}, Lcom/amap/api/col/3sl/ml$a;->a(Lcom/amap/api/col/3sl/nl;Lcom/amap/api/col/3sl/nl;)Z

    move-result p2

    if-eqz p2, :cond_3

    iget-object p2, p0, Lcom/amap/api/col/3sl/ml;->d:Lcom/amap/api/col/3sl/ml$a;

    iget-object p2, p2, Lcom/amap/api/col/3sl/ml$a;->e:Lcom/amap/api/col/3sl/nl;

    iget-object p3, p0, Lcom/amap/api/col/3sl/ml;->b:Lcom/amap/api/col/3sl/nl;

    .line 72
    invoke-static {p2, p3}, Lcom/amap/api/col/3sl/ml$a;->a(Lcom/amap/api/col/3sl/nl;Lcom/amap/api/col/3sl/nl;)Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_0

    :cond_2
    return-object v0

    :cond_3
    :goto_0
    iget-object p2, p0, Lcom/amap/api/col/3sl/ml;->d:Lcom/amap/api/col/3sl/ml$a;

    .line 105
    iget-object p2, p2, Lcom/amap/api/col/3sl/ml$a;->d:Lcom/amap/api/col/3sl/nl;

    iput-object p2, p0, Lcom/amap/api/col/3sl/ml;->a:Lcom/amap/api/col/3sl/nl;

    iget-object p2, p0, Lcom/amap/api/col/3sl/ml;->d:Lcom/amap/api/col/3sl/ml$a;

    .line 106
    iget-object p2, p2, Lcom/amap/api/col/3sl/ml$a;->e:Lcom/amap/api/col/3sl/nl;

    iput-object p2, p0, Lcom/amap/api/col/3sl/ml;->b:Lcom/amap/api/col/3sl/nl;

    iput-object p1, p0, Lcom/amap/api/col/3sl/ml;->c:Lcom/amap/api/col/3sl/nr;

    iget-object p1, p0, Lcom/amap/api/col/3sl/ml;->d:Lcom/amap/api/col/3sl/ml$a;

    .line 108
    iget-object p1, p1, Lcom/amap/api/col/3sl/ml$a;->f:Ljava/util/List;

    invoke-static {p1}, Lcom/amap/api/col/3sl/nh;->a(Ljava/util/List;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/ml;->d:Lcom/amap/api/col/3sl/ml$a;

    .line 109
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/ml;->a(Lcom/amap/api/col/3sl/ml$a;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/ml;->d:Lcom/amap/api/col/3sl/ml$a;

    return-object p1
.end method
