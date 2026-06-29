.class public Lcom/taobao/monitor/impl/common/Global;
.super Ljava/lang/Object;
.source "Global.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/impl/common/Global$a;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private handler:Landroid/os/Handler;

.field private namespace:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/taobao/monitor/impl/common/Global$1;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Lcom/taobao/monitor/impl/common/Global;-><init>()V

    return-void
.end method

.method public static instance()Lcom/taobao/monitor/impl/common/Global;
    .locals 1

    .line 20
    sget-object v0, Lcom/taobao/monitor/impl/common/Global$a;->a:Lcom/taobao/monitor/impl/common/Global;

    return-object v0
.end method


# virtual methods
.method public context()Landroid/content/Context;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/taobao/monitor/impl/common/Global;->context:Landroid/content/Context;

    return-object v0
.end method

.method public getAsyncUiHandler()Landroid/os/Handler;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/taobao/monitor/impl/common/Global;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method public getNamespace()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/taobao/monitor/impl/common/Global;->namespace:Ljava/lang/String;

    return-object v0
.end method

.method public handler()Landroid/os/Handler;
    .locals 2

    .line 43
    iget-object v0, p0, Lcom/taobao/monitor/impl/common/Global;->handler:Landroid/os/Handler;

    if-nez v0, :cond_0

    .line 44
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "APM-Monitor-Biz"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 45
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 46
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/taobao/monitor/impl/common/Global;->handler:Landroid/os/Handler;

    .line 48
    :cond_0
    iget-object v0, p0, Lcom/taobao/monitor/impl/common/Global;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method public setContext(Landroid/content/Context;)Lcom/taobao/monitor/impl/common/Global;
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/taobao/monitor/impl/common/Global;->context:Landroid/content/Context;

    return-object p0
.end method

.method public setHandler(Landroid/os/Handler;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/taobao/monitor/impl/common/Global;->handler:Landroid/os/Handler;

    return-void
.end method

.method public setNamespace(Ljava/lang/String;)Lcom/taobao/monitor/impl/common/Global;
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/taobao/monitor/impl/common/Global;->namespace:Ljava/lang/String;

    return-object p0
.end method
