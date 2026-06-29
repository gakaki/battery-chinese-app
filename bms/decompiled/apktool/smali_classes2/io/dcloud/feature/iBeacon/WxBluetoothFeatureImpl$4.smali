.class Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$4;
.super Lio/dcloud/common/adapter/util/PermissionUtil$Request;
.source "WxBluetoothFeatureImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->startBeaconDiscovery(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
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

    iput-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$4;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 327
    invoke-direct {p0}, Lio/dcloud/common/adapter/util/PermissionUtil$Request;-><init>()V

    return-void
.end method


# virtual methods
.method public onDenied(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "streamPerName"
        }
    .end annotation

    return-void
.end method

.method public onGranted(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "streamPerName"
        }
    .end annotation

    return-void
.end method
