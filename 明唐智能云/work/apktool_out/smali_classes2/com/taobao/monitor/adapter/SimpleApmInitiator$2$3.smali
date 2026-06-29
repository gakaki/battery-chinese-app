.class Lcom/taobao/monitor/adapter/SimpleApmInitiator$2$3;
.super Ljava/lang/Object;
.source "SimpleApmInitiator.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/adapter/SimpleApmInitiator$2;->onStage(Ljava/lang/String;Ljava/lang/String;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic a:Lcom/taobao/monitor/adapter/SimpleApmInitiator$2;

.field final synthetic a:Ljava/lang/String;

.field final synthetic val$bizID:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/adapter/SimpleApmInitiator$2;Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lcom/taobao/monitor/adapter/SimpleApmInitiator$2$3;->a:Lcom/taobao/monitor/adapter/SimpleApmInitiator$2;

    iput-object p2, p0, Lcom/taobao/monitor/adapter/SimpleApmInitiator$2$3;->a:Ljava/lang/String;

    iput-wide p3, p0, Lcom/taobao/monitor/adapter/SimpleApmInitiator$2$3;->a:J

    iput-object p5, p0, Lcom/taobao/monitor/adapter/SimpleApmInitiator$2$3;->val$bizID:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 140
    invoke-static {}, Lcom/taobao/monitor/adapter/a;->a()Lcom/taobao/monitor/procedure/IProcedure;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 142
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 143
    iget-object v2, p0, Lcom/taobao/monitor/adapter/SimpleApmInitiator$2$3;->a:Ljava/lang/String;

    iget-wide v3, p0, Lcom/taobao/monitor/adapter/SimpleApmInitiator$2$3;->a:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    iget-object v2, p0, Lcom/taobao/monitor/adapter/SimpleApmInitiator$2$3;->val$bizID:Ljava/lang/String;

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addBizStage(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    :cond_0
    return-void
.end method
