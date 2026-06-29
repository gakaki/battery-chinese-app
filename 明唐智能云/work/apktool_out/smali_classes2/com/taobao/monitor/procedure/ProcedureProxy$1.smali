.class Lcom/taobao/monitor/procedure/ProcedureProxy$1;
.super Ljava/lang/Object;
.source "ProcedureProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/procedure/ProcedureProxy;->begin()Lcom/taobao/monitor/procedure/IProcedure;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/taobao/monitor/procedure/ProcedureProxy;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/procedure/ProcedureProxy;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/taobao/monitor/procedure/ProcedureProxy$1;->this$0:Lcom/taobao/monitor/procedure/ProcedureProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/taobao/monitor/procedure/ProcedureProxy$1;->this$0:Lcom/taobao/monitor/procedure/ProcedureProxy;

    invoke-static {v0}, Lcom/taobao/monitor/procedure/ProcedureProxy;->access$000(Lcom/taobao/monitor/procedure/ProcedureProxy;)Lcom/taobao/monitor/procedure/ProcedureImpl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/procedure/ProcedureImpl;->begin()Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method
