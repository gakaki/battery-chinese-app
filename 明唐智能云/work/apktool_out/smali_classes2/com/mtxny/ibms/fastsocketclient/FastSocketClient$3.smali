.class Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$3;
.super Ljava/lang/Object;
.source "FastSocketClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->close()V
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

    .line 132
    iput-object p1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$3;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 136
    :try_start_0
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$3;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$000(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Ljava/net/Socket;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    .line 137
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$3;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$200(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Ljava/io/DataInputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 138
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$3;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$100(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 139
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$3;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$300(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 140
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$3;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$300(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;

    move-result-object v0

    const-string v2, "\u4e3b\u52a8\u65ad\u5f00\u8fde\u63a5"

    invoke-interface {v0, v2, v1}, Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;->onSocketDisconnection(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 141
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$3;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$402(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;Z)Z

    .line 142
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$3;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v0, v1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$002(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;Ljava/net/Socket;)Ljava/net/Socket;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 144
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
