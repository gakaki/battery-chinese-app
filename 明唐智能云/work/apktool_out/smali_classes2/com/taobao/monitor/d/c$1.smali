.class Lcom/taobao/monitor/d/c$1;
.super Ljava/lang/Object;
.source "ProcedureLifecycleImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/d/c;->end(Lcom/taobao/monitor/procedure/Value;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/taobao/monitor/d/c;

.field final synthetic a:Lcom/taobao/monitor/procedure/Value;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/d/c;Lcom/taobao/monitor/procedure/Value;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/taobao/monitor/d/c$1;->a:Lcom/taobao/monitor/d/c;

    iput-object p2, p0, Lcom/taobao/monitor/d/c$1;->a:Lcom/taobao/monitor/procedure/Value;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 46
    iget-object v0, p0, Lcom/taobao/monitor/d/c$1;->a:Lcom/taobao/monitor/d/c;

    iget-object v1, p0, Lcom/taobao/monitor/d/c$1;->a:Lcom/taobao/monitor/procedure/Value;

    invoke-static {v0, v1}, Lcom/taobao/monitor/d/c;->a(Lcom/taobao/monitor/d/c;Lcom/taobao/monitor/procedure/Value;)V

    return-void
.end method
