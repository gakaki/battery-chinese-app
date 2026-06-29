.class public final Lcom/amap/api/col/3sl/be;
.super Lcom/amap/api/col/3sl/me;
.source "OfflineMapDownloadTask.java"

# interfaces
.implements Lcom/amap/api/col/3sl/bt$a;


# instance fields
.field private a:Lcom/amap/api/col/3sl/bt;

.field private b:Lcom/amap/api/col/3sl/bv;

.field private c:Lcom/amap/api/col/3sl/by;

.field private d:Landroid/content/Context;

.field private e:Landroid/os/Bundle;

.field private g:Z


# direct methods
.method private constructor <init>(Lcom/amap/api/col/3sl/by;Landroid/content/Context;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    .line 32
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/be;->e:Landroid/os/Bundle;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/be;->g:Z

    iput-object p1, p0, Lcom/amap/api/col/3sl/be;->c:Lcom/amap/api/col/3sl/by;

    iput-object p2, p0, Lcom/amap/api/col/3sl/be;->d:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/col/3sl/by;Landroid/content/Context;B)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/be;-><init>(Lcom/amap/api/col/3sl/by;Landroid/content/Context;)V

    return-void
.end method

.method private d()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/be;->d:Landroid/content/Context;

    .line 112
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private e()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/be;->c:Lcom/amap/api/col/3sl/by;

    .line 123
    invoke-interface {v0}, Lcom/amap/api/col/3sl/by;->w()Ljava/lang/String;

    move-result-object v0

    .line 125
    new-instance v1, Lcom/amap/api/col/3sl/bu;

    iget-object v2, p0, Lcom/amap/api/col/3sl/be;->c:Lcom/amap/api/col/3sl/by;

    invoke-interface {v2}, Lcom/amap/api/col/3sl/by;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/amap/api/col/3sl/be;->d()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/amap/api/col/3sl/be;->c:Lcom/amap/api/col/3sl/by;

    .line 126
    invoke-interface {v4}, Lcom/amap/api/col/3sl/by;->v()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4, v0}, Lcom/amap/api/col/3sl/bu;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    new-instance v0, Lcom/amap/api/col/3sl/bt;

    iget-object v2, p0, Lcom/amap/api/col/3sl/be;->c:Lcom/amap/api/col/3sl/by;

    invoke-interface {v2}, Lcom/amap/api/col/3sl/by;->getUrl()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/amap/api/col/3sl/be;->d:Landroid/content/Context;

    iget-object v4, p0, Lcom/amap/api/col/3sl/be;->c:Lcom/amap/api/col/3sl/by;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/col/3sl/bt;-><init>(Lcom/amap/api/col/3sl/bu;Ljava/lang/String;Landroid/content/Context;Lcom/amap/api/col/3sl/bz;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/be;->a:Lcom/amap/api/col/3sl/bt;

    .line 132
    invoke-virtual {v0, p0}, Lcom/amap/api/col/3sl/bt;->a(Lcom/amap/api/col/3sl/bt$a;)V

    .line 134
    new-instance v0, Lcom/amap/api/col/3sl/bv;

    iget-object v1, p0, Lcom/amap/api/col/3sl/be;->c:Lcom/amap/api/col/3sl/by;

    invoke-direct {v0, v1, v1}, Lcom/amap/api/col/3sl/bv;-><init>(Lcom/amap/api/col/3sl/bs;Lcom/amap/api/col/3sl/br;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/be;->b:Lcom/amap/api/col/3sl/bv;

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/be;->g:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/be;->a:Lcom/amap/api/col/3sl/bt;

    .line 138
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/bt;->a()V

    :cond_0
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/be;->g:Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/be;->a:Lcom/amap/api/col/3sl/bt;

    if-eqz v0, :cond_0

    .line 91
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/bt;->b()V

    goto :goto_0

    .line 94
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/be;->cancelTask()V

    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/be;->b:Lcom/amap/api/col/3sl/bv;

    if-eqz v0, :cond_1

    .line 100
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/bv;->a()V

    :cond_1
    return-void
.end method

.method public final b()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/be;->e:Landroid/os/Bundle;

    if-eqz v0, :cond_0

    .line 147
    invoke-virtual {v0}, Landroid/os/Bundle;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/be;->e:Landroid/os/Bundle;

    :cond_0
    return-void
.end method

.method public final c()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/be;->b:Lcom/amap/api/col/3sl/bv;

    if-eqz v0, :cond_0

    .line 159
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/bv;->b()V

    :cond_0
    return-void
.end method

.method public final runTask()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/be;->c:Lcom/amap/api/col/3sl/by;

    .line 64
    invoke-interface {v0}, Lcom/amap/api/col/3sl/by;->u()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/be;->c:Lcom/amap/api/col/3sl/by;

    .line 67
    sget-object v1, Lcom/amap/api/col/3sl/bz$a;->c:Lcom/amap/api/col/3sl/bz$a;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3sl/by;->a(Lcom/amap/api/col/3sl/bz$a;)V

    return-void

    .line 74
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/be;->e()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 78
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
