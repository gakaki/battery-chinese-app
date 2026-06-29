.class public Lcom/mtxny/ibms/HomeBottomFragment1;
.super Lcom/mtxny/ibms/base/BaseFragment;
.source "HomeBottomFragment1.java"

# interfaces
.implements Lcom/amap/api/maps/AMap$OnMarkerClickListener;
.implements Lcom/amap/api/maps/AMap$InfoWindowAdapter;
.implements Lcom/amap/api/maps/AMap$OnMapClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;
    }
.end annotation


# instance fields
.field private final ALERTMAP:Ljava/lang/String;

.field public aMap:Lcom/amap/api/maps/AMap;

.field public bannerId:I

.field public bannerShow:Z

.field public bannerText:Ljava/lang/String;

.field private bindPhoneDialog:Lcom/mtxny/ibms/widget/IosDialog;

.field private bindPhoneFlag:Z

.field private chargeCurrent:Ljava/lang/String;

.field private clickMaker:Lcom/amap/api/maps/model/Marker;

.field private deviceLat:D

.field private deviceLng:D

.field private disChargeCurrent:Ljava/lang/String;

.field private divice_id:Ljava/lang/String;

.field private infoWindow:Landroid/view/View;

.field isFirst:Z

.field private is_soft:Ljava/lang/String;

.field private ivSingnal:Landroid/widget/ImageView;

.field iv_banner_close:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090172
    .end annotation
.end field

.field ll_banner:Landroid/widget/LinearLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0901ab
    .end annotation
.end field

.field private ll_infowindow_soc:Landroid/widget/LinearLayout;

.field private localArea:Ljava/lang/String;

.field private login_identity:I

.field public mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

.field private mHandler:Landroid/os/Handler;

.field private mIosDialog:Lcom/mtxny/ibms/widget/IosDialog;

.field public mLocationListener:Lcom/amap/api/location/AMapLocationListener;

.field public mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

.field private mUnbinder:Lbutterknife/Unbinder;

.field public mapView:Lcom/amap/api/maps/MapView;

.field public mlocationClient:Lcom/amap/api/location/AMapLocationClient;

.field public myslidingDrawer:Landroid/widget/SlidingDrawer;

.field private number:Ljava/lang/String;

.field private overDueStamp:J

.field private refreshClickedTime:J

.field private sid:Ljava/lang/String;

.field tvDeviceNo:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090328
    .end annotation
.end field

.field tv_banner:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090339
    .end annotation
.end field

.field private tv_device_area:Landroid/widget/TextView;

.field private tv_device_voltage:Landroid/widget/TextView;

.field private tv_gps:Landroid/widget/TextView;

.field private tv_iccid:Landroid/widget/TextView;

.field private tv_info_soc:Landroid/widget/TextView;

.field private tv_info_state:Landroid/widget/TextView;

.field private tv_locatetime:Landroid/widget/TextView;

.field private tv_name:Landroid/widget/TextView;

.field private tv_status:Landroid/widget/TextView;

.field private tv_theftproof_status:Landroid/widget/TextView;

.field private upTimer:Ljava/util/Timer;

.field private upTimerTask:Ljava/util/TimerTask;

.field zoomFlag:Z


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 104
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseFragment;-><init>()V

    const-string v0, ""

    .line 126
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->divice_id:Ljava/lang/String;

    .line 127
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->sid:Ljava/lang/String;

    .line 128
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->number:Ljava/lang/String;

    .line 129
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->localArea:Ljava/lang/String;

    .line 130
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->is_soft:Ljava/lang/String;

    .line 131
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->chargeCurrent:Ljava/lang/String;

    .line 132
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->disChargeCurrent:Ljava/lang/String;

    const/4 v1, 0x0

    .line 139
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->infoWindow:Landroid/view/View;

    const/4 v2, -0x1

    .line 160
    iput v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->login_identity:I

    const/4 v2, 0x1

    .line 164
    iput-boolean v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->bindPhoneFlag:Z

    const-wide/16 v3, 0x0

    .line 165
    iput-wide v3, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->refreshClickedTime:J

    .line 649
    iput-wide v3, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->overDueStamp:J

    .line 721
    iput-boolean v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->isFirst:Z

    .line 1170
    iput-boolean v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->zoomFlag:Z

    const-string v2, "alertmap"

    .line 1210
    iput-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->ALERTMAP:Ljava/lang/String;

    .line 1451
    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment1$10;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$10;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    iput-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mHandler:Landroid/os/Handler;

    .line 1519
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->bannerText:Ljava/lang/String;

    .line 1609
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->bindPhoneDialog:Lcom/mtxny/ibms/widget/IosDialog;

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/HomeBottomFragment1;)V
    .locals 0

    .line 104
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->drawOpenIndicator()V

    return-void
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/HomeBottomFragment1;)V
    .locals 0

    .line 104
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->drawCloseIndicator()V

    return-void
.end method

.method static synthetic access$1000(Lcom/mtxny/ibms/HomeBottomFragment1;)D
    .locals 2

    .line 104
    iget-wide v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->deviceLat:D

    return-wide v0
.end method

.method static synthetic access$1100(Lcom/mtxny/ibms/HomeBottomFragment1;)D
    .locals 2

    .line 104
    iget-wide v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->deviceLng:D

    return-wide v0
.end method

.method static synthetic access$1200(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mIosDialog:Lcom/mtxny/ibms/widget/IosDialog;

    return-object p0
.end method

.method static synthetic access$1202(Lcom/mtxny/ibms/HomeBottomFragment1;Lcom/mtxny/ibms/widget/IosDialog;)Lcom/mtxny/ibms/widget/IosDialog;
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mIosDialog:Lcom/mtxny/ibms/widget/IosDialog;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/mtxny/ibms/HomeBottomFragment1;)Landroid/os/Handler;
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->bindPhoneDialog:Lcom/mtxny/ibms/widget/IosDialog;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/mtxny/ibms/HomeBottomFragment1;)Ljava/lang/String;
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->sid:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/mtxny/ibms/HomeBottomFragment1;)Ljava/lang/String;
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->number:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/HomeBottomFragment1;)J
    .locals 2

    .line 104
    iget-wide v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->refreshClickedTime:J

    return-wide v0
