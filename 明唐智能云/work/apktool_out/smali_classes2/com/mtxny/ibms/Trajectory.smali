.class public Lcom/mtxny/ibms/Trajectory;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "Trajectory.java"

# interfaces
.implements Lcom/amap/api/maps/LocationSource;
.implements Lcom/amap/api/location/AMapLocationListener;
.implements Lcom/amap/api/maps/AMap$InfoWindowAdapter;
.implements Lcom/amap/api/maps/AMap$OnMapClickListener;
.implements Lcom/amap/api/maps/AMap$OnMarkerClickListener;


# instance fields
.field private SPLITLEN:I

.field private aMap:Lcom/amap/api/maps/AMap;

.field private area:Ljava/lang/String;

.field button_custom:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0900bc
    .end annotation
.end field

.field button_next:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0900bd
    .end annotation
.end field

.field button_prev:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0900be
    .end annotation
.end field

.field button_three:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0900bf
    .end annotation
.end field

.field private carPlayList:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;"
        }
    .end annotation
.end field

.field private clickMaker:Lcom/amap/api/maps/model/Marker;

.field private curIndex:I

.field private currTime:Ljava/lang/String;

.field private currentTotalDuration:I

.field private device_id:Ljava/lang/String;

.field editSpeed:Landroid/widget/TextView;

.field private endMarker:Lcom/amap/api/maps/model/Marker;

.field private endTime:Ljava/lang/String;

.field private endTimeStamp:J

.field private infoWindow:Landroid/view/View;

.field private isPlay:Z

.field iv_play:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09013e
    .end annotation
.end field

.field private mDateEndPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

.field private mDateStartPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

.field private mGPSModeGroup:Landroid/widget/RadioGroup;

.field private mListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

.field private mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

.field public mWindowText:Ljava/lang/String;

.field private mapView:Lcom/amap/api/maps/MapView;

.field private mlocationClient:Lcom/amap/api/location/AMapLocationClient;

.field private number:Ljava/lang/String;

.field points:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;"
        }
    .end annotation
.end field

.field private polyline:Lcom/amap/api/maps/model/Polyline;

.field seekBar:Landroid/widget/SeekBar;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090255
    .end annotation
.end field

.field private smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

.field private startMarker:Lcom/amap/api/maps/model/Marker;

.field private startTime:Ljava/lang/String;

.field private startTimeStamp:J

.field private time:Ljava/lang/String;

.field private timeType:I

.field private trajTimer:Ljava/util/Timer;

.field private trajTimerTask:Ljava/util/TimerTask;

.field private trajectoryBean:Lcom/mtxny/ibms/bean/TrajectoryBean;

.field private tvEndTime:Landroid/widget/TextView;

.field private tvStartTime:Landroid/widget/TextView;

.field tv_actual_tips:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090338
    .end annotation
.end field

.field tv_date_range:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090340
    .end annotation
.end field

.field tv_total_lic:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090359
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 84
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    .line 119
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    const/4 v0, 0x0

    .line 134
    iput-boolean v0, p0, Lcom/mtxny/ibms/Trajectory;->isPlay:Z

    const/4 v0, 0x0

    .line 141
    iput-object v0, p0, Lcom/mtxny/ibms/Trajectory;->infoWindow:Landroid/view/View;

    const/16 v0, 0x14

    .line 143
    iput v0, p0, Lcom/mtxny/ibms/Trajectory;->SPLITLEN:I

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/Trajectory;)I
    .locals 0

    .line 84
    iget p0, p0, Lcom/mtxny/ibms/Trajectory;->SPLITLEN:I

    return p0
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/Trajectory;)Ljava/lang/String;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/mtxny/ibms/Trajectory;->number:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/mtxny/ibms/Trajectory;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/mtxny/ibms/Trajectory;->carPlayList:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/mtxny/ibms/Trajectory;)Z
    .locals 0

    .line 84
    iget-boolean p0, p0, Lcom/mtxny/ibms/Trajectory;->isPlay:Z

    return p0
.end method

.method static synthetic access$1200(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Marker;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/mtxny/ibms/Trajectory;->clickMaker:Lcom/amap/api/maps/model/Marker;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/mtxny/ibms/Trajectory;)I
    .locals 0

    .line 84
    iget p0, p0, Lcom/mtxny/ibms/Trajectory;->timeType:I

    return p0
.end method

