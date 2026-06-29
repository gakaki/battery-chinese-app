.class Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$6;
.super Ljava/lang/Object;
.source "WxBluetoothFeatureImpl.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->getBeaconsJSON()Lorg/json/JSONArray;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lio/dcloud/feature/iBeacon/IBeaconRecord;",
        ">;"
    }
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

    iput-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$6;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 488
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lio/dcloud/feature/iBeacon/IBeaconRecord;Lio/dcloud/feature/iBeacon/IBeaconRecord;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "o1",
            "o2"
        }
    .end annotation

    .line 491
    invoke-virtual {p1}, Lio/dcloud/feature/iBeacon/IBeaconRecord;->getRssi()I

    move-result p1

    invoke-virtual {p2}, Lio/dcloud/feature/iBeacon/IBeaconRecord;->getRssi()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "o1",
            "o2"
        }
    .end annotation

    .line 488
    check-cast p1, Lio/dcloud/feature/iBeacon/IBeaconRecord;

    check-cast p2, Lio/dcloud/feature/iBeacon/IBeaconRecord;

    invoke-virtual {p0, p1, p2}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$6;->compare(Lio/dcloud/feature/iBeacon/IBeaconRecord;Lio/dcloud/feature/iBeacon/IBeaconRecord;)I

    move-result p1

    return p1
.end method
