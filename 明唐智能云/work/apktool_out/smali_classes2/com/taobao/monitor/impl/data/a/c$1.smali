.class Lcom/taobao/monitor/impl/data/a/c$1;
.super Ljava/lang/Object;
.source "BackgroundForegroundEventImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/monitor/impl/data/a/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/taobao/monitor/impl/data/a/c;


# direct methods
.method constructor <init>(Lcom/taobao/monitor/impl/data/a/c;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/taobao/monitor/impl/data/a/c$1;->b:Lcom/taobao/monitor/impl/data/a/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 35
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/c$1;->b:Lcom/taobao/monitor/impl/data/a/c;

    invoke-static {v0}, Lcom/taobao/monitor/impl/data/a/c;->a(Lcom/taobao/monitor/impl/data/a/c;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 36
    iget-object v0, p0, Lcom/taobao/monitor/impl/data/a/c$1;->b:Lcom/taobao/monitor/impl/data/a/c;

    invoke-static {v0}, Lcom/taobao/monitor/impl/data/a/c;->a(Lcom/taobao/monitor/impl/data/a/c;)Lcom/taobao/application/common/data/d;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/taobao/application/common/data/d;->d(Z)V

    :cond_0
    return-void
.end method
