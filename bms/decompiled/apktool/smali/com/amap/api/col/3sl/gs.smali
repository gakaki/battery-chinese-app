.class public Lcom/amap/api/col/3sl/gs;
.super Ljava/lang/Object;
.source "RequestConfig.java"


# static fields
.field private static volatile r:Lcom/amap/api/col/3sl/gs;


# instance fields
.field a:Z

.field b:Z

.field c:Z

.field d:Z

.field e:Z

.field f:Z

.field g:Z

.field h:I

.field i:I

.field j:I

.field k:I

.field l:I

.field m:I

.field n:I

.field o:I

.field p:I

.field q:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/gs;->a:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/gs;->b:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/gs;->c:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/gs;->d:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/gs;->e:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/gs;->f:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/gs;->g:Z

    const/16 v0, 0x19

    iput v0, p0, Lcom/amap/api/col/3sl/gs;->h:I

    const/16 v0, 0x64

    iput v0, p0, Lcom/amap/api/col/3sl/gs;->i:I

    iput v0, p0, Lcom/amap/api/col/3sl/gs;->j:I

    iput v0, p0, Lcom/amap/api/col/3sl/gs;->k:I

    const/4 v1, 0x6

    iput v1, p0, Lcom/amap/api/col/3sl/gs;->l:I

    iput v0, p0, Lcom/amap/api/col/3sl/gs;->m:I

    const/16 v0, 0x1388

    iput v0, p0, Lcom/amap/api/col/3sl/gs;->n:I

    const/16 v0, 0x4b0

    iput v0, p0, Lcom/amap/api/col/3sl/gs;->o:I

    const v0, 0x5f5e100

    iput v0, p0, Lcom/amap/api/col/3sl/gs;->p:I

    const/16 v0, 0x10

    iput v0, p0, Lcom/amap/api/col/3sl/gs;->q:I

    return-void
.end method

.method public static a()Lcom/amap/api/col/3sl/gs;
    .locals 2

    sget-object v0, Lcom/amap/api/col/3sl/gs;->r:Lcom/amap/api/col/3sl/gs;

    if-nez v0, :cond_1

    const-class v0, Lcom/amap/api/col/3sl/gs;

    .line 24
    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/gs;->r:Lcom/amap/api/col/3sl/gs;

    if-nez v1, :cond_0

    .line 26
    new-instance v1, Lcom/amap/api/col/3sl/gs;

    invoke-direct {v1}, Lcom/amap/api/col/3sl/gs;-><init>()V

    sput-object v1, Lcom/amap/api/col/3sl/gs;->r:Lcom/amap/api/col/3sl/gs;

    .line 28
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
    sget-object v0, Lcom/amap/api/col/3sl/gs;->r:Lcom/amap/api/col/3sl/gs;

    return-object v0
.end method

