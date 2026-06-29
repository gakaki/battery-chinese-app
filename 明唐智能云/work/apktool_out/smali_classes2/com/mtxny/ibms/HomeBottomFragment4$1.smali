.class Lcom/mtxny/ibms/HomeBottomFragment4$1;
.super Landroid/bluetooth/le/ScanCallback;
.source "HomeBottomFragment4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment4;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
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

    .line 141
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$1;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-direct {p0}, Landroid/bluetooth/le/ScanCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onScanFailed(I)V
    .locals 2

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Scan failed with error code "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "bletest"

    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onScanResult(ILandroid/bluetooth/le/ScanResult;)V
    .locals 1

    .line 145
    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    .line 147
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    const-string v0, "(B)\\d{3}[A-Z]{1}\\d{7}"

    .line 148
    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 150
    new-instance v0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;

    invoke-direct {v0, p2, p1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;-><init>(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V

    .line 151
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$1;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment4;->addAdapDevice(Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;)V

    :cond_0
    return-void
.end method
