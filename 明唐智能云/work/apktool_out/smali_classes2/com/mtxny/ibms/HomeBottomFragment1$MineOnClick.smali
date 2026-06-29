.class Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;
.super Ljava/lang/Object;
.source "HomeBottomFragment1.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/HomeBottomFragment1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MineOnClick"
.end annotation


# instance fields
.field private dialog:Lcom/google/android/material/bottomsheet/BottomSheetDialog;

.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment1;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment1;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V
    .locals 0

    .line 1042
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1043
    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;->dialog:Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 1050
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$900(Lcom/mtxny/ibms/HomeBottomFragment1;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mtxny/ibms/util/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1051
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f090310

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f090311

    if-ne v0, v1, :cond_1

    :cond_0
    const-string p1, "\u672a\u77e5\u7684\u5730\u5740"

    .line 1052
    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 1057
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 1071
    :pswitch_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    if-eqz p1, :cond_2

    .line 1072
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    new-instance v0, Lcom/amap/api/maps/model/LatLng;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {v1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1000(Lcom/mtxny/ibms/HomeBottomFragment1;)D

    move-result-wide v1

    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {v3}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1100(Lcom/mtxny/ibms/HomeBottomFragment1;)D

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GoogleNavigateUtil;->startGaodeNavigate(Landroid/content/Context;Lcom/amap/api/maps/model/LatLng;)Z

    goto :goto_0

    .line 1059
    :pswitch_1
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    if-eqz p1, :cond_2

    .line 1061
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getLat()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    .line 1062
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getLng()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    .line 1063
    new-instance v1, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    invoke-direct {v1}, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;-><init>()V

    .line 1064
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    iput-wide v2, v1, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    .line 1065
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    iput-wide v2, v1, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    .line 1066
    invoke-static {v1}, Lcom/mtxny/ibms/util/GPSTransformer;->wgs84tobd09(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    move-result-object p1

    .line 1067
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, p1, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    iget-wide v4, p1, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/GoogleNavigateUtil;->startBaiduNavigate(Landroid/content/Context;Lcom/amap/api/maps/model/LatLng;)Z

    .line 1083
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;->dialog:Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    invoke-virtual {p1}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->dismiss()V

    return-void

    :pswitch_data_0
    .packed-switch 0x7f090310
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
