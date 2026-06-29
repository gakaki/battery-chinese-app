.class public Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;
.super Lio/dcloud/common/adapter/ui/AdaFrameItem;
.source "DHMapFrameItem.java"

# interfaces
.implements Lio/dcloud/js/map/amap/IFMapDispose;
.implements Lio/dcloud/common/DHInterface/ISysEventListener;
.implements Lio/dcloud/common/DHInterface/ITypeofAble;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;
    }
.end annotation


# static fields
.field public static final MSG_ADD_OVERLAY:I = 0x3

.field public static final MSG_APPEND:I = 0xc

.field public static final MSG_CENTER_ZOOM:I = 0xb

.field public static final MSG_CLEAR_OVERLAY:I = 0x5

.field public static final MSG_CREATE:I = 0x0

.field public static final MSG_REMOVE_OVERLAY:I = 0x4

.field public static final MSG_RESET:I = 0x6

.field public static final MSG_SCALE:I = 0x1

.field public static final MSG_SET_MAPTYPE:I = 0x8

.field public static final MSG_SHOWLOCATION:I = 0x7

.field public static final MSG_SHOWZOOMCONTROLS:I = 0xa

.field public static final MSG_UPDATE_CENTER:I = 0x2

.field public static final MSG_VISIBLE:I = 0x9


# instance fields
.field private PERCENTAGE:Ljava/lang/String;

.field private mCenter:Lio/dcloud/js/map/amap/adapter/MapPoint;

.field private mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

.field mJsMapView:Lio/dcloud/js/map/amap/JsMapObject;

.field private mMapHandler:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;

.field private mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

.field private mOptions:Lorg/json/JSONArray;

.field private mOverlaysId:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mPosition:Ljava/lang/String;

.field private mRootView:Landroid/widget/LinearLayout;

.field private mShowUserLocation:Z

.field private mShowZoomControls:Z

.field private mTraffic:Z

.field public mUUID:Ljava/lang/String;

.field private mWebview:Lio/dcloud/common/DHInterface/IWebview;

.field private mZoom:I

.field private mapType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lio/dcloud/common/DHInterface/IWebview;Lio/dcloud/js/map/amap/JsMapObject;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "pContext",
            "pWebview",
            "jsMapObject"
        }
    .end annotation

    .line 127
    invoke-direct {p0, p1}, Lio/dcloud/common/adapter/ui/AdaFrameItem;-><init>(Landroid/content/Context;)V

    const/16 v0, 0xc

    iput v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mZoom:I

    const-string v0, "static"

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mPosition:Ljava/lang/String;

    const-string v0, "%"

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->PERCENTAGE:Ljava/lang/String;

    iput-object p2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mWebview:Lio/dcloud/common/DHInterface/IWebview;

    iput-object p2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    iput-object p3, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mJsMapView:Lio/dcloud/js/map/amap/JsMapObject;

    .line 131
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mRootView:Landroid/widget/LinearLayout;

    .line 132
    invoke-virtual {p0, p2}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->setMainView(Landroid/view/View;)V

    .line 133
    new-instance p1, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;-><init>(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;Landroid/os/Looper;)V

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapHandler:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;

    .line 134
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOverlaysId:Ljava/util/ArrayList;

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 135
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object p1

    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IFrameView;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object p1

    .line 136
    sget-object p2, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onPause:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    invoke-interface {p1, p0, p2}, Lio/dcloud/common/DHInterface/IApp;->registerSysEventListener(Lio/dcloud/common/DHInterface/ISysEventListener;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;)V

    .line 137
    sget-object p2, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onResume:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    invoke-interface {p1, p0, p2}, Lio/dcloud/common/DHInterface/IApp;->registerSysEventListener(Lio/dcloud/common/DHInterface/ISysEventListener;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;)V

    .line 138
    sget-object p2, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onStop:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    invoke-interface {p1, p0, p2}, Lio/dcloud/common/DHInterface/IApp;->registerSysEventListener(Lio/dcloud/common/DHInterface/ISysEventListener;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;)V

    .line 139
    sget-object p2, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onSaveInstanceState:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    invoke-interface {p1, p0, p2}, Lio/dcloud/common/DHInterface/IApp;->registerSysEventListener(Lio/dcloud/common/DHInterface/ISysEventListener;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;)V

    return-void
