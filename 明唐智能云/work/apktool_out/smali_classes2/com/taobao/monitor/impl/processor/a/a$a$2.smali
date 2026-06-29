.class Lcom/taobao/monitor/impl/processor/a/a$a$2;
.super Ljava/lang/Object;
.source "WeexApmAdapterFactory.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/monitor/impl/processor/a/a$a;->onStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/taobao/monitor/impl/processor/a/a$a;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/impl/processor/a/a$a;)V
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/a/a$a$2;->a:Lcom/taobao/monitor/impl/processor/a/a$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/a/a$a$2;->a:Lcom/taobao/monitor/impl/processor/a/a$a;

    invoke-static {v0}, Lcom/taobao/monitor/impl/processor/a/a$a;->a(Lcom/taobao/monitor/impl/processor/a/a$a;)Lcom/taobao/monitor/performance/IWXApmAdapter;

    move-result-object v0

    invoke-interface {v0}, Lcom/taobao/monitor/performance/IWXApmAdapter;->onStart()V

    return-void
.end method
