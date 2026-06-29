.class final Lcom/amap/api/col/3sl/fz$a;
.super Landroid/os/Handler;
.source "ManifestConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/fz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field final synthetic b:Lcom/amap/api/col/3sl/fz;


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3sl/fz;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/fz$a;->b:Lcom/amap/api/col/3sl/fz;

    .line 302
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-string p1, "handleMessage"

    iput-object p1, p0, Lcom/amap/api/col/3sl/fz$a;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 309
    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 312
    :cond_1
    :try_start_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/col/3sl/ga;

    if-nez p1, :cond_2

    .line 314
    new-instance p1, Lcom/amap/api/col/3sl/ga;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0}, Lcom/amap/api/col/3sl/ga;-><init>(ZZ)V

    .line 316
    :cond_2
    invoke-static {}, Lcom/amap/api/col/3sl/fz;->a()Landroid/content/Context;

    move-result-object v0

    .line 317
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/ga;->a()Z

    move-result v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/fp;->a(Z)Lcom/amap/api/col/3sl/it;

    move-result-object v1

    .line 316
    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/jx;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/jx;

    .line 319
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/ga;->a()Z

    move-result p1

    .line 318
    invoke-static {p1}, Lcom/amap/api/col/3sl/fp;->a(Z)Lcom/amap/api/col/3sl/it;

    move-result-object p1

    sput-object p1, Lcom/amap/api/col/3sl/fz;->a:Lcom/amap/api/col/3sl/it;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ManifestConfig"

    iget-object v1, p0, Lcom/amap/api/col/3sl/fz$a;->a:Ljava/lang/String;

    .line 321
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/fq;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
