.class Lcom/mtxny/ibms/Web$6;
.super Ljava/util/TimerTask;
.source "Web.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Web;->pluseTimerStart()V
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

    .line 1004
    iput-object p1, p0, Lcom/mtxny/ibms/Web$6;->this$0:Lcom/mtxny/ibms/Web;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1007
    iget-object v0, p0, Lcom/mtxny/ibms/Web$6;->this$0:Lcom/mtxny/ibms/Web;

    iget-object v0, v0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1008
    iget-object v0, p0, Lcom/mtxny/ibms/Web$6;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v0}, Lcom/mtxny/ibms/Web;->access$1400(Lcom/mtxny/ibms/Web;)V

    :cond_0
    return-void
.end method
