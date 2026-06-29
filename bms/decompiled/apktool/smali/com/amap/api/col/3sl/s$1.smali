.class final Lcom/amap/api/col/3sl/s$1;
.super Landroid/os/Handler;
.source "AuthProTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/s;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/s;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/s;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/s$1;->a:Lcom/amap/api/col/3sl/s;

    .line 37
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 40
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 43
    invoke-static {}, Lcom/amap/api/col/3sl/s;->a()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/s$1;->a:Lcom/amap/api/col/3sl/s;

    .line 46
    invoke-static {p1}, Lcom/amap/api/col/3sl/s;->a(Lcom/amap/api/col/3sl/s;)Lcom/amap/api/col/3sl/s$a;

    move-result-object p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/amap/api/col/3sl/s$1;->a:Lcom/amap/api/col/3sl/s;

    .line 47
    new-instance v0, Lcom/amap/api/col/3sl/s$a;

    invoke-static {p1}, Lcom/amap/api/col/3sl/s;->b(Lcom/amap/api/col/3sl/s;)Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/s$1;->a:Lcom/amap/api/col/3sl/s;

    invoke-static {v2}, Lcom/amap/api/col/3sl/s;->c(Lcom/amap/api/col/3sl/s;)Ljava/lang/ref/WeakReference;

    move-result-object v2

    if-nez v2, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/amap/api/col/3sl/s$1;->a:Lcom/amap/api/col/3sl/s;

    invoke-static {v2}, Lcom/amap/api/col/3sl/s;->c(Lcom/amap/api/col/3sl/s;)Ljava/lang/ref/WeakReference;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    :goto_0
    invoke-direct {v0, v1, v2}, Lcom/amap/api/col/3sl/s$a;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Landroid/content/Context;)V

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/s;->a(Lcom/amap/api/col/3sl/s;Lcom/amap/api/col/3sl/s$a;)Lcom/amap/api/col/3sl/s$a;

    .line 49
    :cond_2
    invoke-static {}, Lcom/amap/api/col/3sl/dw;->a()Lcom/amap/api/col/3sl/dw;

    move-result-object p1

    iget-object v0, p0, Lcom/amap/api/col/3sl/s$1;->a:Lcom/amap/api/col/3sl/s;

    invoke-static {v0}, Lcom/amap/api/col/3sl/s;->a(Lcom/amap/api/col/3sl/s;)Lcom/amap/api/col/3sl/s$a;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/dw;->a(Lcom/amap/api/col/3sl/me;)V

    return-void
.end method
