.class Lcom/mtxny/ibms/bluetooth/BleUtil$1;
.super Ljava/util/TimerTask;
.source "BleUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/bluetooth/BleUtil;->startBleTimer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/bluetooth/BleUtil;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$1;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 120
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$1;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    iget-boolean v0, v0, Lcom/mtxny/ibms/bluetooth/BleUtil;->bleConnecting:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$000()Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    if-nez v0, :cond_1

    .line 122
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    .line 123
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$1;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    iget-object v0, v0, Lcom/mtxny/ibms/bluetooth/BleUtil;->bleConnectDevice:Landroid/bluetooth/BluetoothDevice;

    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$1;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-static {v1}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$100(Lcom/mtxny/ibms/bluetooth/BleUtil;)Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$1;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    .line 124
    invoke-static {v3}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$200(Lcom/mtxny/ibms/bluetooth/BleUtil;)Landroid/bluetooth/BluetoothGattCallback;

    move-result-object v3

    const/4 v4, 0x2

    .line 123
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/bluetooth/BluetoothDevice;->connectGatt(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;I)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    invoke-static {v0}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$002(Landroid/bluetooth/BluetoothGatt;)Landroid/bluetooth/BluetoothGatt;

    goto :goto_0

    .line 126
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$1;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    iget-object v0, v0, Lcom/mtxny/ibms/bluetooth/BleUtil;->bleConnectDevice:Landroid/bluetooth/BluetoothDevice;

    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$1;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-static {v1}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$100(Lcom/mtxny/ibms/bluetooth/BleUtil;)Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$1;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    .line 127
    invoke-static {v3}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$200(Lcom/mtxny/ibms/bluetooth/BleUtil;)Landroid/bluetooth/BluetoothGattCallback;

    move-result-object v3

    .line 126
    invoke-virtual {v0, v1, v2, v3}, Landroid/bluetooth/BluetoothDevice;->connectGatt(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    invoke-static {v0}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$002(Landroid/bluetooth/BluetoothGatt;)Landroid/bluetooth/BluetoothGatt;

    :cond_1
    :goto_0
    return-void
.end method
