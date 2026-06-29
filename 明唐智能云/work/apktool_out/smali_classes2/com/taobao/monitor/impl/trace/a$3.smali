.class Lcom/taobao/monitor/impl/trace/a$3;
.super Ljava/lang/Object;
.source "AbsDispatcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/impl/trace/a;->a(Lcom/taobao/monitor/impl/trace/a$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/taobao/monitor/impl/trace/a$a;

.field final synthetic a:Lcom/taobao/monitor/impl/trace/a;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/impl/trace/a;Lcom/taobao/monitor/impl/trace/a$a;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/taobao/monitor/impl/trace/a$3;->a:Lcom/taobao/monitor/impl/trace/a;

    iput-object p2, p0, Lcom/taobao/monitor/impl/trace/a$3;->a:Lcom/taobao/monitor/impl/trace/a$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 87
    iget-object v0, p0, Lcom/taobao/monitor/impl/trace/a$3;->a:Lcom/taobao/monitor/impl/trace/a;

    invoke-static {v0}, Lcom/taobao/monitor/impl/trace/a;->a(Lcom/taobao/monitor/impl/trace/a;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 88
    iget-object v2, p0, Lcom/taobao/monitor/impl/trace/a$3;->a:Lcom/taobao/monitor/impl/trace/a$a;

    invoke-interface {v2, v1}, Lcom/taobao/monitor/impl/trace/a$a;->c(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method
