.class public final Lcom/unicom/online/account/kernel/af;
.super Ljava/lang/Object;


# static fields
.field private static a:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/unicom/online/account/kernel/af;->a:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public static a()V
    .locals 0

    invoke-static {}, Lcom/unicom/online/account/kernel/aa;->a()Z

    return-void
.end method

.method public static b()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/unicom/online/account/kernel/aa;->a()Z

    const-string v0, ""

    return-object v0
.end method

.method public static c()V
    .locals 0

    return-void
.end method
