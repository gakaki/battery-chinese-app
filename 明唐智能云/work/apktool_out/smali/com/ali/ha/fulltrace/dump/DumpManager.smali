.class public Lcom/ali/ha/fulltrace/dump/DumpManager;
.super Ljava/lang/Object;
.source "DumpManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/ha/fulltrace/dump/DumpManager$SingleInstanceHolder;
    }
.end annotation


# static fields
.field public static final LOG_PATH:Ljava/lang/String; = "log"

.field public static final TAG:Ljava/lang/String; = "FULLTRACE"

.field private static volatile initState:B = -0x1t

.field public static session:J


# instance fields
.field private volatile isInited:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    :try_start_0
    const-string v0, "fulltrace"

    .line 143
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 145
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x1

    .line 146
    sput-byte v0, Lcom/ali/ha/fulltrace/dump/DumpManager;->initState:B

    :goto_0
    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lcom/ali/ha/fulltrace/dump/DumpManager;->isInited:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/ali/ha/fulltrace/dump/DumpManager$1;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/ali/ha/fulltrace/dump/DumpManager;-><init>()V

    return-void
.end method

.method static synthetic access$200(Lcom/ali/ha/fulltrace/dump/DumpManager;SJ[B)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ali/ha/fulltrace/dump/DumpManager;->appendBytesBody(SJ[B)V

    return-void
.end method

.method static synthetic access$300(Lcom/ali/ha/fulltrace/dump/DumpManager;SJ)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2, p3}, Lcom/ali/ha/fulltrace/dump/DumpManager;->appendNoBody(SJ)V

    return-void
.end method

.method private native appendBytesBody(SJ[B)V
.end method

.method private native appendNoBody(SJ)V
.end method

.method public static final getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;
    .locals 1

    .line 38
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager$SingleInstanceHolder;->access$000()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object v0

    return-object v0
.end method

.method public static getPathCachPrefix(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 125
    sget-object v0, Lcom/ali/ha/fulltrace/FTHeader;->processName:Ljava/lang/String;

    const/16 v1, 0x3a

    const/16 v2, 0x2e

    .line 126
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 127
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p0, ""

    return-object p0

    .line 128
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "log"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/ali/ha/fulltrace/FileUtils;->getFulltraceDataPath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getPathPrefix(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 118
    sget-object v0, Lcom/ali/ha/fulltrace/FTHeader;->processName:Ljava/lang/String;

    const/16 v1, 0x3a

    const/16 v2, 0x2e

    .line 119
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 120
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p0, ""

    return-object p0

    .line 121
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "log"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/ali/ha/fulltrace/FileUtils;->getFulltraceCachePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private native init(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation
.end method

.method private runInReportThread(Ljava/lang/Runnable;)V
    .locals 1

    .line 80
    invoke-static {}, Lcom/ali/ha/fulltrace/FulltraceGlobal;->instance()Lcom/ali/ha/fulltrace/FulltraceGlobal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ali/ha/fulltrace/FulltraceGlobal;->dumpHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private native trim(Ljava/lang/String;Ljava/lang/String;)V
.end method


# virtual methods
.method public append(Lcom/ali/ha/fulltrace/IReportEvent;)V
    .locals 2

    .line 46
    sget-byte v0, Lcom/ali/ha/fulltrace/dump/DumpManager;->initState:B

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    new-array p1, v1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "Appending, but so was loaded failed!"

    aput-object v1, p1, v0

    const-string v0, "FULLTRACE"

    .line 47
    invoke-static {v0, p1}, Lcom/ali/ha/fulltrace/logger/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 51
    :cond_0
    new-instance v0, Lcom/ali/ha/fulltrace/dump/DumpManager$1;

    invoke-direct {v0, p0, p1}, Lcom/ali/ha/fulltrace/dump/DumpManager$1;-><init>(Lcom/ali/ha/fulltrace/dump/DumpManager;Lcom/ali/ha/fulltrace/IReportEvent;)V

    .line 76
    invoke-direct {p0, v0}, Lcom/ali/ha/fulltrace/dump/DumpManager;->runInReportThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public initTraceLog(Landroid/app/Application;Ljava/util/HashMap;Ljava/util/HashMap;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Application;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 86
    iget-boolean v0, p0, Lcom/ali/ha/fulltrace/dump/DumpManager;->isInited:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 87
    iput-boolean v0, p0, Lcom/ali/ha/fulltrace/dump/DumpManager;->isInited:Z

    .line 89
    sget-byte v1, Lcom/ali/ha/fulltrace/dump/DumpManager;->initState:B

    if-ne v1, v0, :cond_1

    const-string p1, "FULLTRACE"

    const-string p2, "initing, but so was loaded failed!"

    .line 90
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 94
    :cond_1
    invoke-static {}, Lcom/ali/ha/fulltrace/ProtocolConstants;->getTypeDescriptor()Ljava/util/HashMap;

    move-result-object v5

    .line 96
    invoke-static {p1}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getPathPrefix(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 97
    invoke-static {p1}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getPathCachPrefix(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 98
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sput-wide v1, Lcom/ali/ha/fulltrace/dump/DumpManager;->session:J

    .line 99
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Lcom/ali/ha/fulltrace/dump/DumpManager;->session:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Lcom/ali/ha/fulltrace/dump/DumpManager;->session:J

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v0, p0

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/ali/ha/fulltrace/dump/DumpManager;->init(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    .line 100
    sput-byte p1, Lcom/ali/ha/fulltrace/dump/DumpManager;->initState:B

    goto :goto_0

    :cond_2
    const/4 p1, 0x2

    .line 102
    sput-byte p1, Lcom/ali/ha/fulltrace/dump/DumpManager;->initState:B

    :goto_0
    return-void
.end method

.method public trimHotdataBeforeUpload(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 107
    sget-byte v0, Lcom/ali/ha/fulltrace/dump/DumpManager;->initState:B

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string p1, "FULLTRACE"

    const-string p2, "Triming, but so was loaded failed!"

    .line 108
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 112
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 113
    invoke-direct {p0, p1, p2}, Lcom/ali/ha/fulltrace/dump/DumpManager;->trim(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method
