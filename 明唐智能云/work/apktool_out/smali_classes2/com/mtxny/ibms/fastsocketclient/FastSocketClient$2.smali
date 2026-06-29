.class Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$2;
.super Ljava/lang/Object;
.source "FastSocketClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->send([B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

.field final synthetic val$datas:[B


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;[B)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$2;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    iput-object p2, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$2;->val$datas:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 112
    :try_start_0
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$2;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$100(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Ljava/io/OutputStream;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 113
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$2;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$100(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Ljava/io/OutputStream;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$2;->val$datas:[B

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 114
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$2;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$100(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 115
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$2;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$300(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 116
    iget-object v0, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$2;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$300(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$2;->val$datas:[B

    invoke-interface {v0, v1}, Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;->onSocketWriteResponse([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 120
    iget-object v1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$2;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$400(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$2;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {v1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->connect()V

    .line 121
    :cond_0
    iget-object v1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$2;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$300(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 122
    iget-object v1, p0, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient$2;->this$0:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-static {v1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->access$300(Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;)Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;

    move-result-object v1

    const-string v2, ""

    invoke-interface {v1, v2, v0}, Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;->onSocketDisconnection(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 123
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method