.end method

.method static synthetic access$202(Lcom/mtxny/ibms/HomeBottomFragment1;J)J
    .locals 0

    .line 104
    iput-wide p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->refreshClickedTime:J

    return-wide p1
.end method

.method static synthetic access$300(Lcom/mtxny/ibms/HomeBottomFragment1;)V
    .locals 0

    .line 104
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->postGetAppDeviceInfo()V

    return-void
.end method

.method static synthetic access$402(Lcom/mtxny/ibms/HomeBottomFragment1;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->divice_id:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$500(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/amap/api/maps/model/Marker;
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->clickMaker:Lcom/amap/api/maps/model/Marker;

    return-object p0
.end method

.method static synthetic access$600(Lcom/mtxny/ibms/HomeBottomFragment1;)V
    .locals 0

    .line 104
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->showOfflineToast()V

    return-void
.end method

.method static synthetic access$700(Lcom/mtxny/ibms/HomeBottomFragment1;)V
    .locals 0

    .line 104
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->showBindPhoneDialog()V

    return-void
.end method

.method static synthetic access$800(Lcom/mtxny/ibms/HomeBottomFragment1;DD)V
    .locals 0

    .line 104
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mtxny/ibms/HomeBottomFragment1;->moveAMap(DD)V

    return-void
.end method

.method static synthetic access$900(Lcom/mtxny/ibms/HomeBottomFragment1;)Ljava/lang/String;
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->localArea:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$902(Lcom/mtxny/ibms/HomeBottomFragment1;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->localArea:Ljava/lang/String;

    return-object p1
.end method

.method private deviceDefense(Ljava/lang/String;)V
    .locals 4

    .line 476
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f0f0249

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V

    .line 478
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 479
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->number:Ljava/lang/String;

    const-string v2, "number"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "operation"

    .line 480
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 481
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 482
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "token"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 484
    new-instance p1, Lcom/mtxny/ibms/HomeBottomFragment1$5;

    invoke-direct {p1, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$5;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    const-string v1, "https://app.mtbms.com:883/index.php/app/v1.0/device/deviceDefense"

    invoke-static {v1, v0, p1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private drawCloseIndicator()V
    .locals 4

    .line 464
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f0902ed

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 465
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v2, 0x7f09019b

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    const v2, 0x7f0800fa

    .line 468
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 469
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 470
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const/16 v3, 0x32

    invoke-static {v3, v2}, Lcom/mtxny/ibms/util/CommonUtils;->dp2px(ILandroid/content/Context;)I

    move-result v2

    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 471
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const/16 v3, 0x14

    invoke-static {v3, v2}, Lcom/mtxny/ibms/util/CommonUtils;->dp2px(ILandroid/content/Context;)I

    move-result v2

    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 472
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private drawOpenIndicator()V
    .locals 5

    .line 448
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f0902ed

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 449
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v2, 0x7f09019b

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 450
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const v3, 0x7f09019c

    invoke-virtual {v2, v3}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    const v3, 0x7f080156

    .line 452
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 454
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const/4 v3, -0x1

    .line 455
    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 456
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    const/16 v4, 0x14

    invoke-static {v4, v3}, Lcom/mtxny/ibms/util/CommonUtils;->dp2px(ILandroid/content/Context;)I

    move-result v3

    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 457
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "#FFFFFF"

    .line 459
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/4 v0, 0x0

    const/16 v1, 0xa

    .line 460
    invoke-virtual {v2, v0, v4, v0, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-void
.end method

.method private init()V
    .locals 2

    .line 594
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    if-nez v0, :cond_1

    .line 595
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps/MapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    .line 596
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "en_US"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 597
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    const-string v1, "en"

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMapLanguage(Ljava/lang/String;)V

    goto :goto_0

    .line 599
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    const-string v1, "zh_cn"

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMapLanguage(Ljava/lang/String;)V

    .line 600
    :goto_0
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->setUpMap()V

    .line 602
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setOnMarkerClickListener(Lcom/amap/api/maps/AMap$OnMarkerClickListener;)V

    .line 604
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setInfoWindowAdapter(Lcom/amap/api/maps/AMap$InfoWindowAdapter;)V

    .line 606
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setOnMapClickListener(Lcom/amap/api/maps/AMap$OnMapClickListener;)V

    :cond_1
    return-void
.end method

.method private initDeviceData(Landroid/view/View;)V
    .locals 7

    .line 828
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    if-eqz v0, :cond_16

    const v0, 0x7f0901b2

    .line 830
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->ll_infowindow_soc:Landroid/widget/LinearLayout;

    .line 831
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getApp_show_soc()Ljava/lang/String;

    move-result-object v0

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const v0, 0x7f0e0020

    .line 832
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 833
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->ll_infowindow_soc:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const v0, 0x7f0e001f

    .line 835
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 836
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->ll_infowindow_soc:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_0
    const v0, 0x7f09034e

    .line 839
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_name:Landroid/widget/TextView;

    .line 840
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f090351

    .line 842
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_status:Landroid/widget/TextView;

    .line 843
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getStatus_title()Ljava/lang/String;

    move-result-object v0

    .line 844
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_status:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, 0x7f0f027e

    .line 845
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const v2, 0x7f0f0280

    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const v2, 0x7f0f027d

    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 848
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_status:Landroid/widget/TextView;

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 846
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_status:Landroid/widget/TextView;

    const/high16 v2, -0x10000

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_2
    const v0, 0x7f09035a

    .line 854
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 855
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getLive()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f09034c

    .line 857
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_locatetime:Landroid/widget/TextView;

    .line 858
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getLocatetime()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f090349

    .line 860
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_iccid:Landroid/widget/TextView;

    .line 861
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getIccid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const v2, 0x7f0f032f

    if-eqz v0, :cond_3

    .line 862
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_iccid:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_3

    .line 864
    :cond_3
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_iccid:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getIccid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_3
    const v0, 0x7f090348

    .line 887
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_gps:Landroid/widget/TextView;

    .line 888
    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getGnss()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f090353

    .line 890
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_theftproof_status:Landroid/widget/TextView;

    .line 891
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getTheftState()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    if-nez v0, :cond_4

    .line 892
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_theftproof_status:Landroid/widget/TextView;

    const v4, 0x7f0f0057

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(I)V

    goto :goto_5

    .line 894
    :cond_4
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getTheftState()Ljava/lang/String;

    move-result-object v0

    const/4 v4, -0x1

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/16 v6, 0x31

    if-eq v5, v6, :cond_6

    const/16 v6, 0x32

    if-eq v5, v6, :cond_5

    goto :goto_4

    :cond_5
    const-string v5, "2"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v4, 0x1

    goto :goto_4

    :cond_6
    const-string v5, "1"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v4, 0x0

    :cond_7
    :goto_4
    if-eqz v4, :cond_9

    if-eq v4, v3, :cond_8

    .line 905
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_theftproof_status:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_5

    .line 902
    :cond_8
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_theftproof_status:Landroid/widget/TextView;

    const v4, 0x7f0f025b

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(I)V

    goto :goto_5

    .line 899
    :cond_9
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_theftproof_status:Landroid/widget/TextView;

    const v4, 0x7f0f0298

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(I)V

    :goto_5
    const v0, 0x7f090346

    .line 910
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_device_voltage:Landroid/widget/TextView;

    .line 911
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getVolt()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 912
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_device_voltage:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_6

    .line 914
    :cond_a
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_device_voltage:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v5}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getVolt()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "V"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_6
    const v0, 0x7f090342

    .line 917
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_device_area:Landroid/widget/TextView;

    .line 918
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->localArea:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 919
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_device_area:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_7

    .line 921
    :cond_b
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_device_area:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->localArea:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_7
    const v0, 0x7f09034b

    .line 940
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_info_soc:Landroid/widget/TextView;

    .line 941
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getSoc()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 942
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_info_soc:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_8

    .line 944
    :cond_c
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_info_soc:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v4}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v4

    invoke-virtual {v4}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getSoc()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "%"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_8
    const v0, 0x7f09034a

    .line 946
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_info_state:Landroid/widget/TextView;

    .line 948
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getWorkState()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mtxny/ibms/util/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 949
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getWorkState()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    :cond_d
    if-nez v1, :cond_e

    .line 951
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_info_state:Landroid/widget/TextView;

    const v1, 0x7f0f0322

    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9

    :cond_e
    if-ne v1, v3, :cond_f

    .line 953
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_info_state:Landroid/widget/TextView;

    const v1, 0x7f0f0321

    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9

    :cond_f
    const/4 v0, 0x2

    if-ne v1, v0, :cond_10

    .line 955
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_info_state:Landroid/widget/TextView;

    const v1, 0x7f0f0323

    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9

    .line 957
    :cond_10
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_info_state:Landroid/widget/TextView;

    const v1, 0x7f0f0324

    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_9
    const v0, 0x7f09016f

    .line 960
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->ivSingnal:Landroid/widget/ImageView;

    .line 961
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getRssi()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    const/16 v0, 0x51

    if-lt p1, v0, :cond_11

    .line 963
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->ivSingnal:Landroid/widget/ImageView;

    const v0, 0x7f0e0017

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_a

    :cond_11
    const/16 v0, 0x3d

    if-lt p1, v0, :cond_12

    .line 965
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->ivSingnal:Landroid/widget/ImageView;

    const v0, 0x7f0e0016

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_a

    :cond_12
    const/16 v0, 0x29

    if-lt p1, v0, :cond_13

    .line 967
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->ivSingnal:Landroid/widget/ImageView;

    const v0, 0x7f0e0015

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_a

    :cond_13
    const/16 v0, 0x15

    if-lt p1, v0, :cond_14

    .line 969
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->ivSingnal:Landroid/widget/ImageView;

    const v0, 0x7f0e0014

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_a

    :cond_14
    if-lez p1, :cond_15

    .line 971
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->ivSingnal:Landroid/widget/ImageView;

    const v0, 0x7f0e0013

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_a

    .line 973
    :cond_15
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->ivSingnal:Landroid/widget/ImageView;

    const v0, 0x7f0e0012

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    :cond_16
    :goto_a
    return-void
.end method

.method private moveAMap(DD)V
    .locals 2

    .line 1173
    iget-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->zoomFlag:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1174
    iput-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->zoomFlag:Z

    .line 1175
    new-instance v0, Lcom/amap/api/maps/model/CameraPosition;

    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    invoke-direct {v1, p1, p2, p3, p4}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    const/high16 p1, 0x41700000    # 15.0f

    const/4 p2, 0x0

    invoke-direct {v0, v1, p1, p2, p2}, Lcom/amap/api/maps/model/CameraPosition;-><init>(Lcom/amap/api/maps/model/LatLng;FFF)V

    .line 1176
    invoke-static {v0}, Lcom/amap/api/maps/CameraUpdateFactory;->newCameraPosition(Lcom/amap/api/maps/model/CameraPosition;)Lcom/amap/api/maps/CameraUpdate;

    move-result-object p1

    .line 1177
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {p2, p1}, Lcom/amap/api/maps/AMap;->moveCamera(Lcom/amap/api/maps/CameraUpdate;)V

    goto :goto_0

    .line 1179
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    invoke-direct {v1, p1, p2, p3, p4}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-static {v1}, Lcom/amap/api/maps/CameraUpdateFactory;->newLatLng(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/CameraUpdate;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/AMap;->moveCamera(Lcom/amap/api/maps/CameraUpdate;)V

    .line 1182
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/mtxny/ibms/util/CommonUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lcom/mtxny/ibms/util/CommonUtils;->getScreenHeight(Landroid/content/Context;)I

    move-result p3

    div-int/lit8 p3, p3, 0x2

    invoke-virtual {p1, p2, p3}, Lcom/amap/api/maps/AMap;->setPointToCenter(II)V

    return-void
.end method

.method private declared-synchronized postGetAppDeviceInfo()V
    .locals 4

    monitor-enter p0

    .line 508
    :try_start_0
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->resetDeviceInfo()V

    .line 510
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/HomeBottom;

    .line 511
    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottom;->isUpdateDialogShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 512
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f0f0249

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V

    .line 515
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->number:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 516
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->isShow()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 517
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 518
    :cond_1
    monitor-exit p0

    return-void

    :cond_2
    :try_start_1
    const-string v0, "https://app.mtbms.com:883/index.php/app/v1.0/device/getAppDeviceInfo"

    .line 522
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "number"

    .line 523
    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->number:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 525
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    const-string v2, "token"

    .line 526
    invoke-static {v1}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 528
    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment1$6;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$6;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-static {v0, v1, v2}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 576
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private resetDeviceInfo()V
    .locals 1

    const/4 v0, 0x0

    .line 579
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    const-string v0, ""

    .line 580
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->localArea:Ljava/lang/String;

    return-void
.end method

.method private setUpMap()V
    .locals 2

    .line 617
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0}, Lcom/amap/api/maps/AMap;->getUiSettings()Lcom/amap/api/maps/UiSettings;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/UiSettings;->setMyLocationButtonEnabled(Z)V

    .line 618
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMyLocationEnabled(Z)V

    .line 620
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMyLocationType(I)V

    .line 622
    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment1$7;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$7;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mLocationListener:Lcom/amap/api/location/AMapLocationListener;

    return-void
.end method

.method private showBindPhoneDialog()V
    .locals 4

    const-string v0, ""

    const-string v1, "key_login_bind_phone"

    .line 1611
    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1612
    iget v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->login_identity:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_2

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1615
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->bindPhoneDialog:Lcom/mtxny/ibms/widget/IosDialog;

    if-eqz v0, :cond_1

    return-void

    .line 1618
    :cond_1
    iget-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->bindPhoneFlag:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 1619
    iput-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->bindPhoneFlag:Z

    .line 1624
    new-instance v1, Lcom/mtxny/ibms/widget/IosDialog;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f100217

    invoke-direct {v1, v2, v3}, Lcom/mtxny/ibms/widget/IosDialog;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->bindPhoneDialog:Lcom/mtxny/ibms/widget/IosDialog;

    const v2, 0x7f0f02a8

    .line 1625
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/widget/IosDialog;->setTv(Ljava/lang/String;)V

    .line 1626
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->bindPhoneDialog:Lcom/mtxny/ibms/widget/IosDialog;

    const v2, 0x7f0900b4

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/widget/IosDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1627
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->bindPhoneDialog:Lcom/mtxny/ibms/widget/IosDialog;

    const v2, 0x7f0900f0

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/widget/IosDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1629
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->bindPhoneDialog:Lcom/mtxny/ibms/widget/IosDialog;

    const v1, 0x7f0f0050

    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setButton_confirm(Ljava/lang/String;)V

    .line 1630
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->bindPhoneDialog:Lcom/mtxny/ibms/widget/IosDialog;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment1$16;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$16;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setOnConfirmListener(Landroid/view/View$OnClickListener;)V

    .line 1640
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->bindPhoneDialog:Lcom/mtxny/ibms/widget/IosDialog;

    const v1, 0x7f0f02b0

    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setButton_cancel(Ljava/lang/String;)V

    .line 1641
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->bindPhoneDialog:Lcom/mtxny/ibms/widget/IosDialog;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment1$17;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$17;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setOnCancelListener(Landroid/view/View$OnClickListener;)V

    .line 1647
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->bindPhoneDialog:Lcom/mtxny/ibms/widget/IosDialog;

    invoke-virtual {v0}, Lcom/mtxny/ibms/widget/IosDialog;->show()V

    :cond_2
    :goto_0
    return-void
.end method

.method private showOfflineToast()V
    .locals 6

    .line 1431
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1434
    :cond_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/HomeBottom;

    if-eqz v0, :cond_1

    .line 1435
    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottom;->mViewPager:Lcom/mtxny/ibms/widget/NoSlidingViewPager;

    invoke-virtual {v0}, Lcom/mtxny/ibms/widget/NoSlidingViewPager;->getCurrentItem()I

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const-string v0, "yyyy-MM-dd HH:mm:ss"

    .line 1439
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getLive()Ljava/lang/String;

    move-result-object v1

    .line 1440
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getCurDate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/mtxny/ibms/util/CommonUtils;->getTimeStamp(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    .line 1441
    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/CommonUtils;->getTimeStamp(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v0

    div-long/2addr v0, v4

    const-wide/16 v4, 0x708

    sub-long/2addr v2, v4

    cmp-long v4, v2, v0

    if-lez v4, :cond_2

    const v0, 0x7f0f02f9

    .line 1444
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private startUpTimer()V
    .locals 8

    const-string v0, "maptest"

    const-string v1, "----startUpTimer----"

    .line 1465
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1466
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->upTimer:Ljava/util/Timer;

    if-eqz v1, :cond_0

    return-void

    .line 1469
    :cond_0
    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->upTimer:Ljava/util/Timer;

    .line 1470
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment1$11;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$11;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->upTimerTask:Ljava/util/TimerTask;

    const-string v1, "----startUpTimer 222222222----"

    .line 1481
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1482
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->upTimer:Ljava/util/Timer;

    if-eqz v2, :cond_1

    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->upTimerTask:Ljava/util/TimerTask;

    if-eqz v3, :cond_1

    const-wide/16 v4, 0x7530

    const-wide/16 v6, 0x7530

    .line 1483
    invoke-virtual/range {v2 .. v7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    :cond_1
    return-void
.end method

.method private stopUpTimer()V
    .locals 2

    const-string v0, "maptest"

    const-string v1, "----stopUpTimer----"

    .line 1489
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1490
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->upTimer:Ljava/util/Timer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1491
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 1492
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->upTimer:Ljava/util/Timer;

    .line 1494
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->upTimerTask:Ljava/util/TimerTask;

    if-eqz v0, :cond_1

    .line 1495
    invoke-virtual {v0}, Ljava/util/TimerTask;->cancel()Z

    .line 1496
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->upTimerTask:Ljava/util/TimerTask;

    :cond_1
    return-void
.end method


# virtual methods
.method public addMaker(Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;)V
    .locals 8

    .line 1136
    new-instance v0, Lcom/amap/api/maps/CoordinateConverter;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/amap/api/maps/CoordinateConverter;-><init>(Landroid/content/Context;)V

    .line 1137
    sget-object v1, Lcom/amap/api/maps/CoordinateConverter$CoordType;->GPS:Lcom/amap/api/maps/CoordinateConverter$CoordType;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/CoordinateConverter;->from(Lcom/amap/api/maps/CoordinateConverter$CoordType;)Lcom/amap/api/maps/CoordinateConverter;

    .line 1138
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getLat()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getLng()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/CoordinateConverter;->coord(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/CoordinateConverter;

    .line 1139
    invoke-virtual {v0}, Lcom/amap/api/maps/CoordinateConverter;->convert()Lcom/amap/api/maps/model/LatLng;

    move-result-object v0

    .line 1140
    iget-wide v1, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iput-wide v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->deviceLat:D

    .line 1141
    iget-wide v0, v0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iput-wide v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->deviceLng:D

    .line 1145
    iget-wide v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->deviceLat:D

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/mtxny/ibms/HomeBottomFragment1;->moveAMap(DD)V

    .line 1146
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "--------lat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->deviceLat:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, "-----lng="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->deviceLng:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "maptest"

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1148
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->clickMaker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 1149
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->remove()V

    .line 1151
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getStatus_title()Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0f027e

    .line 1152
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    const v1, 0x7f0f0280

    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const v1, 0x7f0f027d

    .line 1153
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 1160
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    new-instance v1, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v1}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    new-instance v3, Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->deviceLat:D

    iget-wide v6, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->deviceLng:D

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 1161
    invoke-virtual {v1, v3}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    .line 1162
    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/MarkerOptions;->draggable(Z)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    .line 1164
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0e001c

    invoke-static {v2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 1163
    invoke-static {v2}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    .line 1160
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->clickMaker:Lcom/amap/api/maps/model/Marker;

    goto :goto_1

    .line 1154
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->aMap:Lcom/amap/api/maps/AMap;

    new-instance v1, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v1}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    new-instance v3, Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->deviceLat:D

    iget-wide v6, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->deviceLng:D

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 1155
    invoke-virtual {v1, v3}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    .line 1156
    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/MarkerOptions;->draggable(Z)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    .line 1158
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0e001d

    invoke-static {v2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 1157
    invoke-static {v2}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    .line 1154
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->clickMaker:Lcom/amap/api/maps/model/Marker;

    .line 1167
    :goto_1
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->clickMaker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setObject(Ljava/lang/Object;)V

    return-void
.end method

.method public changeFragment2LeftMenu(Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;Lcom/mtxny/ibms/HomeBottomFragment2;)V
    .locals 5

    .line 1187
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->getOperator_id()Ljava/lang/String;

    move-result-object v0

    .line 1188
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->getManufacturer_id()Ljava/lang/String;

    move-result-object v1

    .line 1189
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->getStore_id()Ljava/lang/String;

    move-result-object p1

    const-string v2, "0"

    .line 1193
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v0, "store"

    goto :goto_0

    .line 1196
    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "operator"

    move-object v4, v0

    move-object v0, p1

    move-object p1, v4

    goto :goto_0

    .line 1199
    :cond_1
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string v0, "manufacturer"

    move-object p1, v1

    .line 1206
    :goto_0
    invoke-virtual {p2, v0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->changeLeftMenu(Ljava/lang/String;Ljava/lang/String;)V

    .line 1207
    invoke-virtual {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->clearSearch()V

    :cond_2
    return-void
.end method

.method public checkOverDue()V
    .locals 8

    .line 651
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    const-string v4, "overDueStamp"

    .line 652
    invoke-static {v4, v2, v3}, Lcom/mtxny/ibms/util/PreferenceUtil;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    iput-wide v5, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->overDueStamp:J

    cmp-long v7, v5, v2

    if-nez v7, :cond_0

    .line 654
    iput-wide v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->overDueStamp:J

    .line 655
    invoke-static {v4, v0, v1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitLong(Ljava/lang/String;J)V

    .line 658
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "------overDueStamp="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->overDueStamp:J

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "overdue"

    invoke-static {v3, v2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 659
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "------currStamp="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 661
    iget-wide v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->overDueStamp:J

    sub-long v2, v0, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    const-wide/16 v5, 0x3e8

    div-long/2addr v2, v5

    const-wide/32 v5, 0x15180

    cmp-long v7, v2, v5

    if-lez v7, :cond_1

    .line 662
    iput-wide v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->overDueStamp:J

    .line 663
    invoke-static {v4, v0, v1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitLong(Ljava/lang/String;J)V

    .line 664
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->showOverdueInfo()V

    :cond_1
    return-void
.end method

.method public getBanner()V
    .locals 2

    .line 1521
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment1$14;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$14;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1581
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public getInfoContents(Lcom/amap/api/maps/model/Marker;)Landroid/view/View;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getInfoWindow(Lcom/amap/api/maps/model/Marker;)Landroid/view/View;
    .locals 2

    .line 818
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->infoWindow:Landroid/view/View;

    if-nez p1, :cond_0

    .line 819
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0c0053

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->infoWindow:Landroid/view/View;

    .line 821
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->infoWindow:Landroid/view/View;

    invoke-direct {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->initDeviceData(Landroid/view/View;)V

    .line 822
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->infoWindow:Landroid/view/View;

    return-object p1
.end method

.method public gotoRecharge()V
    .locals 4

    const-string v0, "key_login_identity"

    const/4 v1, -0x1

    .line 1423
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 1424
    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const-class v3, Lcom/mtxny/ibms/Web;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v2, 0x7f0f0277

    .line 1425
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "title"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1426
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/recharge?sid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->sid:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "&user_type=&user_id=&loginType="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "url"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1427
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment1;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public initAddress(DD)V
    .locals 2

    .line 983
    new-instance v0, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    new-instance v1, Lcom/amap/api/services/core/LatLonPoint;

    invoke-direct {v1, p1, p2, p3, p4}, Lcom/amap/api/services/core/LatLonPoint;-><init>(DD)V

    const/high16 p1, 0x41200000    # 10.0f

    const-string p2, "autonavi"

    invoke-direct {v0, v1, p1, p2}, Lcom/amap/api/services/geocoder/RegeocodeQuery;-><init>(Lcom/amap/api/services/core/LatLonPoint;FLjava/lang/String;)V

    .line 985
    :try_start_0
    new-instance p1, Lcom/amap/api/services/geocoder/GeocodeSearch;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/amap/api/services/geocoder/GeocodeSearch;-><init>(Landroid/content/Context;)V

    .line 986
    invoke-virtual {p1, v0}, Lcom/amap/api/services/geocoder/GeocodeSearch;->getFromLocationAsyn(Lcom/amap/api/services/geocoder/RegeocodeQuery;)V

    .line 987
    new-instance p2, Lcom/mtxny/ibms/HomeBottomFragment1$8;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$8;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {p1, p2}, Lcom/amap/api/services/geocoder/GeocodeSearch;->setOnGeocodeSearchListener(Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1006
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public initBanner()V
    .locals 2

    .line 1501
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_banner:Landroid/widget/TextView;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment1$12;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$12;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1507
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->iv_banner_close:Landroid/widget/ImageView;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment1$13;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$13;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1514
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getBanner()V

    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 3

    .line 369
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 371
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f0901d8

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SlidingDrawer;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->myslidingDrawer:Landroid/widget/SlidingDrawer;

    .line 372
    invoke-virtual {v0}, Landroid/widget/SlidingDrawer;->open()V

    .line 373
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->drawOpenIndicator()V

    .line 375
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->myslidingDrawer:Landroid/widget/SlidingDrawer;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment1$1;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$1;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {v0, v1}, Landroid/widget/SlidingDrawer;->setOnDrawerOpenListener(Landroid/widget/SlidingDrawer$OnDrawerOpenListener;)V

    .line 381
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->myslidingDrawer:Landroid/widget/SlidingDrawer;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment1$2;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$2;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {v0, v1}, Landroid/widget/SlidingDrawer;->setOnDrawerCloseListener(Landroid/widget/SlidingDrawer$OnDrawerCloseListener;)V

    .line 389
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1, v1}, Lcom/amap/api/maps/MapsInitializer;->updatePrivacyShow(Landroid/content/Context;ZZ)V

    .line 390
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/amap/api/maps/MapsInitializer;->updatePrivacyAgree(Landroid/content/Context;Z)V

    .line 392
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f0901c8

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/MapView;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mapView:Lcom/amap/api/maps/MapView;

    .line 393
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/MapView;->onCreate(Landroid/os/Bundle;)V

    .line 394
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->init()V

    .line 395
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->initBanner()V

    .line 397
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f090137

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 398
    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment1$3;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$3;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 419
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f090138

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 420
    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment1$4;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$4;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 433
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f090175

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 434
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f0902a9

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 435
    iget v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->login_identity:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    const/4 v1, -0x1

    .line 436
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 437
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    :cond_0
    const v1, 0x7f0e000c

    .line 439
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const p1, -0x727273

    .line 440
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 443
    :goto_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->showOverdueInfo()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 169
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseFragment;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "key_login_identity"

    const/4 v0, 0x0

    .line 170
    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->login_identity:I

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 176
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p3

    invoke-virtual {p3, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    const p3, 0x7f0c0046

    const/4 v0, 0x0

    .line 178
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 179
    invoke-static {p0, p1}, Lbutterknife/ButterKnife;->bind(Ljava/lang/Object;Landroid/view/View;)Lbutterknife/Unbinder;

    move-result-object p2

    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mUnbinder:Lbutterknife/Unbinder;

    const-string p2, "key_user_sid"

    const-string p3, ""

    .line 180
    invoke-static {p2, p3}, Lcom/mtxny/ibms/util/PreferenceUtil;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->sid:Ljava/lang/String;

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 711
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseFragment;->onDestroy()V

    .line 712
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps/MapView;->onDestroy()V

    .line 713
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v0, :cond_0

    .line 714
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    .line 715
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->onDestroy()V

    const/4 v0, 0x0

    .line 716
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 718
    :cond_0
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->stopUpTimer()V

    return-void
.end method

.method public onDestroyView()V
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mUnbinder:Lbutterknife/Unbinder;

    invoke-interface {v0}, Lbutterknife/Unbinder;->unbind()V

    .line 187
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 188
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseFragment;->onDestroyView()V

    return-void
.end method

.method public onMapClick(Lcom/amap/api/maps/model/LatLng;)V
    .locals 0

    .line 1017
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->clickMaker:Lcom/amap/api/maps/model/Marker;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->isInfoWindowShown()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1018
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->clickMaker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->hideInfoWindow()V

    :cond_0
    return-void
.end method

.method public onMarkerClick(Lcom/amap/api/maps/model/Marker;)Z
    .locals 2

    .line 1024
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getObject()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 1025
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->clickMaker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->isInfoWindowShown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1026
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->clickMaker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->hideInfoWindow()V

    .line 1027
    :cond_0
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->clickMaker:Lcom/amap/api/maps/model/Marker;

    return v1

    .line 1030
    :cond_1
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->clickMaker:Lcom/amap/api/maps/model/Marker;

    .line 1032
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->showInfoWindow()V

    return v1
.end method

.method public onPause()V
    .locals 1

    .line 690
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseFragment;->onPause()V

    .line 691
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps/MapView;->onPause()V

    .line 692
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->stopUpTimer()V

    .line 694
    invoke-static {}, Lcom/mtxny/ibms/util/ToastUtil;->dismiss()V

    return-void
.end method

.method public onReceiveDeviceInfoEvent(Lcom/mtxny/ibms/bean/DeviceInfoEvent;)V
    .locals 3
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    if-eqz p1, :cond_1

    .line 1090
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/DeviceInfoEvent;->getData()Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->getNumber()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->number:Ljava/lang/String;

    .line 1092
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tvDeviceNo:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1094
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/DeviceInfoEvent;->getType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 1095
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/HomeBottom;

    .line 1096
    iget-object v1, v0, Lcom/mtxny/ibms/HomeBottom;->mViewPager:Lcom/mtxny/ibms/widget/NoSlidingViewPager;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/widget/NoSlidingViewPager;->setCurrentItem(I)V

    .line 1098
    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottom;->getFragmentList()Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/HomeBottomFragment2;

    .line 1099
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/DeviceInfoEvent;->getData()Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->getNumber()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/HomeBottomFragment2;->setSelectNumber(Ljava/lang/String;)V

    .line 1100
    iput-boolean v1, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->scrollFlag:Z

    .line 1101
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/DeviceInfoEvent;->getData()Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment1;->changeFragment2LeftMenu(Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;Lcom/mtxny/ibms/HomeBottomFragment2;)V

    .line 1104
    :cond_0
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->postGetAppDeviceInfo()V

    .line 1105
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->init()V

    :cond_1
    return-void
.end method

.method public onResume()V
    .locals 1

    .line 673
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseFragment;->onResume()V

    .line 674
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps/MapView;->onResume()V

    .line 675
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/HomeBottom;

    .line 676
    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottom;->getCurrIndex()I

    move-result v0

    if-nez v0, :cond_0

    .line 678
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->postGetAppDeviceInfo()V

    .line 679
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->startUpTimer()V

    .line 680
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->checkOverDue()V

    .line 681
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getBanner()V

    :cond_0
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 702
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 703
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/MapView;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public onStart()V
    .locals 0

    .line 586
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseFragment;->onStart()V

    return-void
.end method

.method public onViewClick(Landroid/view/View;)V
    .locals 10
    .annotation runtime Lbutterknife/OnClick;
        value = {
            0x7f0901ac,
            0x7f0901b3,
            0x7f0901b6,
            0x7f0901ba,
            0x7f0901b1,
            0x7f0901b7,
            0x7f0901b8,
            0x7f0901b0,
            0x7f0901ae,
            0x7f0901af
        }
    .end annotation

    .line 213
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 219
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0901b7

    if-ne p1, v0, :cond_1

    .line 221
    iget v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->login_identity:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x0

    const-string v2, "key_login_identity"

    if-eq p1, v0, :cond_2

    const v0, 0x7f0901ac

    if-eq p1, v0, :cond_2

    const v0, 0x7f0901b3

    if-eq p1, v0, :cond_2

    const v0, 0x7f0901b6

    if-eq p1, v0, :cond_2

    const v0, 0x7f0901ba

    if-eq p1, v0, :cond_2

    const v0, 0x7f0901b1

    if-eq p1, v0, :cond_2

    const v0, 0x7f0901b8

    if-eq p1, v0, :cond_2

    const v0, 0x7f0901b0

    if-ne p1, v0, :cond_3

    .line 228
    :cond_2
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getExpire()Ljava/lang/String;

    move-result-object v0

    const-string v3, "yyyy-MM-dd"

    .line 230
    invoke-static {v0, v3}, Lcom/mtxny/ibms/util/CommonUtils;->getTimeStamp(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    .line 231
    invoke-static {v3}, Lcom/mtxny/ibms/util/CommonUtils;->getCurDate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lcom/mtxny/ibms/util/CommonUtils;->getTimeStamp(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v8

    div-long/2addr v8, v6

    .line 232
    invoke-static {v2, v1}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result v0

    cmp-long v3, v4, v8

    if-gez v3, :cond_3

    if-eqz v0, :cond_3

    .line 234
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getIs_soft()Ljava/lang/String;

    move-result-object v0

    const-string v3, "3"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const p1, 0x7f0f02ba

    .line 235
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 240
    :cond_3
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->divice_id:Ljava/lang/String;

    const-string v3, ""

    if-nez v0, :cond_4

    move-object v0, v3

    :cond_4
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->divice_id:Ljava/lang/String;

    const-string v0, "device_id"

    const-string v4, "&is_soft="

    const-string v5, "&number="

    const-string v6, "&device_id="

    const-string v7, "url"

    const-string v8, "title"

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_5

    .line 269
    :pswitch_1
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/mtxny/ibms/Trajectory;

    invoke-direct {p1, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 270
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->divice_id:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 271
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->number:Ljava/lang/String;

    const-string v1, "number"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 272
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    if-nez v0, :cond_5

    move-object v0, v3

    goto :goto_0

    :cond_5
    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getArea()Ljava/lang/String;

    move-result-object v0

    :goto_0
    const-string v1, "area"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 273
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    if-nez v0, :cond_6

    goto :goto_1

    :cond_6
    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getActive_time()Ljava/lang/String;

    move-result-object v3

    :goto_1
    const-string v0, "time"

    invoke-virtual {p1, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 274
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_5

    .line 342
    :pswitch_2
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/mtxny/ibms/MileageStatistics;

    invoke-direct {p1, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 343
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->divice_id:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 344
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_5

    .line 332
    :pswitch_3
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/mtxny/ibms/Web;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v0, 0x7f0f02bb

    .line 333
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v8, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 335
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/diagram?sid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->sid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->number:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v7, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 336
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_5

    .line 264
    :pswitch_4
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->show()V

    goto/16 :goto_5

    .line 255
    :pswitch_5
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/mtxny/ibms/Web;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v0, 0x7f0f0242

    .line 256
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v8, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 257
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/instructions?sid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->sid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->divice_id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->number:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v7, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/instructionsHistory?sid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->sid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->number:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getIs_soft()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ruleUrl"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 259
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_5

    .line 280
    :pswitch_6
    invoke-static {v2, v1}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_7

    const p1, 0x7f0f025d

    .line 281
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 285
    :cond_7
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/mtxny/ibms/ElectronicFence;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 289
    new-instance v0, Lcom/amap/api/maps/CoordinateConverter;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/amap/api/maps/CoordinateConverter;-><init>(Landroid/content/Context;)V

    .line 290
    sget-object v1, Lcom/amap/api/maps/CoordinateConverter$CoordType;->GPS:Lcom/amap/api/maps/CoordinateConverter$CoordType;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/CoordinateConverter;->from(Lcom/amap/api/maps/CoordinateConverter$CoordType;)Lcom/amap/api/maps/CoordinateConverter;

    .line 291
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getLat()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getLng()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v6

    invoke-direct {v1, v4, v5, v6, v7}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/CoordinateConverter;->coord(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/CoordinateConverter;

    .line 292
    invoke-virtual {v0}, Lcom/amap/api/maps/CoordinateConverter;->convert()Lcom/amap/api/maps/model/LatLng;

    move-result-object v0

    .line 294
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    if-nez v1, :cond_8

    move-wide v1, v4

    goto :goto_2

    :cond_8
    iget-wide v1, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    .line 295
    :goto_2
    iget-object v6, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    if-nez v6, :cond_9

    goto :goto_3

    :cond_9
    iget-wide v4, v0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    .line 296
    :goto_3
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    if-nez v0, :cond_a

    goto :goto_4

    :cond_a
    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getNumber()Ljava/lang/String;

    move-result-object v3

    .line 299
    :goto_4
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->divice_id:Ljava/lang/String;

    const-string v6, "divice_id"

    invoke-virtual {p1, v6, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "device_no"

    .line 300
    invoke-virtual {p1, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "curLat"

    .line 301
    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;D)Landroid/content/Intent;

    const-string v0, "curLng"

    .line 302
    invoke-virtual {p1, v0, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;D)Landroid/content/Intent;

    .line 303
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->startActivity(Landroid/content/Intent;)V

    goto :goto_5

    .line 349
    :pswitch_7
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/mtxny/ibms/Web;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v0, 0x7f0f005a

    .line 350
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v8, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 351
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/details?sid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->sid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->number:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v7, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 352
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->startActivity(Landroid/content/Intent;)V

    goto :goto_5

    .line 246
    :pswitch_8
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/mtxny/ibms/Web;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 247
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->number:Ljava/lang/String;

    invoke-virtual {p1, v8, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/BMSWrapper?sid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->sid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->divice_id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mDeviceInfoBean:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/DeviceInfoBean;->getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->getIs_soft()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v7, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 249
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->startActivity(Landroid/content/Intent;)V

    :goto_5
    return-void

    :cond_b
    :goto_6
    const-string p1, "apitest"

    const-string v0, "---postGetAppDeviceInfo 222"

    .line 214
    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->postGetAppDeviceInfo()V

    return-void

    :pswitch_data_0
    .packed-switch 0x7f0901ac
        :pswitch_8
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_0
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public setUserVisibleHint(Z)V
    .locals 2

    .line 198
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseFragment;->setUserVisibleHint(Z)V

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "---setUserVisibleHint----isAdded="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->isAdded()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "test"

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 200
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 203
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->startUpTimer()V

    goto :goto_0

    .line 205
    :cond_0
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->stopUpTimer()V

    :goto_0
    return-void
.end method

.method public show()V
    .locals 5

    .line 797
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0067

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 799
    new-instance v1, Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;-><init>(Landroid/content/Context;)V

    .line 800
    invoke-virtual {v1, v0}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->setContentView(Landroid/view/View;)V

    .line 801
    invoke-virtual {v1}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>()V

    invoke-virtual {v2, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 803
    invoke-virtual {v1}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->show()V

    const v2, 0x7f090310

    .line 805
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f090311

    .line 806
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const v4, 0x7f090312

    .line 807
    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 809
    new-instance v4, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;

    invoke-direct {v4, p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 810
    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;

    invoke-direct {v2, p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 811
    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;

    invoke-direct {v2, p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment1$MineOnClick;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public showBannerContent()V
    .locals 4

    .line 1585
    new-instance v0, Lcom/mtxny/ibms/widget/IosDialog;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v2, 0x7f100217

    invoke-direct {v0, v1, v2}, Lcom/mtxny/ibms/widget/IosDialog;-><init>(Landroid/content/Context;I)V

    .line 1586
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->tv_banner:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setTv(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 1587
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setCanceledOnTouchOutside(Z)V

    .line 1588
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setCancelable(Z)V

    .line 1589
    invoke-virtual {v0}, Lcom/mtxny/ibms/widget/IosDialog;->getTextView()Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x11

    .line 1591
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 1592
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const v1, 0x7f0900b4

    .line 1594
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    const v2, 0x7f0900b7

    .line 1595
    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/widget/IosDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    const/16 v3, 0x8

    .line 1596
    invoke-virtual {v1, v3}, Landroid/widget/Button;->setVisibility(I)V

    const/high16 v1, 0x41800000    # 16.0f

    .line 1597
    invoke-virtual {v2, v1}, Landroid/widget/Button;->setTextSize(F)V

    const v1, 0x7f0f02d4

    .line 1598
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setButton_confirm(Ljava/lang/String;)V

    .line 1599
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment1$15;

    invoke-direct {v1, p0, v0}, Lcom/mtxny/ibms/HomeBottomFragment1$15;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;Lcom/mtxny/ibms/widget/IosDialog;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setOnConfirmListener(Landroid/view/View$OnClickListener;)V

    .line 1605
    invoke-virtual {v0}, Lcom/mtxny/ibms/widget/IosDialog;->show()V

    return-void
.end method

.method public showOverdueInfo()V
    .locals 5

    .line 1322
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1;->mIosDialog:Lcom/mtxny/ibms/widget/IosDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mtxny/ibms/widget/IosDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, -0x1

    const-string v1, "key_login_identity"

    .line 1325
    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x0

    const-string v2, "key_login_company_id"

    .line 1327
    invoke-static {v2, v1}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "login_specialAuth"

    const-string v3, ""

    .line 1328
    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/PreferenceUtil;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    const/4 v3, 0x3

    if-eq v0, v3, :cond_1

    const/4 v3, 0x4

    if-ne v0, v3, :cond_2

    .line 1331
    :cond_1
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/mtxny/ibms/HomeBottomFragment1$9;

    invoke-direct {v4, p0, v0, v1, v2}, Lcom/mtxny/ibms/HomeBottomFragment1$9;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1;IILjava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1418
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    :cond_2
    return-void
.end method
