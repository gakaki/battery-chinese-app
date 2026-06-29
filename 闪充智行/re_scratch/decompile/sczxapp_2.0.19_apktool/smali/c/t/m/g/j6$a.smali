.class public Lc/t/m/g/j6$a;
.super Landroid/os/Handler;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/j6;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public a:D

.field public b:D

.field public final synthetic c:Lc/t/m/g/j6;


# direct methods
.method public constructor <init>(Lc/t/m/g/j6;Landroid/os/Looper;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/j6$a;->c:Lc/t/m/g/j6;

    .line 2
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public a(DD)V
    .locals 0

    .line 1
    iput-wide p1, p0, Lc/t/m/g/j6$a;->a:D

    .line 2
    iput-wide p3, p0, Lc/t/m/g/j6$a;->b:D

    return-void
.end method

.method public a(Landroid/os/Message;)V
    .locals 3

    .line 3
    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, "TxBluetoothProvider"

    const v2, 0x182b9

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    const p1, 0x182bc

    .line 24
    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 25
    invoke-virtual {p0}, Lc/t/m/g/j6$a;->a()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 27
    invoke-virtual {p0, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void

    :cond_0
    const p1, 0x182ba

    .line 29
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void

    .line 30
    :pswitch_1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/bluetooth/le/ScanResult;

    .line 31
    iget-object v0, p0, Lc/t/m/g/j6$a;->c:Lc/t/m/g/j6;

    invoke-static {v0, p1}, Lc/t/m/g/j6;->a(Lc/t/m/g/j6;Landroid/bluetooth/le/ScanResult;)V

    return-void

    .line 32
    :pswitch_2
    iget-object p1, p0, Lc/t/m/g/j6$a;->c:Lc/t/m/g/j6;

    invoke-static {p1}, Lc/t/m/g/j6;->d(Lc/t/m/g/j6;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 33
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "stop ble scan"

    invoke-static {v1, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    :cond_1
    iget-object p1, p0, Lc/t/m/g/j6$a;->c:Lc/t/m/g/j6;

    invoke-static {p1}, Lc/t/m/g/j6;->e(Lc/t/m/g/j6;)V

    return-void

    .line 35
    :pswitch_3
    invoke-virtual {p0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 36
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "start ble scan"

    invoke-static {v1, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    :cond_2
    iget-object p1, p0, Lc/t/m/g/j6$a;->c:Lc/t/m/g/j6;

    invoke-static {p1}, Lc/t/m/g/j6;->b(Lc/t/m/g/j6;)Landroid/bluetooth/BluetoothManager;

    move-result-object v0

    if-nez v0, :cond_3

    const/4 v0, 0x0

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lc/t/m/g/j6$a;->c:Lc/t/m/g/j6;

    invoke-static {v0}, Lc/t/m/g/j6;->b(Lc/t/m/g/j6;)Landroid/bluetooth/BluetoothManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    :goto_0
    invoke-static {p1, v0}, Lc/t/m/g/j6;->a(Lc/t/m/g/j6;Landroid/bluetooth/BluetoothAdapter;)Landroid/bluetooth/BluetoothAdapter;

    .line 38
    iget-object p1, p0, Lc/t/m/g/j6$a;->c:Lc/t/m/g/j6;

    invoke-static {p1}, Lc/t/m/g/j6;->a(Lc/t/m/g/j6;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 39
    iget-object p1, p0, Lc/t/m/g/j6$a;->c:Lc/t/m/g/j6;

    invoke-static {p1}, Lc/t/m/g/j6;->a(Lc/t/m/g/j6;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v0

    invoke-static {p1, v0}, Lc/t/m/g/j6;->a(Lc/t/m/g/j6;Landroid/bluetooth/le/BluetoothLeScanner;)Landroid/bluetooth/le/BluetoothLeScanner;

    .line 41
    :cond_4
    iget-object p1, p0, Lc/t/m/g/j6$a;->c:Lc/t/m/g/j6;

    invoke-static {p1}, Lc/t/m/g/j6;->c(Lc/t/m/g/j6;)I

    :cond_5
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x182b9
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final a()Z
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 42
    :goto_0
    sget-object v2, Lc/t/m/g/m6;->g:[[D

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 43
    aget-object v2, v2, v1

    .line 44
    iget-wide v3, p0, Lc/t/m/g/j6$a;->a:D

    aget-wide v5, v2, v0

    cmpl-double v7, v3, v5

    if-lez v7, :cond_0

    const/4 v5, 0x2

    aget-wide v5, v2, v5

    cmpg-double v7, v3, v5

    if-gez v7, :cond_0

    iget-wide v3, p0, Lc/t/m/g/j6$a;->b:D

    const/4 v5, 0x1

    aget-wide v6, v2, v5

    cmpl-double v8, v3, v6

    if-lez v8, :cond_0

    const/4 v6, 0x3

    aget-wide v6, v2, v6

    cmpg-double v2, v3, v6

    if-gez v2, :cond_0

    return v5

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 3
    :try_start_0
    invoke-virtual {p0, p1}, Lc/t/m/g/j6$a;->a(Landroid/os/Message;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
