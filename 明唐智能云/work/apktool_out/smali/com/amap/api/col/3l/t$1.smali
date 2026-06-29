.class final Lcom/amap/api/col/3l/t$1;
.super Lcom/amap/api/col/3l/je;
.source "AuthTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/t;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Z

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Ljava/lang/String;

.field final synthetic g:Ljava/lang/String;

.field final synthetic h:Ljava/lang/String;

.field final synthetic i:Lcom/amap/api/col/3l/t;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/t;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 397
    iput-object p1, p0, Lcom/amap/api/col/3l/t$1;->i:Lcom/amap/api/col/3l/t;

    iput-object p2, p0, Lcom/amap/api/col/3l/t$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/amap/api/col/3l/t$1;->b:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/amap/api/col/3l/t$1;->c:Z

    iput-object p5, p0, Lcom/amap/api/col/3l/t$1;->d:Ljava/lang/String;

    iput-object p6, p0, Lcom/amap/api/col/3l/t$1;->e:Ljava/lang/String;

    iput-object p7, p0, Lcom/amap/api/col/3l/t$1;->g:Ljava/lang/String;

    iput-object p8, p0, Lcom/amap/api/col/3l/t$1;->h:Ljava/lang/String;

    invoke-direct {p0}, Lcom/amap/api/col/3l/je;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 7

    .line 401
    iget-object v0, p0, Lcom/amap/api/col/3l/t$1;->a:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "amap_web_logo"

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/t$1;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 402
    iget-boolean v0, p0, Lcom/amap/api/col/3l/t$1;->c:Z

    .line 403
    sget-object v2, Lcom/autonavi/amap/mapcore/AMapEngineUtils;->LOGO_CUSTOM_ICON_DAY_NAME:Ljava/lang/String;

    .line 404
    iget-object v3, p0, Lcom/amap/api/col/3l/t$1;->b:Ljava/lang/String;

    .line 405
    iget-object v4, p0, Lcom/amap/api/col/3l/t$1;->a:Ljava/lang/String;

    .line 406
    iget-object v5, p0, Lcom/amap/api/col/3l/t$1;->d:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 409
    new-instance v6, Lcom/amap/api/col/3l/u$d;

    invoke-direct {v6, v3, v4, v5, v2}, Lcom/amap/api/col/3l/u$d;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "md5_day"

    .line 410
    invoke-virtual {v6, v1, v3}, Lcom/amap/api/col/3l/u$d;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 411
    new-instance v3, Lcom/amap/api/col/3l/u;

    iget-object v4, p0, Lcom/amap/api/col/3l/t$1;->i:Lcom/amap/api/col/3l/t;

    invoke-static {v4}, Lcom/amap/api/col/3l/t;->a(Lcom/amap/api/col/3l/t;)Landroid/content/Context;

    move-result-object v4

    invoke-static {}, Lcom/amap/api/col/3l/dx;->a()Lcom/amap/api/col/3l/fu;

    invoke-direct {v3, v4, v6}, Lcom/amap/api/col/3l/u;-><init>(Landroid/content/Context;Lcom/amap/api/col/3l/u$a;)V

    .line 412
    invoke-virtual {v3}, Lcom/amap/api/col/3l/u;->a()V

    .line 414
    :cond_0
    iget-object v3, p0, Lcom/amap/api/col/3l/t$1;->i:Lcom/amap/api/col/3l/t;

    iget-object v3, v3, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/amap/api/col/3l/t$1;->i:Lcom/amap/api/col/3l/t;

    iget-object v3, v3, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 415
    iget-object v3, p0, Lcom/amap/api/col/3l/t$1;->i:Lcom/amap/api/col/3l/t;

    iget-object v3, v3, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    const/4 v4, 0x0

    invoke-interface {v3, v2, v0, v4}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->changeLogoIconStyle(Ljava/lang/String;ZI)V

    .line 418
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/t$1;->e:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3l/t$1;->g:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 419
    iget-boolean v0, p0, Lcom/amap/api/col/3l/t$1;->c:Z

    .line 420
    sget-object v2, Lcom/autonavi/amap/mapcore/AMapEngineUtils;->LOGO_CUSTOM_ICON_NIGHT_NAME:Ljava/lang/String;

    .line 421
    iget-object v3, p0, Lcom/amap/api/col/3l/t$1;->g:Ljava/lang/String;

    .line 422
    iget-object v4, p0, Lcom/amap/api/col/3l/t$1;->e:Ljava/lang/String;

    .line 423
    iget-object v5, p0, Lcom/amap/api/col/3l/t$1;->h:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 426
    new-instance v6, Lcom/amap/api/col/3l/u$d;

    invoke-direct {v6, v3, v4, v5, v2}, Lcom/amap/api/col/3l/u$d;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "md5_night"

    .line 427
    invoke-virtual {v6, v1, v3}, Lcom/amap/api/col/3l/u$d;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    new-instance v1, Lcom/amap/api/col/3l/u;

    iget-object v3, p0, Lcom/amap/api/col/3l/t$1;->i:Lcom/amap/api/col/3l/t;

    invoke-static {v3}, Lcom/amap/api/col/3l/t;->a(Lcom/amap/api/col/3l/t;)Landroid/content/Context;

    move-result-object v3

    invoke-static {}, Lcom/amap/api/col/3l/dx;->a()Lcom/amap/api/col/3l/fu;

    invoke-direct {v1, v3, v6}, Lcom/amap/api/col/3l/u;-><init>(Landroid/content/Context;Lcom/amap/api/col/3l/u$a;)V

    .line 429
    invoke-virtual {v1}, Lcom/amap/api/col/3l/u;->a()V

    .line 431
    :cond_2
    iget-object v1, p0, Lcom/amap/api/col/3l/t$1;->i:Lcom/amap/api/col/3l/t;

    iget-object v1, v1, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/amap/api/col/3l/t$1;->i:Lcom/amap/api/col/3l/t;

    iget-object v1, v1, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 432
    iget-object v1, p0, Lcom/amap/api/col/3l/t$1;->i:Lcom/amap/api/col/3l/t;

    iget-object v1, v1, Lcom/amap/api/col/3l/t;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    const/4 v3, 0x1

    invoke-interface {v1, v2, v0, v3}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->changeLogoIconStyle(Ljava/lang/String;ZI)V

    :cond_3
    return-void
.end method
