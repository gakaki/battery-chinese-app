.class public Lcom/taobao/monitor/impl/processor/launcher/a;
.super Ljava/lang/Object;
.source "LauncherModelLifeCycle.java"

# interfaces
.implements Lcom/taobao/monitor/impl/processor/IProcessor$a;
.implements Lcom/taobao/monitor/impl/trace/c$a;


# instance fields
.field private a:Lcom/taobao/monitor/impl/processor/launcher/b;

.field private final c:Lcom/taobao/monitor/impl/processor/IProcessorFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/taobao/monitor/impl/processor/IProcessorFactory<",
            "Lcom/taobao/monitor/impl/processor/launcher/b;",
            ">;"
        }
    .end annotation
.end field

.field private count:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/a;->a:Lcom/taobao/monitor/impl/processor/launcher/b;

    const/4 v0, 0x0

    .line 15
    iput v0, p0, Lcom/taobao/monitor/impl/processor/launcher/a;->count:I

    .line 17
    new-instance v0, Lcom/taobao/monitor/impl/processor/launcher/c;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/processor/launcher/c;-><init>()V

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/a;->c:Lcom/taobao/monitor/impl/processor/IProcessorFactory;

    return-void
.end method


# virtual methods
.method public a(Landroid/app/Activity;J)V
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/a;->a:Lcom/taobao/monitor/impl/processor/launcher/b;

    if-eqz v0, :cond_0

    .line 37
    invoke-virtual {v0, p1, p2, p3}, Lcom/taobao/monitor/impl/processor/launcher/b;->a(Landroid/app/Activity;J)V

    :cond_0
    return-void
.end method

.method public a(Landroid/app/Activity;Landroid/os/Bundle;J)V
    .locals 1

    .line 21
    iget v0, p0, Lcom/taobao/monitor/impl/processor/launcher/a;->count:I

    if-nez v0, :cond_0

    .line 23
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/a;->c:Lcom/taobao/monitor/impl/processor/IProcessorFactory;

    invoke-interface {v0}, Lcom/taobao/monitor/impl/processor/IProcessorFactory;->createProcessor()Lcom/taobao/monitor/impl/processor/IProcessor;

    move-result-object v0

    check-cast v0, Lcom/taobao/monitor/impl/processor/launcher/b;

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/a;->a:Lcom/taobao/monitor/impl/processor/launcher/b;

    if-eqz v0, :cond_0

    .line 25
    invoke-virtual {v0, p0}, Lcom/taobao/monitor/impl/processor/launcher/b;->a(Lcom/taobao/monitor/impl/processor/IProcessor$a;)V

    .line 28
    :cond_0
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/a;->a:Lcom/taobao/monitor/impl/processor/launcher/b;

    if-eqz v0, :cond_1

    .line 29
    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/taobao/monitor/impl/processor/launcher/b;->a(Landroid/app/Activity;Landroid/os/Bundle;J)V

    .line 31
    :cond_1
    iget p1, p0, Lcom/taobao/monitor/impl/processor/launcher/a;->count:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/taobao/monitor/impl/processor/launcher/a;->count:I

    return-void
.end method

.method public a(Lcom/taobao/monitor/impl/processor/IProcessor;)V
    .locals 0

    return-void
.end method

.method public b(Landroid/app/Activity;J)V
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/a;->a:Lcom/taobao/monitor/impl/processor/launcher/b;

    if-eqz v0, :cond_0

    .line 44
    invoke-virtual {v0, p1, p2, p3}, Lcom/taobao/monitor/impl/processor/launcher/b;->b(Landroid/app/Activity;J)V

    :cond_0
    return-void
.end method

.method public b(Lcom/taobao/monitor/impl/processor/IProcessor;)V
    .locals 0

    const/4 p1, 0x0

    .line 78
    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/a;->a:Lcom/taobao/monitor/impl/processor/launcher/b;

    return-void
.end method

.method public c(Landroid/app/Activity;J)V
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/a;->a:Lcom/taobao/monitor/impl/processor/launcher/b;

    if-eqz v0, :cond_0

    .line 51
    invoke-virtual {v0, p1, p2, p3}, Lcom/taobao/monitor/impl/processor/launcher/b;->c(Landroid/app/Activity;J)V

    :cond_0
    return-void
.end method

.method public d(Landroid/app/Activity;J)V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/a;->a:Lcom/taobao/monitor/impl/processor/launcher/b;

    if-eqz v0, :cond_0

    .line 58
    invoke-virtual {v0, p1, p2, p3}, Lcom/taobao/monitor/impl/processor/launcher/b;->d(Landroid/app/Activity;J)V

    :cond_0
    return-void
.end method

.method public e(Landroid/app/Activity;J)V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/a;->a:Lcom/taobao/monitor/impl/processor/launcher/b;

    if-eqz v0, :cond_0

    .line 66
    invoke-virtual {v0, p1, p2, p3}, Lcom/taobao/monitor/impl/processor/launcher/b;->e(Landroid/app/Activity;J)V

    .line 68
    :cond_0
    iget p1, p0, Lcom/taobao/monitor/impl/processor/launcher/a;->count:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/taobao/monitor/impl/processor/launcher/a;->count:I

    return-void
.end method
