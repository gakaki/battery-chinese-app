.class Lcom/taobao/monitor/impl/data/a/c;
.super Ljava/lang/Object;
.source "BackgroundForegroundEventImpl.java"


# instance fields
.field private final a:Lcom/taobao/application/common/data/d;

.field private final b:Lcom/taobao/application/common/IApmEventListener;

.field private final d:Ljava/lang/Runnable;

.field private final e:Ljava/lang/Runnable;

.field private l:Z

.field private final launchHelper:Lcom/taobao/application/common/data/c;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Lcom/taobao/application/common/data/d;

    invoke-direct {v0}, Lcom/taobao/application/common/data/d;-><init>()V

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a/c;->a:Lcom/taobao/application/common/data/d;

    .line 22
    new-instance v0, Lcom/taobao/application/common/data/c;

    invoke-direct {v0}, Lcom/taobao/application/common/data/c;-><init>()V

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a/c;->launchHelper:Lcom/taobao/application/common/data/c;

    .line 25
    invoke-static {}, Lcom/taobao/application/common/impl/b;->a()Lcom/taobao/application/common/impl/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/application/common/impl/b;->a()Lcom/taobao/application/common/IApmEventListener;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a/c;->b:Lcom/taobao/application/common/IApmEventListener;

    const/4 v0, 0x0

    .line 27
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/a/c;->l:Z

    .line 32
    new-instance v0, Lcom/taobao/monitor/impl/data/a/c$1;

    invoke-direct {v0, p0}, Lcom/taobao/monitor/impl/data/a/c$1;-><init>(Lcom/taobao/monitor/impl/data/a/c;)V

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a/c;->d:Ljava/lang/Runnable;

    .line 44
    new-instance v0, Lcom/taobao/monitor/impl/data/a/c$2;

    invoke-direct {v0, p0}, Lcom/taobao/monitor/impl/data/a/c$2;-><init>(Lcom/taobao/monitor/impl/data/a/c;)V

    iput-object v0, p0, Lcom/taobao/monitor/impl/data/a/c;->e:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic a(Lcom/taobao/monitor/impl/data/a/c;)Lcom/taobao/application/common/IApmEventListener;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/taobao/monitor/impl/data/a/c;->b:Lcom/taobao/application/common/IApmEventListener;

    return-object p0
.end method

.method static synthetic a(Lcom/taobao/monitor/impl/data/a/c;)Lcom/taobao/application/common/data/d;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/taobao/monitor/impl/data/a/c;->a:Lcom/taobao/application/common/data/d;

    return-object p0
.end method

.method static synthetic a(Lcom/taobao/monitor/impl/data/a/c;)Z
    .locals 0

    .line 15
    iget-boolean p0, p0, Lcom/taobao/monitor/impl/data/a/c;->l:Z

    return p0
.end method


# virtual methods
.method i()V
    .locals 2

    const/4 v0, 0x0

    .line 54
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/a/c;->l:Z

    .line 55
    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a/c;->a:Lcom/taobao/application/common/data/d;

    invoke-virtual {v1, v0}, Lcom/taobao/application/common/data/d;->c(Z)V

    .line 56
    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a/c;->a:Lcom/taobao/application/common/data/d;

    invoke-virtual {v1, v0}, Lcom/taobao/application/common/data/d;->d(Z)V

    .line 57
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/c;->b:Lcom/taobao/application/common/IApmEventListener;

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Lcom/taobao/application/common/IApmEventListener;->onEvent(I)V

    .line 58
    invoke-static {}, Lcom/taobao/application/common/impl/b;->a()Lcom/taobao/application/common/impl/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/application/common/impl/b;->a()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a/c;->d:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 59
    invoke-static {}, Lcom/taobao/application/common/impl/b;->a()Lcom/taobao/application/common/impl/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/application/common/impl/b;->a()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a/c;->e:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method j()V
    .locals 4

    const/4 v0, 0x1

    .line 63
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/data/a/c;->l:Z

    .line 64
    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a/c;->a:Lcom/taobao/application/common/data/d;

    invoke-virtual {v1, v0}, Lcom/taobao/application/common/data/d;->c(Z)V

    .line 65
    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a/c;->b:Lcom/taobao/application/common/IApmEventListener;

    invoke-interface {v1, v0}, Lcom/taobao/application/common/IApmEventListener;->onEvent(I)V

    .line 67
    invoke-static {}, Lcom/taobao/application/common/impl/b;->a()Lcom/taobao/application/common/impl/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/application/common/impl/b;->a()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a/c;->d:Ljava/lang/Runnable;

    const-wide/32 v2, 0x493e0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 69
    invoke-static {}, Lcom/taobao/application/common/impl/b;->a()Lcom/taobao/application/common/impl/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/application/common/impl/b;->a()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/monitor/impl/data/a/c;->e:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