.method public static b(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    if-nez p0, :cond_0

    return-void

    .line 282
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    const/16 v0, 0x10

    if-lt v0, p0, :cond_1

    return-void

    .line 284
    :cond_1
    new-instance p0, Lcom/amap/api/services/core/AMapException;

    const-string v0, "\u9014\u7ecf\u70b9\u4e2a\u6570\u8d85\u9650"

    invoke-direct {p0, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final a(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/col/3sl/gs;->h:I

    return-void
.end method

.method public final a(Lcom/amap/api/services/route/RouteSearch$FromAndTo;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/gs;->e:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_3

    .line 183
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 186
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/amap/api/col/3sl/fq;->a(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)F

    move-result p1

    float-to-double v0, p1

    const-wide v2, 0x408f400000000000L    # 1000.0

    .line 188
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    iget p1, p0, Lcom/amap/api/col/3sl/gs;->o:I

    int-to-double v2, p1

    cmpg-double p1, v2, v0

    if-ltz p1, :cond_2

    return-void

    .line 192
    :cond_2
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    const-string v0, "\u8d77\u70b9\u7ec8\u70b9\u8ddd\u79bb\u8fc7\u957f"

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_0
    return-void
.end method

.method public final a(Lcom/amap/api/services/route/RouteSearch$FromAndTo;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/services/route/RouteSearch$FromAndTo;",
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/gs;->c:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_5

    .line 128
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    if-eqz p2, :cond_3

    .line 133
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_3

    .line 134
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    .line 135
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    .line 138
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const-wide/16 v1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/services/core/LatLonPoint;

    .line 139
    invoke-static {v0, v3}, Lcom/amap/api/col/3sl/fq;->a(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)F

    move-result v0

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v1, v4

    move-object v0, v3

    goto :goto_0

    .line 142
    :cond_2
    invoke-static {v0, p1}, Lcom/amap/api/col/3sl/fq;->a(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)F

    move-result p1

    float-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v1, p1

    goto :goto_1

    .line 145
    :cond_3
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p2

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/amap/api/col/3sl/fq;->a(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)F

    move-result p1

    float-to-double v1, p1

    :goto_1
    const-wide p1, 0x408f400000000000L    # 1000.0

    div-double/2addr v1, p1

    iget p1, p0, Lcom/amap/api/col/3sl/gs;->n:I

    int-to-double p1, p1

    cmpg-double v0, p1, v1

    if-ltz v0, :cond_4

    return-void

    .line 152
    :cond_4
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    const-string p2, "\u8d77\u70b9\u7ec8\u70b9\u8ddd\u79bb\u8fc7\u957f"

    invoke-direct {p1, p2}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    :goto_2
    return-void
.end method

.method public final a(Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/gs;->e:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_3

    .line 203
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 206
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/amap/api/col/3sl/fq;->a(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)F

    move-result p1

    float-to-double v0, p1

    const-wide v2, 0x408f400000000000L    # 1000.0

    .line 208
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    iget p1, p0, Lcom/amap/api/col/3sl/gs;->o:I

    int-to-double v2, p1

    cmpg-double p1, v2, v0

    if-ltz p1, :cond_2

    return-void

    .line 212
    :cond_2
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    const-string v0, "\u8d77\u70b9\u7ec8\u70b9\u8ddd\u79bb\u8fc7\u957f"

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_0
    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/gs;->b:Z

    if-nez v0, :cond_1

    return-void

    .line 330
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    iget v0, p0, Lcom/amap/api/col/3sl/gs;->i:I

    if-gt p1, v0, :cond_2

    return-void

    .line 331
    :cond_2
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    const-string v0, "\u5173\u952e\u5b57\u8fc7\u957f"

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final a(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/gs;->g:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 264
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget v0, p0, Lcom/amap/api/col/3sl/gs;->l:I

    if-lt v0, p1, :cond_2

    return-void

    .line 266
    :cond_2
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    const-string v0, "\u9014\u7ecf\u70b9\u4e2a\u6570\u8d85\u9650"

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/gs;->a:Z

    return-void
.end method

.method public final b(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/col/3sl/gs;->i:I

    return-void
.end method

.method public final b(Lcom/amap/api/services/route/RouteSearch$FromAndTo;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/gs;->f:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_3

    .line 223
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 226
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/amap/api/col/3sl/fq;->a(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)F

    move-result p1

    float-to-double v0, p1

    const-wide v2, 0x408f400000000000L    # 1000.0

    .line 228
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    iget p1, p0, Lcom/amap/api/col/3sl/gs;->k:I

    int-to-double v2, p1

    cmpg-double p1, v2, v0

    if-ltz p1, :cond_2

    return-void

    .line 231
    :cond_2
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    const-string v0, "\u8d77\u70b9\u7ec8\u70b9\u8ddd\u79bb\u8fc7\u957f"

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_0
    return-void
.end method

.method public final b(Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/gs;->f:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_3

    .line 242
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 245
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/amap/api/col/3sl/fq;->a(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)F

    move-result p1

    float-to-double v0, p1

    const-wide v2, 0x408f400000000000L    # 1000.0

    .line 247
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    iget p1, p0, Lcom/amap/api/col/3sl/gs;->k:I

    int-to-double v2, p1

    cmpg-double p1, v2, v0

    if-ltz p1, :cond_2

    return-void

    .line 250
    :cond_2
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    const-string v0, "\u8d77\u70b9\u7ec8\u70b9\u8ddd\u79bb\u8fc7\u957f"

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_0
    return-void
.end method

.method public final b(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/gs;->c:Z

    return-void
.end method

.method public final c(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/col/3sl/gs;->j:I

    return-void
.end method

.method public final c(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/gs;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 298
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/amap/api/col/3sl/gs;->j:I

    if-lt v1, v0, :cond_5

    .line 303
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 304
    invoke-static {v0}, Lcom/amap/api/col/3sl/fq;->b(Ljava/util/List;)D

    move-result-wide v1

    .line 306
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v3, p0, Lcom/amap/api/col/3sl/gs;->q:I

    if-lt v3, v0, :cond_3

    iget v0, p0, Lcom/amap/api/col/3sl/gs;->p:I

    int-to-double v3, v0

    cmpg-double v0, v3, v1

    if-ltz v0, :cond_2

    goto :goto_0

    .line 312
    :cond_2
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    const-string v0, "\u907f\u8ba9\u533a\u57df\u5927\u5c0f\u8d85\u9650"

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 308
    :cond_3
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    const-string v0, "\u907f\u8ba9\u533a\u57df\u70b9\u4e2a\u6570\u8d85\u9650"

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    return-void

    .line 300
    :cond_5
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    const-string v0, "\u907f\u8ba9\u533a\u57df\u4e2a\u6570\u8d85\u9650"

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public final c(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/gs;->d:Z

    return-void
.end method

.method public final d(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/col/3sl/gs;->k:I

    return-void
.end method

.method public final d(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/gs;->e:Z

    return-void
.end method

.method public final e(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/col/3sl/gs;->l:I

    return-void
.end method

.method public final e(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/gs;->f:Z

    return-void
.end method

.method public final f(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/col/3sl/gs;->m:I

    return-void
.end method

.method public final f(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/gs;->g:Z

    return-void
.end method

.method public final g(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/col/3sl/gs;->n:I

    return-void
.end method

.method public final g(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/gs;->b:Z

    return-void
.end method

.method public final h(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/col/3sl/gs;->o:I

    return-void
.end method

.method public final i(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/col/3sl/gs;->p:I

    return-void
.end method

.method public final j(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/col/3sl/gs;->q:I

    return-void
.end method

.method public final k(I)I
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/gs;->d:Z

    if-nez v0, :cond_0

    return p1

    :cond_0
    iget v0, p0, Lcom/amap/api/col/3sl/gs;->m:I

    if-ge v0, p1, :cond_1

    return v0

    :cond_1
    return p1
.end method

.method public final l(I)I
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/gs;->d:Z

    if-nez v0, :cond_0

    return p1

    :cond_0
    iget v0, p0, Lcom/amap/api/col/3sl/gs;->h:I

    if-ge v0, p1, :cond_1

    return v0

    :cond_1
    return p1
.end method
