.class final Lcom/amap/api/col/3sl/fz$1;
.super Landroid/os/HandlerThread;
.source "ManifestConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/fz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/fz;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/fz;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/fz$1;->a:Lcom/amap/api/col/3sl/fz;

    .line 106
    invoke-direct {p0, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 109
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    const-string v1, "ManifestConfigThread"

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 111
    invoke-static {v0}, Lcom/amap/api/col/3sl/fp;->a(Z)Lcom/amap/api/col/3sl/it;

    move-result-object v0

    .line 123
    invoke-static {}, Lcom/amap/api/col/3sl/fz;->a()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/fz;->b(Landroid/content/Context;)V

    .line 126
    invoke-static {}, Lcom/amap/api/col/3sl/fz;->a()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/amap/api/col/3sl/fz$1$1;

    invoke-direct {v2, p0}, Lcom/amap/api/col/3sl/fz$1$1;-><init>(Lcom/amap/api/col/3sl/fz$1;)V

    const-string v3, "11K;001;184;185"

    invoke-static {v1, v0, v3, v2}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Lcom/amap/api/col/3sl/ii$a;)V

    const-wide/16 v0, 0x2710

    .line 166
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 168
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    return-void
.end method
