.class Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;
.super Ljava/lang/Object;
.source "FastSocketClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->connect()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const/4 v0, 0x0

    .line 52
    :try_start_0
    iget-object v1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$000(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Ljava/net/Socket;

    move-result-object v1

    new-instance v2, Ljava/net/InetSocketAddress;

    sget-object v3, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->IP:Ljava/lang/String;

    sget-object v4, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->PORT:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-direct {v2, v3, v4}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v3, 0x1388

    invoke-virtual {v1, v2, v3}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 53
    iget-object v1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$000(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Ljava/net/Socket;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/Socket;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 54
    iget-object v1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    iget-object v2, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v2}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$000(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Ljava/net/Socket;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$102(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;Ljava/io/OutputStream;)Ljava/io/OutputStream;

    .line 55
    iget-object v1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$000(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Ljava/net/Socket;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 56
    iget-object v2, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    new-instance v3, Ljava/io/DataInputStream;

    invoke-direct {v3, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-static {v2, v3}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$202(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;Ljava/io/DataInputStream;)Ljava/io/DataInputStream;

    .line 57
    iget-object v1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$300(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 58
    iget-object v1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$300(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->IP:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->PORT:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;->onSocketConnectionSuccess(Ljava/lang/String;)V

    .line 59
    :cond_0
    iget-object v1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v1, v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$402(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;Z)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 78
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v1

    .line 62
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 63
    iget-object v2, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v2}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$300(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 64
    iget-object v2, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v2}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$300(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v2, v3, v1}, Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;->onSocketConnectionFailed(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 65
    :cond_1
    instance-of v2, v1, Ljava/net/SocketTimeoutException;

    if-eqz v2, :cond_2

    const-wide/16 v1, 0x1388

    .line 66
    invoke-static {v1, v2}, Landroid/os/SystemClock;->sleep(J)V

    .line 67
    iget-object v1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {v1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->connect()V

    goto :goto_0

    .line 69
    :cond_2
    instance-of v2, v1, Ljava/net/NoRouteToHostException;

    if-eqz v2, :cond_3

    goto :goto_0

    .line 71
    :cond_3
    instance-of v2, v1, Ljava/net/ConnectException;

    if-eqz v2, :cond_4

    goto :goto_0

    .line 73
    :cond_4
    instance-of v1, v1, Ljava/net/SocketException;

    :cond_5
    :goto_0
    const/16 v1, 0x1400

    :try_start_1
    new-array v1, v1, [B

    .line 84
    iget-object v2, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v2}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$200(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Ljava/io/DataInputStream;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/io/DataInputStream;->read([B)I

    move-result v2

    .line 85
    invoke-static {v1, v0, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    .line 86
    iget-object v2, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v2}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$300(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 87
    iget-object v2, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$1;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v2}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$300(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;->onSocketReadResponse([B)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_0

    :catch_2
    move-exception v1

    .line 89
    invoke-virtual {v1}, Ljava/lang/Exception;->fillInStackTrace()Ljava/lang/Throwable;

    goto :goto_0
.end method
