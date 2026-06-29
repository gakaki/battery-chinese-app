.class Lcom/taobao/monitor/impl/processor/a/a$a$1;
.super Ljava/lang/Object;
.source "WeexApmAdapterFactory.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/impl/processor/a/a$a;->onStart(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/taobao/monitor/impl/processor/a/a$a;

.field final synthetic h:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/impl/processor/a/a$a;Ljava/lang/String;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/a/a$a$1;->a:Lcom/taobao/monitor/impl/processor/a/a$a;

    iput-object p2, p0, Lcom/taobao/monitor/impl/processor/a/a$a$1;->h:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 92
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/a$a$1;->a:Lcom/taobao/monitor/impl/processor/a/a$a;

    invoke-static {v0}, Lcom/taobao/monitor/impl/processor/a/a$a;->a(Lcom/taobao/monitor/impl/processor/a/a$a;)Lcom/taobao/monitor/performance/IWXApmAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/a/a$a$1;->h:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/taobao/monitor/performance/IWXApmAdapter;->onStart(Ljava/lang/String;)V

    return-void
.end method
