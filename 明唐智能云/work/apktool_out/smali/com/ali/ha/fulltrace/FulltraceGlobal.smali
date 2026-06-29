.class public Lcom/ali/ha/fulltrace/FulltraceGlobal;
.super Ljava/lang/Object;
.source "FulltraceGlobal.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/ha/fulltrace/FulltraceGlobal$Holder;
    }
.end annotation


# instance fields
.field private final dumpHandler:Landroid/os/Handler;

.field private final uploadHandler:Landroid/os/Handler;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "APM-FulltraceDump"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 14
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 15
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/ali/ha/fulltrace/FulltraceGlobal;->dumpHandler:Landroid/os/Handler;

    .line 17
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "APM-FulltraceUpload"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 18
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 19
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/ali/ha/fulltrace/FulltraceGlobal;->uploadHandler:Landroid/os/Handler;

    return-void
.end method

.method synthetic constructor <init>(Lcom/ali/ha/fulltrace/FulltraceGlobal$1;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Lcom/ali/ha/fulltrace/FulltraceGlobal;-><init>()V

    return-void
.end method

.method public static instance()Lcom/ali/ha/fulltrace/FulltraceGlobal;
    .locals 1

    .line 23
    sget-object v0, Lcom/ali/ha/fulltrace/FulltraceGlobal$Holder;->INSTANCE:Lcom/ali/ha/fulltrace/FulltraceGlobal;

    return-object v0
.end method


# virtual methods
.method public dumpHandler()Landroid/os/Handler;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/ali/ha/fulltrace/FulltraceGlobal;->dumpHandler:Landroid/os/Handler;

    return-object v0
.end method

.method public uploadHandler()Landroid/os/Handler;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/ali/ha/fulltrace/FulltraceGlobal;->uploadHandler:Landroid/os/Handler;

    return-object v0
.end method
