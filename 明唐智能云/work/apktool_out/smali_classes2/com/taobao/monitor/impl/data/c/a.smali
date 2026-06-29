.class public Lcom/taobao/monitor/impl/data/c/a;
.super Ljava/lang/Object;
.source "GCCollector.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 2

    .line 12
    new-instance v0, Lcom/taobao/monitor/impl/data/c/d;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/data/c/d;-><init>()V

    const-string v1, "APPLICATION_GC_DISPATCHER"

    .line 13
    invoke-static {v1}, Lcom/taobao/monitor/impl/trace/g;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v1

    .line 14
    invoke-interface {v1, v0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 15
    invoke-virtual {v0}, Lcom/taobao/monitor/impl/data/c/d;->open()V

    return-void
.end method
