.class public Lcom/mtxny/ibms/bluetooth/BluetoothReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BluetoothReceiver.java"


# instance fields
.field private fragment4:Lcom/mtxny/ibms/HomeBottomFragment4;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment4;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BluetoothReceiver;->fragment4:Lcom/mtxny/ibms/HomeBottomFragment4;

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 27
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.bluetooth.device.action.FOUND"

    .line 29
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "android.bluetooth.device.extra.DEVICE"

    .line 30
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    if-eqz p1, :cond_4

    .line 32
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 33
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4

    const-string v0, "(B)\\d{3}[A-Z]{1}\\d{7}"

    .line 34
    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 36
    new-instance v0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;

    invoke-direct {v0, p2, p1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;-><init>(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V

    .line 37
    iget-object p1, p0, Lcom/mtxny/ibms/bluetooth/BluetoothReceiver;->fragment4:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment4;->addAdapDevice(Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;)V

    goto :goto_0

    :cond_0
    const-string v0, "android.bluetooth.device.action.BOND_STATE_CHANGED"

    .line 41
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    .line 43
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p1, 0x0

    const-string v0, "android.bluetooth.adapter.extra.STATE"

    .line 44
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 52
    :pswitch_0
    iget-object p1, p0, Lcom/mtxny/ibms/bluetooth/BluetoothReceiver;->fragment4:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->display()V

    goto :goto_0

    .line 47
    :pswitch_1
    iget-object p1, p0, Lcom/mtxny/ibms/bluetooth/BluetoothReceiver;->fragment4:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->Init()V

    goto :goto_0

    .line 55
    :pswitch_2
    iget-object p1, p0, Lcom/mtxny/ibms/bluetooth/BluetoothReceiver;->fragment4:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->display()V

    .line 56
    iget-object p1, p0, Lcom/mtxny/ibms/bluetooth/BluetoothReceiver;->fragment4:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->clearList()V

    goto :goto_0

    :cond_2
    const-string v0, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"

    .line 59
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 p1, -0x1

    const-string v0, "android.bluetooth.adapter.extra.CONNECTION_STATE"

    .line 61
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "android.bluetooth.adapter.extra.PREVIOUS_CONNECTION_STATE"

    .line 62
    invoke-virtual {p2, v1, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 64
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onReceive: ====="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "BluetoothReceiver"

    invoke-static {p2, p1}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    const-string p2, "android.bluetooth.device.action.PAIRING_REQUEST"

    .line 65
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    :cond_4
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
