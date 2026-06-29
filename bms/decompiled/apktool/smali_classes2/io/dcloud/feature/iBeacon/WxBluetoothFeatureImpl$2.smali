.class Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;
.super Ljava/lang/Object;
.source "WxBluetoothFeatureImpl.java"

# interfaces
.implements Lio/dcloud/common/DHInterface/ICallBack;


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

.field final synthetic val$array:Lorg/json/JSONArray;

.field final synthetic val$pWebview:Lio/dcloud/common/DHInterface/IWebview;


# direct methods
.method constructor <init>(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;Lorg/json/JSONArray;Lio/dcloud/common/DHInterface/IWebview;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$array",
            "val$pWebview"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    iput-object p2, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;->val$array:Lorg/json/JSONArray;

    iput-object p3, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;->val$pWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 253
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallBack(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pType",
            "pArgs"
        }
    .end annotation

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;->val$array:Lorg/json/JSONArray;

    const/4 p2, 0x0

    .line 257
    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;->val$array:Lorg/json/JSONArray;

    const/4 v0, 0x1

    .line 258
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object p1

    .line 260
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v2

    .line 261
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->enable()Z

    const/4 v6, 0x0

    if-nez v2, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 268
    invoke-static {v0, p2}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$202(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;Z)Z

    const/16 v0, 0x2af8

    const-string v2, "Bluetooth is not supported on this hardware platform"

    goto :goto_0

    .line 269
    :cond_0
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 272
    invoke-static {v0, p2}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$202(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;Z)Z

    const/16 v0, 0x2af9

    const-string v2, "Bluetooth is off"

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 273
    invoke-static {v3}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$200(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;->val$pWebview:Lio/dcloud/common/DHInterface/IWebview;

    const-string/jumbo v2, "{code:11003,message:\'already start\'}"

    .line 274
    sget v3, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    return-object v6

    :cond_2
    iget-object v3, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;->val$pWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 276
    invoke-interface {v3}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->isGpsEnable(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_3

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 279
    invoke-static {v0, p2}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$202(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;Z)Z

    const/16 v0, 0x2afa

    const-string v2, "location service unavailable"

    goto :goto_0

    :cond_3
    iget-object v3, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 281
    invoke-static {v3}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$300(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/bluetooth/BluetoothAdapter;->stopLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)V

    iget-object v3, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 282
    invoke-static {v3}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$300(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Landroid/bluetooth/BluetoothAdapter$LeScanCallback;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/bluetooth/BluetoothAdapter;->startLeScan(Landroid/bluetooth/BluetoothAdapter$LeScanCallback;)Z

    iget-object v2, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 284
    invoke-static {v2, v0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$202(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;Z)Z

    const-string v2, ""

    const/4 v0, 0x0

    .line 286
    :goto_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v4, "code"

    .line 288
    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "message"

    .line 289
    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 291
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 293
    :goto_1
    invoke-static {p1}, Lio/dcloud/feature/iBeacon/IBeaconContainer;->setWxBeaconUUID(Lorg/json/JSONArray;)V

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$2;->val$pWebview:Lio/dcloud/common/DHInterface/IWebview;

    if-nez v0, :cond_4

    .line 294
    sget v0, Lio/dcloud/common/util/JSUtil;->OK:I

    goto :goto_2

    :cond_4
    sget v0, Lio/dcloud/common/util/JSUtil;->ERROR:I

    :goto_2
    invoke-static {p1, v1, v3, v0, p2}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lorg/json/JSONObject;IZ)V

    return-object v6
.end method
