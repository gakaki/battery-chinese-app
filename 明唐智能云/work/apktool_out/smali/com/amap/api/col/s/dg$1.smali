.class final Lcom/amap/api/col/s/dg$1;
.super Lcom/amap/api/col/s/ey;
.source "ErrorLogManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/s/dg;->a(Landroid/content/Context;Lcom/amap/api/col/s/eu;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/amap/api/col/s/eu;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/amap/api/col/s/eu;)V
    .locals 0

    .line 266
    iput-object p1, p0, Lcom/amap/api/col/s/dg$1;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/amap/api/col/s/dg$1;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/amap/api/col/s/dg$1;->c:Lcom/amap/api/col/s/eu;

    invoke-direct {p0}, Lcom/amap/api/col/s/ey;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 11

    .line 271
    :try_start_0
    const-class v0, Lcom/amap/api/col/s/dg;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 272
    :try_start_1
    invoke-static {}, Lcom/amap/api/col/s/dg;->a()Ljava/lang/ref/WeakReference;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/s/eh;->a(Ljava/lang/ref/WeakReference;)Lcom/amap/api/col/s/eb;

    move-result-object v1

    .line 274
    iget-object v2, p0, Lcom/amap/api/col/s/dg$1;->a:Landroid/content/Context;

    iget-object v4, p0, Lcom/amap/api/col/s/dg$1;->b:Ljava/lang/String;

    const/16 v5, 0x3e8

    const v6, 0x3e8000

    const-string v7, "1"

    move-object v3, v1

    invoke-static/range {v2 .. v7}, Lcom/amap/api/col/s/eh;->a(Landroid/content/Context;Lcom/amap/api/col/s/eb;Ljava/lang/String;IILjava/lang/String;)V

    .line 277
    iget-object v2, p0, Lcom/amap/api/col/s/dg$1;->c:Lcom/amap/api/col/s/eu;

    iput-object v2, v1, Lcom/amap/api/col/s/eb;->f:Lcom/amap/api/col/s/eu;

    .line 280
    iget-object v2, v1, Lcom/amap/api/col/s/eb;->g:Lcom/amap/api/col/s/eo;

    if-nez v2, :cond_0

    .line 281
    new-instance v2, Lcom/amap/api/col/s/el;

    new-instance v9, Lcom/amap/api/col/s/ek;

    iget-object v4, p0, Lcom/amap/api/col/s/dg$1;->a:Landroid/content/Context;

    new-instance v5, Lcom/amap/api/col/s/ep;

    invoke-direct {v5}, Lcom/amap/api/col/s/ep;-><init>()V

    new-instance v6, Lcom/amap/api/col/s/dl;

    new-instance v3, Lcom/amap/api/col/s/dn;

    new-instance v7, Lcom/amap/api/col/s/do;

    invoke-direct {v7}, Lcom/amap/api/col/s/do;-><init>()V

    invoke-direct {v3, v7}, Lcom/amap/api/col/s/dn;-><init>(Lcom/amap/api/col/s/dm;)V

    invoke-direct {v6, v3}, Lcom/amap/api/col/s/dl;-><init>(Lcom/amap/api/col/s/dm;)V

    const-string v7, "QImtleSI6IiVzIiwicGxhdGZvcm0iOiJhbmRyb2lkIiwiZGl1IjoiJXMiLCJhZGl1IjoiJXMiLCJwa2ciOiIlcyIsIm1vZGVsIjoiJXMiLCJhcHBuYW1lIjoiJXMiLCJhcHB2ZXJzaW9uIjoiJXMiLCJzeXN2ZXJzaW9uIjoiJXMi"

    const/16 v3, 0x8

    new-array v8, v3, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v10, p0, Lcom/amap/api/col/s/dg$1;->a:Landroid/content/Context;

    .line 285
    invoke-static {v10}, Lcom/amap/api/col/s/bw;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v3

    const/4 v3, 0x1

    invoke-static {}, Lcom/amap/api/col/s/ca;->k()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v3

    const/4 v3, 0x2

    iget-object v10, p0, Lcom/amap/api/col/s/dg$1;->a:Landroid/content/Context;

    .line 286
    invoke-static {v10}, Lcom/amap/api/col/s/ca;->l(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v3

    const/4 v3, 0x3

    iget-object v10, p0, Lcom/amap/api/col/s/dg$1;->a:Landroid/content/Context;

    .line 287
    invoke-static {v10}, Lcom/amap/api/col/s/bw;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v3

    const/4 v3, 0x4

    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    aput-object v10, v8, v3

    const/4 v3, 0x5

    iget-object v10, p0, Lcom/amap/api/col/s/dg$1;->a:Landroid/content/Context;

    .line 288
    invoke-static {v10}, Lcom/amap/api/col/s/bw;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v3

    const/4 v3, 0x6

    iget-object v10, p0, Lcom/amap/api/col/s/dg$1;->a:Landroid/content/Context;

    .line 289
    invoke-static {v10}, Lcom/amap/api/col/s/bw;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v3

    const/4 v3, 0x7

    sget-object v10, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    aput-object v10, v8, v3

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/amap/api/col/s/ek;-><init>(Landroid/content/Context;Lcom/amap/api/col/s/eo;Lcom/amap/api/col/s/dm;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {v2, v9}, Lcom/amap/api/col/s/el;-><init>(Lcom/amap/api/col/s/eo;)V

    iput-object v2, v1, Lcom/amap/api/col/s/eb;->g:Lcom/amap/api/col/s/eo;

    :cond_0
    const v2, 0x36ee80

    .line 294
    iput v2, v1, Lcom/amap/api/col/s/eb;->h:I

    .line 295
    invoke-static {v1}, Lcom/amap/api/col/s/ec;->a(Lcom/amap/api/col/s/eb;)I

    .line 296
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    const-string v1, "lg"

    const-string v2, "pul"

    .line 300
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/s/df;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
