.class public Lcom/taobao/monitor/impl/processor/pageload/e;
.super Ljava/lang/Object;
.source "PageModelLifecycle.java"

# interfaces
.implements Lcom/taobao/monitor/impl/trace/c$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/impl/processor/pageload/e$b;,
        Lcom/taobao/monitor/impl/processor/pageload/e$a;
    }
.end annotation


# instance fields
.field private a:Landroid/app/Activity;

.field private a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/app/Activity;",
            "Lcom/taobao/monitor/impl/processor/pageload/e$b;",
            ">;"
        }
    .end annotation
.end field

.field private final d:Lcom/taobao/monitor/impl/processor/IProcessorFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/taobao/monitor/impl/processor/IProcessorFactory<",
            "Lcom/taobao/monitor/impl/processor/pageload/c;",
            ">;"
        }
    .end annotation
.end field

.field private final e:Lcom/taobao/monitor/impl/processor/IProcessorFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/taobao/monitor/impl/processor/IProcessorFactory<",
            "Lcom/taobao/monitor/impl/processor/pageload/a;",
            ">;"
        }
    .end annotation
.end field

.field private map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/app/Activity;",
            "Lcom/taobao/monitor/impl/processor/pageload/e$a;",
            ">;"
        }
    .end annotation
.end field

.field private v:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->map:Ljava/util/Map;

    .line 16
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->a:Ljava/util/Map;

    const/4 v0, 0x0

    .line 18
    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->a:Landroid/app/Activity;

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->v:I

    .line 22
    new-instance v0, Lcom/taobao/monitor/impl/processor/pageload/d;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/processor/pageload/d;-><init>()V

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->d:Lcom/taobao/monitor/impl/processor/IProcessorFactory;

    .line 24
    new-instance v0, Lcom/taobao/monitor/impl/processor/pageload/b;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/processor/pageload/b;-><init>()V

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->e:Lcom/taobao/monitor/impl/processor/IProcessorFactory;

    return-void
.end method


# virtual methods
.method public a(Landroid/app/Activity;J)V
    .locals 1

    .line 38
    iget v0, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->v:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->v:I

    .line 40
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/monitor/impl/processor/pageload/e$a;

    if-eqz v0, :cond_0

    .line 42
    invoke-interface {v0, p1, p2, p3}, Lcom/taobao/monitor/impl/processor/pageload/e$a;->a(Landroid/app/Activity;J)V

    .line 46
    :cond_0
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->a:Landroid/app/Activity;

    if-eq p2, p1, :cond_1

    .line 47
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->e:Lcom/taobao/monitor/impl/processor/IProcessorFactory;

    invoke-interface {p2}, Lcom/taobao/monitor/impl/processor/IProcessorFactory;->createProcessor()Lcom/taobao/monitor/impl/processor/IProcessor;

    move-result-object p2

    check-cast p2, Lcom/taobao/monitor/impl/processor/pageload/e$b;

    if-eqz p2, :cond_1

    .line 49
    invoke-interface {p2, p1}, Lcom/taobao/monitor/impl/processor/pageload/e$b;->onActivityStarted(Landroid/app/Activity;)V

    .line 50
    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->a:Ljava/util/Map;

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    :cond_1
    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->a:Landroid/app/Activity;

    return-void
.end method

.method public a(Landroid/app/Activity;Landroid/os/Bundle;J)V
    .locals 2

    .line 28
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->d:Lcom/taobao/monitor/impl/processor/IProcessorFactory;

    invoke-interface {v0}, Lcom/taobao/monitor/impl/processor/IProcessorFactory;->createProcessor()Lcom/taobao/monitor/impl/processor/IProcessor;

    move-result-object v0

    check-cast v0, Lcom/taobao/monitor/impl/processor/pageload/c;

    if-eqz v0, :cond_0

    .line 30
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->map:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/taobao/monitor/impl/processor/pageload/c;->a(Landroid/app/Activity;Landroid/os/Bundle;J)V

    .line 33
    :cond_0
    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->a:Landroid/app/Activity;

    return-void
.end method

.method public b(Landroid/app/Activity;J)V
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/monitor/impl/processor/pageload/e$a;

    if-eqz v0, :cond_0

    .line 60
    invoke-interface {v0, p1, p2, p3}, Lcom/taobao/monitor/impl/processor/pageload/e$a;->b(Landroid/app/Activity;J)V

    :cond_0
    return-void
.end method

.method public c(Landroid/app/Activity;J)V
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/monitor/impl/processor/pageload/e$a;

    if-eqz v0, :cond_0

    .line 68
    invoke-interface {v0, p1, p2, p3}, Lcom/taobao/monitor/impl/processor/pageload/e$a;->c(Landroid/app/Activity;J)V

    :cond_0
    return-void
.end method

.method public d(Landroid/app/Activity;J)V
    .locals 1

    .line 74
    iget v0, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->v:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->v:I

    .line 75
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/monitor/impl/processor/pageload/e$a;

    if-eqz v0, :cond_0

    .line 77
    invoke-interface {v0, p1, p2, p3}, Lcom/taobao/monitor/impl/processor/pageload/e$a;->d(Landroid/app/Activity;J)V

    .line 80
    :cond_0
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->a:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/taobao/monitor/impl/processor/pageload/e$b;

    if-eqz p2, :cond_1

    .line 82
    invoke-interface {p2, p1}, Lcom/taobao/monitor/impl/processor/pageload/e$b;->onActivityStopped(Landroid/app/Activity;)V

    .line 83
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->a:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    :cond_1
    iget p1, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->v:I

    if-nez p1, :cond_2

    const/4 p1, 0x0

    .line 87
    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->a:Landroid/app/Activity;

    :cond_2
    return-void
.end method

.method public e(Landroid/app/Activity;J)V
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->map:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/monitor/impl/processor/pageload/e$a;

    if-eqz v0, :cond_0

    .line 95
    invoke-interface {v0, p1, p2, p3}, Lcom/taobao/monitor/impl/processor/pageload/e$a;->e(Landroid/app/Activity;J)V

    .line 98
    :cond_0
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->map:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->a:Landroid/app/Activity;

    if-ne p1, p2, :cond_1

    const/4 p1, 0x0

    .line 100
    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/pageload/e;->a:Landroid/app/Activity;

    :cond_1
    return-void
.end method
