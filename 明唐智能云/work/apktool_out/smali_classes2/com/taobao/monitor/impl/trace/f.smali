.class public Lcom/taobao/monitor/impl/trace/f;
.super Lcom/taobao/monitor/impl/trace/a;
.source "ApplicationLowMemoryDispatcher.java"

# interfaces
.implements Landroid/content/ComponentCallbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/impl/trace/f$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/taobao/monitor/impl/trace/a<",
        "Lcom/taobao/monitor/impl/trace/f$a;",
        ">;",
        "Landroid/content/ComponentCallbacks;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Lcom/taobao/monitor/impl/trace/a;-><init>()V

    .line 16
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/common/Global;->context()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    return-void
.end method

.method public onLowMemory()V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "onLowMemory"

    aput-object v2, v0, v1

    const-string v1, "ApplicationLowMemory"

    .line 35
    invoke-static {v1, v0}, Lcom/taobao/monitor/impl/logger/DataLoggerUtils;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 36
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/trace/f;->s()V

    .line 37
    new-instance v0, Lcom/ali/ha/fulltrace/event/ReceiverLowMemoryEvent;

    invoke-direct {v0}, Lcom/ali/ha/fulltrace/event/ReceiverLowMemoryEvent;-><init>()V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 38
    iput v1, v0, Lcom/ali/ha/fulltrace/event/ReceiverLowMemoryEvent;->level:F

    .line 39
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    return-void
.end method

.method public s()V
    .locals 1

    .line 20
    new-instance v0, Lcom/taobao/monitor/impl/trace/f$1;

    invoke-direct {v0, p0}, Lcom/taobao/monitor/impl/trace/f$1;-><init>(Lcom/taobao/monitor/impl/trace/f;)V

    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/trace/f;->a(Lcom/taobao/monitor/impl/trace/a$a;)V

    return-void
.end method
