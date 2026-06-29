.class Lcom/mtxny/ibms/HomeBottomFragment4$5;
.super Ljava/util/TimerTask;
.source "HomeBottomFragment4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment4;->startBluetooth()V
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

    .line 503
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$5;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 507
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4$5;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$700(Lcom/mtxny/ibms/HomeBottomFragment4;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 508
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4$5;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$800(Lcom/mtxny/ibms/HomeBottomFragment4;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isDiscovering()Z

    move-result v0

    if-nez v0, :cond_0

    .line 509
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4$5;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$800(Lcom/mtxny/ibms/HomeBottomFragment4;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->startDiscovery()Z

    .line 513
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4$5;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$900(Lcom/mtxny/ibms/HomeBottomFragment4;)V

    return-void
.end method
