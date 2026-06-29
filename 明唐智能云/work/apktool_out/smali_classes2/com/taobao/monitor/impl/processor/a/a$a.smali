.class Lcom/taobao/monitor/impl/processor/a/a$a;
.super Ljava/lang/Object;
.source "WeexApmAdapterFactory.java"

# interfaces
.implements Lcom/taobao/monitor/performance/IWXApmAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/monitor/impl/processor/a/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private final b:Lcom/taobao/monitor/performance/IWXApmAdapter;


# direct methods
.method private constructor <init>(Lcom/taobao/monitor/performance/IWXApmAdapter;)V
    .locals 0

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/a/a$a;->b:Lcom/taobao/monitor/performance/IWXApmAdapter;

    return-void
.end method

.method synthetic constructor <init>(Lcom/taobao/monitor/performance/IWXApmAdapter;Lcom/taobao/monitor/impl/processor/a/a$1;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1}, Lcom/taobao/monitor/impl/processor/a/a$a;-><init>(Lcom/taobao/monitor/performance/IWXApmAdapter;)V

    return-void
.end method

.method static synthetic a(Lcom/taobao/monitor/impl/processor/a/a$a;)Lcom/taobao/monitor/performance/IWXApmAdapter;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/taobao/monitor/impl/processor/a/a$a;->b:Lcom/taobao/monitor/performance/IWXApmAdapter;

    return-object p0
.end method

.method private c(Ljava/lang/Runnable;)V
    .locals 1

    .line 198
    invoke-static {}, Lcom/taobao/monitor/impl/common/Global;->instance()Lcom/taobao/monitor/impl/common/Global;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/monitor/impl/common/Global;->handler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public addBiz(Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 149
    new-instance v0, Lcom/taobao/monitor/impl/processor/a/a$a$9;

    invoke-direct {v0, p0, p1, p2}, Lcom/taobao/monitor/impl/processor/a/a$a$9;-><init>(Lcom/taobao/monitor/impl/processor/a/a$a;Ljava/lang/String;Ljava/util/Map;)V

    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/processor/a/a$a;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method public addBizAbTest(Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 159
    new-instance v0, Lcom/taobao/monitor/impl/processor/a/a$a$10;

    invoke-direct {v0, p0, p1, p2}, Lcom/taobao/monitor/impl/processor/a/a$a$10;-><init>(Lcom/taobao/monitor/impl/processor/a/a$a;Ljava/lang/String;Ljava/util/Map;)V

    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/processor/a/a$a;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method public addBizStage(Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 169
    new-instance v0, Lcom/taobao/monitor/impl/processor/a/a$a$11;

    invoke-direct {v0, p0, p1, p2}, Lcom/taobao/monitor/impl/processor/a/a$a$11;-><init>(Lcom/taobao/monitor/impl/processor/a/a$a;Ljava/lang/String;Ljava/util/Map;)V

    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/processor/a/a$a;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method public addProperty(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 129
    new-instance v0, Lcom/taobao/monitor/impl/processor/a/a$a$7;

    invoke-direct {v0, p0, p1, p2}, Lcom/taobao/monitor/impl/processor/a/a$a$7;-><init>(Lcom/taobao/monitor/impl/processor/a/a$a;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/processor/a/a$a;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method public addStatistic(Ljava/lang/String;D)V
    .locals 1

    .line 139
    new-instance v0, Lcom/taobao/monitor/impl/processor/a/a$a$8;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/taobao/monitor/impl/processor/a/a$a$8;-><init>(Lcom/taobao/monitor/impl/processor/a/a$a;Ljava/lang/String;D)V

    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/processor/a/a$a;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onEnd()V
    .locals 1

    .line 99
    new-instance v0, Lcom/taobao/monitor/impl/processor/a/a$a$4;

    invoke-direct {v0, p0}, Lcom/taobao/monitor/impl/processor/a/a$a$4;-><init>(Lcom/taobao/monitor/impl/processor/a/a$a;)V

    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/processor/a/a$a;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onEvent(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 109
    new-instance v0, Lcom/taobao/monitor/impl/processor/a/a$a$5;

    invoke-direct {v0, p0, p1, p2}, Lcom/taobao/monitor/impl/processor/a/a$a$5;-><init>(Lcom/taobao/monitor/impl/processor/a/a$a;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/processor/a/a$a;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onStage(Ljava/lang/String;J)V
    .locals 1

    .line 119
    new-instance v0, Lcom/taobao/monitor/impl/processor/a/a$a$6;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/taobao/monitor/impl/processor/a/a$a$6;-><init>(Lcom/taobao/monitor/impl/processor/a/a$a;Ljava/lang/String;J)V

    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/processor/a/a$a;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onStart()V
    .locals 1

    .line 179
    new-instance v0, Lcom/taobao/monitor/impl/processor/a/a$a$2;

    invoke-direct {v0, p0}, Lcom/taobao/monitor/impl/processor/a/a$a$2;-><init>(Lcom/taobao/monitor/impl/processor/a/a$a;)V

    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/processor/a/a$a;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onStart(Ljava/lang/String;)V
    .locals 1

    .line 89
    new-instance v0, Lcom/taobao/monitor/impl/processor/a/a$a$1;

    invoke-direct {v0, p0, p1}, Lcom/taobao/monitor/impl/processor/a/a$a$1;-><init>(Lcom/taobao/monitor/impl/processor/a/a$a;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/processor/a/a$a;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onStop()V
    .locals 1

    .line 189
    new-instance v0, Lcom/taobao/monitor/impl/processor/a/a$a$3;

    invoke-direct {v0, p0}, Lcom/taobao/monitor/impl/processor/a/a$a$3;-><init>(Lcom/taobao/monitor/impl/processor/a/a$a;)V

    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/processor/a/a$a;->c(Ljava/lang/Runnable;)V

    return-void
.end method
