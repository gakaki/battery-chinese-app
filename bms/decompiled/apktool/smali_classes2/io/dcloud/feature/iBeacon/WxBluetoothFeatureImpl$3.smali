.class Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$3;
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

.field time:I

.field final synthetic val$array:Lorg/json/JSONArray;

.field final synthetic val$pWebview:Lio/dcloud/common/DHInterface/IWebview;

.field final synthetic val$startCB:Lio/dcloud/common/DHInterface/ICallBack;


# direct methods
.method constructor <init>(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;Lio/dcloud/common/DHInterface/ICallBack;Lorg/json/JSONArray;Lio/dcloud/common/DHInterface/IWebview;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$startCB",
            "val$array",
            "val$pWebview"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$3;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    iput-object p2, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$3;->val$startCB:Lio/dcloud/common/DHInterface/ICallBack;

    iput-object p3, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$3;->val$array:Lorg/json/JSONArray;

    iput-object p4, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$3;->val$pWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 306
    invoke-direct {p0}, Lio/dcloud/common/adapter/util/PermissionUtil$Request;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$3;->time:I

    return-void
.end method


# virtual methods
.method public onDenied(Ljava/lang/String;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "streamPerName"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$3;->val$array:Lorg/json/JSONArray;

    const/4 v1, 0x0

    .line 319
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v2, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$3;->val$pWebview:Lio/dcloud/common/DHInterface/IWebview;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/16 v4, 0x2710

    .line 320
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v0, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "permission denied"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const-string/jumbo p1, "{code:%d,message:\'%s\'}"

    invoke-static {p1, v0}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    sget v5, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    return-void
.end method

.method public onGranted(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "streamPerName"
        }
    .end annotation

    iget p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$3;->time:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$3;->time:I

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$3;->val$startCB:Lio/dcloud/common/DHInterface/ICallBack;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 313
    invoke-interface {p1, v0, v1}, Lio/dcloud/common/DHInterface/ICallBack;->onCallBack(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
