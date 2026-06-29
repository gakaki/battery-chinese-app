.class final Lcom/amap/api/col/3sl/u$1;
.super Lcom/amap/api/col/3sl/me;
.source "AuthTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/u;->run()V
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

.field final synthetic i:Lcom/amap/api/col/3sl/u;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/u;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/u$1;->i:Lcom/amap/api/col/3sl/u;

    iput-object p2, p0, Lcom/amap/api/col/3sl/u$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/amap/api/col/3sl/u$1;->b:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/amap/api/col/3sl/u$1;->c:Z

    iput-object p5, p0, Lcom/amap/api/col/3sl/u$1;->d:Ljava/lang/String;

    iput-object p6, p0, Lcom/amap/api/col/3sl/u$1;->e:Ljava/lang/String;

    iput-object p7, p0, Lcom/amap/api/col/3sl/u$1;->g:Ljava/lang/String;

    iput-object p8, p0, Lcom/amap/api/col/3sl/u$1;->h:Ljava/lang/String;

    .line 397
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 7

    iget-object v0, p0, Lcom/amap/api/col/3sl/u$1;->a:Ljava/lang/String;

    .line 401
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "amap_web_logo"

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/u$1;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/u$1;->c:Z

    .line 403
    sget-object v2, Lcom/autonavi/amap/mapcore/AMapEngineUtils;->LOGO_CUSTOM_ICON_DAY_NAME:Ljava/lang/String;

    iget-object v3, p0, Lcom/amap/api/col/3sl/u$1;->b:Ljava/lang/String;

    iget-object v4, p0, Lcom/amap/api/col/3sl/u$1;->a:Ljava/lang/String;

    iget-object v5, p0, Lcom/amap/api/col/3sl/u$1;->d:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 409
    new-instance v6, Lcom/amap/api/col/3sl/v$d;

    invoke-direct {v6, v3, v4, v5, v2}, Lcom/amap/api/col/3sl/v$d;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "md5_day"

    .line 410
    invoke-virtual {v6, v1, v3}, Lcom/amap/api/col/3sl/v$d;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 411
    new-instance v3, Lcom/amap/api/col/3sl/v;

    iget-object v4, p0, Lcom/amap/api/col/3sl/u$1;->i:Lcom/amap/api/col/3sl/u;

    invoke-static {v4}, Lcom/amap/api/col/3sl/u;->a(Lcom/amap/api/col/3sl/u;)Landroid/content/Context;

    move-result-object v4

    invoke-static {}, Lcom/amap/api/col/3sl/dy;->a()Lcom/amap/api/col/3sl/it;

    invoke-direct {v3, v4, v6}, Lcom/amap/api/col/3sl/v;-><init>(Landroid/content/Context;Lcom/amap/api/col/3sl/v$a;)V

    .line 412
    invoke-virtual {v3}, Lcom/amap/api/col/3sl/v;->a()V

    :cond_0
    iget-object v3, p0, Lcom/amap/api/col/3sl/u$1;->i:Lcom/amap/api/col/3sl/u;

    .line 414
    iget-object v3, v3, Lcom/amap/api/col/3sl/u;->a:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/amap/api/col/3sl/u$1;->i:Lcom/amap/api/col/3sl/u;

    iget-object v3, v3, Lcom/amap/api/col/3sl/u;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/amap/api/col/3sl/u$1;->i:Lcom/amap/api/col/3sl/u;

    .line 415
    iget-object v3, v3, Lcom/amap/api/col/3sl/u;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    const/4 v4, 0x0

    invoke-interface {v3, v2, v0, v4}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->changeLogoIconStyle(Ljava/lang/String;ZI)V

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/u$1;->e:Ljava/lang/String;

    .line 418
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3sl/u$1;->g:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/u$1;->c:Z

    .line 420
    sget-object v2, Lcom/autonavi/amap/mapcore/AMapEngineUtils;->LOGO_CUSTOM_ICON_NIGHT_NAME:Ljava/lang/String;

    iget-object v3, p0, Lcom/amap/api/col/3sl/u$1;->g:Ljava/lang/String;

    iget-object v4, p0, Lcom/amap/api/col/3sl/u$1;->e:Ljava/lang/String;

    iget-object v5, p0, Lcom/amap/api/col/3sl/u$1;->h:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 426
    new-instance v6, Lcom/amap/api/col/3sl/v$d;

    invoke-direct {v6, v3, v4, v5, v2}, Lcom/amap/api/col/3sl/v$d;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "md5_night"

    .line 427
    invoke-virtual {v6, v1, v3}, Lcom/amap/api/col/3sl/v$d;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    new-instance v1, Lcom/amap/api/col/3sl/v;

    iget-object v3, p0, Lcom/amap/api/col/3sl/u$1;->i:Lcom/amap/api/col/3sl/u;

    invoke-static {v3}, Lcom/amap/api/col/3sl/u;->a(Lcom/amap/api/col/3sl/u;)Landroid/content/Context;

    move-result-object v3

    invoke-static {}, Lcom/amap/api/col/3sl/dy;->a()Lcom/amap/api/col/3sl/it;

    invoke-direct {v1, v3, v6}, Lcom/amap/api/col/3sl/v;-><init>(Landroid/content/Context;Lcom/amap/api/col/3sl/v$a;)V

    .line 429
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/v;->a()V

    :cond_2
    iget-object v1, p0, Lcom/amap/api/col/3sl/u$1;->i:Lcom/amap/api/col/3sl/u;

    .line 431
    iget-object v1, v1, Lcom/amap/api/col/3sl/u;->a:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/amap/api/col/3sl/u$1;->i:Lcom/amap/api/col/3sl/u;

    iget-object v1, v1, Lcom/amap/api/col/3sl/u;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/amap/api/col/3sl/u$1;->i:Lcom/amap/api/col/3sl/u;

    .line 432
    iget-object v1, v1, Lcom/amap/api/col/3sl/u;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    const/4 v3, 0x1

    invoke-interface {v1, v2, v0, v3}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->changeLogoIconStyle(Ljava/lang/String;ZI)V

    :cond_3
    return-void
.end method
