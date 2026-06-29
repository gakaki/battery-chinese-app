.class public Lcom/amap/api/col/s/ap;
.super Ljava/lang/Object;
.source "RequestConfig.java"


# static fields
.field private static volatile r:Lcom/amap/api/col/s/ap;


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

    .line 33
    iput-boolean v0, p0, Lcom/amap/api/col/s/ap;->a:Z

    .line 34
    iput-boolean v0, p0, Lcom/amap/api/col/s/ap;->b:Z

    .line 35
    iput-boolean v0, p0, Lcom/amap/api/col/s/ap;->c:Z

    .line 36
    iput-boolean v0, p0, Lcom/amap/api/col/s/ap;->d:Z

    .line 37
    iput-boolean v0, p0, Lcom/amap/api/col/s/ap;->e:Z

    .line 38
    iput-boolean v0, p0, Lcom/amap/api/col/s/ap;->f:Z

    .line 39
    iput-boolean v0, p0, Lcom/amap/api/col/s/ap;->g:Z

    const/16 v0, 0x19

    .line 41
    iput v0, p0, Lcom/amap/api/col/s/ap;->h:I

    const/16 v0, 0x64

    .line 42
    iput v0, p0, Lcom/amap/api/col/s/ap;->i:I

    .line 43
    iput v0, p0, Lcom/amap/api/col/s/ap;->j:I

    .line 44
    iput v0, p0, Lcom/amap/api/col/s/ap;->k:I

    const/4 v1, 0x6

    .line 45
    iput v1, p0, Lcom/amap/api/col/s/ap;->l:I

    .line 46
    iput v0, p0, Lcom/amap/api/col/s/ap;->m:I

    const/16 v0, 0x1388

    .line 47
    iput v0, p0, Lcom/amap/api/col/s/ap;->n:I

    const/16 v0, 0x4b0

    .line 48
    iput v0, p0, Lcom/amap/api/col/s/ap;->o:I

    const v0, 0x5f5e100

    .line 49
    iput v0, p0, Lcom/amap/api/col/s/ap;->p:I

    const/16 v0, 0x10

    .line 50
    iput v0, p0, Lcom/amap/api/col/s/ap;->q:I

    return-void
.end method

.method public static a()Lcom/amap/api/col/s/ap;
    .locals 2

    .line 23
    sget-object v0, Lcom/amap/api/col/s/ap;->r:Lcom/amap/api/col/s/ap;

    if-nez v0, :cond_1

    .line 24
    const-class v0, Lcom/amap/api/col/s/ap;

    monitor-enter v0

    .line 25
    :try_start_0
    sget-object v1, Lcom/amap/api/col/s/ap;->r:Lcom/amap/api/col/s/ap;

    if-nez v1, :cond_0

    .line 26
    new-instance v1, Lcom/amap/api/col/s/ap;

    invoke-direct {v1}, Lcom/amap/api/col/s/ap;-><init>()V

    sput-object v1, Lcom/amap/api/col/s/ap;->r:Lcom/amap/api/col/s/ap;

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

    .line 30
    :cond_1
    :goto_0
    sget-object v0, Lcom/amap/api/col/s/ap;->r:Lcom/amap/api/col/s/ap;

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

    .line 82
    iput p1, p0, Lcom/amap/api/col/s/ap;->h:I

    return-void
.end method