.method static synthetic access$1400(Lcom/mtxny/ibms/Trajectory;Ljava/lang/String;)V
    .locals 0

    .line 84
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/Trajectory;->postGetAppDeviceTrajectory(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    return-object p0
.end method

.method static synthetic access$300(Lcom/mtxny/ibms/Trajectory;)Lcom/mtxny/ibms/bean/TrajectoryBean;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/mtxny/ibms/Trajectory;->trajectoryBean:Lcom/mtxny/ibms/bean/TrajectoryBean;

    return-object p0
.end method

.method static synthetic access$302(Lcom/mtxny/ibms/Trajectory;Lcom/mtxny/ibms/bean/TrajectoryBean;)Lcom/mtxny/ibms/bean/TrajectoryBean;
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory;->trajectoryBean:Lcom/mtxny/ibms/bean/TrajectoryBean;

    return-object p1
.end method

.method static synthetic access$402(Lcom/mtxny/ibms/Trajectory;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory;->currTime:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$500(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Polyline;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/mtxny/ibms/Trajectory;->polyline:Lcom/amap/api/maps/model/Polyline;

    return-object p0
.end method

.method static synthetic access$502(Lcom/mtxny/ibms/Trajectory;Lcom/amap/api/maps/model/Polyline;)Lcom/amap/api/maps/model/Polyline;
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory;->polyline:Lcom/amap/api/maps/model/Polyline;

    return-object p1
.end method

.method static synthetic access$600(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/AMap;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/mtxny/ibms/Trajectory;->aMap:Lcom/amap/api/maps/AMap;

    return-object p0
.end method

.method static synthetic access$700(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Marker;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/mtxny/ibms/Trajectory;->startMarker:Lcom/amap/api/maps/model/Marker;

    return-object p0
.end method

.method static synthetic access$702(Lcom/mtxny/ibms/Trajectory;Lcom/amap/api/maps/model/Marker;)Lcom/amap/api/maps/model/Marker;
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory;->startMarker:Lcom/amap/api/maps/model/Marker;

    return-object p1
.end method

.method static synthetic access$800(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Marker;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/mtxny/ibms/Trajectory;->endMarker:Lcom/amap/api/maps/model/Marker;

    return-object p0
.end method

.method static synthetic access$802(Lcom/mtxny/ibms/Trajectory;Lcom/amap/api/maps/model/Marker;)Lcom/amap/api/maps/model/Marker;
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory;->endMarker:Lcom/amap/api/maps/model/Marker;

    return-object p1
.end method

.method static synthetic access$900(Lcom/mtxny/ibms/Trajectory;)V
    .locals 0

    .line 84
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->rectDisplay()V

    return-void
.end method

.method private choose1()V
    .locals 5

    .line 884
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const v1, 0x7f0f0316

    .line 885
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const v1, 0x7f0f0325

    .line 886
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const v1, 0x7f0f02db

    .line 887
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const v1, 0x7f0f02b7

    .line 888
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const v1, 0x7f0902a7

    .line 890
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Trajectory;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 891
    new-instance v2, Landroid/widget/ListPopupWindow;

    invoke-direct {v2, p0}, Landroid/widget/ListPopupWindow;-><init>(Landroid/content/Context;)V

    .line 892
    new-instance v3, Landroid/widget/ArrayAdapter;

    const v4, 0x1090003

    invoke-direct {v3, p0, v4, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {v2, v3}, Landroid/widget/ListPopupWindow;->setAdapter(Landroid/widget/ListAdapter;)V

    const/16 v0, 0x12c

    .line 894
    invoke-virtual {v2, v0}, Landroid/widget/ListPopupWindow;->setWidth(I)V

    const/4 v0, -0x2

    .line 895
    invoke-virtual {v2, v0}, Landroid/widget/ListPopupWindow;->setHeight(I)V

    .line 897
    invoke-virtual {v2, v1}, Landroid/widget/ListPopupWindow;->setAnchorView(Landroid/view/View;)V

    .line 898
    invoke-virtual {p0}, Lcom/mtxny/ibms/Trajectory;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f0800b6

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/ListPopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x1

    .line 899
    invoke-virtual {v2, v0}, Landroid/widget/ListPopupWindow;->setModal(Z)V

    .line 900
    new-instance v0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$0GzDkb0FSttOfWEciwcgIkvK-jI;

    invoke-direct {v0, p0, v2}, Lcom/mtxny/ibms/-$$Lambda$Trajectory$0GzDkb0FSttOfWEciwcgIkvK-jI;-><init>(Lcom/mtxny/ibms/Trajectory;Landroid/widget/ListPopupWindow;)V

    invoke-virtual {v2, v0}, Landroid/widget/ListPopupWindow;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 920
    new-instance v0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$O_pcPCVV_QuX4USu64X9GRvhJK8;

    invoke-direct {v0, v2}, Lcom/mtxny/ibms/-$$Lambda$Trajectory$O_pcPCVV_QuX4USu64X9GRvhJK8;-><init>(Landroid/widget/ListPopupWindow;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private choose2()V
    .locals 4

    .line 1002
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const v1, 0x7f0f02bf

    .line 1003
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const v1, 0x7f0f02ea

    .line 1004
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const v1, 0x7f0f030e

    .line 1005
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const v1, 0x7f0902a8

    .line 1007
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Trajectory;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/mtxny/ibms/Trajectory;->editSpeed:Landroid/widget/TextView;

    const/4 v2, 0x2

    .line 1008
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 1009
    new-instance v1, Landroid/widget/ListPopupWindow;

    invoke-direct {v1, p0}, Landroid/widget/ListPopupWindow;-><init>(Landroid/content/Context;)V

    .line 1010
    new-instance v2, Landroid/widget/ArrayAdapter;

    const v3, 0x1090003

    invoke-direct {v2, p0, v3, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListPopupWindow;->setAdapter(Landroid/widget/ListAdapter;)V

    const/16 v2, 0xc8

    .line 1012
    invoke-virtual {v1, v2}, Landroid/widget/ListPopupWindow;->setWidth(I)V

    const/4 v2, -0x2

    .line 1013
    invoke-virtual {v1, v2}, Landroid/widget/ListPopupWindow;->setHeight(I)V

    .line 1015
    iget-object v2, p0, Lcom/mtxny/ibms/Trajectory;->editSpeed:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/ListPopupWindow;->setAnchorView(Landroid/view/View;)V

    const/16 v2, -0x32

    .line 1017
    invoke-virtual {v1, v2}, Landroid/widget/ListPopupWindow;->setVerticalOffset(I)V

    .line 1019
    invoke-virtual {p0}, Lcom/mtxny/ibms/Trajectory;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0800b5

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ListPopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x1

    .line 1020
    invoke-virtual {v1, v2}, Landroid/widget/ListPopupWindow;->setModal(Z)V

    .line 1021
    new-instance v2, Lcom/mtxny/ibms/-$$Lambda$Trajectory$AsASGMdgphK8bkwCuH8k4VlJ-dI;

    invoke-direct {v2, p0, v0, v1}, Lcom/mtxny/ibms/-$$Lambda$Trajectory$AsASGMdgphK8bkwCuH8k4VlJ-dI;-><init>(Lcom/mtxny/ibms/Trajectory;Ljava/util/List;Landroid/widget/ListPopupWindow;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListPopupWindow;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 1047
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->editSpeed:Landroid/widget/TextView;

    new-instance v2, Lcom/mtxny/ibms/-$$Lambda$Trajectory$MbbUUr-O-5JwWoyx8638wJKELno;

    invoke-direct {v2, p0, v1}, Lcom/mtxny/ibms/-$$Lambda$Trajectory$MbbUUr-O-5JwWoyx8638wJKELno;-><init>(Lcom/mtxny/ibms/Trajectory;Landroid/widget/ListPopupWindow;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private init()V
    .locals 2

    .line 683
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->aMap:Lcom/amap/api/maps/AMap;

    if-nez v0, :cond_0

    .line 684
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps/MapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Trajectory;->aMap:Lcom/amap/api/maps/AMap;

    .line 685
    new-instance v1, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    invoke-direct {v1, v0}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;-><init>(Lcom/amap/api/maps/AMap;)V

    iput-object v1, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    .line 687
    new-instance v0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$gdRXsLM46d3URWVQp246-lAK5Mw;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/-$$Lambda$Trajectory$gdRXsLM46d3URWVQp246-lAK5Mw;-><init>(Lcom/mtxny/ibms/Trajectory;)V

    invoke-virtual {v1, v0}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->setMoveListener(Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker$MoveListener;)V

    .line 711
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    const v1, 0x7f0800b2

    invoke-static {v1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromResource(I)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->setDescriptor(Lcom/amap/api/maps/model/BitmapDescriptor;)V

    .line 714
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setOnMarkerClickListener(Lcom/amap/api/maps/AMap$OnMarkerClickListener;)V

    .line 716
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setInfoWindowAdapter(Lcom/amap/api/maps/AMap$InfoWindowAdapter;)V

    .line 718
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setOnMapClickListener(Lcom/amap/api/maps/AMap$OnMapClickListener;)V

    .line 719
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->setUpMap()V

    :cond_0
    return-void
.end method

.method private initCarMarker(Ljava/util/List;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;I)V"
        }
    .end annotation

    .line 642
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/amap/api/maps/model/LatLng;

    .line 643
    invoke-static {p1, p2}, Lcom/amap/api/maps/utils/SpatialRelationUtil;->calShortestDistancePoint(Ljava/util/List;Lcom/amap/api/maps/model/LatLng;)Landroid/util/Pair;

    move-result-object v0

    .line 644
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {p1, v1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 645
    new-instance p2, Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {p1, v0, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p2, p0, Lcom/mtxny/ibms/Trajectory;->carPlayList:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 647
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->setPoints(Ljava/util/List;)V

    return-void
.end method

.method private initDatePicker()V
    .locals 12

    const-string v0, "2009-01-01"

    const/4 v1, 0x0

    .line 926
    invoke-static {v0, v1}, Lcom/mtxny/ibms/datepicker/DateFormatUtils;->str2Long(Ljava/lang/String;Z)J

    move-result-wide v0

    .line 927
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 930
    new-instance v11, Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    new-instance v4, Lcom/mtxny/ibms/-$$Lambda$Trajectory$eIoQoOwqI7clvi_MtHc-_7r0iPA;

    invoke-direct {v4, p0}, Lcom/mtxny/ibms/-$$Lambda$Trajectory$eIoQoOwqI7clvi_MtHc-_7r0iPA;-><init>(Lcom/mtxny/ibms/Trajectory;)V

    move-object v2, v11

    move-object v3, p0

    move-wide v5, v0

    move-wide v7, v9

    invoke-direct/range {v2 .. v8}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;-><init>(Landroid/content/Context;Lcom/mtxny/ibms/datepicker/CustomDatePicker$Callback;JJ)V

    iput-object v11, p0, Lcom/mtxny/ibms/Trajectory;->mDateStartPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    .line 936
    new-instance v11, Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    new-instance v4, Lcom/mtxny/ibms/-$$Lambda$Trajectory$7FULnGUeJi8aQPb5-d4kwURxNnA;

    invoke-direct {v4, p0}, Lcom/mtxny/ibms/-$$Lambda$Trajectory$7FULnGUeJi8aQPb5-d4kwURxNnA;-><init>(Lcom/mtxny/ibms/Trajectory;)V

    move-object v2, v11

    invoke-direct/range {v2 .. v8}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;-><init>(Landroid/content/Context;Lcom/mtxny/ibms/datepicker/CustomDatePicker$Callback;JJ)V

    iput-object v11, p0, Lcom/mtxny/ibms/Trajectory;->mDateEndPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    .line 943
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mDateStartPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setCancelable(Z)V

    .line 944
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mDateEndPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setCancelable(Z)V

    .line 946
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mDateStartPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setCanShowPreciseTime(Z)V

    .line 947
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mDateEndPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setCanShowPreciseTime(Z)V

    .line 949
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mDateStartPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setScrollLoop(Z)V

    .line 950
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mDateEndPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setScrollLoop(Z)V

    .line 952
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mDateStartPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setCanShowAnim(Z)V

    .line 953
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mDateEndPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setCanShowAnim(Z)V

    return-void
.end method

.method private initDeviceData(Landroid/view/View;)V
    .locals 1

    .line 828
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mWindowText:Ljava/lang/String;

    if-eqz v0, :cond_0

    const v0, 0x7f090332

    .line 829
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 830
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mWindowText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$choose1$5(Landroid/widget/ListPopupWindow;Landroid/view/View;)V
    .locals 0

    .line 921
    invoke-virtual {p0}, Landroid/widget/ListPopupWindow;->show()V

    return-void
.end method

.method static synthetic lambda$showTimeDialog$11(Lcom/google/android/material/bottomsheet/BottomSheetDialog;Landroid/view/View;)V
    .locals 0

    .line 992
    invoke-virtual {p0}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->dismiss()V

    return-void
.end method

.method private postGetAppDeviceTrajectory(Ljava/lang/String;)V
    .locals 4

    .line 467
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    if-eqz v0, :cond_0

    .line 468
    invoke-virtual {v0}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->stopMove()V

    .line 469
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    invoke-virtual {v0}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->resetIndex()V

    :cond_0
    const/4 v0, 0x0

    .line 471
    iput-boolean v0, p0, Lcom/mtxny/ibms/Trajectory;->isPlay:Z

    .line 472
    iput v0, p0, Lcom/mtxny/ibms/Trajectory;->curIndex:I

    .line 473
    iput v0, p0, Lcom/mtxny/ibms/Trajectory;->currentTotalDuration:I

    const-string v0, "5"

    .line 475
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "1"

    goto :goto_0

    .line 478
    :cond_1
    new-instance v0, Lcom/mtxny/ibms/Trajectory$4;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Trajectory$4;-><init>(Lcom/mtxny/ibms/Trajectory;)V

    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Trajectory;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 488
    :goto_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 489
    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->device_id:Ljava/lang/String;

    const-string v2, "device_id"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "4"

    .line 490
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 491
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mtxny/ibms/Trajectory;->startTime:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "start_time"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 492
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mtxny/ibms/Trajectory;->endTime:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "end_time"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    const-string v1, "type"

    .line 494
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 497
    :goto_1
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 498
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 500
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "params = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "yangyang"

    invoke-static {v2, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 504
    new-instance v1, Lcom/mtxny/ibms/Trajectory$5;

    invoke-direct {v1, p0, p1}, Lcom/mtxny/ibms/Trajectory$5;-><init>(Lcom/mtxny/ibms/Trajectory;Ljava/lang/String;)V

    const-string p1, "https://app.mtbms.com:883/index.php/app/v1.0/device/appTrajectory"

    invoke-static {p1, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private postGetAppDeviceTrajectory(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 314
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    if-eqz v0, :cond_0

    .line 315
    invoke-virtual {v0}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->stopMove()V

    .line 316
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    invoke-virtual {v0}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->resetIndex()V

    :cond_0
    const/4 v0, 0x0

    .line 318
    iput-boolean v0, p0, Lcom/mtxny/ibms/Trajectory;->isPlay:Z

    .line 320
    iput v0, p0, Lcom/mtxny/ibms/Trajectory;->curIndex:I

    .line 321
    iput v0, p0, Lcom/mtxny/ibms/Trajectory;->currentTotalDuration:I

    .line 323
    new-instance v0, Lcom/mtxny/ibms/Trajectory$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Trajectory$2;-><init>(Lcom/mtxny/ibms/Trajectory;)V

    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Trajectory;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 330
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 331
    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->device_id:Ljava/lang/String;

    const-string v2, "device_id"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "4"

    .line 332
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 333
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->startTime:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "start_time"

    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 334
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mtxny/ibms/Trajectory;->endTime:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "end_time"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    const-string v1, "type"

    .line 336
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    const-string p1, "action"

    .line 338
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 341
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "token"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 343
    new-instance p1, Lcom/mtxny/ibms/Trajectory$3;

    invoke-direct {p1, p0}, Lcom/mtxny/ibms/Trajectory$3;-><init>(Lcom/mtxny/ibms/Trajectory;)V

    const-string p2, "https://app.mtbms.com:883/index.php/app/v1.0/device/appTrajectory"

    invoke-static {p2, v0, p1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private rectDisplay()V
    .locals 3

    .line 656
    new-instance v0, Lcom/amap/api/maps/model/LatLngBounds$Builder;

    invoke-direct {v0}, Lcom/amap/api/maps/model/LatLngBounds$Builder;-><init>()V

    const/4 v1, 0x0

    .line 657
    :goto_0
    iget-object v2, p0, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 658
    iget-object v2, p0, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 660
    :cond_0
    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->build()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v0

    const/16 v2, 0x32

    invoke-static {v0, v2}, Lcom/amap/api/maps/CameraUpdateFactory;->newLatLngBounds(Lcom/amap/api/maps/model/LatLngBounds;I)Lcom/amap/api/maps/CameraUpdate;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/amap/api/maps/AMap;->animateCamera(Lcom/amap/api/maps/CameraUpdate;)V

    return-void
.end method

.method private seekBar()V
    .locals 2

    .line 865
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->seekBar:Landroid/widget/SeekBar;

    new-instance v1, Lcom/mtxny/ibms/Trajectory$7;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/Trajectory$7;-><init>(Lcom/mtxny/ibms/Trajectory;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method private setSpeed(I)V
    .locals 2

    .line 1058
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->carPlayList:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v0, :cond_3

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 1067
    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result p1

    int-to-float p1, p1

    const v0, 0x3e4ccccd    # 0.2f

    mul-float p1, p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/mtxny/ibms/Trajectory;->currentTotalDuration:I

    goto :goto_0

    .line 1064
    :cond_1
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result p1

    int-to-float p1, p1

    const v0, 0x3dcccccd    # 0.1f

    mul-float p1, p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/mtxny/ibms/Trajectory;->currentTotalDuration:I

    goto :goto_0

    .line 1061
    :cond_2
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result p1

    int-to-float p1, p1

    const v0, 0x3d4ccccd    # 0.05f

    mul-float p1, p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/mtxny/ibms/Trajectory;->currentTotalDuration:I

    :cond_3
    :goto_0
    return-void
.end method

.method private setUpMap()V
    .locals 3

    .line 838
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setLocationSource(Lcom/amap/api/maps/LocationSource;)V

    .line 839
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0}, Lcom/amap/api/maps/AMap;->getUiSettings()Lcom/amap/api/maps/UiSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/UiSettings;->setMyLocationButtonEnabled(Z)V

    .line 840
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0}, Lcom/amap/api/maps/AMap;->getUiSettings()Lcom/amap/api/maps/UiSettings;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/UiSettings;->setZoomControlsEnabled(Z)V

    .line 841
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMyLocationEnabled(Z)V

    .line 843
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMyLocationType(I)V

    .line 844
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "en_US"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 845
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->aMap:Lcom/amap/api/maps/AMap;

    const-string v1, "en"

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMapLanguage(Ljava/lang/String;)V

    goto :goto_0

    .line 847
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->aMap:Lcom/amap/api/maps/AMap;

    const-string v1, "zh_cn"

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMapLanguage(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private showTimeDialog()V
    .locals 4

    .line 959
    invoke-virtual {p0}, Lcom/mtxny/ibms/Trajectory;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c003c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 961
    new-instance v1, Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    invoke-direct {v1, p0}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;-><init>(Landroid/content/Context;)V

    .line 962
    invoke-virtual {v1, v0}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->setContentView(Landroid/view/View;)V

    .line 965
    invoke-virtual {v1}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>()V

    invoke-virtual {v2, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const v2, 0x7f090330

    .line 967
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/mtxny/ibms/Trajectory;->tvStartTime:Landroid/widget/TextView;

    .line 968
    new-instance v3, Lcom/mtxny/ibms/-$$Lambda$Trajectory$SlwSRo0aDRa8O6Zk0DHcg1-3r0M;

    invoke-direct {v3, p0}, Lcom/mtxny/ibms/-$$Lambda$Trajectory$SlwSRo0aDRa8O6Zk0DHcg1-3r0M;-><init>(Lcom/mtxny/ibms/Trajectory;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f09032a

    .line 969
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/mtxny/ibms/Trajectory;->tvEndTime:Landroid/widget/TextView;

    .line 970
    new-instance v3, Lcom/mtxny/ibms/-$$Lambda$Trajectory$7xx9heqHOX1I80pS3rbcUqfnMH8;

    invoke-direct {v3, p0}, Lcom/mtxny/ibms/-$$Lambda$Trajectory$7xx9heqHOX1I80pS3rbcUqfnMH8;-><init>(Lcom/mtxny/ibms/Trajectory;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f09033e

    .line 972
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    new-instance v3, Lcom/mtxny/ibms/-$$Lambda$Trajectory$eDO5w4Nrno5AE_INzIThYRQVhYk;

    invoke-direct {v3, p0, v1}, Lcom/mtxny/ibms/-$$Lambda$Trajectory$eDO5w4Nrno5AE_INzIThYRQVhYk;-><init>(Lcom/mtxny/ibms/Trajectory;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f09033d

    .line 992
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v2, Lcom/mtxny/ibms/-$$Lambda$Trajectory$krOBehtsL0AohRACsGK08tSeZrA;

    invoke-direct {v2, v1}, Lcom/mtxny/ibms/-$$Lambda$Trajectory$krOBehtsL0AohRACsGK08tSeZrA;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 995
    invoke-virtual {v1}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->show()V

    return-void
.end method

.method private startMoveCar()V
    .locals 2

    .line 664
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->editSpeed:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/mtxny/ibms/Trajectory;->setSpeed(I)V

    .line 666
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    iget v1, p0, Lcom/mtxny/ibms/Trajectory;->currentTotalDuration:I

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->setTotalDuration(I)V

    .line 668
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    invoke-virtual {v0}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->startSmoothMove()V

    return-void
.end method

.method private startTrajTimer()V
    .locals 7

    .line 1170
    iget v0, p0, Lcom/mtxny/ibms/Trajectory;->timeType:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    return-void

    .line 1172
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->trajTimer:Ljava/util/Timer;

    if-nez v0, :cond_1

    .line 1173
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/Trajectory;->trajTimer:Ljava/util/Timer;

    .line 1174
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->trajTimerTask:Ljava/util/TimerTask;

    if-nez v0, :cond_2

    .line 1175
    new-instance v0, Lcom/mtxny/ibms/Trajectory$8;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Trajectory$8;-><init>(Lcom/mtxny/ibms/Trajectory;)V

    iput-object v0, p0, Lcom/mtxny/ibms/Trajectory;->trajTimerTask:Ljava/util/TimerTask;

    .line 1183
    :cond_2
    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->trajTimer:Ljava/util/Timer;

    if-eqz v1, :cond_3

    iget-object v2, p0, Lcom/mtxny/ibms/Trajectory;->trajTimerTask:Ljava/util/TimerTask;

    if-eqz v2, :cond_3

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x2710

    .line 1184
    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    :cond_3
    return-void
.end method

.method private stopTrajTimer()V
    .locals 2

    .line 1188
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->trajTimer:Ljava/util/Timer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1189
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 1190
    iput-object v1, p0, Lcom/mtxny/ibms/Trajectory;->trajTimer:Ljava/util/Timer;

    .line 1192
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->trajTimerTask:Ljava/util/TimerTask;

    if-eqz v0, :cond_1

    .line 1193
    invoke-virtual {v0}, Ljava/util/TimerTask;->cancel()Z

    .line 1194
    iput-object v1, p0, Lcom/mtxny/ibms/Trajectory;->trajTimerTask:Ljava/util/TimerTask;

    :cond_1
    return-void
.end method


# virtual methods
.method public activate(Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;)V
    .locals 1

    .line 1134
    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory;->mListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    .line 1135
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    if-nez p1, :cond_0

    .line 1137
    :try_start_0
    new-instance p1, Lcom/amap/api/location/AMapLocationClient;

    invoke-direct {p1, p0}, Lcom/amap/api/location/AMapLocationClient;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    .line 1138
    new-instance p1, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {p1}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1140
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {p1, p0}, Lcom/amap/api/location/AMapLocationClient;->setLocationListener(Lcom/amap/api/location/AMapLocationListener;)V

    .line 1142
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    sget-object v0, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)Lcom/amap/api/location/AMapLocationClientOption;

    .line 1144
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocationClient;->setLocationOption(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 1149
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->startLocation()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1151
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public deactivate()V
    .locals 2

    const/4 v0, 0x0

    .line 1161
    iput-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    .line 1162
    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v1, :cond_0

    .line 1163
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    .line 1164
    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClient;->onDestroy()V

    .line 1166
    :cond_0
    iput-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    return-void
.end method

.method public getInfoContents(Lcom/amap/api/maps/model/Marker;)Landroid/view/View;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getInfoWindow(Lcom/amap/api/maps/model/Marker;)Landroid/view/View;
    .locals 2

    .line 726
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->infoWindow:Landroid/view/View;

    if-nez p1, :cond_0

    .line 727
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0c005c

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory;->infoWindow:Landroid/view/View;

    .line 730
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->infoWindow:Landroid/view/View;

    invoke-direct {p0, p1}, Lcom/mtxny/ibms/Trajectory;->initDeviceData(Landroid/view/View;)V

    .line 731
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->infoWindow:Landroid/view/View;

    return-object p1
.end method

.method public initAddress(Lcom/mtxny/ibms/bean/TrajectoryBean;)V
    .locals 7

    .line 272
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/TrajectoryBean;->getData()Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->getData()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;

    .line 273
    new-instance v1, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    new-instance v2, Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->getLat()D

    move-result-wide v3

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->getLng()D

    move-result-wide v5

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/amap/api/services/core/LatLonPoint;-><init>(DD)V

    const/high16 v0, 0x41200000    # 10.0f

    const-string v3, "autonavi"

    invoke-direct {v1, v2, v0, v3}, Lcom/amap/api/services/geocoder/RegeocodeQuery;-><init>(Lcom/amap/api/services/core/LatLonPoint;FLjava/lang/String;)V

    .line 275
    :try_start_0
    new-instance v0, Lcom/amap/api/services/geocoder/GeocodeSearch;

    invoke-direct {v0, p0}, Lcom/amap/api/services/geocoder/GeocodeSearch;-><init>(Landroid/content/Context;)V

    .line 276
    invoke-virtual {v0, v1}, Lcom/amap/api/services/geocoder/GeocodeSearch;->getFromLocationAsyn(Lcom/amap/api/services/geocoder/RegeocodeQuery;)V

    .line 277
    new-instance v1, Lcom/mtxny/ibms/Trajectory$1;

    invoke-direct {v1, p0, p1}, Lcom/mtxny/ibms/Trajectory$1;-><init>(Lcom/mtxny/ibms/Trajectory;Lcom/mtxny/ibms/bean/TrajectoryBean;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/services/geocoder/GeocodeSearch;->setOnGeocodeSearchListener(Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 307
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 309
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    iget v0, p0, Lcom/mtxny/ibms/Trajectory;->curIndex:I

    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/Trajectory;->initCarMarker(Ljava/util/List;I)V

    return-void
.end method

.method public synthetic lambda$choose1$4$Trajectory(Landroid/widget/ListPopupWindow;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 901
    check-cast p3, Landroid/widget/TextView;

    const-string p2, "#FF0384E6"

    .line 902
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 903
    invoke-virtual {p1}, Landroid/widget/ListPopupWindow;->dismiss()V

    const/4 p1, 0x3

    if-ne p4, p1, :cond_0

    .line 905
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->showTimeDialog()V

    return-void

    :cond_0
    add-int/lit8 p4, p4, 0x1

    .line 909
    iput p4, p0, Lcom/mtxny/ibms/Trajectory;->timeType:I

    const/4 p1, 0x5

    if-ne p4, p1, :cond_1

    .line 911
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->tv_actual_tips:Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 912
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->stopTrajTimer()V

    .line 913
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->startTrajTimer()V

    goto :goto_0

    .line 915
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->tv_actual_tips:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 916
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->stopTrajTimer()V

    .line 918
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mtxny/ibms/Trajectory;->postGetAppDeviceTrajectory(Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$choose2$12$Trajectory()V
    .locals 2

    .line 1036
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->iv_play:Landroid/widget/ImageView;

    const v1, 0x7f080137

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public synthetic lambda$choose2$13$Trajectory(Ljava/util/List;Landroid/widget/ListPopupWindow;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 1022
    check-cast p4, Landroid/widget/TextView;

    const-string p3, "#FF0384E6"

    .line 1023
    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p4, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1025
    iget-object p3, p0, Lcom/mtxny/ibms/Trajectory;->editSpeed:Landroid/widget/TextView;

    invoke-interface {p1, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1027
    invoke-direct {p0, p5}, Lcom/mtxny/ibms/Trajectory;->setSpeed(I)V

    .line 1028
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->editSpeed:Landroid/widget/TextView;

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 1030
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 p3, 0x1

    if-le p1, p3, :cond_1

    .line 1031
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->seekBar:Landroid/widget/SeekBar;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    const/16 p4, 0x64

    if-eq p1, p4, :cond_0

    .line 1033
    iget p1, p0, Lcom/mtxny/ibms/Trajectory;->curIndex:I

    iget-object p4, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    invoke-virtual {p4}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->getIndex()I

    move-result p4

    add-int/2addr p1, p4

    iput p1, p0, Lcom/mtxny/ibms/Trajectory;->curIndex:I

    .line 1034
    iget-object p4, p0, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    invoke-direct {p0, p4, p1}, Lcom/mtxny/ibms/Trajectory;->initCarMarker(Ljava/util/List;I)V

    .line 1035
    iput-boolean p3, p0, Lcom/mtxny/ibms/Trajectory;->isPlay:Z

    .line 1036
    new-instance p1, Lcom/mtxny/ibms/-$$Lambda$Trajectory$_WfemuEmZgjg0-y_-sM6XKlwh6s;

    invoke-direct {p1, p0}, Lcom/mtxny/ibms/-$$Lambda$Trajectory$_WfemuEmZgjg0-y_-sM6XKlwh6s;-><init>(Lcom/mtxny/ibms/Trajectory;)V

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Trajectory;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1037
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->startMoveCar()V

    goto :goto_0

    .line 1040
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, p3

    iput p1, p0, Lcom/mtxny/ibms/Trajectory;->curIndex:I

    .line 1044
    :cond_1
    :goto_0
    invoke-virtual {p2}, Landroid/widget/ListPopupWindow;->dismiss()V

    return-void
.end method

.method public synthetic lambda$choose2$14$Trajectory(Landroid/widget/ListPopupWindow;Landroid/view/View;)V
    .locals 1

    .line 1049
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "choose2: =="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->seekBar:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "test"

    invoke-static {v0, p2}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1051
    invoke-virtual {p1}, Landroid/widget/ListPopupWindow;->show()V

    return-void
.end method

.method public synthetic lambda$init$2$Trajectory()V
    .locals 2

    .line 699
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->iv_play:Landroid/widget/ImageView;

    const v1, 0x7f080135

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public synthetic lambda$init$3$Trajectory(D)V
    .locals 6

    .line 688
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    invoke-virtual {v1}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->getIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "----"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    invoke-virtual {v1}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " ---- "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MoveListener "

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 689
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    invoke-virtual {v0}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->getIndex()I

    move-result v0

    const/4 v1, 0x5

    rem-int/2addr v0, v1

    if-nez v0, :cond_0

    .line 690
    invoke-virtual {p0}, Lcom/mtxny/ibms/Trajectory;->zoomToSpan()V

    .line 692
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    invoke-virtual {v0}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->getIndex()I

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 693
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->seekBar:Landroid/widget/SeekBar;

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_1
    const/4 v0, 0x0

    .line 696
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Trajectory;->onMarkerClick(Lcom/amap/api/maps/model/Marker;)Z

    const-wide/16 v3, 0x0

    const/16 v0, 0x64

    cmpl-double v5, p1, v3

    if-nez v5, :cond_2

    .line 698
    iput-boolean v2, p0, Lcom/mtxny/ibms/Trajectory;->isPlay:Z

    .line 699
    new-instance p1, Lcom/mtxny/ibms/-$$Lambda$Trajectory$CFmclARNcqWlcBverKjN1zcHD1Y;

    invoke-direct {p1, p0}, Lcom/mtxny/ibms/-$$Lambda$Trajectory$CFmclARNcqWlcBverKjN1zcHD1Y;-><init>(Lcom/mtxny/ibms/Trajectory;)V

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Trajectory;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 700
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->seekBar:Landroid/widget/SeekBar;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 701
    iget p1, p0, Lcom/mtxny/ibms/Trajectory;->timeType:I

    if-ne p1, v1, :cond_3

    .line 702
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->startTrajTimer()V

    goto :goto_0

    .line 705
    :cond_2
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    invoke-virtual {p1}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->getIndex()I

    move-result p1

    iget p2, p0, Lcom/mtxny/ibms/Trajectory;->curIndex:I

    add-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x64

    iget-object p2, p0, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    div-int/2addr p1, p2

    .line 706
    iget-object p2, p0, Lcom/mtxny/ibms/Trajectory;->seekBar:Landroid/widget/SeekBar;

    invoke-virtual {p2, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_3
    :goto_0
    return-void
.end method

.method public synthetic lambda$initDatePicker$6$Trajectory(J)V
    .locals 2

    .line 931
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 932
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Trajectory;->startTime:Ljava/lang/String;

    .line 933
    iput-wide p1, p0, Lcom/mtxny/ibms/Trajectory;->startTimeStamp:J

    .line 934
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->tvStartTime:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public synthetic lambda$initDatePicker$7$Trajectory(J)V
    .locals 2

    .line 937
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 938
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Trajectory;->endTime:Ljava/lang/String;

    .line 939
    iput-wide p1, p0, Lcom/mtxny/ibms/Trajectory;->endTimeStamp:J

    .line 940
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->tvEndTime:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public synthetic lambda$onCreate$0$Trajectory(Landroid/view/View;)V
    .locals 0

    .line 177
    invoke-virtual {p0}, Lcom/mtxny/ibms/Trajectory;->finish()V

    return-void
.end method

.method public synthetic lambda$onCreate$1$Trajectory(Landroid/view/View;)V
    .locals 0

    .line 178
    invoke-virtual {p0}, Lcom/mtxny/ibms/Trajectory;->finish()V

    return-void
.end method

.method public synthetic lambda$showTimeDialog$10$Trajectory(Lcom/google/android/material/bottomsheet/BottomSheetDialog;Landroid/view/View;)V
    .locals 6

    .line 973
    iget-object p2, p0, Lcom/mtxny/ibms/Trajectory;->startTime:Ljava/lang/String;

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    iget-object p2, p0, Lcom/mtxny/ibms/Trajectory;->endTime:Ljava/lang/String;

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    .line 974
    iget-wide v0, p0, Lcom/mtxny/ibms/Trajectory;->endTimeStamp:J

    iget-wide v2, p0, Lcom/mtxny/ibms/Trajectory;->startTimeStamp:J

    cmp-long p2, v0, v2

    if-gez p2, :cond_0

    const-string p1, "\u7ed3\u675f\u65f6\u95f4\u4e0d\u53ef\u4ee5\u5c0f\u4e8e\u5f00\u59cb\u65f6\u95f4"

    .line 975
    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 978
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "showTimeDialog:=== "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/mtxny/ibms/Trajectory;->endTimeStamp:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "   "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/mtxny/ibms/Trajectory;->startTimeStamp:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "test"

    invoke-static {v0, p2}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/32 v0, 0xa4cb800

    .line 981
    iget-wide v2, p0, Lcom/mtxny/ibms/Trajectory;->endTimeStamp:J

    iget-wide v4, p0, Lcom/mtxny/ibms/Trajectory;->startTimeStamp:J

    sub-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    cmp-long p2, v2, v0

    if-lez p2, :cond_1

    const-string p1, "\u65f6\u95f4\u6bb5\u4e0d\u80fd\u5927\u4e8e\u4e09\u5929"

    .line 982
    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    :cond_1
    const-string p2, "4"

    .line 985
    invoke-direct {p0, p2}, Lcom/mtxny/ibms/Trajectory;->postGetAppDeviceTrajectory(Ljava/lang/String;)V

    .line 987
    iget-object p2, p0, Lcom/mtxny/ibms/Trajectory;->tv_date_range:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v1, 0x7f0f02b8

    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->startTime:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " -- "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->endTime:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 988
    invoke-virtual {p1}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->dismiss()V

    :cond_2
    return-void
.end method

.method public synthetic lambda$showTimeDialog$8$Trajectory(Landroid/view/View;)V
    .locals 2

    .line 968
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->mDateStartPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->show(J)V

    return-void
.end method

.method public synthetic lambda$showTimeDialog$9$Trajectory(Landroid/view/View;)V
    .locals 2

    .line 970
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->mDateEndPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->show(J)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5
    .annotation runtime Lbutterknife/OnClick;
        value = {
            0x7f0900be,
            0x7f0900bd,
            0x7f0900bf,
            0x7f0900bc
        }
    .end annotation

    const-string v0, "tratest"

    const-string v1, "---onClick----"

    .line 195
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v1, "---curTime="

    const-string v2, "---startTime="

    const-string v3, "4"

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    .line 220
    :pswitch_0
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCurrDay()Ljava/lang/String;

    move-result-object p1

    .line 221
    invoke-static {p1}, Lcom/mtxny/ibms/util/CommonUtils;->getPreviousDayThree(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 222
    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->tv_date_range:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const v3, 0x7f0f02b8

    invoke-virtual {p0, v3}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " -- "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 223
    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory;->currTime:Ljava/lang/String;

    .line 224
    invoke-virtual {p0}, Lcom/mtxny/ibms/Trajectory;->resetPlay()V

    const-string p1, "3"

    .line 225
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/Trajectory;->postGetAppDeviceTrajectory(Ljava/lang/String;)V

    goto :goto_0

    .line 200
    :pswitch_1
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->currTime:Ljava/lang/String;

    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory;->startTime:Ljava/lang/String;

    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory;->endTime:Ljava/lang/String;

    .line 201
    invoke-virtual {p0}, Lcom/mtxny/ibms/Trajectory;->resetPlay()V

    const-string p1, "prev"

    .line 202
    invoke-direct {p0, v3, p1}, Lcom/mtxny/ibms/Trajectory;->postGetAppDeviceTrajectory(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mtxny/ibms/Trajectory;->startTime:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->currTime:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 207
    :pswitch_2
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCurrDay()Ljava/lang/String;

    move-result-object p1

    .line 208
    iget-object v4, p0, Lcom/mtxny/ibms/Trajectory;->currTime:Ljava/lang/String;

    invoke-static {v4, p1}, Lcom/mtxny/ibms/util/CommonUtils;->compareDates(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "----\u9519\u8bef\u7684\u65e5\u671f"

    .line 209
    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "\u5df2\u662f\u6700\u65b0\u7684\u65e5\u671f"

    .line 210
    invoke-static {p0, p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 214
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->currTime:Ljava/lang/String;

    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory;->startTime:Ljava/lang/String;

    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory;->endTime:Ljava/lang/String;

    .line 215
    invoke-virtual {p0}, Lcom/mtxny/ibms/Trajectory;->resetPlay()V

    const-string p1, "next"

    .line 216
    invoke-direct {p0, v3, p1}, Lcom/mtxny/ibms/Trajectory;->postGetAppDeviceTrajectory(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mtxny/ibms/Trajectory;->startTime:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->currTime:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 228
    :pswitch_3
    invoke-virtual {p0}, Lcom/mtxny/ibms/Trajectory;->resetPlay()V

    .line 229
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->showTimeDialog()V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x7f0900bc
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 147
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    .line 148
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Trajectory;->requestWindowFeature(I)Z

    const v0, 0x7f0c0098

    .line 149
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Trajectory;->setContentView(I)V

    .line 152
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 154
    invoke-virtual {p0}, Lcom/mtxny/ibms/Trajectory;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "device_id"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Trajectory;->device_id:Ljava/lang/String;

    .line 155
    invoke-virtual {p0}, Lcom/mtxny/ibms/Trajectory;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "area"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Trajectory;->area:Ljava/lang/String;

    .line 156
    invoke-virtual {p0}, Lcom/mtxny/ibms/Trajectory;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "time"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Trajectory;->time:Ljava/lang/String;

    .line 157
    invoke-virtual {p0}, Lcom/mtxny/ibms/Trajectory;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "number"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Trajectory;->number:Ljava/lang/String;

    const v0, 0x7f0901cb

    .line 160
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Trajectory;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/MapView;

    iput-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mapView:Lcom/amap/api/maps/MapView;

    .line 161
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/MapView;->onCreate(Landroid/os/Bundle;)V

    .line 162
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->seekBar:Landroid/widget/SeekBar;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 164
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->init()V

    const-string p1, "1"

    .line 167
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/Trajectory;->postGetAppDeviceTrajectory(Ljava/lang/String;)V

    .line 169
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCurrDay()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory;->currTime:Ljava/lang/String;

    .line 170
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "------"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->currTime:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "tratest"

    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->tv_date_range:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v1, 0x7f0f02b8

    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->currTime:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->initDatePicker()V

    .line 174
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/Trajectory;->addActivity(Landroid/app/Activity;)V

    const p1, 0x7f090098

    .line 176
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Trajectory;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 177
    new-instance v0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$7ZDMs9tFMMGoUYUf__NdhIZ2ZGU;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/-$$Lambda$Trajectory$7ZDMs9tFMMGoUYUf__NdhIZ2ZGU;-><init>(Lcom/mtxny/ibms/Trajectory;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090114

    .line 178
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Trajectory;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/-$$Lambda$Trajectory$9pPLQDCElhFfU-Y4W8xmMAG_xyo;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/-$$Lambda$Trajectory$9pPLQDCElhFfU-Y4W8xmMAG_xyo;-><init>(Lcom/mtxny/ibms/Trajectory;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 1099
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onDestroy()V

    .line 1100
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps/MapView;->onDestroy()V

    .line 1101
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 1102
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->setMoveListener(Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker$MoveListener;)V

    .line 1103
    iput-object v1, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    .line 1105
    :cond_0
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->stopTrajTimer()V

    .line 1106
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v0, :cond_1

    .line 1107
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->onDestroy()V

    :cond_1
    return-void
.end method

.method public onLocationChanged(Lcom/amap/api/location/AMapLocation;)V
    .locals 2

    .line 1116
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    if-eqz p1, :cond_0

    .line 1118
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_0

    .line 1120
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    invoke-interface {v0, p1}, Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;->onLocationChanged(Landroid/location/Location;)V

    goto :goto_0

    .line 1122
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5b9a\u4f4d\u5931\u8d25,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorInfo()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AmapErr"

    .line 1123
    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onMapClick(Lcom/amap/api/maps/model/LatLng;)V
    .locals 0

    .line 741
    iget-boolean p1, p0, Lcom/mtxny/ibms/Trajectory;->isPlay:Z

    if-eqz p1, :cond_0

    return-void

    .line 743
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->getMarker()Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->isInfoWindowShown()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 744
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    invoke-virtual {p1}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->getMarker()Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->hideInfoWindow()V

    .line 746
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->clickMaker:Lcom/amap/api/maps/model/Marker;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getObject()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 747
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->clickMaker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->hideInfoWindow()V

    :cond_2
    return-void
.end method

.method public onMarkerClick(Lcom/amap/api/maps/model/Marker;)Z
    .locals 7

    if-eqz p1, :cond_0

    .line 756
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getObject()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 757
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    .line 759
    :cond_0
    iget v0, p0, Lcom/mtxny/ibms/Trajectory;->curIndex:I

    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    invoke-virtual {v1}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->getIndex()I

    move-result v1

    add-int/2addr v0, v1

    .line 762
    :goto_0
    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->clickMaker:Lcom/amap/api/maps/model/Marker;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->clickMaker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/Marker;->getObject()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 763
    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->clickMaker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/Marker;->hideInfoWindow()V

    .line 765
    :cond_1
    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory;->clickMaker:Lcom/amap/api/maps/model/Marker;

    const-string p1, "test"

    .line 767
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onMarkerClick: ==="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "---"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 769
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->trajectoryBean:Lcom/mtxny/ibms/bean/TrajectoryBean;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/TrajectoryBean;->getData()Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;

    .line 771
    new-instance v1, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    new-instance v2, Lcom/amap/api/services/core/LatLonPoint;

    .line 772
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->getLat()D

    move-result-wide v3

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->getLng()D

    move-result-wide v5

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/amap/api/services/core/LatLonPoint;-><init>(DD)V

    const/high16 p1, 0x41200000    # 10.0f

    const-string v3, "autonavi"

    invoke-direct {v1, v2, p1, v3}, Lcom/amap/api/services/geocoder/RegeocodeQuery;-><init>(Lcom/amap/api/services/core/LatLonPoint;FLjava/lang/String;)V

    .line 774
    new-instance p1, Lcom/amap/api/services/geocoder/GeocodeSearch;

    invoke-direct {p1, p0}, Lcom/amap/api/services/geocoder/GeocodeSearch;-><init>(Landroid/content/Context;)V

    .line 775
    invoke-virtual {p1, v1}, Lcom/amap/api/services/geocoder/GeocodeSearch;->getFromLocationAsyn(Lcom/amap/api/services/geocoder/RegeocodeQuery;)V

    .line 778
    new-instance v1, Lcom/mtxny/ibms/Trajectory$6;

    invoke-direct {v1, p0, v0}, Lcom/mtxny/ibms/Trajectory$6;-><init>(Lcom/mtxny/ibms/Trajectory;I)V

    invoke-virtual {p1, v1}, Lcom/amap/api/services/geocoder/GeocodeSearch;->setOnGeocodeSearchListener(Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 817
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    const/4 p1, 0x1

    return p1
.end method

.method protected onPause()V
    .locals 1

    .line 1080
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onPause()V

    .line 1081
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps/MapView;->onPause()V

    .line 1082
    invoke-virtual {p0}, Lcom/mtxny/ibms/Trajectory;->deactivate()V

    return-void
.end method

.method public onPlayClick(Landroid/view/View;)V
    .locals 2
    .annotation runtime Lbutterknife/OnClick;
        value = {
            0x7f09013e
        }
    .end annotation

    .line 236
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onPlayClick: ====="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/mtxny/ibms/Trajectory;->isPlay:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "test"

    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 238
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->carPlayList:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 243
    :cond_0
    iget-boolean p1, p0, Lcom/mtxny/ibms/Trajectory;->isPlay:Z

    const/4 v0, 0x5

    const/4 v1, 0x0

    if-nez p1, :cond_3

    const/4 p1, 0x1

    .line 244
    iput-boolean p1, p0, Lcom/mtxny/ibms/Trajectory;->isPlay:Z

    .line 245
    iget p1, p0, Lcom/mtxny/ibms/Trajectory;->timeType:I

    if-ne p1, v0, :cond_1

    .line 246
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->stopTrajTimer()V

    .line 248
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->seekBar:Landroid/widget/SeekBar;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    const/16 v0, 0x64

    if-ne p1, v0, :cond_2

    .line 249
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->seekBar:Landroid/widget/SeekBar;

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 250
    iput v1, p0, Lcom/mtxny/ibms/Trajectory;->curIndex:I

    .line 252
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->trajectoryBean:Lcom/mtxny/ibms/bean/TrajectoryBean;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Trajectory;->initAddress(Lcom/mtxny/ibms/bean/TrajectoryBean;)V

    .line 254
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->rectDisplay()V

    .line 256
    :cond_2
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->startMoveCar()V

    .line 257
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->iv_play:Landroid/widget/ImageView;

    const v0, 0x7f080137

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 258
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->getMarker()Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 259
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    invoke-virtual {p1}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->getMarker()Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->hideInfoWindow()V

    goto :goto_0

    .line 262
    :cond_3
    iput-boolean v1, p0, Lcom/mtxny/ibms/Trajectory;->isPlay:Z

    .line 263
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    invoke-virtual {p1}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->stopMove()V

    .line 264
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory;->iv_play:Landroid/widget/ImageView;

    const v1, 0x7f080135

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 265
    iget p1, p0, Lcom/mtxny/ibms/Trajectory;->timeType:I

    if-ne p1, v0, :cond_4

    .line 266
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->startTrajTimer()V

    :cond_4
    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 856
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onResume()V

    .line 857
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps/MapView;->onResume()V

    .line 859
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->choose1()V

    .line 860
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->choose2()V

    .line 861
    invoke-direct {p0}, Lcom/mtxny/ibms/Trajectory;->seekBar()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 1090
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 1091
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/MapView;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public resetPlay()V
    .locals 3

    .line 183
    iget-boolean v0, p0, Lcom/mtxny/ibms/Trajectory;->isPlay:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 184
    iput-boolean v0, p0, Lcom/mtxny/ibms/Trajectory;->isPlay:Z

    .line 185
    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    invoke-virtual {v1}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->stopMove()V

    .line 186
    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->iv_play:Landroid/widget/ImageView;

    const v2, 0x7f080135

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 187
    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->seekBar:Landroid/widget/SeekBar;

    invoke-virtual {v1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 188
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    if-eqz v0, :cond_0

    .line 189
    invoke-virtual {v0}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->resetIndex()V

    :cond_0
    return-void
.end method

.method public zoomToSpan()V
    .locals 3

    .line 675
    iget v0, p0, Lcom/mtxny/ibms/Trajectory;->curIndex:I

    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->smoothMarker:Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    invoke-virtual {v1}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->getIndex()I

    move-result v1

    add-int/2addr v0, v1

    .line 676
    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory;->aMap:Lcom/amap/api/maps/AMap;

    iget-object v2, p0, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/model/LatLng;

    invoke-static {v0}, Lcom/amap/api/maps/CameraUpdateFactory;->newLatLng(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/CameraUpdate;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/amap/api/maps/AMap;->animateCamera(Lcom/amap/api/maps/CameraUpdate;)V

    return-void
.end method
