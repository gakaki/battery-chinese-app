.class Lcom/taobao/monitor/impl/data/c/c;
.super Ljava/lang/Object;
.source "GCSignalSender.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/impl/data/c/c$a;
    }
.end annotation


# static fields
.field private static a:Lcom/taobao/monitor/impl/data/c/c$a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 14
    new-instance v0, Lcom/taobao/monitor/impl/data/c/c$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/taobao/monitor/impl/data/c/c$a;-><init>(Lcom/taobao/monitor/impl/data/c/c$1;)V

    sput-object v0, Lcom/taobao/monitor/impl/data/c/c;->a:Lcom/taobao/monitor/impl/data/c/c$a;

    return-void
.end method

.method static synthetic a()Lcom/taobao/monitor/impl/data/c/c$a;
    .locals 1

    .line 13
    sget-object v0, Lcom/taobao/monitor/impl/data/c/c;->a:Lcom/taobao/monitor/impl/data/c/c$a;

    return-object v0
.end method

.method static k()V
    .locals 2

    .line 17
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/common/Global;->handler()Landroid/os/Handler;

    move-result-object v0

    sget-object v1, Lcom/taobao/monitor/impl/data/c/c;->a:Lcom/taobao/monitor/impl/data/c/c$a;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
