.class public Lcom/taobao/monitor/a/a;
.super Ljava/lang/Object;
.source "ThreadUtils.java"


# static fields
.field private static a:Ljava/util/concurrent/Executor;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x3

    .line 11
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/taobao/monitor/a/a;->a:Ljava/util/concurrent/Executor;

    return-void
.end method

.method public static start(Ljava/lang/Runnable;)V
    .locals 1

    .line 14
    sget-object v0, Lcom/taobao/monitor/a/a;->a:Ljava/util/concurrent/Executor;

    invoke-interface {v0, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
