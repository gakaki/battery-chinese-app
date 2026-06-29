.class Lcom/mtxny/ibms/bluetooth/BleUtil$2;
.super Landroid/bluetooth/BluetoothGattCallback;
.source "BleUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bluetooth/BleUtil;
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

    .line 149
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-direct {p0}, Landroid/bluetooth/BluetoothGattCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .locals 3

    .line 272
    invoke-super {p0, p1, p2}, Landroid/bluetooth/BluetoothGattCallback;->onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;)V

    .line 273
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getValue()[B

    move-result-object p1

    .line 274
    invoke-static {p1}, Lcom/mtxny/ibms/util/StringUtil;->byte2HexStr([B)Ljava/lang/String;

    move-result-object p1

    .line 276
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onCharacteristicChanged()"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "bletest"

    invoke-static {v0, p2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    iget-object p2, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-static {p2}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$900(Lcom/mtxny/ibms/bluetooth/BleUtil;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    const/16 v0, 0xa

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-le p2, v0, :cond_0

    .line 278
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$300()Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "===\u6536\u5230\u91cd\u590d\u7684\u6570\u636e  hex==="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 281
    :cond_0
    iget-object p2, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-static {p2, p1}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$984(Lcom/mtxny/ibms/bluetooth/BleUtil;Ljava/lang/Object;)Ljava/lang/String;

    .line 284
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-static {p1}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$900(Lcom/mtxny/ibms/bluetooth/BleUtil;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "5B454E445D"

    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 285
    iget-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-static {p1}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$900(Lcom/mtxny/ibms/bluetooth/BleUtil;)Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-static {v2}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$900(Lcom/mtxny/ibms/bluetooth/BleUtil;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$1002(Lcom/mtxny/ibms/bluetooth/BleUtil;Ljava/lang/String;)Ljava/lang/String;

    .line 290
    iget-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    const-string p2, ""

    invoke-static {p1, p2}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$902(Lcom/mtxny/ibms/bluetooth/BleUtil;Ljava/lang/String;)Ljava/lang/String;

    .line 291
    iget-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-static {p1}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$1100(Lcom/mtxny/ibms/bluetooth/BleUtil;)Lcom/mtxny/ibms/bluetooth/BleUtil$GetMase;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-static {p1}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$1000(Lcom/mtxny/ibms/bluetooth/BleUtil;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 292
    iget-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-static {p1}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$1100(Lcom/mtxny/ibms/bluetooth/BleUtil;)Lcom/mtxny/ibms/bluetooth/BleUtil$GetMase;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-static {v0}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$1000(Lcom/mtxny/ibms/bluetooth/BleUtil;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-static {v1}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$1200(Lcom/mtxny/ibms/bluetooth/BleUtil;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/mtxny/ibms/bluetooth/BleUtil$GetMase;->getMase(Ljava/lang/String;Ljava/lang/String;)V

    .line 293
    iget-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-static {p1, p2}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$1002(Lcom/mtxny/ibms/bluetooth/BleUtil;Ljava/lang/String;)Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public onCharacteristicRead(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
    .locals 0

    .line 244
    invoke-super {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothGattCallback;->onCharacteristicRead(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V

    return-void
.end method

.method public onCharacteristicWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
    .locals 0

    .line 255
    invoke-super {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothGattCallback;->onCharacteristicWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V

    if-nez p3, :cond_0

    .line 257
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$300()Ljava/lang/String;

    move-result-object p1

    const-string p2, "chrom  \u6570\u636e\u5199\u5165\u6210\u529f"

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    const-string p2, "\u6570\u636e\u5199\u5165\u6210\u529f "

    .line 258
    invoke-static {p2, p1}, Lcom/mtxny/ibms/util/LogUtil;->saveLogToFile(Ljava/lang/String;Z)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x101

    if-ne p3, p1, :cond_1

    .line 261
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$300()Ljava/lang/String;

    move-result-object p1

    const-string p2, "chrom  \u6570\u636e\u5199\u5165\u5931\u8d25"

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x3

    if-ne p3, p1, :cond_2

    .line 263
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$300()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u6ca1\u6709\u5199\u5165\u6743\u9650"

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onConnectionStateChange(Landroid/bluetooth/BluetoothGatt;II)V
    .locals 5

    .line 161
    invoke-super {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothGattCallback;->onConnectionStateChange(Landroid/bluetooth/BluetoothGatt;II)V

    .line 162
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$300()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onConnectionStateChange()"

    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    const-string v1, "---newState="

    if-nez p2, :cond_0

    .line 164
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$300()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "GATT_SUCCESS"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x2

    if-ne p3, p2, :cond_1

    .line 167
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$300()Ljava/lang/String;

    move-result-object p2

    const-string p3, "\u8fde\u63a5\u6210\u529f"

    invoke-static {p2, p3}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGatt;->discoverServices()Z

    .line 170
    iget-object p2, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGatt;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    iput-object p1, p2, Lcom/mtxny/ibms/bluetooth/BleUtil;->bleConnectDevice:Landroid/bluetooth/BluetoothDevice;

    .line 171
    iget-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    iget-object p1, p1, Lcom/mtxny/ibms/bluetooth/BleUtil;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    iput-boolean v0, p1, Lcom/mtxny/ibms/bean/BmsInfo;->isBleConnect:Z

    goto :goto_0

    .line 175
    :cond_0
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$300()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5931\u8d25=="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    new-instance p1, Lcom/mtxny/ibms/bean/UpdateBtStateEventBean;

    invoke-direct {p1, v0}, Lcom/mtxny/ibms/bean/UpdateBtStateEventBean;-><init>(I)V

    .line 177
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onDescriptorRead(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V
    .locals 0

    .line 224
    invoke-super {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothGattCallback;->onDescriptorRead(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V

    .line 225
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$300()Ljava/lang/String;

    move-result-object p1

    const-string p2, "onDescriptorRead"

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDescriptorWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V
    .locals 0

    .line 231
    invoke-super {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothGattCallback;->onDescriptorWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V

    .line 232
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$300()Ljava/lang/String;

    move-result-object p2

    const-string p3, "onDescriptorWrite"

    invoke-static {p2, p3}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 234
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x15

    if-lt p2, p3, :cond_0

    .line 235
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$800()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGatt;->requestMtu(I)Z

    :cond_0
    return-void
.end method

.method public onMtuChanged(Landroid/bluetooth/BluetoothGatt;II)V
    .locals 1

    .line 152
    invoke-super {p0, p1, p2, p3}, Landroid/bluetooth/BluetoothGattCallback;->onMtuChanged(Landroid/bluetooth/BluetoothGatt;II)V

    .line 153
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$300()Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "-------onMtuChanged-----mtu="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onServicesDiscovered(Landroid/bluetooth/BluetoothGatt;I)V
    .locals 3

    .line 187
    invoke-super {p0, p1, p2}, Landroid/bluetooth/BluetoothGattCallback;->onServicesDiscovered(Landroid/bluetooth/BluetoothGatt;I)V

    .line 188
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$300()Ljava/lang/String;

    move-result-object p1

    const-string p2, "onServicesDiscovered()---\u5efa\u7acb\u8fde\u63a5"

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    iget-object p1, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-static {p1}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$400(Lcom/mtxny/ibms/bluetooth/BleUtil;)V

    .line 192
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$000()Landroid/bluetooth/BluetoothGatt;

    move-result-object p1

    iget-object p2, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    .line 193
    invoke-static {p2}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$600(Lcom/mtxny/ibms/bluetooth/BleUtil;)Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGatt;->getService(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattService;

    move-result-object p1

    iget-object p2, p0, Lcom/mtxny/ibms/bluetooth/BleUtil$2;->this$0:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-static {p2}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$500(Lcom/mtxny/ibms/bluetooth/BleUtil;)Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGattService;->getCharacteristic(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p1

    .line 195
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$000()Landroid/bluetooth/BluetoothGatt;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p2, p1, v0}, Landroid/bluetooth/BluetoothGatt;->setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 198
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getDescriptors()Ljava/util/List;

    move-result-object p1

    .line 199
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$300()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "descriptorList==="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 200
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_0

    .line 201
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/bluetooth/BluetoothGattDescriptor;

    .line 202
    sget-object v0, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_NOTIFICATION_VALUE:[B

    invoke-virtual {p2, v0}, Landroid/bluetooth/BluetoothGattDescriptor;->setValue([B)Z

    .line 203
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$000()Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/bluetooth/BluetoothGatt;->writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z

    move-result p2

    .line 204
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->access$300()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "res==="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 209
    :cond_0
    new-instance p1, Lcom/mtxny/ibms/bean/UpdateBtStateEventBean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lcom/mtxny/ibms/bean/UpdateBtStateEventBean;-><init>(I)V

    .line 210
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 212
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/mtxny/ibms/bluetooth/BleUtil$2$1;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/bluetooth/BleUtil$2$1;-><init>(Lcom/mtxny/ibms/bluetooth/BleUtil$2;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 218
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method
