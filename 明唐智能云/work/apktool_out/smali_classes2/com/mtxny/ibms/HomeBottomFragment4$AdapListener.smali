.class public Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;
.super Ljava/lang/Object;
.source "HomeBottomFragment4.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/HomeBottomFragment4;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AdapListener"
.end annotation


# instance fields
.field private innerAdapter:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment4;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment4;Lcom/mtxny/ibms/bluetooth/BlueListAdapter;)V
    .locals 0

    .line 369
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 370
    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->innerAdapter:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 375
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$300(Lcom/mtxny/ibms/HomeBottomFragment4;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    .line 376
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p3, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    const p4, 0x7f0f0082

    invoke-virtual {p3, p4}, Lcom/mtxny/ibms/HomeBottomFragment4;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 379
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    const/4 p4, 0x0

    invoke-static {p1, p4}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$402(Lcom/mtxny/ibms/HomeBottomFragment4;Lcom/mtxny/ibms/bluetooth/ChatClient;)Lcom/mtxny/ibms/bluetooth/ChatClient;

    .line 381
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->innerAdapter:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    invoke-virtual {p1, p3}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;

    .line 382
    iget-object p4, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object p5

    invoke-static {p4, p5}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$502(Lcom/mtxny/ibms/HomeBottomFragment4;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;

    .line 384
    iget-object p4, p1, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->name:Ljava/lang/String;

    .line 386
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    if-eqz p4, :cond_6

    .line 387
    invoke-virtual {p1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object p5

    invoke-virtual {p5}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object p5

    if-eqz p5, :cond_6

    const/4 p5, 0x1

    if-eqz p4, :cond_1

    .line 388
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    iget-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment4;->twoGPro:[Ljava/lang/String;

    invoke-static {v0, p4, v1}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$600(Lcom/mtxny/ibms/HomeBottomFragment4;Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 389
    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 391
    :cond_1
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 392
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-static {p2, p5}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$302(Lcom/mtxny/ibms/HomeBottomFragment4;Z)Z

    .line 393
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    iget-object p2, p2, Lcom/mtxny/ibms/HomeBottomFragment4;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-virtual {p2}, Lcom/mtxny/ibms/bluetooth/BleUtil;->bleDestory()V

    .line 394
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->connect(Landroid/bluetooth/BluetoothDevice;)V

    goto :goto_1

    .line 396
    :cond_2
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment4;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    iget-object p1, p1, Lcom/mtxny/ibms/bluetooth/BleUtil;->bleConnectDevice:Landroid/bluetooth/BluetoothDevice;

    const-string p2, "bttest"

    if-eqz p1, :cond_5

    .line 397
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment4;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    iget-object p1, p1, Lcom/mtxny/ibms/bluetooth/BleUtil;->bleConnectDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object p1

    .line 398
    iget-object p5, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    iget-object p5, p5, Lcom/mtxny/ibms/HomeBottomFragment4;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    iget-boolean p5, p5, Lcom/mtxny/ibms/bluetooth/BleUtil;->bleConnecting:Z

    if-eqz p5, :cond_4

    if-eqz p1, :cond_3

    .line 399
    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "-------itemclick  error"

    .line 400
    invoke-static {p2, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 402
    :cond_3
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-string p2, "\u8bbe\u5907\u8fde\u63a5\u4e2d..."

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_4
    const-string p1, "-------itemclick  ok 222"

    .line 406
    invoke-static {p2, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 407
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->stopBleScan()V

    .line 408
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment4;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-static {p2}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$500(Lcom/mtxny/ibms/HomeBottomFragment4;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p2

    invoke-virtual {p1, p2, p4}, Lcom/mtxny/ibms/bluetooth/BleUtil;->connect(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    const-string p1, "-------itemclick  ok"

    .line 411
    invoke-static {p2, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->stopBleScan()V

    .line 413
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment4;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-static {p2}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$500(Lcom/mtxny/ibms/HomeBottomFragment4;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p2

    invoke-virtual {p1, p2, p4}, Lcom/mtxny/ibms/bluetooth/BleUtil;->connect(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V

    .line 416
    :goto_1
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->innerAdapter:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    const p4, 0x7f0f005e

    invoke-virtual {p2, p4}, Lcom/mtxny/ibms/HomeBottomFragment4;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p3, p2}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->updateConnectState(ILjava/lang/String;)V

    goto :goto_2

    .line 418
    :cond_6
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    const p2, 0x7f0f02d9

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/HomeBottomFragment4;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    :goto_2
    return-void
.end method
