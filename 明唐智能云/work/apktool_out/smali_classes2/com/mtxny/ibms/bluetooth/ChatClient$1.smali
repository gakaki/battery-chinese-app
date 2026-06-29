.class Lcom/mtxny/ibms/bluetooth/ChatClient$1;
.super Ljava/lang/Thread;
.source "ChatClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/bluetooth/ChatClient;->send(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/bluetooth/ChatClient;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/bluetooth/ChatClient;Ljava/lang/String;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient$1;->this$0:Lcom/mtxny/ibms/bluetooth/ChatClient;

    iput-object p2, p0, Lcom/mtxny/ibms/bluetooth/ChatClient$1;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "bttest"

    .line 62
    :try_start_0
    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient$1;->this$0:Lcom/mtxny/ibms/bluetooth/ChatClient;

    iget-object v2, p0, Lcom/mtxny/ibms/bluetooth/ChatClient$1;->this$0:Lcom/mtxny/ibms/bluetooth/ChatClient;

    invoke-static {v2}, Lcom/mtxny/ibms/bluetooth/ChatClient;->access$100(Lcom/mtxny/ibms/bluetooth/ChatClient;)Landroid/bluetooth/BluetoothSocket;

    move-result-object v2

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mtxny/ibms/bluetooth/ChatClient;->access$002(Lcom/mtxny/ibms/bluetooth/ChatClient;Ljava/io/OutputStream;)Ljava/io/OutputStream;

    .line 63
    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient$1;->this$0:Lcom/mtxny/ibms/bluetooth/ChatClient;

    iget-object v2, p0, Lcom/mtxny/ibms/bluetooth/ChatClient$1;->val$msg:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/mtxny/ibms/bluetooth/ChatClient;->access$202(Lcom/mtxny/ibms/bluetooth/ChatClient;Ljava/lang/String;)Ljava/lang/String;

    .line 64
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u53d1\u9001\u7684\u6570\u636e====="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mtxny/ibms/bluetooth/ChatClient$1;->this$0:Lcom/mtxny/ibms/bluetooth/ChatClient;

    invoke-static {v2}, Lcom/mtxny/ibms/bluetooth/ChatClient;->access$200(Lcom/mtxny/ibms/bluetooth/ChatClient;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient$1;->this$0:Lcom/mtxny/ibms/bluetooth/ChatClient;

    invoke-static {v1}, Lcom/mtxny/ibms/bluetooth/ChatClient;->access$000(Lcom/mtxny/ibms/bluetooth/ChatClient;)Ljava/io/OutputStream;

    move-result-object v1

    iget-object v2, p0, Lcom/mtxny/ibms/bluetooth/ChatClient$1;->val$msg:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write([B)V

    .line 66
    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient$1;->this$0:Lcom/mtxny/ibms/bluetooth/ChatClient;

    invoke-static {v1}, Lcom/mtxny/ibms/bluetooth/ChatClient;->access$000(Lcom/mtxny/ibms/bluetooth/ChatClient;)Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 67
    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/ChatClient$1;->this$0:Lcom/mtxny/ibms/bluetooth/ChatClient;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/mtxny/ibms/bluetooth/ChatClient;->access$302(Lcom/mtxny/ibms/bluetooth/ChatClient;Z)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 69
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    const-string v1, "\u6570\u636e\u53d1\u9001\u5931\u8d25"

    .line 70
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/ChatClient$1;->this$0:Lcom/mtxny/ibms/bluetooth/ChatClient;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bluetooth/ChatClient;->close()V

    .line 73
    new-instance v0, Lcom/mtxny/ibms/bean/RecvMsgEventBean;

    const/4 v1, 0x5

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-direct {v0, v1, v3, v3, v2}, Lcom/mtxny/ibms/bean/RecvMsgEventBean;-><init>(IIILjava/lang/Object;)V

    .line 74
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
