.class Lcom/taobao/monitor/impl/processor/a/a$a$11;
.super Ljava/lang/Object;
.source "WeexApmAdapterFactory.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/impl/processor/a/a$a;->addBizStage(Ljava/lang/String;Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/taobao/monitor/impl/processor/a/a$a;

.field final synthetic d:Ljava/util/Map;

.field final synthetic k:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/impl/processor/a/a$a;Ljava/lang/String;Ljava/util/Map;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/a/a$a$11;->a:Lcom/taobao/monitor/impl/processor/a/a$a;

    iput-object p2, p0, Lcom/taobao/monitor/impl/processor/a/a$a$11;->k:Ljava/lang/String;

    iput-object p3, p0, Lcom/taobao/monitor/impl/processor/a/a$a$11;->d:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 172
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/a$a$11;->a:Lcom/taobao/monitor/impl/processor/a/a$a;

    invoke-static {v0}, Lcom/taobao/monitor/impl/processor/a/a$a;->a(Lcom/taobao/monitor/impl/processor/a/a$a;)Lcom/taobao/monitor/performance/IWXApmAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/a/a$a$11;->k:Ljava/lang/String;

    iget-object v2, p0, Lcom/taobao/monitor/impl/processor/a/a$a$11;->d:Ljava/util/Map;

    invoke-interface {v0, v1, v2}, Lcom/taobao/monitor/performance/IWXApmAdapter;->addBizStage(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method