.end method

.method static synthetic access$000(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;Lorg/json/JSONArray;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->createMapFrameItem(Lorg/json/JSONArray;)V

    return-void
.end method

.method static synthetic access$100(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;Ljava/lang/Object;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->addToFrameItem(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;
    .locals 0

    .line 50
    iget-object p0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    return-object p0
.end method

.method static synthetic access$202(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;Lio/dcloud/js/map/amap/adapter/DHMapView;)Lio/dcloud/js/map/amap/adapter/DHMapView;
    .locals 0

    .line 50
    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    return-object p1
.end method

.method static synthetic access$300(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/common/DHInterface/IWebview;
    .locals 0

    .line 50
    iget-object p0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    return-object p0
.end method

.method static synthetic access$302(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;Lio/dcloud/common/DHInterface/IWebview;)Lio/dcloud/common/DHInterface/IWebview;
    .locals 0

    .line 50
    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    return-object p1
.end method

.method static synthetic access$400(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Ljava/lang/String;
    .locals 0

    .line 50
    iget-object p0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mPosition:Ljava/lang/String;

    return-object p0
.end method

.method private addToFrameItem(Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "obj"
        }
    .end annotation

    .line 638
    check-cast p1, Lorg/json/JSONArray;

    const/4 v0, 0x0

    .line 639
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 640
    invoke-interface {v2}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v2

    check-cast v2, Lio/dcloud/common/adapter/ui/AdaFrameItem;

    .line 641
    invoke-virtual {v2}, Lio/dcloud/common/adapter/ui/AdaFrameItem;->obtainFrameOptions()Lio/dcloud/common/adapter/util/ViewOptions;

    move-result-object v3

    .line 642
    invoke-direct {p0, v3, v1, p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->getMapLayoutParams(Lio/dcloud/common/adapter/util/ViewRect;Lorg/json/JSONObject;Lorg/json/JSONArray;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 645
    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v1

    const/4 v3, 0x1

    invoke-interface {v1, v3}, Lio/dcloud/common/DHInterface/IFrameView;->setNeedRender(Z)V

    const-string v1, "absolute"

    iget-object v4, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mPosition:Ljava/lang/String;

    .line 646
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 647
    instance-of v0, v2, Lio/dcloud/common/adapter/ui/AdaFrameView;

    if-eqz v0, :cond_1

    .line 649
    invoke-virtual {v2}, Lio/dcloud/common/adapter/ui/AdaFrameItem;->obtainMainView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, -0x1

    .line 652
    :goto_0
    check-cast v2, Lio/dcloud/common/adapter/ui/AdaFrameView;

    invoke-virtual {v2, p0, v3, p1}, Lio/dcloud/common/adapter/ui/AdaFrameView;->addFrameItem(Lio/dcloud/common/adapter/ui/AdaFrameItem;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 654
    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Lio/dcloud/common/DHInterface/IFrameView;->addFrameItem(Lio/dcloud/common/adapter/ui/AdaFrameItem;Landroid/view/ViewGroup$LayoutParams;)V

    .line 656
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "addMapView webview_name="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Map_Path"

    invoke-static {v0, p1}, Lio/dcloud/common/adapter/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 658
    :cond_2
    sget v1, Lio/dcloud/common/adapter/util/DeviceInfo;->sDeviceSdkVer:I

    const/16 v2, 0xb

    if-lt v1, v2, :cond_3

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 659
    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->obtainWindowView()Landroid/view/ViewGroup;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_3
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 661
    invoke-interface {v0, p0, p1}, Lio/dcloud/common/DHInterface/IWebview;->addFrameItem(Lio/dcloud/common/adapter/ui/AdaFrameItem;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_2
    return-void
.end method

.method private createMapFrameItem(Lorg/json/JSONArray;)V
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "jsonArray"
        }
    .end annotation

    const/4 v0, 0x0

    .line 618
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "center"

    .line 620
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 621
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "latitude"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 622
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "longitude"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    move-object v5, v1

    const-string v0, "position"

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mPosition:Ljava/lang/String;

    .line 624
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mPosition:Ljava/lang/String;

    const-string/jumbo v0, "zoom"

    .line 625
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    const-string v0, "traffic"

    .line 626
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    const-string/jumbo v0, "zoomControls"

    .line 627
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    const-string v0, "type"

    .line 629
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "MAPTYPE_SATELLITE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x2

    const/4 v7, 0x2

    goto :goto_1

    :cond_1
    const/4 p1, 0x1

    const/4 v7, 0x1

    .line 632
    :goto_1
    new-instance p1, Lio/dcloud/js/map/amap/adapter/DHMapView;

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->getActivity()Landroid/app/Activity;

    move-result-object v3

    iget-object v4, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mWebview:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v10, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mRootView:Landroid/widget/LinearLayout;

    move-object v2, p1

    invoke-direct/range {v2 .. v10}, Lio/dcloud/js/map/amap/adapter/DHMapView;-><init>(Landroid/content/Context;Lio/dcloud/common/DHInterface/IWebview;Lcom/amap/api/maps/model/LatLng;IIZZLandroid/widget/LinearLayout;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mUUID:Ljava/lang/String;

    .line 633
    iput-object v0, p1, Lio/dcloud/js/map/amap/adapter/DHMapView;->mUUID:Ljava/lang/String;

    .line 634
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->setMapView(Lio/dcloud/js/map/amap/adapter/DHMapView;)V

    return-void
.end method

.method private getMapLayoutParams(Lio/dcloud/common/adapter/util/ViewRect;Lorg/json/JSONObject;Lorg/json/JSONArray;)Landroid/view/ViewGroup$LayoutParams;
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "rect",
            "option",
            "jsonArray"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 666
    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->getScale()F

    move-result v0

    const/4 v1, 0x1

    if-eqz p3, :cond_0

    .line 668
    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v3, 0x4

    if-le v2, v3, :cond_0

    .line 669
    invoke-virtual {p3, v1}, Lorg/json/JSONArray;->optInt(I)I

    move-result p2

    int-to-float p2, p2

    mul-float p2, p2, v0

    float-to-int p2, p2

    const/4 v1, 0x2

    .line 670
    invoke-virtual {p3, v1}, Lorg/json/JSONArray;->optInt(I)I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v0

    float-to-int v1, v1

    const/4 v2, 0x3

    .line 671
    invoke-virtual {p3, v2}, Lorg/json/JSONArray;->optInt(I)I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v0

    float-to-int v2, v2

    iget v4, p1, Lio/dcloud/common/adapter/util/ViewRect;->width:I

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 672
    invoke-virtual {p3, v3}, Lorg/json/JSONArray;->optInt(I)I

    move-result p3

    int-to-float p3, p3

    mul-float p3, p3, v0

    float-to-int p3, p3

    iget v0, p1, Lio/dcloud/common/adapter/util/ViewRect;->height:I

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 673
    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v0

    check-cast v0, Lio/dcloud/common/adapter/ui/AdaFrameItem;

    filled-new-array {p2, v1, v2, p3}, [I

    move-result-object v3

    iget v4, p1, Lio/dcloud/common/adapter/util/ViewRect;->width:I

    iget p1, p1, Lio/dcloud/common/adapter/util/ViewRect;->height:I

    filled-new-array {v4, p1}, [I

    move-result-object p1

    invoke-virtual {p0, v0, v3, p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->updateViewRect(Lio/dcloud/common/adapter/ui/AdaFrameItem;[I[I)V

    .line 674
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "_l="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ";_t="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ";_w="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ";_h="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "mapview"

    invoke-static {v0, p1}, Lio/dcloud/common/adapter/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 675
    invoke-static {p2, v1, v2, p3}, Lio/dcloud/common/adapter/ui/AdaFrameItem$LayoutParamsUtil;->createLayoutParams(IIII)Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p3, "left"

    .line 677
    invoke-static {p2, p3}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iget v2, p1, Lio/dcloud/common/adapter/util/ViewRect;->width:I

    const/4 v3, 0x0

    invoke-static {p3, v2, v3, v0, v1}, Lio/dcloud/common/util/PdrUtil;->convertToScreenInt(Ljava/lang/String;IIFZ)I

    move-result p3

    const-string v2, "top"

    .line 678
    invoke-static {p2, v2}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v4, p1, Lio/dcloud/common/adapter/util/ViewRect;->height:I

    invoke-static {v2, v4, v3, v0, v1}, Lio/dcloud/common/util/PdrUtil;->convertToScreenInt(Ljava/lang/String;IIFZ)I

    move-result v2

    const-string v3, "width"

    .line 679
    invoke-static {p2, v3}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget v4, p1, Lio/dcloud/common/adapter/util/ViewRect;->width:I

    iget v5, p1, Lio/dcloud/common/adapter/util/ViewRect;->width:I

    invoke-static {v3, v4, v5, v0, v1}, Lio/dcloud/common/util/PdrUtil;->convertToScreenInt(Ljava/lang/String;IIFZ)I

    move-result v3

    const-string v4, "height"

    .line 680
    invoke-static {p2, v4}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget v4, p1, Lio/dcloud/common/adapter/util/ViewRect;->height:I

    iget p1, p1, Lio/dcloud/common/adapter/util/ViewRect;->height:I

    invoke-static {p2, v4, p1, v0, v1}, Lio/dcloud/common/util/PdrUtil;->convertToScreenInt(Ljava/lang/String;IIFZ)I

    move-result p1

    .line 681
    invoke-static {p3, v2, v3, p1}, Lio/dcloud/common/adapter/ui/AdaFrameItem$LayoutParamsUtil;->createLayoutParams(IIII)Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private setMapView(Lio/dcloud/js/map/amap/adapter/DHMapView;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pMapView"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mRootView:Landroid/widget/LinearLayout;

    .line 178
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mJsMapView:Lio/dcloud/js/map/amap/JsMapObject;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 180
    invoke-virtual {p1, v0}, Lio/dcloud/js/map/amap/JsMapObject;->onAddToMapView(Lio/dcloud/js/map/amap/adapter/DHMapView;)V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    const/4 v0, 0x0

    .line 181
    invoke-virtual {p1, v0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method


# virtual methods
.method public addOverlay(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pMapOverlay"
        }
    .end annotation

    if-eqz p1, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOverlaysId:Ljava/util/ArrayList;

    .line 329
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 330
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x3

    .line 331
    iput v1, v0, Landroid/os/Message;->what:I

    .line 332
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapHandler:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;

    .line 333
    invoke-virtual {p1, v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method public appendToFrameView(Lio/dcloud/common/adapter/ui/AdaFrameView;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "frameView"
        }
    .end annotation

    .line 446
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->getMapView()Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->getMapView()Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 447
    invoke-virtual {p0, v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->removeMapFrameItem(Lio/dcloud/common/DHInterface/IWebview;)V

    .line 449
    :cond_0
    invoke-virtual {p1}, Lio/dcloud/common/adapter/ui/AdaFrameView;->obtainWebView()Lio/dcloud/common/DHInterface/IWebview;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOptions:Lorg/json/JSONArray;

    .line 450
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->addToFrameItem(Ljava/lang/Object;)V

    return-void
.end method

.method public centerAndZoom(Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pCenter",
            "pZoom"
        }
    .end annotation

    if-nez p2, :cond_0

    :try_start_0
    const-string p2, "12"

    goto :goto_0

    :catch_0
    move-exception p1

    goto :goto_1

    .line 229
    :cond_0
    :goto_0
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    if-eqz p1, :cond_1

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mCenter:Lio/dcloud/js/map/amap/adapter/MapPoint;

    :cond_1
    iput p2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mZoom:I

    .line 234
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p1

    const/16 p2, 0xb

    .line 235
    iput p2, p1, Landroid/os/Message;->what:I

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    iget v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mZoom:I

    .line 236
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p2, v1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mCenter:Lio/dcloud/js/map/amap/adapter/MapPoint;

    const/4 v1, 0x1

    aput-object v0, p2, v1

    .line 237
    iput-object p2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapHandler:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;

    .line 238
    invoke-virtual {p2, p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 240
    :goto_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public clearOverlays()V
    .locals 2

    .line 364
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x5

    .line 365
    iput v1, v0, Landroid/os/Message;->what:I

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapHandler:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;

    .line 366
    invoke-virtual {v1, v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public close()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 727
    invoke-static {v0}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 728
    invoke-virtual {v0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->dispose()V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mRootView:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    .line 730
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mRootView:Landroid/widget/LinearLayout;

    .line 731
    new-instance v1, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$1;

    invoke-direct {v1, p0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$1;-><init>(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public createMap(Lorg/json/JSONArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "array"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOptions:Lorg/json/JSONArray;

    .line 418
    invoke-direct {p0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->createMapFrameItem(Lorg/json/JSONArray;)V

    return-void
.end method

.method public dispose()V
    .locals 3

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 704
    invoke-static {v0}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 705
    invoke-virtual {v0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->dispose()V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mRootView:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    .line 707
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 708
    invoke-virtual {v0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->onDestroy()V

    .line 709
    invoke-static {}, Lio/dcloud/js/map/amap/JsMapManager;->getJsMapManager()Lio/dcloud/js/map/amap/JsMapManager;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object v1

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IApp;->obtainAppId()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mUUID:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lio/dcloud/js/map/amap/JsMapManager;->removeJsMapView(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mPosition:Ljava/lang/String;

    const-string v1, "static"

    .line 710
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 711
    invoke-interface {v0, p0}, Lio/dcloud/common/DHInterface/IWebview;->removeFrameItem(Lio/dcloud/common/adapter/ui/AdaFrameItem;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 713
    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v0

    invoke-interface {v0, p0}, Lio/dcloud/common/DHInterface/IFrameView;->removeFrameItem(Lio/dcloud/common/adapter/ui/AdaFrameItem;)V

    :goto_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    const/4 v1, 0x0

    .line 715
    iput-boolean v1, v0, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAutoPopFromStack:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    :cond_1
    return-void
.end method

.method public getBounds()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 751
    invoke-virtual {v0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getBounds()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentCenter(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "webview",
            "callBackId"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 280
    invoke-virtual {v0, p1, p2}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getCurrentCenter(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V

    return-void
.end method

.method public getMapOptions()Lorg/json/JSONObject;
    .locals 6

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOptions:Lorg/json/JSONArray;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 756
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    :try_start_0
    const-string/jumbo v1, "zoom"

    iget v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mZoom:I

    .line 758
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 759
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mCenter:Lio/dcloud/js/map/amap/adapter/MapPoint;

    if-eqz v2, :cond_0

    const-string v3, "longitude"

    .line 761
    invoke-virtual {v2}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLongitude()D

    move-result-wide v4

    invoke-virtual {v1, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "latitude"

    iget-object v3, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mCenter:Lio/dcloud/js/map/amap/adapter/MapPoint;

    .line 762
    invoke-virtual {v3}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatitude()D

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "center"

    .line 763
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 766
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMapView()Lio/dcloud/js/map/amap/adapter/DHMapView;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    return-object v0
.end method

.method public getUserLocation(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "webview",
            "callBackId"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 276
    invoke-virtual {v0, p1, p2}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getUserLocation(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V

    return-void
.end method

.method public hide()V
    .locals 2

    .line 409
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x9

    .line 410
    iput v1, v0, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    .line 411
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapHandler:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;

    .line 412
    invoke-virtual {v1, v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public isShowUserLocation()Z
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mShowUserLocation:Z

    return v0
.end method

.method public isShowZoomControls()Z
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mShowZoomControls:Z

    return v0
.end method

.method public isTraffic()Z
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mTraffic:Z

    return v0
.end method

.method public onExecute(Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;Ljava/lang/Object;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pEventType",
            "pArgs"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 144
    invoke-static {v0}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 146
    sget-object v0, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onPause:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 147
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->onPause()V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 148
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->locationStop()V

    return v1

    .line 150
    :cond_0
    sget-object v0, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onResume:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 151
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->onResume()V

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 152
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->locationReStart()V

    return v1

    .line 154
    :cond_1
    sget-object v0, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onStop:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 155
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->onDestroy()V

    return v1

    .line 157
    :cond_2
    sget-object v0, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onSaveInstanceState:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    if-ne p1, v0, :cond_4

    .line 158
    instance-of p1, p2, Landroid/os/Bundle;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 159
    check-cast p2, Landroid/os/Bundle;

    invoke-virtual {p1, p2}, Lio/dcloud/js/map/amap/adapter/DHMapView;->onSaveInstanceState(Landroid/os/Bundle;)V

    :cond_3
    return v1

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method public onPopFromStack(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "autoPop"
        }
    .end annotation

    .line 689
    invoke-super {p0, p1}, Lio/dcloud/common/adapter/ui/AdaFrameItem;->onPopFromStack(Z)V

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    const/4 v0, 0x1

    .line 691
    iput-boolean v0, p1, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAutoPopFromStack:Z

    :cond_0
    return-void
.end method

.method public onPushToStack(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "autoPush"
        }
    .end annotation

    .line 696
    invoke-super {p0, p1}, Lio/dcloud/common/adapter/ui/AdaFrameItem;->onPushToStack(Z)V

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    const/4 v0, 0x0

    .line 698
    iput-boolean v0, p1, Lio/dcloud/js/map/amap/adapter/DHMapView;->mAutoPopFromStack:Z

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 699
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->onResume()V

    :cond_0
    return-void
.end method

.method protected onResize()V
    .locals 8

    .line 776
    invoke-super {p0}, Lio/dcloud/common/adapter/ui/AdaFrameItem;->onResize()V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOptions:Lorg/json/JSONArray;

    if-eqz v0, :cond_6

    .line 777
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->getMapView()Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOptions:Lorg/json/JSONArray;

    const/4 v1, 0x0

    .line 778
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "left"

    const-string v3, "top"

    const-string v4, "height"

    const-string v5, "width"

    if-eqz v0, :cond_0

    .line 780
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    return-void

    .line 785
    :cond_0
    invoke-static {v0, v5}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 786
    invoke-static {v0, v4}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 787
    invoke-static {v0, v3}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 788
    invoke-static {v0, v2}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 790
    invoke-static {v5}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x1

    if-nez v6, :cond_1

    iget-object v6, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->PERCENTAGE:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v1, 0x1

    .line 793
    :cond_1
    invoke-static {v4}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    iget-object v5, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->PERCENTAGE:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v1, 0x1

    .line 796
    :cond_2
    invoke-static {v3}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->PERCENTAGE:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_0

    :cond_3
    move v7, v1

    .line 799
    :goto_0
    invoke-static {v2}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->PERCENTAGE:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_1

    :cond_4
    if-nez v7, :cond_5

    return-void

    :cond_5
    :goto_1
    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 805
    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v1

    check-cast v1, Lio/dcloud/common/adapter/ui/AdaFrameItem;

    .line 806
    invoke-virtual {v1}, Lio/dcloud/common/adapter/ui/AdaFrameItem;->obtainFrameOptions()Lio/dcloud/common/adapter/util/ViewOptions;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOptions:Lorg/json/JSONArray;

    .line 807
    invoke-direct {p0, v1, v0, v2}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->getMapLayoutParams(Lio/dcloud/common/adapter/util/ViewRect;Lorg/json/JSONObject;Lorg/json/JSONArray;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 808
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->obtainMainView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_6
    return-void
.end method

.method public removeMapFrameItem(Lio/dcloud/common/DHInterface/IWebview;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pFrame"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mPosition:Ljava/lang/String;

    const-string v1, "absolute"

    .line 458
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 459
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object p1

    invoke-interface {p1, p0}, Lio/dcloud/common/DHInterface/IFrameView;->removeFrameItem(Lio/dcloud/common/adapter/ui/AdaFrameItem;)V

    goto :goto_0

    .line 461
    :cond_0
    invoke-interface {p1, p0}, Lio/dcloud/common/DHInterface/IWebview;->removeFrameItem(Lio/dcloud/common/adapter/ui/AdaFrameItem;)V

    :goto_0
    return-void
.end method

.method public removeOverlay(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pMapOverlay"
        }
    .end annotation

    if-eqz p1, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOverlaysId:Ljava/util/ArrayList;

    .line 347
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 348
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x4

    .line 349
    iput v1, v0, Landroid/os/Message;->what:I

    .line 350
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapHandler:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;

    .line 351
    invoke-virtual {p1, v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method public reset()V
    .locals 4

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mCenter:Lio/dcloud/js/map/amap/adapter/MapPoint;

    if-eqz v0, :cond_0

    .line 378
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x6

    .line 379
    iput v1, v0, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    iget v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mZoom:I

    .line 380
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    iget-object v3, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mCenter:Lio/dcloud/js/map/amap/adapter/MapPoint;

    aput-object v3, v1, v2

    .line 381
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapHandler:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;

    .line 382
    invoke-virtual {v1, v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method public resize(Lorg/json/JSONArray;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pJsArgs"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 428
    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v0

    check-cast v0, Lio/dcloud/common/adapter/ui/AdaFrameItem;

    .line 429
    invoke-virtual {v0}, Lio/dcloud/common/adapter/ui/AdaFrameItem;->obtainFrameOptions()Lio/dcloud/common/adapter/util/ViewOptions;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOptions:Lorg/json/JSONArray;

    const/4 v2, 0x0

    .line 430
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    iget-object v3, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOptions:Lorg/json/JSONArray;

    .line 431
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x4

    if-le v3, v4, :cond_0

    :try_start_0
    iget-object v3, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOptions:Lorg/json/JSONArray;

    .line 433
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optInt(I)I

    move-result v2

    const/4 v5, 0x1

    invoke-virtual {v3, v5, v2}, Lorg/json/JSONArray;->put(II)Lorg/json/JSONArray;

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOptions:Lorg/json/JSONArray;

    .line 434
    invoke-virtual {p1, v5}, Lorg/json/JSONArray;->optInt(I)I

    move-result v3

    const/4 v5, 0x2

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONArray;->put(II)Lorg/json/JSONArray;

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOptions:Lorg/json/JSONArray;

    .line 435
    invoke-virtual {p1, v5}, Lorg/json/JSONArray;->optInt(I)I

    move-result v3

    const/4 v5, 0x3

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONArray;->put(II)Lorg/json/JSONArray;

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOptions:Lorg/json/JSONArray;

    .line 436
    invoke-virtual {p1, v5}, Lorg/json/JSONArray;->optInt(I)I

    move-result p1

    invoke-virtual {v2, v4, p1}, Lorg/json/JSONArray;->put(II)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 438
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    :goto_0
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOptions:Lorg/json/JSONArray;

    .line 441
    invoke-direct {p0, v0, v1, p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->getMapLayoutParams(Lio/dcloud/common/adapter/util/ViewRect;Lorg/json/JSONObject;Lorg/json/JSONArray;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 442
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->obtainMainView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setCenter(Lio/dcloud/js/map/amap/adapter/MapPoint;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pCenter"
        }
    .end annotation

    if-eqz p1, :cond_0

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mCenter:Lio/dcloud/js/map/amap/adapter/MapPoint;

    .line 193
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p1

    const/4 v0, 0x2

    .line 194
    iput v0, p1, Landroid/os/Message;->what:I

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mCenter:Lio/dcloud/js/map/amap/adapter/MapPoint;

    .line 195
    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapHandler:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;

    .line 196
    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method public setMapType(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pMapType"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mapType:Ljava/lang/String;

    .line 248
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x8

    .line 249
    iput v1, v0, Landroid/os/Message;->what:I

    const-string v1, "MAPTYPE_SATELLITE"

    .line 250
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 251
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 253
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    :goto_0
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapHandler:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;

    .line 255
    invoke-virtual {p1, v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public setShowUserLocation(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pShowUserLocation"
        }
    .end annotation

    .line 268
    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mShowUserLocation:Z

    .line 269
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p1

    const/4 v0, 0x7

    .line 270
    iput v0, p1, Landroid/os/Message;->what:I

    iget-boolean v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mShowUserLocation:Z

    .line 271
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapHandler:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;

    .line 272
    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public setShowZoomControls(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pShowZoomControls"
        }
    .end annotation

    .line 292
    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mShowZoomControls:Z

    .line 293
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p1

    const/16 v0, 0xa

    .line 294
    iput v0, p1, Landroid/os/Message;->what:I

    iget-boolean v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mShowZoomControls:Z

    .line 295
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapHandler:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;

    .line 296
    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public setStyles(Lorg/json/JSONObject;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "styles"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOptions:Lorg/json/JSONArray;

    const/4 v1, 0x0

    .line 466
    invoke-static {v0, v1}, Lio/dcloud/common/util/JSONUtil;->getJSONObject(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 467
    invoke-static {v0, p1}, Lio/dcloud/common/util/JSONUtil;->combinJSONObject(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    if-eqz v0, :cond_9

    const-string v0, "center"

    .line 469
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 470
    new-instance v2, Lio/dcloud/js/map/amap/adapter/MapPoint;

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "latitude"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 471
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "longitude"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Lio/dcloud/js/map/amap/adapter/MapPoint;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 472
    invoke-virtual {v0, v2}, Lio/dcloud/js/map/amap/adapter/DHMapView;->setCenter(Lio/dcloud/js/map/amap/adapter/MapPoint;)V

    :cond_0
    const-string/jumbo v0, "zoom"

    .line 475
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 476
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 477
    invoke-virtual {v2, v0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->setZoom(I)V

    :cond_1
    const-string v0, "type"

    .line 480
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 482
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "MAPTYPE_SATELLITE"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 485
    invoke-virtual {v2, v0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->setMapType(I)V

    :cond_2
    const-string v0, "traffic"

    .line 488
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 489
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 490
    invoke-virtual {p0, v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->setTraffic(Z)V

    :cond_3
    const-string/jumbo v0, "zoomControls"

    .line 493
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 494
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapView:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 495
    invoke-virtual {v2, v0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->showZoomControls(Z)V

    :cond_4
    const-string v0, "top"

    .line 498
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    const-string v2, "position"

    if-nez v0, :cond_5

    const-string v0, "left"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "width"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "height"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    :cond_5
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 499
    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v0

    check-cast v0, Lio/dcloud/common/adapter/ui/AdaFrameItem;

    .line 500
    invoke-virtual {v0}, Lio/dcloud/common/adapter/ui/AdaFrameItem;->obtainFrameOptions()Lio/dcloud/common/adapter/util/ViewOptions;

    move-result-object v0

    iget-object v3, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOptions:Lorg/json/JSONArray;

    .line 501
    invoke-static {v3, v1}, Lio/dcloud/common/util/JSONUtil;->getJSONObject(Lorg/json/JSONArray;I)Lorg/json/JSONObject;

    move-result-object v1

    iget-object v3, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mOptions:Lorg/json/JSONArray;

    invoke-direct {p0, v0, v1, v3}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->getMapLayoutParams(Lio/dcloud/common/adapter/util/ViewRect;Lorg/json/JSONObject;Lorg/json/JSONArray;)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 502
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mPosition:Ljava/lang/String;

    .line 503
    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mPosition:Ljava/lang/String;

    .line 504
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mPosition:Ljava/lang/String;

    const-string v2, "absolute"

    .line 505
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 506
    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v1

    invoke-interface {v1, p0}, Lio/dcloud/common/DHInterface/IFrameView;->removeFrameItem(Lio/dcloud/common/adapter/ui/AdaFrameItem;)V

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 507
    invoke-interface {v1, p0, v0}, Lio/dcloud/common/DHInterface/IWebview;->addFrameItem(Lio/dcloud/common/adapter/ui/AdaFrameItem;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_6
    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 509
    invoke-interface {v1, p0}, Lio/dcloud/common/DHInterface/IWebview;->removeFrameItem(Lio/dcloud/common/adapter/ui/AdaFrameItem;)V

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mContainerWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 510
    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v1

    invoke-interface {v1, p0, v0}, Lio/dcloud/common/DHInterface/IFrameView;->addFrameItem(Lio/dcloud/common/adapter/ui/AdaFrameItem;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_0
    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mPosition:Ljava/lang/String;

    goto :goto_1

    .line 514
    :cond_7
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->obtainMainView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 517
    :cond_8
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->obtainMainView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_9
    :goto_1
    return-void
.end method

.method public setTraffic(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "traffic"
        }
    .end annotation

    iput-boolean p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mTraffic:Z

    if-eqz p1, :cond_0

    const/16 p1, 0x3e9

    goto :goto_0

    :cond_0
    const/16 p1, 0x3ea

    .line 313
    :goto_0
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x8

    .line 314
    iput v1, v0, Landroid/os/Message;->what:I

    .line 315
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapHandler:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;

    .line 316
    invoke-virtual {p1, v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public setZoom(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pZoom"
        }
    .end annotation

    if-nez p1, :cond_0

    :try_start_0
    const-string p1, "12"

    goto :goto_0

    :catch_0
    move-exception p1

    goto :goto_1

    .line 206
    :cond_0
    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mZoom:I

    .line 208
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x1

    .line 209
    iput v1, v0, Landroid/os/Message;->what:I

    .line 210
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapHandler:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;

    .line 211
    invoke-virtual {p1, v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 213
    :goto_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public show()V
    .locals 2

    .line 394
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x9

    .line 395
    iput v1, v0, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    .line 396
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->mMapHandler:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;

    .line 397
    invoke-virtual {v1, v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
