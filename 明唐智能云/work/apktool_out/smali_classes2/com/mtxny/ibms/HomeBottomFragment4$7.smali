.class Lcom/mtxny/ibms/HomeBottomFragment4$7;
.super Ljava/util/TimerTask;
.source "HomeBottomFragment4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment4;->delayCancel()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment4;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment4;)V
    .locals 0

    .line 539
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$7;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$0$HomeBottomFragment4$7()V
    .locals 1

    .line 544
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4$7;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$1000(Lcom/mtxny/ibms/HomeBottomFragment4;)V

    return-void
.end method

.method public run()V
    .locals 2

    const-string v0, "test"

    const-string v1, "-----delayCancel----"

    .line 542
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4$7;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$800(Lcom/mtxny/ibms/HomeBottomFragment4;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->cancelDiscovery()Z

    .line 544
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4$7;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$100(Lcom/mtxny/ibms/HomeBottomFragment4;)Landroid/widget/ListView;

    move-result-object v0

    new-instance v1, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$7$SBQDecpQ0byMebqDZsiL9RRVpl0;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$7$SBQDecpQ0byMebqDZsiL9RRVpl0;-><init>(Lcom/mtxny/ibms/HomeBottomFragment4$7;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    .line 545
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4$7;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottomFragment4;->stopBleScan()V

    return-void
.end method
