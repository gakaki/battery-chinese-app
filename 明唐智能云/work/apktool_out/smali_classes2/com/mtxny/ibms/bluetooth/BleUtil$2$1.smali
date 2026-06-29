.class Lcom/mtxny/ibms/bluetooth/BleUtil$2$1;
.super Ljava/lang/Object;
.source "BleUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/bluetooth/BleUtil$2;->onServicesDiscovered(Landroid/bluetooth/BluetoothGatt;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mtxny/ibms/bluetooth/BleUtil$2;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/bluetooth/BleUtil$2;)V
    .locals 0

    .line 212
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2$1;->this$1:Lcom/mtxny/ibms/bluetooth/BleUtil$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 216
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2$1;->this$1:Lcom/mtxny/ibms/bluetooth/BleUtil$2;

    iget-object v0, v0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2$1;->this$1:Lcom/mtxny/ibms/bluetooth/BleUtil$2;

    iget-object v1, v1, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    iget-object v1, v1, Lcom/mtxny/ibms/bluetooth/BleUtil;->bleConnectDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-static {v0, v1}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$700(Lcom/mtxny/ibms/bluetooth/BleUtil;Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method