.method public final a(Lcom/amap/api/services/route/RouteSearch$FromAndTo;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 180
    iget-boolean v0, p0, Lcom/amap/api/col/s/ap;->e:Z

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

    invoke-static {v0, p1}, Lcom/amap/api/col/s/n;->a(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)F

    move-result p1

    float-to-double v0, p1

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    .line 191
    iget p1, p0, Lcom/amap/api/col/s/ap;->o:I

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

    .line 125
    iget-boolean v0, p0, Lcom/amap/api/col/s/ap;->c:Z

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
    const-wide/16 v0, 0x0

    if-eqz p2, :cond_3

    .line 133
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_3

    .line 134
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v2

    .line 135
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    .line 138
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/services/core/LatLonPoint;

    .line 139
    invoke-static {v2, v3}, Lcom/amap/api/col/s/n;->a(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)F

    move-result v2

    float-to-double v4, v2

    add-double/2addr v0, v4

    move-object v2, v3

    goto :goto_0

    .line 142
    :cond_2
    invoke-static {v2, p1}, Lcom/amap/api/col/s/n;->a(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)F

    move-result p1

    float-to-double p1, p1

    add-double/2addr v0, p1

    goto :goto_1

    .line 145
    :cond_3
    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getFrom()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p2

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearch$FromAndTo;->getTo()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/amap/api/col/s/n;->a(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)F

    move-result p1

    float-to-double v0, p1

    :goto_1
    const-wide p1, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, p1

    .line 151
    iget p1, p0, Lcom/amap/api/col/s/ap;->n:I

    int-to-double p1, p1

    cmpg-double v2, p1, v0

    if-ltz v2, :cond_4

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

    .line 200
    iget-boolean v0, p0, Lcom/amap/api/col/s/ap;->e:Z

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

    invoke-static {v0, p1}, Lcom/amap/api/col/s/n;->a(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)F

    move-result p1

    float-to-double v0, p1

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    .line 211
    iget p1, p0, Lcom/amap/api/col/s/ap;->o:I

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

    .line 327
    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/s/ap;->b:Z

    if-nez v0, :cond_1

    return-void

    .line 330
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    iget v0, p0, Lcom/amap/api/col/s/ap;->i:I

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

    .line 258
    iget-boolean v0, p0, Lcom/amap/api/col/s/ap;->g:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 264
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    .line 265
    iget v0, p0, Lcom/amap/api/col/s/ap;->l:I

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

    .line 54
    iput-boolean p1, p0, Lcom/amap/api/col/s/ap;->a:Z

    return-void
.end method

.method public final b(I)V
    .locals 0

    .line 86
    iput p1, p0, Lcom/amap/api/col/s/ap;->i:I

    return-void
.end method

.method public final b(Lcom/amap/api/services/route/RouteSearch$FromAndTo;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 220
    iget-boolean v0, p0, Lcom/amap/api/col/s/ap;->f:Z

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

    invoke-static {v0, p1}, Lcom/amap/api/col/s/n;->a(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)F

    move-result p1

    float-to-double v0, p1

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    .line 230
    iget p1, p0, Lcom/amap/api/col/s/ap;->k:I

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

    .line 239
    iget-boolean v0, p0, Lcom/amap/api/col/s/ap;->f:Z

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

    invoke-static {v0, p1}, Lcom/amap/api/col/s/n;->a(Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;)F

    move-result p1

    float-to-double v0, p1

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    .line 249
    iget p1, p0, Lcom/amap/api/col/s/ap;->k:I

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

    .line 58
    iput-boolean p1, p0, Lcom/amap/api/col/s/ap;->c:Z

    return-void
.end method

.method public final c(I)V
    .locals 0

    .line 90
    iput p1, p0, Lcom/amap/api/col/s/ap;->j:I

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

    .line 292
    iget-boolean v0, p0, Lcom/amap/api/col/s/ap;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 298
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 299
    iget v1, p0, Lcom/amap/api/col/s/ap;->j:I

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
    invoke-static {v0}, Lcom/amap/api/col/s/n;->b(Ljava/util/List;)D

    move-result-wide v1

    .line 306
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 307
    iget v3, p0, Lcom/amap/api/col/s/ap;->q:I

    if-lt v3, v0, :cond_3

    .line 311
    iget v0, p0, Lcom/amap/api/col/s/ap;->p:I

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

    throw p1
.end method

.method public final c(Z)V
    .locals 0

    .line 62
    iput-boolean p1, p0, Lcom/amap/api/col/s/ap;->d:Z

    return-void
.end method

.method public final d(I)V
    .locals 0

    .line 94
    iput p1, p0, Lcom/amap/api/col/s/ap;->k:I

    return-void
.end method

.method public final d(Z)V
    .locals 0

    .line 66
    iput-boolean p1, p0, Lcom/amap/api/col/s/ap;->e:Z

    return-void
.end method

.method public final e(I)V
    .locals 0

    .line 98
    iput p1, p0, Lcom/amap/api/col/s/ap;->l:I

    return-void
.end method

.method public final e(Z)V
    .locals 0

    .line 70
    iput-boolean p1, p0, Lcom/amap/api/col/s/ap;->f:Z

    return-void
.end method

.method public final f(I)V
    .locals 0

    .line 102
    iput p1, p0, Lcom/amap/api/col/s/ap;->m:I

    return-void
.end method

.method public final f(Z)V
    .locals 0

    .line 74
    iput-boolean p1, p0, Lcom/amap/api/col/s/ap;->g:Z

    return-void
.end method

.method public final g(I)V
    .locals 0

    .line 106
    iput p1, p0, Lcom/amap/api/col/s/ap;->n:I

    return-void
.end method

.method public final g(Z)V
    .locals 0

    .line 78
    iput-boolean p1, p0, Lcom/amap/api/col/s/ap;->b:Z

    return-void
.end method

.method public final h(I)V
    .locals 0

    .line 110
    iput p1, p0, Lcom/amap/api/col/s/ap;->o:I

    return-void
.end method

.method public final i(I)V
    .locals 0

    .line 114
    iput p1, p0, Lcom/amap/api/col/s/ap;->p:I

    return-void
.end method

.method public final j(I)V
    .locals 0

    .line 118
    iput p1, p0, Lcom/amap/api/col/s/ap;->q:I

    return-void
.end method

.method public final k(I)I
    .locals 1

    .line 160
    iget-boolean v0, p0, Lcom/amap/api/col/s/ap;->d:Z

    if-nez v0, :cond_0

    return p1

    .line 163
    :cond_0
    iget v0, p0, Lcom/amap/api/col/s/ap;->m:I

    if-ge v0, p1, :cond_1

    return v0

    :cond_1
    return p1
.end method

.method public final l(I)I
    .locals 1

    .line 170
    iget-boolean v0, p0, Lcom/amap/api/col/s/ap;->d:Z

    if-nez v0, :cond_0

    return p1

    .line 173
    :cond_0
    iget v0, p0, Lcom/amap/api/col/s/ap;->h:I

    if-ge v0, p1, :cond_1

    return v0

    :cond_1
    return p1
.end method
