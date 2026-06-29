.class public Lcom/mtxny/ibms/ElectronicFenceDetails;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "ElectronicFenceDetails.java"

# interfaces
.implements Lcom/amap/api/maps/LocationSource;
.implements Lcom/amap/api/location/AMapLocationListener;
.implements Lcom/amap/api/maps/AMap$OnMarkerClickListener;
.implements Lcom/amap/api/maps/AMap$InfoWindowAdapter;
.implements Lcom/amap/api/maps/AMap$OnMapClickListener;
.implements Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;


# instance fields
.field private aMap:Lcom/amap/api/maps/AMap;

.field private clickMaker:Lcom/amap/api/maps/model/Marker;

.field private curLat:D

.field private curLng:D

.field private device_id:Ljava/lang/String;

.field private device_no:Ljava/lang/String;

.field private elementNum:Ljava/lang/String;

.field private existNums:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private geocoderSearch:Lcom/amap/api/services/geocoder/GeocodeSearch;

.field private infoWindow:Landroid/view/View;

.field private isAddFence:Z

.field private isEdit:Z

.field isFirst:Z

.field private mEditList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;"
        }
    .end annotation
.end field

.field private mGPSModeGroup:Landroid/widget/RadioGroup;

.field private mListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

.field private mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

.field public mWindowText:Ljava/lang/String;

.field private mapView:Lcom/amap/api/maps/MapView;

.field private mlocationClient:Lcom/amap/api/location/AMapLocationClient;

.field polygon:Lcom/amap/api/maps/model/Polygon;

.field tipMarkerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/Marker;",
            ">;"
        }
    .end annotation
.end field

.field tvAddress:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090323
    .end annotation
.end field

.field tvEdit:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090329
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 73
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    const/4 v0, 0x0

    .line 87
    iput-boolean v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->isAddFence:Z

    .line 89
    iput-boolean v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->isEdit:Z

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mEditList:Ljava/util/List;

    .line 101
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->existNums:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 106
    iput-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->infoWindow:Landroid/view/View;

    const/4 v0, 0x1

    .line 375
    iput-boolean v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->isFirst:Z

    .line 592
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->tipMarkerList:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/ElectronicFenceDetails;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->deleteMarker()V

    return-void
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/ElectronicFenceDetails;)D
    .locals 2

    .line 73
    iget-wide v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->curLat:D

    return-wide v0
.end method

