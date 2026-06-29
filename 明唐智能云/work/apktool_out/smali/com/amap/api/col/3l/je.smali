.class public abstract Lcom/amap/api/col/3l/je;
.super Ljava/lang/Object;
.source "ThreadTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/je$a;
    }
.end annotation


# instance fields
.field f:Lcom/amap/api/col/3l/je$a;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final cancelTask()V
    .locals 3

    .line 48
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/je;->f:Lcom/amap/api/col/3l/je$a;

    if-eqz v0, :cond_0

    .line 49
    iget-object v0, p0, Lcom/amap/api/col/3l/je;->f:Lcom/amap/api/col/3l/je$a;

    invoke-interface {v0, p0}, Lcom/amap/api/col/3l/je$a;->b(Lcom/amap/api/col/3l/je;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ThreadTask"

    const-string v2, "cancelTask"

    .line 53
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final run()V
    .locals 3

    .line 21
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 24
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/je;->runTask()V

    .line 25
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 28
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/je;->f:Lcom/amap/api/col/3l/je$a;

    if-eqz v0, :cond_2

    .line 29
    iget-object v0, p0, Lcom/amap/api/col/3l/je;->f:Lcom/amap/api/col/3l/je$a;

    invoke-interface {v0, p0}, Lcom/amap/api/col/3l/je$a;->a(Lcom/amap/api/col/3l/je;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ThreadTask"

    const-string v2, "run"

    .line 33
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public abstract runTask()V
.end method
