.class public Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;
.super Ljava/lang/Object;
.source "FastSocketClient.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SocketClient"

.field private static socketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;


# instance fields
.field private cachedThreadPool:Ljava/util/concurrent/ExecutorService;

.field private dis:Ljava/io/DataInputStream;

.field private neverReconnect:Z

.field private onSocketClientCallBackList:Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;

.field private out:Ljava/io/OutputStream;

.field private socket:Ljava/net/Socket;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->cachedThreadPool:Ljava/util/concurrent/ExecutorService;

    const/4 v0, 0x0

    .line 29
    iput-boolean v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->neverReconnect:Z

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Ljava/net/Socket;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->socket:Ljava/net/Socket;

    return-object p0
.end method

.method static synthetic access$002(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;Ljava/net/Socket;)Ljava/net/Socket;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->socket:Ljava/net/Socket;

    return-object p1
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Ljava/io/OutputStream;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->out:Ljava/io/OutputStream;

    return-object p0
.end method

.method static synthetic access$102(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;Ljava/io/OutputStream;)Ljava/io/OutputStream;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->out:Ljava/io/OutputStream;

    return-object p1
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Ljava/io/DataInputStream;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->dis:Ljava/io/DataInputStream;

    return-object p0
.end method

.method static synthetic access$202(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;Ljava/io/DataInputStream;)Ljava/io/DataInputStream;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->dis:Ljava/io/DataInputStream;

    return-object p1
.end method

.method static synthetic access$300(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->onSocketClientCallBackList:Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;

    return-object p0
.end method

.method static synthetic access$400(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Z
    .locals 0

    .line 21
    iget-boolean p0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->neverReconnect:Z

    return p0
.end method

.method static synthetic access$402(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;Z)Z
    .locals 0

    .line 21
    iput-boolean p1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->neverReconnect:Z

    return p1
.end method

.method public static declared-synchronized getInstance()Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;
    .locals 2

    const-class v0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    monitor-enter v0

    .line 33
    :try_start_0
    sget-object v1, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->socketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    if-nez v1, :cond_1

    .line 34
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 35
    :try_start_1
    sget-object v1, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->socketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    if-nez v1, :cond_0

    .line 36
    new-instance v1, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-direct {v1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;-><init>()V

    sput-object v1, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->socketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    .line 38
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1

    .line 40
    :cond_1
    :goto_0
    sget-object v1, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->socketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v0

    return-object v1

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 131
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_0

    .line 132
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->cachedThreadPool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$3;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$3;-><init>(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public connect()V
    .locals 2

    .line 47
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->socket:Ljava/net/Socket;

    if-nez v0, :cond_0

    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->socket:Ljava/net/Socket;

    .line 48
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->cachedThreadPool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;-><init>(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public isConnected()Z
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->socket:Ljava/net/Socket;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 153
    :cond_0
    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v0

    return v0
.end method

.method public declared-synchronized send([B)V
    .locals 2

    monitor-enter p0

    .line 103
    :try_start_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->isConnected()Z

    move-result v0

    if-nez v0, :cond_1

    .line 104
    iget-object p1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->onSocketClientCallBackList:Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;

    if-eqz p1, :cond_0

    .line 105
    iget-object p1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->onSocketClientCallBackList:Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;

    const-string v0, "\u672a\u8fde\u63a5"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;->onSocketDisconnection(Ljava/lang/String;Ljava/lang/Exception;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 106
    :cond_0
    monitor-exit p0

    return-void

    .line 108
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->cachedThreadPool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$2;

    invoke-direct {v1, p0, p1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$2;-><init>(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;[B)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 128
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setOnSocketClientCallBackList(Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->onSocketClientCallBackList:Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;

    return-void
.end method