.method static synthetic access$1000(Lcom/mtxny/ibms/ElectronicFenceDetails;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->showInputDialog()V

    return-void
.end method

.method static synthetic access$1100(Lcom/mtxny/ibms/ElectronicFenceDetails;)Ljava/util/ArrayList;
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->existNums:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/mtxny/ibms/ElectronicFenceDetails;)Ljava/lang/String;
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->device_no:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/mtxny/ibms/ElectronicFenceDetails;)Ljava/util/List;
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mEditList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1302(Lcom/mtxny/ibms/ElectronicFenceDetails;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mEditList:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$1400(Lcom/mtxny/ibms/ElectronicFenceDetails;Ljava/util/List;)V
    .locals 0

    .line 73
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->drawPolygon(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/ElectronicFenceDetails;)D
    .locals 2

    .line 73
    iget-wide v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->curLng:D

    return-wide v0
.end method

.method static synthetic access$300(Lcom/mtxny/ibms/ElectronicFenceDetails;DD)V
    .locals 0

    .line 73
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mtxny/ibms/ElectronicFenceDetails;->moveAMap(DD)V

    return-void
.end method

.method static synthetic access$400(Lcom/mtxny/ibms/ElectronicFenceDetails;)Z
    .locals 0

    .line 73
    iget-boolean p0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->isAddFence:Z

    return p0
.end method

.method static synthetic access$500(Lcom/mtxny/ibms/ElectronicFenceDetails;)Ljava/lang/String;
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->elementNum:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$502(Lcom/mtxny/ibms/ElectronicFenceDetails;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->elementNum:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$600(Lcom/mtxny/ibms/ElectronicFenceDetails;)Ljava/lang/String;
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->device_id:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$700(Lcom/mtxny/ibms/ElectronicFenceDetails;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 73
    invoke-direct {p0, p1, p2}, Lcom/mtxny/ibms/ElectronicFenceDetails;->addElement(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lcom/mtxny/ibms/ElectronicFenceDetails;)Z
    .locals 0

    .line 73
    iget-boolean p0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->isEdit:Z

    return p0
.end method

.method static synthetic access$802(Lcom/mtxny/ibms/ElectronicFenceDetails;Z)Z
    .locals 0

    .line 73
    iput-boolean p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->isEdit:Z

    return p1
.end method

.method static synthetic access$900(Lcom/mtxny/ibms/ElectronicFenceDetails;Ljava/lang/String;)V
    .locals 0

    .line 73
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->delectElefence(Ljava/lang/String;)V

    return-void
.end method

.method private addElement(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 504
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "device_id"

    .line 505
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "number"

    .line 506
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 508
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 509
    iget-object p2, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mEditList:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/LatLng;

    .line 510
    new-instance v2, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean$LatLng;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v4, v1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v6, v1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean$LatLng;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 513
    :cond_0
    invoke-static {p1}, Lcom/mtxny/ibms/util/GsonUtil;->GsonString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "coordinate_set"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 514
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 515
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "token"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 517
    new-instance p1, Lcom/mtxny/ibms/ElectronicFenceDetails$10;

    invoke-direct {p1, p0}, Lcom/mtxny/ibms/ElectronicFenceDetails$10;-><init>(Lcom/mtxny/ibms/ElectronicFenceDetails;)V

    const-string p2, "https://app.mtbms.com:883/index.php/app/v1.0/elefence/addElement"

    invoke-static {p2, v0, p1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private delectElefence(Ljava/lang/String;)V
    .locals 2

    .line 550
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "number"

    .line 551
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 552
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 553
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "token"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 555
    new-instance p1, Lcom/mtxny/ibms/ElectronicFenceDetails$11;

    invoke-direct {p1, p0}, Lcom/mtxny/ibms/ElectronicFenceDetails$11;-><init>(Lcom/mtxny/ibms/ElectronicFenceDetails;)V

    const-string v1, "https://app.mtbms.com:883/index.php/app/v1.0/elefence/delElement"

    invoke-static {v1, v0, p1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private deleteMarker()V
    .locals 2

    .line 685
    iget-boolean v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->isEdit:Z

    if-eqz v0, :cond_0

    .line 686
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mEditList:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 687
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mEditList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 688
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mEditList:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->drawPolygon(Ljava/util/List;)V

    goto :goto_0

    :cond_0
    const v0, 0x7f0f02c0

    .line 691
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private drawPolygon(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)V"
        }
    .end annotation

    const-string v0, "=========="

    const-string v1, "drawPolygon \u7ed8\u5236\u591a\u8fb9\u5f62 "

    .line 601
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 603
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->polygon:Lcom/amap/api/maps/model/Polygon;

    if-eqz v0, :cond_0

    .line 604
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Polygon;->remove()V

    const/4 v0, 0x0

    .line 605
    iput-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->polygon:Lcom/amap/api/maps/model/Polygon;

    .line 609
    :cond_0
    new-instance v0, Lcom/amap/api/maps/model/PolygonOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/PolygonOptions;-><init>()V

    .line 611
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/PolygonOptions;->addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/PolygonOptions;

    const/high16 v1, 0x40a00000    # 5.0f

    .line 612
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/PolygonOptions;->strokeWidth(F)Lcom/amap/api/maps/model/PolygonOptions;

    move-result-object v1

    const-string v2, "#0384E6"

    .line 613
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/PolygonOptions;->strokeColor(I)Lcom/amap/api/maps/model/PolygonOptions;

    move-result-object v1

    const-string v2, "#8051C4FF"

    .line 614
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/amap/api/maps/model/PolygonOptions;->fillColor(I)Lcom/amap/api/maps/model/PolygonOptions;

    .line 616
    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v1, v0}, Lcom/amap/api/maps/AMap;->addPolygon(Lcom/amap/api/maps/model/PolygonOptions;)Lcom/amap/api/maps/model/Polygon;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->polygon:Lcom/amap/api/maps/model/Polygon;

    .line 619
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->tipMarkerList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/Marker;

    if-eqz v1, :cond_1

    .line 621
    invoke-virtual {v1}, Lcom/amap/api/maps/model/Marker;->remove()V

    goto :goto_0

    .line 624
    :cond_2
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->tipMarkerList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 626
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/model/LatLng;

    .line 627
    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->aMap:Lcom/amap/api/maps/AMap;

    new-instance v2, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v2}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    .line 628
    invoke-virtual {v2, v0}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    const/4 v2, 0x0

    .line 629
    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/MarkerOptions;->draggable(Z)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    .line 631
    invoke-virtual {p0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f08013c

    invoke-static {v2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 630
    invoke-static {v2}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    .line 627
    invoke-virtual {v1, v0}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    .line 632
    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->tipMarkerList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    return-void
.end method

.method private getElefenceInfo(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 448
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "device_id"

    .line 449
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "elementNum"

    .line 450
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 451
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 452
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "token"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 454
    new-instance p1, Lcom/mtxny/ibms/ElectronicFenceDetails$9;

    invoke-direct {p1, p0, p2}, Lcom/mtxny/ibms/ElectronicFenceDetails$9;-><init>(Lcom/mtxny/ibms/ElectronicFenceDetails;Ljava/lang/String;)V

    const-string p2, "https://app.mtbms.com:883/index.php/app/v1.0/elefence/getElementInfo"

    invoke-static {p2, v0, p1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private getLatLngBounds(Ljava/util/List;)Lcom/amap/api/maps/model/LatLngBounds;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)",
            "Lcom/amap/api/maps/model/LatLngBounds;"
        }
    .end annotation

    .line 657
    invoke-static {}, Lcom/amap/api/maps/model/LatLngBounds;->builder()Lcom/amap/api/maps/model/LatLngBounds$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 658
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 659
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/model/LatLng;

    .line 660
    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 662
    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->build()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object p1

    return-object p1
.end method

.method private init()V
    .locals 2

    .line 301
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->aMap:Lcom/amap/api/maps/AMap;

    if-nez v0, :cond_0

    .line 302
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps/MapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->aMap:Lcom/amap/api/maps/AMap;

    .line 303
    invoke-virtual {v0}, Lcom/amap/api/maps/AMap;->getUiSettings()Lcom/amap/api/maps/UiSettings;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/UiSettings;->setZoomControlsEnabled(Z)V

    .line 304
    invoke-direct {p0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->setUpMap()V

    .line 306
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setOnMarkerClickListener(Lcom/amap/api/maps/AMap$OnMarkerClickListener;)V

    .line 308
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setInfoWindowAdapter(Lcom/amap/api/maps/AMap$InfoWindowAdapter;)V

    .line 310
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setOnMapClickListener(Lcom/amap/api/maps/AMap$OnMapClickListener;)V

    :cond_0
    return-void
.end method

.method private initDeviceData(Landroid/view/View;)V
    .locals 1

    .line 678
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mWindowText:Ljava/lang/String;

    if-eqz v0, :cond_0

    const v0, 0x7f090332

    .line 679
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 680
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mWindowText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private moveAMap(DD)V
    .locals 2

    .line 586
    new-instance v0, Lcom/amap/api/maps/model/CameraPosition;

    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    invoke-direct {v1, p1, p2, p3, p4}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    const/4 p1, 0x0

    const/high16 p2, 0x41700000    # 15.0f

    invoke-direct {v0, v1, p2, p1, p1}, Lcom/amap/api/maps/model/CameraPosition;-><init>(Lcom/amap/api/maps/model/LatLng;FFF)V

    .line 587
    invoke-static {v0}, Lcom/amap/api/maps/CameraUpdateFactory;->newCameraPosition(Lcom/amap/api/maps/model/CameraPosition;)Lcom/amap/api/maps/CameraUpdate;

    move-result-object p1

    .line 588
    iget-object p2, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {p2, p1}, Lcom/amap/api/maps/AMap;->moveCamera(Lcom/amap/api/maps/CameraUpdate;)V

    return-void
.end method

.method private setUpMap()V
    .locals 2

    .line 319
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, p0}, Lcom/amap/api/maps/AMap;->setLocationSource(Lcom/amap/api/maps/LocationSource;)V

    .line 320
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0}, Lcom/amap/api/maps/AMap;->getUiSettings()Lcom/amap/api/maps/UiSettings;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/UiSettings;->setMyLocationButtonEnabled(Z)V

    .line 321
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->aMap:Lcom/amap/api/maps/AMap;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMyLocationEnabled(Z)V

    .line 323
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->aMap:Lcom/amap/api/maps/AMap;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMyLocationType(I)V

    .line 324
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "en_US"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 325
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->aMap:Lcom/amap/api/maps/AMap;

    const-string v1, "en"

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMapLanguage(Ljava/lang/String;)V

    goto :goto_0

    .line 327
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->aMap:Lcom/amap/api/maps/AMap;

    const-string v1, "zh_cn"

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/AMap;->setMapLanguage(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private showInputDialog()V
    .locals 6

    .line 238
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 239
    invoke-static {}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0c008e

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 240
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    const/4 v2, 0x0

    .line 241
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 242
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v3, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const v2, 0x7f0902f4

    .line 244
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 245
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getLanguage()Ljava/lang/String;

    move-result-object v3

    const-string v4, "en_US"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "Return"

    .line 246
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 248
    :cond_0
    new-instance v3, Lcom/mtxny/ibms/ElectronicFenceDetails$7;

    invoke-direct {v3, p0, v0}, Lcom/mtxny/ibms/ElectronicFenceDetails$7;-><init>(Lcom/mtxny/ibms/ElectronicFenceDetails;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f090106

    .line 257
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    const v3, 0x7f09030f

    .line 258
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 259
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getLanguage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v5, "Please enter fence number"

    .line 260
    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 261
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    const v3, 0x7f0902f5

    .line 265
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 266
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getLanguage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "Confirm"

    .line 267
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 269
    :cond_2
    new-instance v3, Lcom/mtxny/ibms/ElectronicFenceDetails$8;

    invoke-direct {v3, p0, v2, v0}, Lcom/mtxny/ibms/ElectronicFenceDetails$8;-><init>(Lcom/mtxny/ibms/ElectronicFenceDetails;Landroid/widget/EditText;Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 294
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method


# virtual methods
.method public activate(Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;)V
    .locals 1

    .line 408
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    .line 409
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    if-nez p1, :cond_0

    .line 411
    :try_start_0
    new-instance p1, Lcom/amap/api/location/AMapLocationClient;

    invoke-direct {p1, p0}, Lcom/amap/api/location/AMapLocationClient;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 413
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 415
    :goto_0
    new-instance p1, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {p1}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    .line 417
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {p1, p0}, Lcom/amap/api/location/AMapLocationClient;->setLocationListener(Lcom/amap/api/location/AMapLocationListener;)V

    .line 419
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    sget-object v0, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)Lcom/amap/api/location/AMapLocationClientOption;

    .line 421
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mLocationOption:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocationClient;->setLocationOption(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 426
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->startLocation()V

    :cond_0
    return-void
.end method

.method public deactivate()V
    .locals 2

    const/4 v0, 0x0

    .line 435
    iput-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    .line 436
    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v1, :cond_0

    .line 437
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    .line 438
    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClient;->onDestroy()V

    .line 440
    :cond_0
    iput-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    return-void
.end method

.method public getInfoContents(Lcom/amap/api/maps/model/Marker;)Landroid/view/View;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getInfoWindow(Lcom/amap/api/maps/model/Marker;)Landroid/view/View;
    .locals 2

    .line 668
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->infoWindow:Landroid/view/View;

    if-nez p1, :cond_0

    .line 669
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0c005b

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->infoWindow:Landroid/view/View;

    .line 672
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->infoWindow:Landroid/view/View;

    invoke-direct {p0, p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->initDeviceData(Landroid/view/View;)V

    .line 673
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->infoWindow:Landroid/view/View;

    return-object p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8

    .line 111
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    .line 112
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->requestWindowFeature(I)Z

    const v1, 0x7f0c003e

    .line 113
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->setContentView(I)V

    .line 114
    invoke-static {p0}, Lcom/mtxny/ibms/util/CommonUtils;->switchLanguage(Landroid/content/Context;)V

    .line 115
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    const v1, 0x7f0901ca

    .line 117
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/MapView;

    iput-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mapView:Lcom/amap/api/maps/MapView;

    .line 118
    invoke-virtual {v1, p1}, Lcom/amap/api/maps/MapView;->onCreate(Landroid/os/Bundle;)V

    .line 119
    invoke-direct {p0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->init()V

    .line 120
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->addActivity(Landroid/app/Activity;)V

    .line 122
    invoke-virtual {p0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "device_id"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->device_id:Ljava/lang/String;

    .line 123
    invoke-virtual {p0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "device_no"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->device_no:Ljava/lang/String;

    .line 124
    invoke-virtual {p0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "elementNum"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->elementNum:Ljava/lang/String;

    .line 125
    invoke-virtual {p0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v1, 0x0

    const-string v2, "isAddFence"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->isAddFence:Z

    .line 126
    invoke-virtual {p0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    const-string v4, "curLat"

    invoke-virtual {p1, v4, v2, v3}, Landroid/content/Intent;->getDoubleExtra(Ljava/lang/String;D)D

    move-result-wide v4

    iput-wide v4, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->curLat:D

    .line 127
    invoke-virtual {p0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v4, "curLng"

    invoke-virtual {p1, v4, v2, v3}, Landroid/content/Intent;->getDoubleExtra(Ljava/lang/String;D)D

    move-result-wide v2

    iput-wide v2, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->curLng:D

    .line 128
    invoke-virtual {p0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v2, "existNums"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->existNums:Ljava/util/ArrayList;

    const p1, 0x7f090097

    .line 130
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 131
    new-instance v2, Lcom/mtxny/ibms/ElectronicFenceDetails$1;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/ElectronicFenceDetails$1;-><init>(Lcom/mtxny/ibms/ElectronicFenceDetails;)V

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090114

    .line 137
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v2, Lcom/mtxny/ibms/ElectronicFenceDetails$2;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/ElectronicFenceDetails$2;-><init>(Lcom/mtxny/ibms/ElectronicFenceDetails;)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090184

    .line 144
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v2, Lcom/mtxny/ibms/ElectronicFenceDetails$3;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/ElectronicFenceDetails$3;-><init>(Lcom/mtxny/ibms/ElectronicFenceDetails;)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090176

    .line 151
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v2, Lcom/mtxny/ibms/ElectronicFenceDetails$4;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/ElectronicFenceDetails$4;-><init>(Lcom/mtxny/ibms/ElectronicFenceDetails;)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 159
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f0f0071

    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->elementNum:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f0f0067

    .line 160
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->device_no:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mWindowText:Ljava/lang/String;

    .line 163
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->tvEdit:Landroid/widget/TextView;

    new-instance v2, Lcom/mtxny/ibms/ElectronicFenceDetails$5;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/ElectronicFenceDetails$5;-><init>(Lcom/mtxny/ibms/ElectronicFenceDetails;)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 194
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->aMap:Lcom/amap/api/maps/AMap;

    new-instance v2, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v2}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    new-instance v3, Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->curLat:D

    iget-wide v6, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->curLng:D

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 195
    invoke-virtual {v2, v3}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v2

    .line 196
    invoke-virtual {v2, v1}, Lcom/amap/api/maps/model/MarkerOptions;->draggable(Z)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v2

    .line 198
    invoke-virtual {p0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0e0021

    invoke-static {v3, v4}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 197
    invoke-static {v3}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v2

    .line 194
    invoke-virtual {p1, v2}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->clickMaker:Lcom/amap/api/maps/model/Marker;

    .line 199
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/amap/api/maps/model/Marker;->setObject(Ljava/lang/Object;)V

    .line 201
    iget-wide v2, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->curLat:D

    iget-wide v4, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->curLng:D

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/mtxny/ibms/ElectronicFenceDetails;->moveAMap(DD)V

    .line 204
    iget-boolean p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->isAddFence:Z

    if-eqz p1, :cond_0

    .line 205
    iput-boolean v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->isEdit:Z

    .line 206
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->tvEdit:Landroid/widget/TextView;

    const v0, 0x7f0f0288

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 207
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcom/mtxny/ibms/ElectronicFenceDetails$6;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/ElectronicFenceDetails$6;-><init>(Lcom/mtxny/ibms/ElectronicFenceDetails;)V

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 215
    :cond_0
    iput-boolean v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->isEdit:Z

    .line 216
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->tvEdit:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 217
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->device_id:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->elementNum:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getElefenceInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    :goto_0
    :try_start_0
    new-instance p1, Lcom/amap/api/services/geocoder/GeocodeSearch;

    invoke-direct {p1, p0}, Lcom/amap/api/services/geocoder/GeocodeSearch;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->geocoderSearch:Lcom/amap/api/services/geocoder/GeocodeSearch;

    .line 223
    invoke-virtual {p1, p0}, Lcom/amap/api/services/geocoder/GeocodeSearch;->setOnGeocodeSearchListener(Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;)V

    .line 226
    new-instance p1, Lcom/amap/api/services/core/LatLonPoint;

    iget-wide v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->curLat:D

    iget-wide v2, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->curLng:D

    invoke-direct {p1, v0, v1, v2, v3}, Lcom/amap/api/services/core/LatLonPoint;-><init>(DD)V

    .line 227
    new-instance v0, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    const/high16 v1, 0x43480000    # 200.0f

    const-string v2, "autonavi"

    invoke-direct {v0, p1, v1, v2}, Lcom/amap/api/services/geocoder/RegeocodeQuery;-><init>(Lcom/amap/api/services/core/LatLonPoint;FLjava/lang/String;)V

    .line 228
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->geocoderSearch:Lcom/amap/api/services/geocoder/GeocodeSearch;

    invoke-virtual {p1, v0}, Lcom/amap/api/services/geocoder/GeocodeSearch;->getFromLocationAsyn(Lcom/amap/api/services/geocoder/RegeocodeQuery;)V
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 230
    invoke-virtual {p1}, Lcom/amap/api/services/core/AMapException;->printStackTrace()V

    :goto_1
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 367
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onDestroy()V

    .line 368
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps/MapView;->onDestroy()V

    .line 369
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v0, :cond_0

    .line 370
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->onDestroy()V

    :cond_0
    return-void
.end method

.method public onGeocodeSearched(Lcom/amap/api/services/geocoder/GeocodeResult;I)V
    .locals 0

    return-void
.end method

.method public onLocationChanged(Lcom/amap/api/location/AMapLocation;)V
    .locals 2

    .line 383
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mListener:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    if-eqz p1, :cond_0

    .line 385
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_0

    .line 387
    iget-boolean p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->isAddFence:Z

    goto :goto_0

    .line 391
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

    .line 392
    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 396
    :cond_1
    :goto_0
    iget-boolean p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->isFirst:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->isAddFence:Z

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    .line 397
    iput-boolean p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->isFirst:Z

    :cond_2
    return-void
.end method

.method public onMapClick(Lcom/amap/api/maps/model/LatLng;)V
    .locals 1

    .line 702
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->clickMaker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->isInfoWindowShown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 703
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->clickMaker:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->hideInfoWindow()V

    .line 707
    :cond_0
    iget-boolean v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->isEdit:Z

    if-eqz v0, :cond_1

    .line 708
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mEditList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 710
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mEditList:Ljava/util/List;

    invoke-direct {p0, p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->drawPolygon(Ljava/util/List;)V

    :cond_1
    return-void
.end method

.method public onMarkerClick(Lcom/amap/api/maps/model/Marker;)Z
    .locals 2

    .line 719
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getObject()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    return v1

    .line 724
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->showInfoWindow()V

    return v1
.end method

.method protected onPause()V
    .locals 1

    .line 348
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onPause()V

    .line 349
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps/MapView;->onPause()V

    .line 350
    invoke-virtual {p0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->deactivate()V

    return-void
.end method

.method public onRegeocodeSearched(Lcom/amap/api/services/geocoder/RegeocodeResult;I)V
    .locals 0

    .line 732
    iget-object p2, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->tvAddress:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeResult;->getRegeocodeAddress()Lcom/amap/api/services/geocoder/RegeocodeAddress;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeAddress;->getFormatAddress()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 337
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onResume()V

    .line 338
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps/MapView;->onResume()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 358
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 359
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mapView:Lcom/amap/api/maps/MapView;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/MapView;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public zoomToSpan()V
    .locals 3

    .line 645
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mEditList:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 646
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->aMap:Lcom/amap/api/maps/AMap;

    if-nez v0, :cond_0

    return-void

    .line 648
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->mEditList:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getLatLngBounds(Ljava/util/List;)Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v0

    .line 649
    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails;->aMap:Lcom/amap/api/maps/AMap;

    const/16 v2, 0x32

    invoke-static {v0, v2}, Lcom/amap/api/maps/CameraUpdateFactory;->newLatLngBounds(Lcom/amap/api/maps/model/LatLngBounds;I)Lcom/amap/api/maps/CameraUpdate;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/amap/api/maps/AMap;->moveCamera(Lcom/amap/api/maps/CameraUpdate;)V

    :cond_1
    return-void
.end method
