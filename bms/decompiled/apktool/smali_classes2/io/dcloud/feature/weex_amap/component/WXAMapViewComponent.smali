.class public Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;
.super Lio/dcloud/feature/uniapp/ui/component/UniVContainer;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lio/dcloud/feature/weex/adapter/IWeexMap;
.implements Lio/dcloud/feature/weex_amap/adapter/MapInterface;
.implements Lio/dcloud/feature/weex/extend/IDCCoverViewUpdate;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;,
        Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/dcloud/feature/uniapp/ui/component/UniVContainer<",
        "Landroid/widget/FrameLayout;",
        ">;",
        "Lio/dcloud/feature/weex/adapter/IWeexMap;",
        "Lio/dcloud/feature/weex_amap/adapter/MapInterface;",
        "Lio/dcloud/feature/weex/extend/IDCCoverViewUpdate;"
    }
.end annotation


# static fields
.field private static final REQUEST_CODE_MAPVIEW:I = 0x2bd8

.field private static final TAG:Ljava/lang/String; = "WXAMapViewComponent"

.field private static permissions:[Ljava/lang/String;


# instance fields
.field private defBackgroundColor:Ljava/lang/String;

.field private isBuilding3D:Z

.field private isChangeStart:Z

.field private isCompassEnable:Z

.field private isEnableIndoorMap:Z

.field private isEnablePoi:Z

.field private isEnableSatellite:Z

.field private isEnableTraffic:Z

.field private isInited:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private isMapLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private isMyLocationEnable:Z

.field private isOverLookingEnable:Z

.field private isRotateEnable:Z

.field private isScrollEnable:Z

.field isSetUpdate:Z

.field private isShowAnimationEnd:Z

.field private isShowScale:Z

.field private isZoomEnable:Z

.field private mAMap:Lcom/amap/api/maps/AMap;

.field private mActivity:Landroid/app/Activity;

.field mCameraType:Ljava/lang/String;

.field private mCircleMgr:Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;

.field private mControlMgr:Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;

.field private mDefHeight:F

.field private mDefWidth:F

.field mDragged:Z

.field private mGroundMgr:Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;

.field private mLoadTime:J

.field private mLocationClient:Lcom/amap/api/location/AMapLocationClient;

.field private mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

.field private mMapCenterPoint:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;

.field private mMapContainer:Landroid/widget/FrameLayout;

.field private mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

.field private mMarkerMgr:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

.field private mMyLocation:Landroid/location/Location;

.field mMyLocationCallBack:Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;

.field private mPolygonMgr:Lio/dcloud/feature/weex_amap/adapter/polygon/PolygonMgr;

.field private mPolylineMgr:Lio/dcloud/feature/weex_amap/adapter/polyline/PolylineMgr;

.field private mUiSettings:Lcom/amap/api/maps/UiSettings;

.field private mZoomLevel:F

.field private myLocationStyle:Lcom/amap/api/maps/model/MyLocationStyle;

.field private paddingTasks:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    const-string v1, "android.permission.ACCESS_COARSE_LOCATION"

    .line 95
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->permissions:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lio/dcloud/feature/uniapp/UniSDKInstance;Lio/dcloud/feature/uniapp/ui/component/AbsVContainer;Lio/dcloud/feature/uniapp/ui/action/AbsComponentData;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "instance",
            "parent",
            "basicComponentData"
        }
    .end annotation

    .line 146
    invoke-direct {p0, p1, p2, p3}, Lio/dcloud/feature/uniapp/ui/component/UniVContainer;-><init>(Lio/dcloud/feature/uniapp/UniSDKInstance;Lio/dcloud/feature/uniapp/ui/component/AbsVContainer;Lio/dcloud/feature/uniapp/ui/action/AbsComponentData;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isZoomEnable:Z

    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isBuilding3D:Z

    const/4 p2, 0x0

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isCompassEnable:Z

    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isScrollEnable:Z

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isRotateEnable:Z

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isMyLocationEnable:Z

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isOverLookingEnable:Z

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isEnableSatellite:Z

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isEnableTraffic:Z

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isShowScale:Z

    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isEnablePoi:Z

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isEnableIndoorMap:Z

    const/high16 p1, 0x41800000    # 16.0f

    iput p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mZoomLevel:F

    .line 121
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isMapLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 122
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isInited:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 123
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->paddingTasks:Ljava/util/Queue;

    const-string p1, "#f1f1f1"

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->defBackgroundColor:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mLoadTime:J

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isChangeStart:Z

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mDragged:Z

    const-string p1, "drag"

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mCameraType:Ljava/lang/String;

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isSetUpdate:Z

    const/4 p1, 0x0

    iput p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mDefHeight:F

    iput p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mDefWidth:F

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isShowAnimationEnd:Z

    .line 147
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mLoadTime:J

    .line 148
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/feature/uniapp/UniSDKInstance;->getInstanceViewPortWidthWithFloat()F

    move-result p1

    const/high16 p2, 0x43160000    # 150.0f

    invoke-static {p2, p1}, Lio/dcloud/feature/uniapp/utils/UniViewUtils;->getRealPxByWidth(FF)F

    move-result p1

    iput p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mDefHeight:F

    .line 149
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/feature/uniapp/UniSDKInstance;->getInstanceViewPortWidthWithFloat()F

    move-result p1

    const/high16 p2, 0x43960000    # 300.0f

    invoke-static {p2, p1}, Lio/dcloud/feature/uniapp/utils/UniViewUtils;->getRealPxByWidth(FF)F

    move-result p1

    iput p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mDefWidth:F

    .line 150
    invoke-virtual {p3}, Lio/dcloud/feature/uniapp/ui/action/AbsComponentData;->getStyles()Lio/dcloud/feature/uniapp/dom/AbsStyle;

    move-result-object p1

    const-string p2, "backgroundColor"

    invoke-virtual {p1, p2}, Lio/dcloud/feature/uniapp/dom/AbsStyle;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 151
    invoke-virtual {p3}, Lio/dcloud/feature/uniapp/ui/action/AbsComponentData;->getStyles()Lio/dcloud/feature/uniapp/dom/AbsStyle;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->defBackgroundColor:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Lio/dcloud/feature/uniapp/dom/AbsStyle;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    :cond_0
    invoke-virtual {p3}, Lio/dcloud/feature/uniapp/ui/action/AbsComponentData;->getStyles()Lio/dcloud/feature/uniapp/dom/AbsStyle;

    move-result-object p1

    const-string p2, "flex"

    invoke-virtual {p1, p2}, Lio/dcloud/feature/uniapp/dom/AbsStyle;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 154
    new-instance p1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$1;

    invoke-direct {p1, p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$1;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V

    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setContentBoxMeasurement(Lcom/taobao/weex/layout/ContentBoxMeasurement;)V

    .line 173
    :cond_1
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object p1

    new-instance p2, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$2;

    invoke-direct {p2, p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$2;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V

    invoke-virtual {p1, p2}, Lio/dcloud/feature/uniapp/UniSDKInstance;->addFrameViewEventListener(Lcom/taobao/weex/WXSDKInstance$FrameViewEventListener;)V

    return-void
.end method

.method static synthetic access$000(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)F
    .locals 0

    .line 91
    iget p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mDefHeight:F

    return p0
.end method

.method static synthetic access$100(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Z
    .locals 0

    .line 91
    iget-boolean p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isShowAnimationEnd:Z

    return p0
.end method

.method static synthetic access$1000(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)F
    .locals 0

    .line 91
    iget p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mZoomLevel:F

    return p0
.end method

.method static synthetic access$1002(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;F)F
    .locals 0

    .line 91
    iput p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mZoomLevel:F

    return p1
.end method

.method static synthetic access$102(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z
    .locals 0

    .line 91
    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isShowAnimationEnd:Z

    return p1
.end method

.method static synthetic access$1100(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lcom/amap/api/maps/AMap;
    .locals 0

    .line 91
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    return-object p0
.end method

.method static synthetic access$1202(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z
    .locals 0

    .line 91
    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isCompassEnable:Z

    return p1
.end method

.method static synthetic access$1300(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lcom/amap/api/maps/UiSettings;
    .locals 0

    .line 91
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mUiSettings:Lcom/amap/api/maps/UiSettings;

    return-object p0
.end method

.method static synthetic access$1400(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Z
    .locals 0

    .line 91
    iget-boolean p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isEnableSatellite:Z

    return p0
.end method

.method static synthetic access$1402(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z
    .locals 0

    .line 91
    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isEnableSatellite:Z

    return p1
.end method

.method static synthetic access$1500(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Z
    .locals 0

    .line 91
    iget-boolean p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isEnableTraffic:Z

    return p0
.end method

.method static synthetic access$1502(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z
    .locals 0

    .line 91
    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isEnableTraffic:Z

    return p1
.end method

.method static synthetic access$1600(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Z
    .locals 0

    .line 91
    iget-boolean p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isShowScale:Z

    return p0
.end method

.method static synthetic access$1602(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z
    .locals 0

    .line 91
    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isShowScale:Z

    return p1
.end method

.method static synthetic access$1702(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z
    .locals 0

    .line 91
    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isZoomEnable:Z

    return p1
.end method

.method static synthetic access$1802(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z
    .locals 0

    .line 91
    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isScrollEnable:Z

    return p1
.end method

.method static synthetic access$1902(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z
    .locals 0

    .line 91
    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isRotateEnable:Z

    return p1
.end method

.method static synthetic access$200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/WXMapView;
    .locals 0

    .line 91
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    return-object p0
.end method

.method static synthetic access$2002(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z
    .locals 0

    .line 91
    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isOverLookingEnable:Z

    return p1
.end method

.method static synthetic access$2102(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z
    .locals 0

    .line 91
    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isEnablePoi:Z

    return p1
.end method

.method static synthetic access$2202(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z
    .locals 0

    .line 91
    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isBuilding3D:Z

    return p1
.end method

.method static synthetic access$2302(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z
    .locals 0

    .line 91
    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isEnableIndoorMap:Z

    return p1
.end method

.method static synthetic access$2400(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/polyline/PolylineMgr;
    .locals 0

    .line 91
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mPolylineMgr:Lio/dcloud/feature/weex_amap/adapter/polyline/PolylineMgr;

    return-object p0
.end method

.method static synthetic access$2402(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lio/dcloud/feature/weex_amap/adapter/polyline/PolylineMgr;)Lio/dcloud/feature/weex_amap/adapter/polyline/PolylineMgr;
    .locals 0

    .line 91
    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mPolylineMgr:Lio/dcloud/feature/weex_amap/adapter/polyline/PolylineMgr;

    return-object p1
.end method

.method static synthetic access$2500(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/polygon/PolygonMgr;
    .locals 0

    .line 91
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mPolygonMgr:Lio/dcloud/feature/weex_amap/adapter/polygon/PolygonMgr;

    return-object p0
.end method

.method static synthetic access$2502(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lio/dcloud/feature/weex_amap/adapter/polygon/PolygonMgr;)Lio/dcloud/feature/weex_amap/adapter/polygon/PolygonMgr;
    .locals 0

    .line 91
    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mPolygonMgr:Lio/dcloud/feature/weex_amap/adapter/polygon/PolygonMgr;

    return-object p1
.end method

.method static synthetic access$2600(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;
    .locals 0

    .line 91
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mCircleMgr:Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;

    return-object p0
.end method

.method static synthetic access$2602(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;)Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;
    .locals 0

    .line 91
    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mCircleMgr:Lio/dcloud/feature/weex_amap/adapter/circle/CircleMgr;

    return-object p1
.end method

.method static synthetic access$2700(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;
    .locals 0

    .line 91
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mControlMgr:Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;

    return-object p0
.end method

.method static synthetic access$2702(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;)Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;
    .locals 0

    .line 91
    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mControlMgr:Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;

    return-object p1
.end method

.method static synthetic access$2800(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Landroid/widget/FrameLayout;
    .locals 0

    .line 91
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapContainer:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$2900(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Z
    .locals 0

    .line 91
    invoke-direct {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->requestPermissions()Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 91
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isMapLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$3000(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Landroid/location/Location;
    .locals 0

    .line 91
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMyLocation:Landroid/location/Location;

    return-object p0
.end method

.method static synthetic access$3002(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Landroid/location/Location;)Landroid/location/Location;
    .locals 0

    .line 91
    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMyLocation:Landroid/location/Location;

    return-object p1
.end method

.method static synthetic access$3100(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Landroid/location/Location;Landroid/location/Location;)Z
    .locals 0

    .line 91
    invoke-direct {p0, p1, p2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->equalsLocation(Landroid/location/Location;Landroid/location/Location;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3200(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lcom/amap/api/maps/model/MyLocationStyle;
    .locals 0

    .line 91
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->myLocationStyle:Lcom/amap/api/maps/model/MyLocationStyle;

    return-object p0
.end method

.method static synthetic access$3202(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/amap/api/maps/model/MyLocationStyle;)Lcom/amap/api/maps/model/MyLocationStyle;
    .locals 0

    .line 91
    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->myLocationStyle:Lcom/amap/api/maps/model/MyLocationStyle;

    return-object p1
.end method

.method static synthetic access$3500(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;
    .locals 0

    .line 91
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mGroundMgr:Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;

    return-object p0
.end method

.method static synthetic access$3502(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;)Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;
    .locals 0

    .line 91
    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mGroundMgr:Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;

    return-object p1
.end method

.method static synthetic access$3600()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->permissions:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V
    .locals 0

    .line 91
    invoke-direct {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->execPaddingTasks()V

    return-void
.end method

.method static synthetic access$500(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 91
    invoke-direct {p0, p1, p2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->fireEventMapEvent(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$600(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;
    .locals 0

    .line 91
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMarkerMgr:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    return-object p0
.end method

.method static synthetic access$602(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;)Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;
    .locals 0

    .line 91
    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMarkerMgr:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    return-object p1
.end method

.method static synthetic access$700(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/amap/api/maps/model/LatLng;)Z
    .locals 0

    .line 91
    invoke-direct {p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->equalsMyLocationMarker(Lcom/amap/api/maps/model/LatLng;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$800(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;
    .locals 0

    .line 91
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapCenterPoint:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;

    return-object p0
.end method

.method static synthetic access$900(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)Z
    .locals 0

    .line 91
    iget-boolean p0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isChangeStart:Z

    return p0
.end method

.method static synthetic access$902(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)Z
    .locals 0

    .line 91
    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isChangeStart:Z

    return p1
.end method

.method private createMap()V
    .locals 12

    const-string v0, "com.amap.api.maps.MapsInitializer"

    const-string v1, "Create MapView "

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapContainer:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_2

    .line 202
    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-lez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    .line 206
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/amap/api/maps/MapsInitializer;->initialize(Landroid/content/Context;)V

    .line 207
    invoke-static {v4}, Lcom/amap/apis/utils/core/api/AMapUtilCoreApi;->setCollectInfoEnable(Z)V

    .line 208
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lio/dcloud/common/util/AppRuntime;->hasPrivacyForNotShown(Landroid/content/Context;)Z

    move-result v5

    const/4 v6, 0x1

    xor-int/2addr v5, v6

    const-string v7, "updatePrivacyShow"

    const/4 v8, 0x3

    new-array v9, v8, [Ljava/lang/Class;

    .line 210
    const-class v10, Landroid/content/Context;

    aput-object v10, v9, v4

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v6

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v11, 0x2

    aput-object v10, v9, v11

    new-array v8, v8, [Ljava/lang/Object;

    .line 211
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getContext()Landroid/content/Context;

    move-result-object v10

    aput-object v10, v8, v4

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    aput-object v10, v8, v6

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    aput-object v10, v8, v11

    const/4 v10, 0x0

    .line 210
    invoke-static {v0, v7, v10, v9, v8}, Lio/dcloud/common/adapter/util/PlatformUtil;->invokeMethod(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string v7, "updatePrivacyAgree"

    new-array v8, v11, [Ljava/lang/Class;

    .line 213
    const-class v9, Landroid/content/Context;

    aput-object v9, v8, v4

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v6

    new-array v9, v11, [Ljava/lang/Object;

    .line 214
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getContext()Landroid/content/Context;

    move-result-object v11

    aput-object v11, v9, v4

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v9, v6

    .line 213
    invoke-static {v0, v7, v10, v8, v9}, Lio/dcloud/common/adapter/util/PlatformUtil;->invokeMethod(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    new-instance v0, Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object v5

    invoke-direct {v0, v4, v5}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;-><init>(Landroid/content/Context;Lio/dcloud/feature/uniapp/UniSDKInstance;)V

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMarkerMgr:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    if-nez v0, :cond_1

    .line 217
    new-instance v0, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object v4

    iget-object v5, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-direct {v0, v4, v5}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;-><init>(Lcom/taobao/weex/WXSDKInstance;Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMarkerMgr:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapContainer:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 219
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 221
    invoke-virtual {v0, v10}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->onCreate(Landroid/os/Bundle;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    const/4 v2, 0x4

    .line 222
    invoke-virtual {v0, v2}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->setVisibility(I)V

    const-string v0, "WXAMapViewComponent"

    .line 223
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/dcloud/feature/uniapp/utils/UniLogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->initMap()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 226
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_1
    return-void
.end method

.method private equalsLocation(Landroid/location/Location;Landroid/location/Location;)Z
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "a",
            "b"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 1008
    :cond_0
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-virtual {p2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v3

    cmpl-double v5, v1, v3

    if-nez v5, :cond_1

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v1

    invoke-virtual {p2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    cmpl-double v5, v1, v3

    if-nez v5, :cond_1

    invoke-virtual {p1}, Landroid/location/Location;->getBearing()F

    move-result p1

    invoke-virtual {p2}, Landroid/location/Location;->getBearing()F

    move-result p2

    cmpl-float p1, p1, p2

    if-nez p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v0
.end method

.method private equalsMyLocationMarker(Lcom/amap/api/maps/model/LatLng;)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "a"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    if-eqz v1, :cond_1

    .line 1020
    invoke-virtual {v1}, Lcom/amap/api/maps/AMap;->isMyLocationEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    .line 1023
    invoke-virtual {v1}, Lcom/amap/api/maps/AMap;->getMyLocation()Landroid/location/Location;

    move-result-object v1

    .line 1024
    iget-wide v2, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-virtual {v1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    cmpl-double v6, v2, v4

    if-nez v6, :cond_1

    iget-wide v2, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-virtual {v1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v4

    cmpl-double p1, v2, v4

    if-nez p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v0
.end method

.method private execPaddingTasks()V
    .locals 3

    .line 1796
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getHostView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->paddingTasks:Ljava/util/Queue;

    .line 1797
    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->paddingTasks:Ljava/util/Queue;

    .line 1798
    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    if-eqz v1, :cond_0

    .line 1799
    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1800
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Exec padding task "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WXAMapViewComponent"

    invoke-static {v2, v1}, Lio/dcloud/feature/uniapp/utils/UniLogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 1801
    invoke-interface {v0, v1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;->execute(Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private fireEventMapEvent(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "event",
            "data"
        }
    .end annotation

    .line 1057
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1058
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const-string v2, "markertap"

    const-string v3, "callouttap"

    const-string v4, "userlocationchange"

    const-string v5, "poitap"

    const-string v6, "regionchange"

    const-string v7, "anchorpointtap"

    const-string v8, "labeltap"

    const-string v9, "tap"

    const-string v10, "updated"

    const/4 v11, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v11, 0x8

    goto :goto_0

    :sswitch_1
    invoke-virtual {p1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v11, 0x7

    goto :goto_0

    :sswitch_2
    invoke-virtual {p1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v11, 0x6

    goto :goto_0

    :sswitch_3
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v11, 0x5

    goto :goto_0

    :sswitch_4
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v11, 0x4

    goto :goto_0

    :sswitch_5
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v11, 0x3

    goto :goto_0

    :sswitch_6
    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_0

    :cond_6
    const/4 v11, 0x2

    goto :goto_0

    :sswitch_7
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_0

    :cond_7
    const/4 v11, 0x1

    goto :goto_0

    :sswitch_8
    invoke-virtual {p1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto :goto_0

    :cond_8
    const/4 v11, 0x0

    :goto_0
    const-string p1, "type"

    const-string v1, "detail"

    packed-switch v11, :pswitch_data_0

    goto/16 :goto_1

    .line 1128
    :pswitch_0
    invoke-virtual {p0, v4}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->containsEvent(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_e

    if-eqz p2, :cond_e

    .line 1129
    instance-of p1, p2, Landroid/location/Location;

    if-eqz p1, :cond_e

    .line 1130
    check-cast p2, Landroid/location/Location;

    invoke-virtual {p2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    const-string v1, "latitude"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1131
    invoke-virtual {p2}, Landroid/location/Location;->getLongitude()D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    const-string p2, "longitude"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1132
    invoke-virtual {p0, v4, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->fireEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_1

    .line 1103
    :pswitch_1
    invoke-virtual {p0, v9}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->containsEvent(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_e

    if-eqz p2, :cond_9

    .line 1105
    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1107
    :cond_9
    invoke-interface {v0, p1, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1108
    invoke-virtual {p0, v9, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->fireEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_1

    .line 1113
    :pswitch_2
    invoke-virtual {p0, v10}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->containsEvent(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_e

    .line 1114
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mLoadTime:J

    sub-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string v1, "timeStamp"

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1115
    invoke-interface {v0, p1, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1116
    invoke-virtual {p0, v10, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->fireEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_1

    :pswitch_3
    if-eqz p2, :cond_a

    .line 1080
    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1082
    :cond_a
    invoke-virtual {p0, v2, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->fireEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_1

    .line 1121
    :pswitch_4
    invoke-virtual {p0, v5}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->containsEvent(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_e

    .line 1122
    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1123
    invoke-virtual {p0, v5, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->fireEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_1

    .line 1060
    :pswitch_5
    invoke-virtual {p0, v6}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->containsEvent(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 1061
    move-object v2, p2

    check-cast v2, Ljava/lang/String;

    .line 1062
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "causedBy"

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mCameraType:Ljava/lang/String;

    .line 1066
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "end"

    .line 1067
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 1068
    new-instance p1, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p1}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    .line 1069
    invoke-virtual {p2}, Lcom/amap/api/maps/AMap;->getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object p2

    iget p2, p2, Lcom/amap/api/maps/model/CameraPosition;->bearing:F

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    const-string v2, "rotate"

    invoke-virtual {p1, v2, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    .line 1070
    invoke-virtual {p2}, Lcom/amap/api/maps/AMap;->getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object p2

    iget p2, p2, Lcom/amap/api/maps/model/CameraPosition;->tilt:F

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    const-string v2, "skew"

    invoke-virtual {p1, v2, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1071
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1073
    :cond_b
    invoke-virtual {p0, v6, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->fireEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_1

    .line 1138
    :pswitch_6
    invoke-virtual {p0, v7}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->containsEvent(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_e

    if-eqz p2, :cond_e

    .line 1140
    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1141
    invoke-virtual {p0, v7, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->fireEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_1

    :pswitch_7
    if-eqz p2, :cond_c

    .line 1088
    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1090
    :cond_c
    invoke-virtual {p0, v3, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->fireEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_1

    .line 1094
    :pswitch_8
    invoke-virtual {p0, v8}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->containsEvent(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_e

    if-eqz p2, :cond_d

    .line 1096
    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1098
    :cond_d
    invoke-virtual {p0, v8, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->fireEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_e
    :goto_1
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x74c793d1 -> :sswitch_8
        -0x717a1e8d -> :sswitch_7
        -0x69f40238 -> :sswitch_6
        -0x46a4cc5c -> :sswitch_5
        -0x3a938ee7 -> :sswitch_4
        -0x37a8f6d7 -> :sswitch_3
        -0xdf91f45 -> :sswitch_2
        0x1bfa3 -> :sswitch_1
        0x23b84430 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private requestPermissions()Z
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const/4 v2, 0x1

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    sget-object v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->permissions:[Ljava/lang/String;

    .line 1727
    invoke-virtual {p0, v0, v1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->checkPermissions(Landroid/app/Activity;[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mActivity:Landroid/app/Activity;

    sget-object v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->permissions:[Ljava/lang/String;

    .line 1728
    new-instance v2, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$48;

    invoke-direct {v2, p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$48;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V

    const/16 v3, 0x2bd8

    invoke-static {v0, v1, v3, v2}, Lio/dcloud/common/adapter/util/PermissionUtil;->requestSystemPermissions(Landroid/app/Activity;[Ljava/lang/String;ILio/dcloud/common/adapter/util/PermissionUtil$Request;)V

    :cond_0
    const/4 v2, 0x0

    :cond_1
    return v2
.end method

.method private setUpMap()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    iget-boolean v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isBuilding3D:Z

    .line 455
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->showBuildings(Z)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    iget v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mZoomLevel:F

    .line 456
    invoke-static {v1}, Lcom/amap/api/maps/CameraUpdateFactory;->zoomTo(F)Lcom/amap/api/maps/CameraUpdate;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->moveCamera(Lcom/amap/api/maps/CameraUpdate;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    .line 457
    invoke-virtual {v0}, Lcom/amap/api/maps/AMap;->getUiSettings()Lcom/amap/api/maps/UiSettings;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mUiSettings:Lcom/amap/api/maps/UiSettings;

    iget-boolean v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isZoomEnable:Z

    .line 458
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/UiSettings;->setZoomGesturesEnabled(Z)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mUiSettings:Lcom/amap/api/maps/UiSettings;

    iget-boolean v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isCompassEnable:Z

    .line 459
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/UiSettings;->setCompassEnabled(Z)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mUiSettings:Lcom/amap/api/maps/UiSettings;

    iget-boolean v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isRotateEnable:Z

    .line 460
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/UiSettings;->setRotateGesturesEnabled(Z)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mUiSettings:Lcom/amap/api/maps/UiSettings;

    iget-boolean v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isScrollEnable:Z

    .line 461
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/UiSettings;->setScrollGesturesEnabled(Z)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mUiSettings:Lcom/amap/api/maps/UiSettings;

    const/4 v1, 0x0

    .line 462
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/UiSettings;->setZoomControlsEnabled(Z)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mUiSettings:Lcom/amap/api/maps/UiSettings;

    iget-boolean v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isOverLookingEnable:Z

    .line 463
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/UiSettings;->setTiltGesturesEnabled(Z)V

    return-void
.end method


# virtual methods
.method public addChild(Lcom/taobao/weex/ui/component/WXComponent;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "child",
            "index"
        }
    .end annotation

    .line 1867
    invoke-super {p0, p1, p2}, Lio/dcloud/feature/uniapp/ui/component/UniVContainer;->addChild(Lcom/taobao/weex/ui/component/WXComponent;I)V

    .line 1868
    instance-of p2, p1, Lio/dcloud/feature/weex/extend/DCCoverViewComponent;

    if-eqz p2, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/taobao/weex/ui/component/WXComponent;->getAttrs()Lcom/taobao/weex/dom/WXAttr;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lcom/taobao/weex/ui/component/WXComponent;->getAttrs()Lcom/taobao/weex/dom/WXAttr;

    move-result-object p2

    const-string v0, "slot"

    invoke-virtual {p2, v0}, Lcom/taobao/weex/dom/WXAttr;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    if-eqz p2, :cond_0

    .line 1869
    invoke-virtual {p1}, Lcom/taobao/weex/ui/component/WXComponent;->getAttrs()Lcom/taobao/weex/dom/WXAttr;

    move-result-object p2

    invoke-virtual {p2, v0}, Lcom/taobao/weex/dom/WXAttr;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_0

    const-string v0, "callout"

    .line 1870
    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 1871
    invoke-virtual {p1}, Lcom/taobao/weex/ui/component/WXComponent;->getRef()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->setCoverViewCalloutComponetRef(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public addCustomLayer(Ljava/lang/String;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "styleId",
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    return-void
.end method

.method public addGroundOverlay(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "ops",
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1560
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$44;

    invoke-direct {v0, p0, p1, p2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$44;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public addMarkers(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "data",
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1342
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$39;

    invoke-direct {v0, p0, p1, p2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$39;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public addSubView(Landroid/view/View;I)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "child",
            "index"
        }
    .end annotation

    if-eqz p1, :cond_5

    .line 1835
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getRealView()Landroid/view/ViewGroup;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 1838
    :cond_0
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getRealView()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-lt v0, v2, :cond_2

    .line 1839
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getRealView()Landroid/view/ViewGroup;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    if-eqz v3, :cond_2

    if-lt p2, v0, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    add-int/2addr p2, v2

    goto :goto_0

    :cond_2
    if-lt p2, v0, :cond_3

    const/4 p2, -0x1

    :cond_3
    :goto_0
    if-ne p2, v1, :cond_4

    .line 1845
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getRealView()Landroid/view/ViewGroup;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_1

    .line 1847
    :cond_4
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getRealView()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 1849
    :goto_1
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 1851
    invoke-virtual {p1}, Lio/dcloud/feature/uniapp/UniSDKInstance;->getApmForInstance()Lcom/taobao/weex/performance/WXInstanceApm;

    move-result-object p1

    iput-boolean v2, p1, Lcom/taobao/weex/performance/WXInstanceApm;->hasAddView:Z

    :cond_5
    :goto_2
    return-void
.end method

.method public checkPermissions(Landroid/app/Activity;[Ljava/lang/String;)Z
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "permissions"
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    .line 1782
    array-length v1, p2

    if-lez v1, :cond_1

    .line 1783
    array-length v1, p2

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p2, v3

    .line 1784
    invoke-static {p1, v4}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_0

    .line 1786
    invoke-static {p1, v4}, Landroidx/core/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    const/4 v0, 0x0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public destroy()V
    .locals 2

    .line 1760
    invoke-super {p0}, Lio/dcloud/feature/uniapp/ui/component/UniVContainer;->destroy()V

    .line 1761
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->onActivityPause()V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    if-eqz v0, :cond_2

    const/16 v1, 0x8

    .line 1763
    invoke-virtual {v0, v1}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->setVisibility(I)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMarkerMgr:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    if-eqz v0, :cond_0

    .line 1765
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->destroy()V

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mGroundMgr:Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;

    if-eqz v0, :cond_1

    .line 1768
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/ground/GroundMgr;->destroy()V

    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 1770
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->destroy()V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapContainer:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 1771
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMyLocation:Landroid/location/Location;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    .line 1773
    invoke-virtual {v0}, Lcom/amap/api/maps/AMap;->clear()V

    :cond_2
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mLocationClient:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v0, :cond_3

    .line 1776
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->onDestroy()V

    :cond_3
    return-void
.end method

.method public getCenterLocation(Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1156
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isMapLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1157
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    const-string v2, "type"

    if-eqz v1, :cond_0

    const-string v1, "success"

    .line 1158
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapCenterPoint:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;

    .line 1159
    invoke-static {v1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;->access$3300(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const-string v2, "latitude"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapCenterPoint:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;

    .line 1160
    invoke-static {v1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;->access$3400(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const-string v2, "longitude"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const-string v1, "fail"

    .line 1162
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    if-eqz p1, :cond_1

    .line 1165
    invoke-interface {p1, v0}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public getRegion(Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1175
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isMapLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1176
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    const-string v2, "type"

    if-eqz v1, :cond_0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    .line 1177
    invoke-virtual {v1}, Lcom/amap/api/maps/AMap;->getProjection()Lcom/amap/api/maps/Projection;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/maps/Projection;->getVisibleRegion()Lcom/amap/api/maps/model/VisibleRegion;

    move-result-object v1

    iget-object v1, v1, Lcom/amap/api/maps/model/VisibleRegion;->latLngBounds:Lcom/amap/api/maps/model/LatLngBounds;

    const-string v3, "success"

    .line 1178
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "northeast"

    .line 1179
    iget-object v3, v1, Lcom/amap/api/maps/model/LatLngBounds;->northeast:Lcom/amap/api/maps/model/LatLng;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "southwest"

    .line 1180
    iget-object v1, v1, Lcom/amap/api/maps/model/LatLngBounds;->southwest:Lcom/amap/api/maps/model/LatLng;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const-string v1, "fail"

    .line 1182
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    if-eqz p1, :cond_1

    .line 1185
    invoke-interface {p1, v0}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public getRotate(Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1213
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isMapLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1214
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    const-string v2, "type"

    if-eqz v1, :cond_0

    const-string v1, "success"

    .line 1215
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    .line 1216
    invoke-virtual {v1}, Lcom/amap/api/maps/AMap;->getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object v1

    iget v1, v1, Lcom/amap/api/maps/model/CameraPosition;->bearing:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "rotate"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const-string v1, "fail"

    .line 1218
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    if-eqz p1, :cond_1

    .line 1221
    invoke-interface {p1, v0}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public getScale(Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1195
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isMapLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1196
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    const-string v2, "type"

    if-eqz v1, :cond_0

    const-string v1, "success"

    .line 1197
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    .line 1198
    invoke-virtual {v1}, Lcom/amap/api/maps/AMap;->getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object v1

    iget v1, v1, Lcom/amap/api/maps/model/CameraPosition;->zoom:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "scale"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const-string v1, "fail"

    .line 1200
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    if-eqz p1, :cond_1

    .line 1203
    invoke-interface {p1, v0}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public getSkew(Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1231
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isMapLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1232
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    const-string v2, "type"

    if-eqz v1, :cond_0

    const-string v1, "success"

    .line 1233
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    .line 1234
    invoke-virtual {v1}, Lcom/amap/api/maps/AMap;->getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object v1

    iget v1, v1, Lcom/amap/api/maps/model/CameraPosition;->tilt:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "skew"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const-string v1, "fail"

    .line 1236
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    if-eqz p1, :cond_1

    .line 1239
    invoke-interface {p1, v0}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public getUserLocation(Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1478
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$43;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$43;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public includePoints(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10
        }
        names = {
            "data",
            "callback"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1250
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isMapLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1251
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    const-string v2, "type"

    if-eqz v1, :cond_1

    if-eqz p1, :cond_1

    const-string v1, "points"

    .line 1252
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v1

    const-string v3, "padding"

    .line 1253
    invoke-virtual {p1, v3}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v3, 0x0

    .line 1256
    invoke-virtual {p1, v3}, Lcom/alibaba/fastjson/JSONArray;->getIntValue(I)I

    move-result p1

    goto :goto_0

    :cond_0
    const/16 p1, 0x14

    .line 1258
    :goto_0
    invoke-virtual {p0, v1, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setincludePoints(Lcom/alibaba/fastjson/JSONArray;I)V

    const-string p1, "success"

    .line 1259
    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mZoomLevel:F

    .line 1260
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const-string v1, "scale"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    const-string p1, "fail"

    .line 1262
    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    if-eqz p2, :cond_2

    .line 1265
    invoke-interface {p2, v0}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    :cond_2
    return-void
.end method

.method protected bridge synthetic initComponentHostView(Landroid/content/Context;)Landroid/view/View;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            "context"
        }
    .end annotation

    .line 91
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->initComponentHostView(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object p1

    return-object p1
.end method

.method protected initComponentHostView(Landroid/content/Context;)Landroid/widget/FrameLayout;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    const-string v0, "nvue-map"

    .line 190
    invoke-static {p1, v0}, Lio/dcloud/common/util/AppRuntime;->checkPrivacyComplianceAndPrompt(Landroid/content/Context;Ljava/lang/String;)V

    .line 191
    new-instance v0, Lio/dcloud/feature/weex_amap/ui/MapLayout;

    invoke-direct {v0, p1}, Lio/dcloud/feature/weex_amap/ui/MapLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapContainer:Landroid/widget/FrameLayout;

    .line 192
    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 193
    check-cast p1, Landroid/app/Activity;

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mActivity:Landroid/app/Activity;

    .line 195
    :cond_0
    invoke-direct {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->createMap()V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapContainer:Landroid/widget/FrameLayout;

    return-object p1
.end method

.method public initMap()V
    .locals 3

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isMapLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    .line 251
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    if-nez v0, :cond_1

    .line 253
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;

    invoke-direct {v0, p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapCenterPoint:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 254
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    const/high16 v1, 0x40400000    # 3.0f

    .line 255
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMinZoomLevel(F)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    const/high16 v1, 0x41a00000    # 20.0f

    .line 256
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMaxZoomLevel(F)V

    .line 257
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/common/util/language/LanguageUtil;->getCurrentLocaleLanguage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 258
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string/jumbo v1, "zh"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    const-string v1, "en"

    .line 259
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMapLanguage(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    const-string/jumbo v1, "zh_cn"

    .line 261
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMapLanguage(Ljava/lang/String;)V

    .line 264
    :goto_0
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getAttrs()Lcom/taobao/weex/dom/WXAttr;

    move-result-object v0

    const-string v1, "latitude"

    invoke-virtual {v0, v1}, Lcom/taobao/weex/dom/WXAttr;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getAttrs()Lcom/taobao/weex/dom/WXAttr;

    move-result-object v1

    const-string v2, "longitude"

    invoke-virtual {v1, v2}, Lcom/taobao/weex/dom/WXAttr;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setCenter(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    .line 282
    new-instance v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4;

    invoke-direct {v1, p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setOnMapLoadedListener(Lcom/amap/api/maps/AMap$OnMapLoadedListener;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    .line 297
    new-instance v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$5;

    invoke-direct {v1, p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$5;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setOnMapClickListener(Lcom/amap/api/maps/AMap$OnMapClickListener;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    .line 310
    new-instance v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$6;

    invoke-direct {v1, p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$6;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setOnMarkerClickListener(Lcom/amap/api/maps/AMap$OnMarkerClickListener;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    .line 384
    new-instance v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;

    invoke-direct {v1, p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$7;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setOnCameraChangeListener(Lcom/amap/api/maps/AMap$OnCameraChangeListener;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    .line 423
    new-instance v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$8;

    invoke-direct {v1, p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$8;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setOnMapTouchListener(Lcom/amap/api/maps/AMap$OnMapTouchListener;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    .line 440
    new-instance v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$9;

    invoke-direct {v1, p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$9;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setOnPOIClickListener(Lcom/amap/api/maps/AMap$OnPOIClickListener;)V

    .line 450
    invoke-direct {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setUpMap()V

    :cond_1
    return-void
.end method

.method public initMarkerCluster(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "data",
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1320
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$38;

    invoke-direct {v0, p0, p1, p2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$38;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public moveAlong(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "data",
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1458
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$42;

    invoke-direct {v0, p0, p1, p2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$42;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public moveToLocation(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "data",
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1274
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$36;

    invoke-direct {v0, p0, p1, p2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$36;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public on(Ljava/lang/String;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "event",
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1406
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;

    invoke-direct {v0, p0, p1, p2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$41;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/lang/String;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public onActivityCreate()V
    .locals 2

    .line 1702
    invoke-super {p0}, Lio/dcloud/feature/uniapp/ui/component/UniVContainer;->onActivityCreate()V

    const-string v0, "WXAMapViewComponent"

    const-string v1, "onActivityCreate"

    .line 1703
    invoke-static {v0, v1}, Lio/dcloud/feature/uniapp/utils/UniLogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onActivityDestroy()V
    .locals 2

    .line 1754
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->destroy()V

    const-string v0, "WXAMapViewComponent"

    const-string v1, "onActivityDestroy"

    .line 1755
    invoke-static {v0, v1}, Lio/dcloud/feature/uniapp/utils/UniLogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onActivityPause()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    if-eqz v0, :cond_0

    .line 1709
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->onPause()V

    :cond_0
    const-string v0, "WXAMapViewComponent"

    const-string v1, "onActivityPause"

    .line 1711
    invoke-static {v0, v1}, Lio/dcloud/feature/uniapp/utils/UniLogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onActivityResume()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    if-eqz v0, :cond_0

    .line 1717
    invoke-virtual {v0}, Lio/dcloud/feature/weex_amap/adapter/WXMapView;->onResume()V

    :cond_0
    const-string v0, "WXAMapViewComponent"

    const-string v1, "onActivityResume"

    .line 1719
    invoke-static {v0, v1}, Lio/dcloud/feature/uniapp/utils/UniLogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public openMapApp(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "data",
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    const-string v0, "latitude"

    const-string v1, "type"

    const-string v2, "?q="

    const-string v3, "geo:"

    .line 1618
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 1620
    :try_start_0
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 1621
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getDoubleValue(Ljava/lang/String;)D

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v6, ","

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getDoubleValue(Ljava/lang/String;)D

    move-result-wide v6

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;

    move-result-object v0

    .line 1622
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v2, "destination"

    invoke-virtual {p1, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1623
    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 1624
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v0, v2, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1625
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/feature/uniapp/UniSDKInstance;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const-string p1, "success"

    .line 1626
    invoke-interface {v4, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_0

    .line 1628
    invoke-interface {p2, v4}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    const-string p1, "fail"

    .line 1631
    invoke-interface {v4, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_0

    .line 1633
    invoke-interface {p2, v4}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "task"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    const-string v1, "WXAMapViewComponent"

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isMapLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1808
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1809
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Exec task "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/dcloud/feature/uniapp/utils/UniLogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapView:Lio/dcloud/feature/weex_amap/adapter/WXMapView;

    .line 1810
    invoke-interface {p1, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;->execute(Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V

    goto :goto_0

    .line 1812
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Padding task "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/dcloud/feature/uniapp/utils/UniLogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->paddingTasks:Ljava/util/Queue;

    .line 1813
    invoke-interface {v0, p1}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method public removeCustomLayer(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10
        }
        names = {
            "op",
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    return-void
.end method

.method public removeGroundOverlay(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "op",
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1596
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$46;

    invoke-direct {v0, p0, p1, p2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$46;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public removeMarkers(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "data",
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1373
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$40;

    invoke-direct {v0, p0, p1, p2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$40;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setApiKey(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "keys"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "subkey"
    .end annotation

    .line 743
    invoke-static {p1}, Lcom/alibaba/fastjson/JSON;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p1

    const-string v0, "android"

    .line 744
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 745
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 746
    invoke-static {p1}, Lcom/amap/api/maps/MapsInitializer;->setApiKey(Ljava/lang/String;)V

    .line 747
    invoke-static {p1}, Lcom/amap/api/location/AMapLocationClient;->setApiKey(Ljava/lang/String;)V

    const-string p1, "WXAMapViewComponent"

    const-string v0, "Set API key success"

    .line 749
    invoke-static {p1, v0}, Lio/dcloud/feature/uniapp/utils/UniLogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setCenter(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "latitude",
            "longitude"
        }
    .end annotation

    .line 491
    invoke-static {p1, p2}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->crateLatLng(Ljava/lang/Object;Ljava/lang/Object;)Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapCenterPoint:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;

    .line 495
    iget-wide v0, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v2, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-virtual {p2, v0, v1, v2, v3}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$Point;->update(DD)V

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mAMap:Lcom/amap/api/maps/AMap;

    .line 496
    invoke-static {p1}, Lcom/amap/api/maps/CameraUpdateFactory;->changeLatLng(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/CameraUpdate;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/amap/api/maps/AMap;->moveCamera(Lcom/amap/api/maps/CameraUpdate;)V

    return-void
.end method

.method public setCircles(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "circles"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "circles"
    .end annotation

    .line 814
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$28;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$28;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONArray;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setCompass(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "compass"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "showCompass"
    .end annotation

    .line 538
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$12;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$12;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setEnableBuilding(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "isEnable"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "enableBuilding"
    .end annotation

    .line 712
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$23;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$23;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setEnableIndoorMap(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "isEnable"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "enableIndoorMap"
    .end annotation

    .line 728
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$24;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$24;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setEnablePoi(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "isEnable"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "enablePoi"
    .end annotation

    .line 696
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$22;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$22;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setEnableSatellite(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "is"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "enableSatellite"
    .end annotation

    .line 554
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$13;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$13;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setEnableTraffic(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "is"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "enableTraffic"
    .end annotation

    .line 574
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$14;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$14;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method protected bridge synthetic setHostLayoutParams(Landroid/view/View;IIIIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000,
            0x1000,
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            "host",
            "width",
            "height",
            "left",
            "right",
            "top",
            "bottom"
        }
    .end annotation

    .line 91
    check-cast p1, Landroid/widget/FrameLayout;

    invoke-virtual/range {p0 .. p7}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setHostLayoutParams(Landroid/widget/FrameLayout;IIIIII)V

    return-void
.end method

.method protected setHostLayoutParams(Landroid/widget/FrameLayout;IIIIII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "host",
            "width",
            "height",
            "left",
            "right",
            "top",
            "bottom"
        }
    .end annotation

    .line 233
    invoke-super/range {p0 .. p7}, Lio/dcloud/feature/uniapp/ui/component/UniVContainer;->setHostLayoutParams(Landroid/view/View;IIIIII)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isMapLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 234
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isInited:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isInited:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x1

    .line 235
    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMapContainer:Landroid/widget/FrameLayout;

    .line 236
    new-instance p2, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$3;

    invoke-direct {p2, p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$3;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V

    const-wide/16 p3, 0x0

    invoke-virtual {p1, p2, p3, p4}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public setLayerStyle(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "styleId"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "layerStyle"
    .end annotation

    .line 953
    invoke-static {p1}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 956
    :cond_0
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$33;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$33;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setLocMarkerIcon(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10
        }
        names = {
            "data",
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1640
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "iconPath"

    .line 1641
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1642
    invoke-static {p1}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "msg"

    const-string v3, "fail"

    const-string v4, "type"

    if-eqz v1, :cond_0

    .line 1643
    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "iconPath is null"

    .line 1644
    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_2

    .line 1646
    invoke-interface {p2, v0}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    goto :goto_0

    .line 1649
    :cond_0
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object v1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v5, "image"

    invoke-virtual {v1, p1, v5}, Lio/dcloud/feature/uniapp/UniSDKInstance;->rewriteUri(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_1

    .line 1651
    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "iconPath exception"

    .line 1652
    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_2

    .line 1654
    invoke-interface {p2, v0}, Lio/dcloud/feature/uniapp/bridge/UniJSCallback;->invoke(Ljava/lang/Object;)V

    goto :goto_0

    .line 1657
    :cond_1
    invoke-static {}, Lio/dcloud/feature/weex/adapter/FrescoLoadUtil;->getInstance()Lio/dcloud/feature/uniapp/adapter/UniImageLoadAdapter;

    move-result-object v1

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v3, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;

    invoke-direct {v3, p0, v0, p2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$47;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/util/Map;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    invoke-interface {v1, v2, p1, v3}, Lio/dcloud/feature/uniapp/adapter/UniImageLoadAdapter;->loadImageBitmap(Landroid/content/Context;Ljava/lang/String;Lio/dcloud/feature/uniapp/utils/bitmap/BitmapLoadCallback;)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->myLocationStyle:Lcom/amap/api/maps/model/MyLocationStyle;

    if-nez p1, :cond_2

    .line 1692
    new-instance p1, Lcom/amap/api/maps/model/MyLocationStyle;

    invoke-direct {p1}, Lcom/amap/api/maps/model/MyLocationStyle;-><init>()V

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->myLocationStyle:Lcom/amap/api/maps/model/MyLocationStyle;

    :cond_2
    :goto_0
    return-void
.end method

.method public setMarkers(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "markers"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "markers"
    .end annotation

    .line 759
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$25;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$25;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONArray;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setMaxScale(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "scale"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "maxScale"
    .end annotation

    .line 936
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$32;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$32;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setMinScale(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "scale"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "minScale"
    .end annotation

    .line 919
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$31;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$31;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setOverLookingEnable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "isEnable"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "enableOverlooking"
    .end annotation

    .line 680
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$21;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$21;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setPolygon(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "polygons"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "polygons"
    .end annotation

    .line 797
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$27;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$27;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONArray;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setPolyline(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "polylines"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "polyline"
    .end annotation

    .line 780
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$26;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$26;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONArray;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setRotate(F)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "rotate"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "rotate"
    .end annotation

    .line 650
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$19;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$19;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;F)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setRotateEnable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "rotateEnable"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "enableRotate"
    .end annotation

    .line 636
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$18;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$18;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setScale(F)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "level"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "scale"
    .end annotation

    .line 505
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$11;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$11;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;F)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setScrollEnable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "scrollEnable"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "enableScroll"
    .end annotation

    .line 621
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$17;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$17;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setSetting(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "setting"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "setting"
    .end annotation

    .line 840
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setSkew(F)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "skew"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "skew"
    .end annotation

    .line 665
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$20;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$20;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;F)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setZoomEnable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "zoomEnable"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "enableZoom"
    .end annotation

    .line 606
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$16;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$16;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setcontrols(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "controls"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "controls"
    .end annotation

    .line 827
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$29;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$29;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONArray;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public setincludePoints(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "points"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "includePoints"
    .end annotation

    const/4 v0, 0x0

    .line 1036
    invoke-virtual {p0, p1, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setincludePoints(Lcom/alibaba/fastjson/JSONArray;I)V

    return-void
.end method

.method public setincludePoints(Lcom/alibaba/fastjson/JSONArray;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "points",
            "padding"
        }
    .end annotation

    .line 1040
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$35;

    invoke-direct {v0, p0, p1, p2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$35;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONArray;I)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public showMyLocation(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "isShow"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "showLocation"
    .end annotation

    .line 975
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$34;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public showScale(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "is"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/ui/component/UniComponentProp;
        name = "showScale"
    .end annotation

    .line 590
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$15;

    invoke-direct {v0, p0, p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$15;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Z)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public translateMarker(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "data",
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1307
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$37;

    invoke-direct {v0, p0, p1, p2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$37;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public update(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "info"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMarkerMgr:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    if-eqz v0, :cond_0

    .line 1858
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mMarkerMgr:Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;

    .line 1859
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lio/dcloud/feature/weex_amap/adapter/marker/MarkerMgr;->updateMarkerCallout(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public updateAttrs(Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "attrs"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 468
    invoke-super {p0, p1}, Lio/dcloud/feature/uniapp/ui/component/UniVContainer;->updateAttrs(Ljava/util/Map;)V

    const-string v0, "longitude"

    .line 469
    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "latitude"

    if-nez v1, :cond_0

    invoke-interface {p1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 470
    :cond_0
    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getAttrs()Lcom/taobao/weex/dom/WXAttr;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/taobao/weex/dom/WXAttr;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getAttrs()Lcom/taobao/weex/dom/WXAttr;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/taobao/weex/dom/WXAttr;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->updateCenter(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public updateCenter(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "latitude",
            "longitude"
        }
    .end annotation

    .line 481
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$10;

    invoke-direct {v0, p0, p1, p2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$10;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method

.method public updateGroundOverlay(Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "ops",
            "callback"
        }
    .end annotation

    .annotation runtime Lio/dcloud/feature/uniapp/annotation/UniJSMethod;
    .end annotation

    .line 1578
    new-instance v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$45;

    invoke-direct {v0, p0, p1, p2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$45;-><init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONObject;Lio/dcloud/feature/uniapp/bridge/UniJSCallback;)V

    invoke-virtual {p0, v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->postTask(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;)V

    return-void
.end method
