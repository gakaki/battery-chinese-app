.class public final Lcom/amap/api/col/3sl/cv;
.super Lcom/amap/api/col/3sl/me;
.source "CustomStyleTextureTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/cv$a;
    }
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/amap/api/col/3sl/cu;

.field private c:Lcom/amap/api/col/3sl/db;

.field private d:Lcom/amap/api/col/3sl/cv$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 33
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/cv;->a:Landroid/content/Context;

    iget-object v0, p0, Lcom/amap/api/col/3sl/cv;->b:Lcom/amap/api/col/3sl/cu;

    if-nez v0, :cond_0

    .line 36
    new-instance v0, Lcom/amap/api/col/3sl/cu;

    const-string v1, ""

    invoke-direct {v0, p1, v1}, Lcom/amap/api/col/3sl/cu;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/cv;->b:Lcom/amap/api/col/3sl/cu;

    :cond_0
    return-void
.end method

.method private static a(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 86
    invoke-static {p0}, Lcom/autonavi/base/amap/mapcore/FileUtil;->getMapBaseStorage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static a(Ljava/lang/String;[B)V
    .locals 0

    .line 82
    invoke-static {p0, p1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->writeDatasToFile(Ljava/lang/String;[B)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/cv;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/amap/api/col/3sl/cv;->b:Lcom/amap/api/col/3sl/cu;

    if-eqz v1, :cond_0

    iput-object v0, p0, Lcom/amap/api/col/3sl/cv;->b:Lcom/amap/api/col/3sl/cu;

    :cond_0
    return-void
.end method

.method public final a(Lcom/amap/api/col/3sl/cv$a;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/cv;->d:Lcom/amap/api/col/3sl/cv$a;

    return-void
.end method

.method public final a(Lcom/amap/api/col/3sl/db;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/cv;->c:Lcom/amap/api/col/3sl/db;

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/cv;->b:Lcom/amap/api/col/3sl/cu;

    if-eqz v0, :cond_0

    .line 42
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/cu;->b(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final b()V
    .locals 1

    .line 101
    invoke-static {}, Lcom/amap/api/col/3sl/dw;->a()Lcom/amap/api/col/3sl/dw;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/amap/api/col/3sl/dw;->a(Lcom/amap/api/col/3sl/me;)V

    return-void
.end method

.method public final runTask()V
    .locals 3

    .line 50
    :try_start_0
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->getNetWorkEnable()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/cv;->b:Lcom/amap/api/col/3sl/cu;

    if-eqz v0, :cond_2

    .line 55
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cu;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/col/3sl/cu$a;

    if-eqz v0, :cond_1

    .line 60
    iget-object v1, v0, Lcom/amap/api/col/3sl/cu$a;->a:[B

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/amap/api/col/3sl/cv;->a:Landroid/content/Context;

    .line 61
    invoke-static {v1}, Lcom/amap/api/col/3sl/cv;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 62
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/custom_texture_data"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 63
    iget-object v0, v0, Lcom/amap/api/col/3sl/cu$a;->a:[B

    invoke-static {v1, v0}, Lcom/amap/api/col/3sl/cv;->a(Ljava/lang/String;[B)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/cv;->d:Lcom/amap/api/col/3sl/cv$a;

    if-eqz v0, :cond_2

    iget-object v2, p0, Lcom/amap/api/col/3sl/cv;->c:Lcom/amap/api/col/3sl/db;

    .line 68
    invoke-interface {v0, v1, v2}, Lcom/amap/api/col/3sl/cv$a;->a(Ljava/lang/String;Lcom/amap/api/col/3sl/db;)V

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/cv;->a:Landroid/content/Context;

    .line 71
    invoke-static {}, Lcom/amap/api/col/3sl/dy;->a()Lcom/amap/api/col/3sl/it;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/jx;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/jx;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "CustomStyleTask"

    const-string v2, "download customStyle"

    .line 73
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
