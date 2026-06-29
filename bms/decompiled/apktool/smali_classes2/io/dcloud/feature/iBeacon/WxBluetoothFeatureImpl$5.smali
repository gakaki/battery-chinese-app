.class Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$5;
.super Ljava/lang/Object;
.source "WxBluetoothFeatureImpl.java"

# interfaces
.implements Landroid/bluetooth/BluetoothAdapter$LeScanCallback;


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

    iput-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$5;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 454
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLeScan(Landroid/bluetooth/BluetoothDevice;I[B)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "device",
            "rssi",
            "scanRecord"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$5;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 457
    invoke-static {v0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$500(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Lio/dcloud/feature/iBeacon/IBeaconContainer;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lio/dcloud/feature/iBeacon/IBeaconContainer;->update(Landroid/bluetooth/BluetoothDevice;I[B)V

    .line 458
    invoke-static {}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$600()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onLeScan: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$5;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    invoke-static {p3}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$500(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Lio/dcloud/feature/iBeacon/IBeaconContainer;

    move-result-object p3

    invoke-virtual {p3}, Lio/dcloud/feature/iBeacon/IBeaconContainer;->getBeacons()Ljava/util/Map;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Map;->size()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
