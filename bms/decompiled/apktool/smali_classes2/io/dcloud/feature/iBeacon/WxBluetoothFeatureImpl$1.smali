.class Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$1;
.super Landroid/os/Handler;
.source "WxBluetoothFeatureImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;


# direct methods
.method constructor <init>(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$1;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 53
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "msg"
        }
    .end annotation

    .line 57
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 58
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$1;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 66
    invoke-static {p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$200(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 67
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 68
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$1;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 69
    invoke-static {v0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$300(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/bluetooth/BluetoothAdapter;->stopLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)V

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$1;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 70
    invoke-static {v0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$300(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/bluetooth/BluetoothAdapter;->stopLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)V

    :cond_1
    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$1;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 73
    invoke-static {p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$400(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$1;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 60
    invoke-static {p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$000(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)V

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$1;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 61
    invoke-static {p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$100(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)V

    :goto_0
    return-void
.end method
