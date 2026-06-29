.class Lcom/mtxny/ibms/Web$4;
.super Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallListener;
.source "Web.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Web;->initFastSocketClient()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Web;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Web;)V
    .locals 0

    .line 807
    iput-object p1, p0, Lcom/mtxny/ibms/Web$4;->this$0:Lcom/mtxny/ibms/Web;

    invoke-direct {p0}, Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onSocketConnectionFailed(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 1

    .line 810
    invoke-super {p0, p1, p2}, Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallListener;->onSocketConnectionFailed(Ljava/lang/String;Ljava/lang/Exception;)V

    const-string p1, "nettest"

    const-string v0, "----failed---"

    .line 811
    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 812
    invoke-virtual {p2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSocketConnectionSuccess(Ljava/lang/String;)V
    .locals 1

    .line 818
    invoke-super {p0, p1}, Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallListener;->onSocketConnectionSuccess(Ljava/lang/String;)V

    const-string p1, "nettest"

    const-string v0, "----success---"

    .line 819
    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 822
    iget-object p1, p0, Lcom/mtxny/ibms/Web$4;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {p1}, Lcom/mtxny/ibms/Web;->access$500(Lcom/mtxny/ibms/Web;)V

    return-void
.end method

.method public onSocketDisconnection(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 2

    .line 827
    invoke-super {p0, p1, p2}, Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallListener;->onSocketDisconnection(Ljava/lang/String;Ljava/lang/Exception;)V

    const-string p1, "nettest"

    const-string p2, "----disconnect---"

    .line 828
    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 830
    iget-object p1, p0, Lcom/mtxny/ibms/Web$4;->this$0:Lcom/mtxny/ibms/Web;

    iget-object p1, p1, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {p1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->close()V

    .line 831
    iget-object p1, p0, Lcom/mtxny/ibms/Web$4;->this$0:Lcom/mtxny/ibms/Web;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/Web;->startAutoUpload(Z)V

    .line 832
    iget-object p1, p0, Lcom/mtxny/ibms/Web$4;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {p1}, Lcom/mtxny/ibms/Web;->access$600(Lcom/mtxny/ibms/Web;)V

    .line 833
    iget-object p1, p0, Lcom/mtxny/ibms/Web$4;->this$0:Lcom/mtxny/ibms/Web;

    const-string p2, "updateH5NetState"

    const-string v0, "close"

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, v1}, Lcom/mtxny/ibms/Web;->webCallH5(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    return-void
.end method

.method public onSocketReadResponse([B)V
    .locals 1

    .line 838
    invoke-super {p0, p1}, Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallListener;->onSocketReadResponse([B)V

    .line 840
    iget-object v0, p0, Lcom/mtxny/ibms/Web$4;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v0, p1}, Lcom/mtxny/ibms/Web;->access$700(Lcom/mtxny/ibms/Web;[B)V

    return-void
.end method

.method public onSocketWriteResponse([B)V
    .locals 0

    .line 845
    invoke-super {p0, p1}, Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallListener;->onSocketWriteResponse([B)V

    return-void
.end method
