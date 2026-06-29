.class Lcom/taobao/monitor/adapter/a;
.super Ljava/lang/Object;
.source "DataHubProcedureGroupHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/adapter/a$a;
    }
.end annotation


# static fields
.field private static final a:Lcom/taobao/monitor/adapter/a$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    new-instance v0, Lcom/taobao/monitor/adapter/a$a;

    invoke-direct {v0}, Lcom/taobao/monitor/adapter/a$a;-><init>()V

    sput-object v0, Lcom/taobao/monitor/adapter/a;->a:Lcom/taobao/monitor/adapter/a$a;

    return-void
.end method

.method public static a()Lcom/taobao/monitor/procedure/IProcedure;
    .locals 2

    .line 21
    sget-object v0, Lcom/taobao/monitor/adapter/a;->a:Lcom/taobao/monitor/adapter/a$a;

    invoke-static {v0}, Lcom/taobao/monitor/adapter/a$a;->a(Lcom/taobao/monitor/adapter/a$a;)V

    .line 22
    sget-object v0, Lcom/taobao/monitor/adapter/a;->a:Lcom/taobao/monitor/adapter/a$a;

    sget-object v1, Lcom/taobao/monitor/procedure/ProcedureManagerProxy;->PROXY:Lcom/taobao/monitor/procedure/ProcedureManagerProxy;

    invoke-virtual {v1}, Lcom/taobao/monitor/procedure/ProcedureManagerProxy;->getLauncherProcedure()Lcom/taobao/monitor/procedure/IProcedure;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/taobao/monitor/adapter/a$a;->a(Lcom/taobao/monitor/adapter/a$a;Lcom/taobao/monitor/procedure/IProcedure;)V

    .line 23
    sget-object v0, Lcom/taobao/monitor/adapter/a;->a:Lcom/taobao/monitor/adapter/a$a;

    sget-object v1, Lcom/taobao/monitor/procedure/ProcedureManagerProxy;->PROXY:Lcom/taobao/monitor/procedure/ProcedureManagerProxy;

    invoke-virtual {v1}, Lcom/taobao/monitor/procedure/ProcedureManagerProxy;->getCurrentActivityProcedure()Lcom/taobao/monitor/procedure/IProcedure;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/taobao/monitor/adapter/a$a;->a(Lcom/taobao/monitor/adapter/a$a;Lcom/taobao/monitor/procedure/IProcedure;)V

    .line 24
    sget-object v0, Lcom/taobao/monitor/adapter/a;->a:Lcom/taobao/monitor/adapter/a$a;

    sget-object v1, Lcom/taobao/monitor/procedure/ProcedureManagerProxy;->PROXY:Lcom/taobao/monitor/procedure/ProcedureManagerProxy;

    invoke-virtual {v1}, Lcom/taobao/monitor/procedure/ProcedureManagerProxy;->getCurrentFragmentProcedure()Lcom/taobao/monitor/procedure/IProcedure;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/taobao/monitor/adapter/a$a;->a(Lcom/taobao/monitor/adapter/a$a;Lcom/taobao/monitor/procedure/IProcedure;)V

    .line 25
    sget-object v0, Lcom/taobao/monitor/adapter/a;->a:Lcom/taobao/monitor/adapter/a$a;

    return-object v0
.end method
