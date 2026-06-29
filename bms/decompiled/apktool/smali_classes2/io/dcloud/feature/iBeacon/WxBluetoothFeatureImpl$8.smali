.class Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$8;
.super Landroid/content/BroadcastReceiver;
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

    iput-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$8;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 564
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "intent"
        }
    .end annotation

    .line 567
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    if-ne p1, v0, :cond_1

    const-string p1, "android.bluetooth.adapter.extra.STATE"

    const/4 v0, 0x0

    .line 569
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/16 p2, 0xc

    const/4 v1, 0x1

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$8;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 571
    invoke-static {p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$1200(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v2

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$8;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    invoke-static {p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$1300(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Ljava/lang/String;

    move-result-object v3

    new-array p1, v1, [Ljava/lang/Object;

    iget-object p2, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$8;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    invoke-static {p2}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$200(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    aput-object p2, p1, v0

    const-string/jumbo p2, "{discovering:%b,available:true}"

    invoke-static {p2, p1}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    sget v5, Lio/dcloud/common/util/JSUtil;->OK:I

    const/4 v6, 0x1

    const/4 v7, 0x1

    invoke-static/range {v2 .. v7}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    goto :goto_0

    :cond_0
    const/16 p2, 0xa

    if-ne p1, p2, :cond_1

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$8;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 573
    invoke-static {p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$1400(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)V

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$8;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 574
    invoke-static {p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$1200(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v2

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$8;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    invoke-static {p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$1300(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Ljava/lang/String;

    move-result-object v3

    new-array p1, v1, [Ljava/lang/Object;

    iget-object p2, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$8;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    invoke-static {p2}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$200(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    aput-object p2, p1, v0

    const-string/jumbo p2, "{discovering:%b,available:false}"

    invoke-static {p2, p1}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    sget v5, Lio/dcloud/common/util/JSUtil;->OK:I

    const/4 v6, 0x1

    const/4 v7, 0x1

    invoke-static/range {v2 .. v7}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    :cond_1
    :goto_0
    return-void
.end method
