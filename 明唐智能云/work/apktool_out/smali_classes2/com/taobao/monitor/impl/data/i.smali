.class public Lcom/taobao/monitor/impl/data/i;
.super Ljava/lang/Object;
.source "PageLoadCalculate.java"

# interfaces
.implements Lcom/taobao/monitor/impl/data/f;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/impl/data/i$a;
    }
.end annotation


# instance fields
.field private a:Lcom/taobao/monitor/impl/data/i$a;

.field private final a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private volatile i:Z


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/i;->i:Z

    .line 37
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/i;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static synthetic a(Lcom/taobao/monitor/impl/data/i;Lcom/taobao/monitor/impl/data/i$a;)Lcom/taobao/monitor/impl/data/i$a;
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/taobao/monitor/impl/data/i;->a:Lcom/taobao/monitor/impl/data/i$a;

    return-object p1
.end method

.method private a(Landroid/view/View;Landroid/view/View;)V
    .locals 3

    .line 106
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/i;->a:Lcom/taobao/monitor/impl/data/i$a;

    if-eqz v0, :cond_0

    .line 107
    new-instance v0, Lcom/taobao/monitor/impl/data/b;

    invoke-direct {v0, p1, p2}, Lcom/taobao/monitor/impl/data/b;-><init>(Landroid/view/View;Landroid/view/View;)V

    .line 108
    invoke-interface {v0}, Lcom/taobao/monitor/impl/data/e;->a()F

    move-result p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    .line 109
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "calculateDraw percent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p2, v0

    const-string v0, "PageLoadCalculate"

    invoke-static {v0, p2}, Lcom/taobao/monitor/impl/logger/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 110
    iget-object p2, p0, Lcom/taobao/monitor/impl/data/i;->a:Lcom/taobao/monitor/impl/data/i$a;

    invoke-interface {p2, p1}, Lcom/taobao/monitor/impl/data/i$a;->a(F)V

    :cond_0
    return-void
.end method

.method private g()V
    .locals 8

    .line 74
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/i;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "PageLoadCalculate"

    if-nez v0, :cond_0

    .line 76
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/data/i;->stop()V

    new-array v0, v2, [Ljava/lang/Object;

    const-string v2, "check root view null, stop"

    aput-object v2, v0, v1

    .line 77
    invoke-static {v3, v0}, Lcom/taobao/monitor/impl/logger/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 84
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "content"

    const-string v6, "id"

    const-string v7, "android"

    .line 85
    invoke-virtual {v4, v5, v6, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 87
    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_1

    move-object v4, v0

    .line 92
    :cond_1
    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v5

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v6

    mul-int v5, v5, v6

    if-nez v5, :cond_2

    new-array v0, v2, [Ljava/lang/Object;

    const-string v4, "check not draw"

    aput-object v4, v0, v1

    .line 93
    invoke-static {v3, v0}, Lcom/taobao/monitor/impl/logger/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 97
    :cond_2
    invoke-direct {p0, v4, v0}, Lcom/taobao/monitor/impl/data/i;->a(Landroid/view/View;Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-array v2, v2, [Ljava/lang/Object;

    .line 99
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "check exception: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v1

    invoke-static {v3, v2}, Lcom/taobao/monitor/impl/logger/Logger;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public a(Lcom/taobao/monitor/impl/data/i$a;)Lcom/taobao/monitor/impl/data/i;
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/taobao/monitor/impl/data/i;->a:Lcom/taobao/monitor/impl/data/i$a;

    return-object p0
.end method

.method public execute()V
    .locals 3

    .line 47
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/common/Global;->getAsyncUiHandler()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x32

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public run()V
    .locals 3

    .line 67
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/data/i;->i:Z

    if-nez v0, :cond_0

    .line 68
    invoke-direct {p0}, Lcom/taobao/monitor/impl/data/i;->g()V

    .line 69
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/common/Global;->getAsyncUiHandler()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x4b

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public stop()V
    .locals 2

    const/4 v0, 0x1

    .line 52
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/i;->i:Z

    .line 53
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/common/Global;->getAsyncUiHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 56
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/common/Global;->handler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/taobao/monitor/impl/data/i$1;

    invoke-direct {v1, p0}, Lcom/taobao/monitor/impl/data/i$1;-><init>(Lcom/taobao/monitor/impl/data/i;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
