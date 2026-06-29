.class public Lcom/taobao/network/lifecycle/MtopLifecycleManager;
.super Ljava/lang/Object;
.source "MtopLifecycleManager.java"

# interfaces
.implements Lcom/taobao/network/lifecycle/IMtopLifecycle;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/network/lifecycle/MtopLifecycleManager$Holder;
    }
.end annotation


# instance fields
.field private lifecycle:Lcom/taobao/network/lifecycle/IMtopLifecycle;

.field private readLock:Ljava/util/concurrent/locks/Lock;

.field private writeLock:Ljava/util/concurrent/locks/Lock;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    .line 15
    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    iput-object v1, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->readLock:Ljava/util/concurrent/locks/Lock;

    .line 16
    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->writeLock:Ljava/util/concurrent/locks/Lock;

    return-void
.end method

.method synthetic constructor <init>(Lcom/taobao/network/lifecycle/MtopLifecycleManager$1;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Lcom/taobao/network/lifecycle/MtopLifecycleManager;-><init>()V

    return-void
.end method

.method public static instance()Lcom/taobao/network/lifecycle/MtopLifecycleManager;
    .locals 1

    .line 20
    invoke-static {}, Lcom/taobao/network/lifecycle/MtopLifecycleManager$Holder;->access$000()Lcom/taobao/network/lifecycle/MtopLifecycleManager;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public onMtopCancel(Ljava/lang/String;Ljava/util/Map;)V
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

    .line 69
    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 71
    :try_start_0
    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->lifecycle:Lcom/taobao/network/lifecycle/IMtopLifecycle;

    if-eqz v0, :cond_0

    .line 72
    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->lifecycle:Lcom/taobao/network/lifecycle/IMtopLifecycle;

    invoke-interface {v0, p1, p2}, Lcom/taobao/network/lifecycle/IMtopLifecycle;->onMtopCancel(Ljava/lang/String;Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    :cond_0
    iget-object p1, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 76
    throw p1
.end method

.method public onMtopError(Ljava/lang/String;Ljava/util/Map;)V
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

    .line 57
    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 59
    :try_start_0
    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->lifecycle:Lcom/taobao/network/lifecycle/IMtopLifecycle;

    if-eqz v0, :cond_0

    .line 60
    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->lifecycle:Lcom/taobao/network/lifecycle/IMtopLifecycle;

    invoke-interface {v0, p1, p2}, Lcom/taobao/network/lifecycle/IMtopLifecycle;->onMtopError(Ljava/lang/String;Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    :cond_0
    iget-object p1, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 64
    throw p1
.end method

.method public onMtopEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 93
    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 95
    :try_start_0
    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->lifecycle:Lcom/taobao/network/lifecycle/IMtopLifecycle;

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->lifecycle:Lcom/taobao/network/lifecycle/IMtopLifecycle;

    invoke-interface {v0, p1, p2, p3}, Lcom/taobao/network/lifecycle/IMtopLifecycle;->onMtopEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    :cond_0
    iget-object p1, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 100
    throw p1
.end method

.method public onMtopFinished(Ljava/lang/String;Ljava/util/Map;)V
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

    .line 81
    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 83
    :try_start_0
    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->lifecycle:Lcom/taobao/network/lifecycle/IMtopLifecycle;

    if-eqz v0, :cond_0

    .line 84
    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->lifecycle:Lcom/taobao/network/lifecycle/IMtopLifecycle;

    invoke-interface {v0, p1, p2}, Lcom/taobao/network/lifecycle/IMtopLifecycle;->onMtopFinished(Ljava/lang/String;Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 87
    :cond_0
    iget-object p1, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 88
    throw p1
.end method

.method public onMtopRequest(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 47
    :try_start_0
    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->lifecycle:Lcom/taobao/network/lifecycle/IMtopLifecycle;

    if-eqz v0, :cond_0

    .line 48
    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->lifecycle:Lcom/taobao/network/lifecycle/IMtopLifecycle;

    invoke-interface {v0, p1, p2, p3}, Lcom/taobao/network/lifecycle/IMtopLifecycle;->onMtopRequest(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    :cond_0
    iget-object p1, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->readLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 52
    throw p1
.end method

.method public removeLifecycle(Lcom/taobao/network/lifecycle/IMtopLifecycle;)V
    .locals 1

    .line 35
    iget-object p1, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->writeLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 p1, 0x0

    .line 37
    :try_start_0
    iput-object p1, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->lifecycle:Lcom/taobao/network/lifecycle/IMtopLifecycle;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 39
    iget-object p1, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->writeLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->writeLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 40
    throw p1
.end method

.method public setLifecycle(Lcom/taobao/network/lifecycle/IMtopLifecycle;)V
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->writeLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 26
    :try_start_0
    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->lifecycle:Lcom/taobao/network/lifecycle/IMtopLifecycle;

    if-nez v0, :cond_0

    .line 27
    iput-object p1, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->lifecycle:Lcom/taobao/network/lifecycle/IMtopLifecycle;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    :cond_0
    iget-object p1, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->writeLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lcom/taobao/network/lifecycle/MtopLifecycleManager;->writeLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 31
    throw p1
.end method
