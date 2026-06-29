.class final Lcom/amap/api/col/3sl/jy$2;
.super Lcom/amap/api/col/3sl/me;
.source "ErrorLogManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/jy;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/ma;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/amap/api/col/3sl/ma;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/amap/api/col/3sl/ma;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/jy$2;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/amap/api/col/3sl/jy$2;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/amap/api/col/3sl/jy$2;->c:Lcom/amap/api/col/3sl/ma;

    .line 266
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 11

    .line 271
    :try_start_0
    const-class v0, Lcom/amap/api/col/3sl/jy;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 272
    :try_start_1
    invoke-static {}, Lcom/amap/api/col/3sl/jy;->a()Ljava/lang/ref/WeakReference;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/ln;->a(Ljava/lang/ref/WeakReference;)Lcom/amap/api/col/3sl/lg;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/jy$2;->a:Landroid/content/Context;

    iget-object v4, p0, Lcom/amap/api/col/3sl/jy$2;->b:Ljava/lang/String;

    const/16 v5, 0x3e8

    const v6, 0x3e8000

    const-string v7, "1"

    move-object v3, v1

    .line 274
    invoke-static/range {v2 .. v7}, Lcom/amap/api/col/3sl/ln;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/lg;Ljava/lang/String;IILjava/lang/String;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/jy$2;->c:Lcom/amap/api/col/3sl/ma;

    .line 277
    iput-object v2, v1, Lcom/amap/api/col/3sl/lg;->f:Lcom/amap/api/col/3sl/ma;

    .line 280
    iget-object v2, v1, Lcom/amap/api/col/3sl/lg;->g:Lcom/amap/api/col/3sl/lu;

    if-nez v2, :cond_0

    .line 281
    new-instance v2, Lcom/amap/api/col/3sl/lr;

    new-instance v9, Lcom/amap/api/col/3sl/lq;

    iget-object v4, p0, Lcom/amap/api/col/3sl/jy$2;->a:Landroid/content/Context;

    new-instance v5, Lcom/amap/api/col/3sl/lv;

    invoke-direct {v5}, Lcom/amap/api/col/3sl/lv;-><init>()V

    new-instance v6, Lcom/amap/api/col/3sl/kn;

    new-instance v3, Lcom/amap/api/col/3sl/kp;

    new-instance v7, Lcom/amap/api/col/3sl/kq;

    invoke-direct {v7}, Lcom/amap/api/col/3sl/kq;-><init>()V

    invoke-direct {v3, v7}, Lcom/amap/api/col/3sl/kp;-><init>(Lcom/amap/api/col/3sl/ko;)V

    invoke-direct {v6, v3}, Lcom/amap/api/col/3sl/kn;-><init>(Lcom/amap/api/col/3sl/ko;)V

    const-string v7, "QImtleSI6IiVzIiwicGxhdGZvcm0iOiJhbmRyb2lkIiwiZGl1IjoiJXMiLCJhZGl1IjoiJXMiLCJwa2ciOiIlcyIsIm1vZGVsIjoiJXMiLCJhcHBuYW1lIjoiJXMiLCJhcHB2ZXJzaW9uIjoiJXMiLCJzeXN2ZXJzaW9uIjoiJXMi"

    const/16 v3, 0x8

    new-array v8, v3, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/amap/api/col/3sl/jy$2;->a:Landroid/content/Context;

    .line 285
    invoke-static {v3}, Lcom/amap/api/col/3sl/ih;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const/4 v10, 0x0

    aput-object v3, v8, v10

    invoke-static {}, Lcom/amap/api/col/3sl/il;->k()Ljava/lang/String;

    move-result-object v3

    const/4 v10, 0x1

    aput-object v3, v8, v10

    iget-object v3, p0, Lcom/amap/api/col/3sl/jy$2;->a:Landroid/content/Context;

    .line 286
    invoke-static {v3}, Lcom/amap/api/col/3sl/il;->p(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const/4 v10, 0x2

    aput-object v3, v8, v10

    iget-object v3, p0, Lcom/amap/api/col/3sl/jy$2;->a:Landroid/content/Context;

    .line 287
    invoke-static {v3}, Lcom/amap/api/col/3sl/ih;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const/4 v10, 0x3

    aput-object v3, v8, v10

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const/4 v10, 0x4

    aput-object v3, v8, v10

    iget-object v3, p0, Lcom/amap/api/col/3sl/jy$2;->a:Landroid/content/Context;

    .line 288
    invoke-static {v3}, Lcom/amap/api/col/3sl/ih;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const/4 v10, 0x5

    aput-object v3, v8, v10

    iget-object v3, p0, Lcom/amap/api/col/3sl/jy$2;->a:Landroid/content/Context;

    .line 289
    invoke-static {v3}, Lcom/amap/api/col/3sl/ih;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const/4 v10, 0x6

    aput-object v3, v8, v10

    sget-object v3, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    const/4 v10, 0x7

    aput-object v3, v8, v10

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/amap/api/col/3sl/lq;-><init>(Landroid/content/Context;Lcom/amap/api/col/3sl/lu;Lcom/amap/api/col/3sl/ko;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {v2, v9}, Lcom/amap/api/col/3sl/lr;-><init>(Lcom/amap/api/col/3sl/lu;)V

    iput-object v2, v1, Lcom/amap/api/col/3sl/lg;->g:Lcom/amap/api/col/3sl/lu;

    :cond_0
    const v2, 0x36ee80

    .line 294
    iput v2, v1, Lcom/amap/api/col/3sl/lg;->h:I

    .line 295
    invoke-static {v1}, Lcom/amap/api/col/3sl/lh;->a(Lcom/amap/api/col/3sl/lg;)I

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
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
