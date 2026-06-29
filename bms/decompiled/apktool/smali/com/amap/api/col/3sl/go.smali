.class final Lcom/amap/api/col/3sl/go;
.super Ljava/lang/Object;
.source "RequestCacheConfig.java"


# static fields
.field private static volatile a:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static declared-synchronized a()V
    .locals 8

    const-class v0, Lcom/amap/api/col/3sl/go;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/amap/api/col/3sl/go;->a:Z

    if-nez v1, :cond_0

    .line 19
    invoke-static {}, Lcom/amap/api/col/3sl/gp;->a()Lcom/amap/api/col/3sl/gp;

    move-result-object v1

    const-string v2, "regeo"

    new-instance v3, Lcom/amap/api/col/3sl/gr;

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

    const-string v6, "/geocode/regeo"

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-direct {v3, v5}, Lcom/amap/api/col/3sl/gr;-><init>([Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lcom/amap/api/col/3sl/gp;->a(Ljava/lang/String;Lcom/amap/api/col/3sl/gq;)V

    .line 20
    invoke-static {}, Lcom/amap/api/col/3sl/gp;->a()Lcom/amap/api/col/3sl/gp;

    move-result-object v1

    const-string v2, "placeAround"

    new-instance v3, Lcom/amap/api/col/3sl/gr;

    new-array v5, v4, [Ljava/lang/String;

    const-string v6, "/place/around"

    aput-object v6, v5, v7

    invoke-direct {v3, v5}, Lcom/amap/api/col/3sl/gr;-><init>([Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lcom/amap/api/col/3sl/gp;->a(Ljava/lang/String;Lcom/amap/api/col/3sl/gq;)V

    .line 21
    invoke-static {}, Lcom/amap/api/col/3sl/gp;->a()Lcom/amap/api/col/3sl/gp;

    move-result-object v1

    const-string v2, "placeText"

    new-instance v3, Lcom/amap/api/col/3sl/gq;

    new-array v5, v4, [Ljava/lang/String;

    const-string v6, "/place/text"

    aput-object v6, v5, v7

    invoke-direct {v3, v5}, Lcom/amap/api/col/3sl/gq;-><init>([Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lcom/amap/api/col/3sl/gp;->a(Ljava/lang/String;Lcom/amap/api/col/3sl/gq;)V

    .line 22
    invoke-static {}, Lcom/amap/api/col/3sl/gp;->a()Lcom/amap/api/col/3sl/gp;

    move-result-object v1

    const-string v2, "geo"

    new-instance v3, Lcom/amap/api/col/3sl/gq;

    new-array v5, v4, [Ljava/lang/String;

    const-string v6, "/geocode/geo"

    aput-object v6, v5, v7

    invoke-direct {v3, v5}, Lcom/amap/api/col/3sl/gq;-><init>([Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lcom/amap/api/col/3sl/gp;->a(Ljava/lang/String;Lcom/amap/api/col/3sl/gq;)V

    sput-boolean v4, Lcom/amap/api/col/3sl/go;->a:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method
