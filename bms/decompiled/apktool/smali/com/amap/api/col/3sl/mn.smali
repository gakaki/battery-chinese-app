.class public final Lcom/amap/api/col/3sl/mn;
.super Ljava/lang/Object;
.source "WifiCollector.java"


# instance fields
.field private a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/ns;",
            ">;"
        }
    .end annotation
.end field

.field private b:Lcom/amap/api/col/3sl/nr;

.field private c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/col/3sl/ns;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/mn;->a:Ljava/util/List;

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/mn;->c:Ljava/util/ArrayList;

    return-void
.end method

.method private static a(Ljava/util/List;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/ns;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/ns;",
            ">;"
        }
    .end annotation

    .line 226
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 227
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const/4 v2, 0x0

    .line 228
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 229
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/col/3sl/ns;

    .line 230
    iget v4, v3, Lcom/amap/api/col/3sl/ns;->c:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 232
    :cond_0
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method private a(Lcom/amap/api/col/3sl/nr;)Z
    .locals 4

    .line 139
    iget v0, p1, Lcom/amap/api/col/3sl/nr;->g:F

    const/high16 v1, 0x41200000    # 10.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/high16 v1, 0x43480000    # 200.0f

    goto :goto_0

    .line 141
    :cond_0
    iget v0, p1, Lcom/amap/api/col/3sl/nr;->g:F

    const/high16 v2, 0x40000000    # 2.0f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    const/high16 v1, 0x42480000    # 50.0f

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/mn;->b:Lcom/amap/api/col/3sl/nr;

    .line 152
    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/nr;->a(Lcom/amap/api/col/3sl/nq;)D

    move-result-wide v2

    float-to-double v0, v1

    cmpl-double p1, v2, v0

    if-lez p1, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method private static a(Lcom/amap/api/col/3sl/nr;JJ)Z
    .locals 4

    .line 115
    iget p0, p0, Lcom/amap/api/col/3sl/nr;->g:F

    const/high16 v0, 0x41200000    # 10.0f

    cmpl-float p0, p0, v0

    if-ltz p0, :cond_0

    const/16 p0, 0x7d0

    goto :goto_0

    :cond_0
    const/16 p0, 0xdac

    :goto_0
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    cmp-long v3, p1, v0

    if-lez v3, :cond_1

    sub-long/2addr p3, p1

    int-to-long p0, p0

    cmp-long p2, p3, p0

    if-gez p2, :cond_1

    const/4 p0, 0x1

    const/4 v2, 0x1

    :cond_1
    return v2
.end method

.method private static a(Ljava/util/List;Ljava/util/List;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/ns;",
            ">;",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/ns;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 167
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    .line 168
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    add-int v3, v1, v2

    if-le v1, v2, :cond_1

    goto :goto_0

    :cond_1
    move-object v7, p1

    move-object p1, p0

    move-object p0, v7

    .line 182
    :goto_0
    new-instance v1, Ljava/util/HashMap;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    .line 183
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3sl/ns;

    .line 184
    iget-wide v5, v2, Lcom/amap/api/col/3sl/ns;->a:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 187
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    :cond_3
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3sl/ns;

    .line 188
    iget-wide v5, v2, Lcom/amap/api/col/3sl/ns;->a:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-eqz v2, :cond_3

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_4
    int-to-double p0, p1

    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    .line 197
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double p0, p0, v1

    int-to-double v1, v3

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v5

    cmpl-double v3, p0, v1

    if-ltz v3, :cond_5

    return v4

    :cond_5
    :goto_3
    return v0
.end method

.method private b(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/ns;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/ns;",
            ">;"
        }
    .end annotation

    .line 243
    new-instance v0, Lcom/amap/api/col/3sl/mn$1;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/mn$1;-><init>(Lcom/amap/api/col/3sl/mn;)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object p1
.end method

.method private b(Ljava/util/List;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/ns;",
            ">;",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/ns;",
            ">;)V"
        }
    .end annotation

    .line 208
    invoke-interface {p1}, Ljava/util/List;->clear()V

    if-eqz p2, :cond_1

    .line 211
    invoke-static {p2}, Lcom/amap/api/col/3sl/mn;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    .line 213
    invoke-direct {p0, p2}, Lcom/amap/api/col/3sl/mn;->b(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    .line 214
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x28

    if-le v0, v1, :cond_0

    const/16 v0, 0x28

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 217
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private b(Lcom/amap/api/col/3sl/nr;Ljava/util/List;ZJJ)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/col/3sl/nr;",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/ns;",
            ">;ZJJ)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p3, :cond_0

    return v0

    .line 78
    :cond_0
    invoke-static {p1, p4, p5, p6, p7}, Lcom/amap/api/col/3sl/mn;->a(Lcom/amap/api/col/3sl/nr;JJ)Z

    move-result p3

    if-eqz p3, :cond_2

    if-eqz p2, :cond_2

    .line 79
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-lez p3, :cond_2

    iget-object p3, p0, Lcom/amap/api/col/3sl/mn;->b:Lcom/amap/api/col/3sl/nr;

    const/4 v0, 0x1

    if-eqz p3, :cond_2

    .line 84
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/mn;->a(Lcom/amap/api/col/3sl/nr;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/mn;->a:Ljava/util/List;

    .line 89
    invoke-static {p2, p1}, Lcom/amap/api/col/3sl/mn;->a(Ljava/util/List;Ljava/util/List;)Z

    move-result p1

    xor-int/2addr v0, p1

    goto :goto_0

    :cond_1
    move v0, p1

    :cond_2
    :goto_0
    return v0
.end method


# virtual methods
.method final a(Lcom/amap/api/col/3sl/nr;Ljava/util/List;ZJJ)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/col/3sl/nr;",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/ns;",
            ">;ZJJ)",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/ns;",
            ">;"
        }
    .end annotation

    .line 43
    invoke-direct/range {p0 .. p7}, Lcom/amap/api/col/3sl/mn;->b(Lcom/amap/api/col/3sl/nr;Ljava/util/List;ZJJ)Z

    move-result p3

    if-eqz p3, :cond_0

    iget-object p3, p0, Lcom/amap/api/col/3sl/mn;->c:Ljava/util/ArrayList;

    .line 44
    invoke-direct {p0, p3, p2}, Lcom/amap/api/col/3sl/mn;->b(Ljava/util/List;Ljava/util/List;)V

    iget-object p3, p0, Lcom/amap/api/col/3sl/mn;->a:Ljava/util/List;

    .line 50
    invoke-interface {p3}, Ljava/util/List;->clear()V

    iget-object p3, p0, Lcom/amap/api/col/3sl/mn;->a:Ljava/util/List;

    .line 51
    invoke-interface {p3, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iput-object p1, p0, Lcom/amap/api/col/3sl/mn;->b:Lcom/amap/api/col/3sl/nr;

    iget-object p1, p0, Lcom/amap/api/col/3sl/mn;->c:Ljava/util/ArrayList;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
