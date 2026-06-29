.class final Lcom/amap/api/col/3sl/e$b;
.super Landroid/os/HandlerThread;
.source "ApsManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/e;


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3sl/e;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/e$b;->a:Lcom/amap/api/col/3sl/e;

    .line 162
    invoke-direct {p0, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected final onLooperPrepared()V
    .locals 4

    const-string v0, "APSManager$ActionThread"

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/e$b;->a:Lcom/amap/api/col/3sl/e;

    .line 168
    new-instance v2, Lcom/amap/api/col/3sl/j;

    iget-object v3, p0, Lcom/amap/api/col/3sl/e$b;->a:Lcom/amap/api/col/3sl/e;

    iget-object v3, v3, Lcom/amap/api/col/3sl/e;->e:Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/amap/api/col/3sl/j;-><init>(Landroid/content/Context;)V

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/e;->a(Lcom/amap/api/col/3sl/e;Lcom/amap/api/col/3sl/j;)Lcom/amap/api/col/3sl/j;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_1
    const-string v2, "init 2"

    .line 170
    invoke-static {v1, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :goto_0
    :try_start_2
    iget-object v1, p0, Lcom/amap/api/col/3sl/e$b;->a:Lcom/amap/api/col/3sl/e;

    .line 173
    iget-object v1, v1, Lcom/amap/api/col/3sl/e;->e:Landroid/content/Context;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/a;->b(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/e$b;->a:Lcom/amap/api/col/3sl/e;

    .line 174
    iget-object v1, v1, Lcom/amap/api/col/3sl/e;->e:Landroid/content/Context;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/a;->a(Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_3
    const-string v2, "init 3"

    .line 176
    invoke-static {v1, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/e$b;->a:Lcom/amap/api/col/3sl/e;

    .line 178
    new-instance v2, Lcom/autonavi/aps/amapapi/b;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/autonavi/aps/amapapi/b;-><init>(Z)V

    iput-object v2, v1, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    .line 179
    invoke-super {p0}, Landroid/os/HandlerThread;->onLooperPrepared()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    return-void

    :catchall_2
    move-exception v1

    const-string v2, "onLooperPrepared"

    .line 181
    invoke-static {v1, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final run()V
    .locals 3

    .line 191
    :try_start_0
    invoke-super {p0}, Landroid/os/HandlerThread;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "APSManager$ActionThread"

    const-string v2, "run"

    .line 193
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
