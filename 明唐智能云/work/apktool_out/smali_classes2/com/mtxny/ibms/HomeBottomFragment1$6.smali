.class Lcom/mtxny/ibms/HomeBottomFragment1$6;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "HomeBottomFragment1.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment1;->postGetAppDeviceInfo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment1;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V
    .locals 0

    .line 528
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 531
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 532
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const p2, 0x7f0f0243

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 528
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1$6;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 5

    .line 538
    :try_start_0
    const-class v0, Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/DeviceInfoBean;

    if-nez p1, :cond_0

    .line 540
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 541
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f0f0243

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void

    .line 544
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getResult()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 545
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 546
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iput-object p1, v0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    .line 548
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$402(Lcom/mtxny/ibms/HomeBottomFragment1;Ljava/lang/String;)Ljava/lang/String;

    .line 549
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment1;->addMaker(Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;)V

    .line 553
    new-instance p1, Lcom/amap/api/maps/CoordinateConverter;

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/amap/api/maps/CoordinateConverter;-><init>(Landroid/content/Context;)V

    .line 554
    sget-object v0, Lcom/amap/api/maps/CoordinateConverter$CoordType;->GPS:Lcom/amap/api/maps/CoordinateConverter$CoordType;

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/CoordinateConverter;->from(Lcom/amap/api/maps/CoordinateConverter$CoordType;)Lcom/amap/api/maps/CoordinateConverter;

    .line 555
    new-instance v0, Lcom/amap/api/maps/model/LatLng;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object v1, v1, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getLat()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment1$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object v3, v3, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getLng()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/CoordinateConverter;->coord(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/CoordinateConverter;

    .line 556
    invoke-virtual {p1}, Lcom/amap/api/maps/CoordinateConverter;->convert()Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    .line 557
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-wide v1, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v3, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/mtxny/ibms/HomeBottomFragment1;->initAddress(DD)V

    .line 560
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$500(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getObject()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 561
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$500(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->showInfoWindow()V

    .line 562
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$600(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    .line 564
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1;->tvDeviceNo:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getNumber()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 566
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$700(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    goto :goto_0

    .line 568
    :cond_2
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 569
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 572
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
