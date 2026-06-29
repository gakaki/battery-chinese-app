.class Lcom/taobao/monitor/impl/processor/launcher/c;
.super Ljava/lang/Object;
.source "LauncherProcessorFactory.java"

# interfaces
.implements Lcom/taobao/monitor/impl/processor/IProcessorFactory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/taobao/monitor/impl/processor/IProcessorFactory<",
        "Lcom/taobao/monitor/impl/processor/launcher/b;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Lcom/taobao/monitor/impl/processor/launcher/b;
    .locals 1

    .line 9
    sget-boolean v0, Lcom/taobao/monitor/impl/common/DynamicConstants;->needLauncher:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/taobao/monitor/impl/processor/launcher/b;

    invoke-direct {v0}, Lcom/taobao/monitor/impl/processor/launcher/b;-><init>()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public synthetic createProcessor()Lcom/taobao/monitor/impl/processor/IProcessor;
    .locals 1

    .line 6
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/processor/launcher/c;->a()Lcom/taobao/monitor/impl/processor/launcher/b;

    move-result-object v0

    return-object v0
.end method
