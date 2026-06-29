.class public final Lcom/efs/sdk/base/core/c/f;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/efs/sdk/base/core/c/f$a;
    }
.end annotation


# static fields
.field static b:Ljava/nio/channels/FileLock;


# instance fields
.field volatile a:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 41
    iput v0, p0, Lcom/efs/sdk/base/core/c/f;->a:I

    .line 60
    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object v0

    iget-object v0, v0, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->mAppContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/efs/sdk/base/core/c/f;->a(Landroid/content/Context;)V

    return-void
.end method

.method synthetic constructor <init>(B)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/efs/sdk/base/core/c/f;-><init>()V

    return-void
.end method

.method private declared-synchronized a(Landroid/content/Context;)V
    .locals 2

    monitor-enter p0

    :try_start_0
    const-string v0, "efs.send_log"

    const-string v1, "tryFileLock start! "

    .line 81
    invoke-static {v0, v1}, Lcom/efs/sdk/base/core/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 82
    iput v0, p0, Lcom/efs/sdk/base/core/c/f;->a:I

    .line 83
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/efs/sdk/base/core/c/f$1;

    invoke-direct {v1, p0, p1}, Lcom/efs/sdk/base/core/c/f$1;-><init>(Lcom/efs/sdk/base/core/c/f;Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 112
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 113
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public final a()Z
    .locals 2

    .line 68
    iget v0, p0, Lcom/efs/sdk/base/core/c/f;->a:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    .line 70
    :cond_0
    iget v0, p0, Lcom/efs/sdk/base/core/c/f;->a:I

    if-nez v0, :cond_1

    .line 71
    invoke-static {}, Lcom/efs/sdk/base/core/controller/ControllerCenter;->getGlobalEnvStruct()Lcom/efs/sdk/base/core/config/GlobalEnvStruct;

    move-result-object v0

    iget-object v0, v0, Lcom/efs/sdk/base/core/config/GlobalEnvStruct;->mAppContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/efs/sdk/base/core/c/f;->a(Landroid/content/Context;)V

    :cond_1
    const/4 v0, 0x0

    return v0
.end method
