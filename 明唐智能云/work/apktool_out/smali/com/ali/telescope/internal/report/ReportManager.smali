.class public Lcom/ali/telescope/internal/report/ReportManager;
.super Ljava/lang/Object;
.source "ReportManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/internal/report/ReportManager$SingleInstanceHolder;
    }
.end annotation


# static fields
.field public static final LOG_PATH:Ljava/lang/String; = "log"

.field public static final TAG:Ljava/lang/String; = "ReportManager"

.field private static volatile initState:B = -0x1t

.field public static session:J


# instance fields
.field private volatile isInited:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    :try_start_0
    const-string v0, "superlog"

    .line 163
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 165
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x1

    .line 166
    sput-byte v0, Lcom/ali/telescope/internal/report/ReportManager;->initState:B

    :goto_0
    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcom/ali/telescope/internal/report/ReportManager;->isInited:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/ali/telescope/internal/report/ReportManager$1;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/ali/telescope/internal/report/ReportManager;-><init>()V

    return-void
.end method

.method static synthetic access$200(Lcom/ali/telescope/internal/report/ReportManager;SJLjava/lang/String;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ali/telescope/internal/report/ReportManager;->appendStringBody(SJLjava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/ali/telescope/internal/report/ReportManager;SJ[B)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ali/telescope/internal/report/ReportManager;->appendBytesBody(SJ[B)V

    return-void
.end method

.method static synthetic access$400(Lcom/ali/telescope/internal/report/ReportManager;SJ)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2, p3}, Lcom/ali/telescope/internal/report/ReportManager;->appendNoBody(SJ)V

    return-void
.end method

.method static synthetic access$500()B
    .locals 1

    .line 26
    sget-byte v0, Lcom/ali/telescope/internal/report/ReportManager;->initState:B

    return v0
.end method

.method static synthetic access$502(B)B
    .locals 0

    .line 26
    sput-byte p0, Lcom/ali/telescope/internal/report/ReportManager;->initState:B

    return p0
.end method

.method static synthetic access$600(Lcom/ali/telescope/internal/report/ReportManager;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;)Z
    .locals 0

    .line 26
    invoke-direct/range {p0 .. p5}, Lcom/ali/telescope/internal/report/ReportManager;->init(Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;)Z

    move-result p0

    return p0
.end method

.method private native appendBytesBody(SJ[B)V
.end method

.method private native appendNoBody(SJ)V
.end method

.method private native appendStringBody(SJLjava/lang/String;)V
.end method

.method public static final getInstance()Lcom/ali/telescope/internal/report/ReportManager;
    .locals 1

    .line 43
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager$SingleInstanceHolder;->access$000()Lcom/ali/telescope/internal/report/ReportManager;

    move-result-object v0

    return-object v0
.end method

.method public static getPathCachPrefix(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 145
    invoke-static {p0}, Lcom/ali/telescope/util/e;->getProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3a

    const/16 v2, 0x2e

    .line 146
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 147
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p0, ""

    return-object p0

    .line 148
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

    invoke-static {p0, v0}, Lcom/ali/telescope/util/c;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getPathPrefix(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 138
    invoke-static {p0}, Lcom/ali/telescope/util/e;->getProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3a

    const/16 v2, 0x2e

    .line 139
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 140
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p0, ""

    return-object p0

    .line 141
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

    invoke-static {p0, v0}, Lcom/ali/telescope/util/c;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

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
    .locals 2

    .line 91
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Lcom/ali/telescope/internal/b/a;->b()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 92
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 94
    :cond_0
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->b()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method private native trim(Ljava/lang/String;Ljava/lang/String;)V
.end method


# virtual methods
.method public append(Lcom/ali/telescope/base/report/IReportBean;)V
    .locals 2

    .line 51
    sget-byte v0, Lcom/ali/telescope/internal/report/ReportManager;->initState:B

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string p1, "ReportManager"

    const-string v0, "Appending, but so was loaded failed!"

    .line 52
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 56
    :cond_0
    new-instance v0, Lcom/ali/telescope/internal/report/ReportManager$1;

    invoke-direct {v0, p0, p1}, Lcom/ali/telescope/internal/report/ReportManager$1;-><init>(Lcom/ali/telescope/internal/report/ReportManager;Lcom/ali/telescope/base/report/IReportBean;)V

    .line 87
    invoke-direct {p0, v0}, Lcom/ali/telescope/internal/report/ReportManager;->runInReportThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public initSuperLog(Landroid/app/Application;Ljava/util/HashMap;Ljava/util/HashMap;)V
    .locals 1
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

    .line 101
    iget-boolean v0, p0, Lcom/ali/telescope/internal/report/ReportManager;->isInited:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 102
    iput-boolean v0, p0, Lcom/ali/telescope/internal/report/ReportManager;->isInited:Z

    .line 104
    new-instance v0, Lcom/ali/telescope/internal/report/ReportManager$2;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/ali/telescope/internal/report/ReportManager$2;-><init>(Lcom/ali/telescope/internal/report/ReportManager;Landroid/app/Application;Ljava/util/HashMap;Ljava/util/HashMap;)V

    invoke-direct {p0, v0}, Lcom/ali/telescope/internal/report/ReportManager;->runInReportThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public trimHotdataBeforeUpload(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 127
    sget-byte v0, Lcom/ali/telescope/internal/report/ReportManager;->initState:B

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string p1, "ReportManager"

    const-string p2, "Triming, but so was loaded failed!"

    .line 128
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 132
    :cond_0
    invoke-static {p1}, Lcom/ali/telescope/util/h;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p2}, Lcom/ali/telescope/util/h;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 133
    invoke-direct {p0, p1, p2}, Lcom/ali/telescope/internal/report/ReportManager;->trim(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method
