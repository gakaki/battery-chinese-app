.class Lcom/mtxny/ibms/Trajectory$3;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "Trajectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Trajectory;->postGetAppDeviceTrajectory(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Trajectory;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Trajectory;)V
    .locals 0

    .line 343
    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 1

    .line 346
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 347
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Exception = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "yangyang "

    invoke-static {p2, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 348
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    const p2, 0x7f0f0243

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 343
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Trajectory$3;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 7

    .line 355
    :try_start_0
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    const-class v1, Lcom/mtxny/ibms/bean/TrajectoryBean;

    invoke-static {p1, v1}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/TrajectoryBean;

    invoke-static {v0, p1}, Lcom/mtxny/ibms/Trajectory;->access$302(Lcom/mtxny/ibms/Trajectory;Lcom/mtxny/ibms/bean/TrajectoryBean;)Lcom/mtxny/ibms/bean/TrajectoryBean;

    .line 356
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$300(Lcom/mtxny/ibms/Trajectory;)Lcom/mtxny/ibms/bean/TrajectoryBean;

    move-result-object p1

    if-nez p1, :cond_0

    .line 357
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 358
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    const v0, 0x7f0f0243

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void

    .line 361
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$300(Lcom/mtxny/ibms/Trajectory;)Lcom/mtxny/ibms/bean/TrajectoryBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/TrajectoryBean;->getResult()Ljava/lang/String;

    move-result-object p1

    const-string v0, "1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 362
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 363
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object p1, p1, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 365
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$300(Lcom/mtxny/ibms/Trajectory;)Lcom/mtxny/ibms/bean/TrajectoryBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/TrajectoryBean;->getData()Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;

    .line 367
    new-instance v1, Lcom/amap/api/maps/CoordinateConverter;

    iget-object v2, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-direct {v1, v2}, Lcom/amap/api/maps/CoordinateConverter;-><init>(Landroid/content/Context;)V

    .line 368
    sget-object v2, Lcom/amap/api/maps/CoordinateConverter$CoordType;->GPS:Lcom/amap/api/maps/CoordinateConverter$CoordType;

    invoke-virtual {v1, v2}, Lcom/amap/api/maps/CoordinateConverter;->from(Lcom/amap/api/maps/CoordinateConverter$CoordType;)Lcom/amap/api/maps/CoordinateConverter;

    .line 369
    new-instance v2, Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->getLat()D

    move-result-wide v3

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->getLng()D

    move-result-wide v5

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-virtual {v1, v2}, Lcom/amap/api/maps/CoordinateConverter;->coord(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/CoordinateConverter;

    .line 370
    invoke-virtual {v1}, Lcom/amap/api/maps/CoordinateConverter;->convert()Lcom/amap/api/maps/model/LatLng;

    move-result-object v0

    .line 371
    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object v1, v1, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 375
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object p1, p1, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_2

    .line 376
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object p1, p1, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    iget-object v2, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object v2, v2, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/model/LatLng;

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 379
    :cond_2
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$300(Lcom/mtxny/ibms/Trajectory;)Lcom/mtxny/ibms/bean/TrajectoryBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/TrajectoryBean;->getData()Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->getStart_time()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    .line 380
    new-instance p1, Ljava/util/Date;

    invoke-direct {p1, v2, v3}, Ljava/util/Date;-><init>(J)V

    .line 381
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 382
    invoke-virtual {v2, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    .line 383
    iget-object v2, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {v2, p1}, Lcom/mtxny/ibms/Trajectory;->access$402(Lcom/mtxny/ibms/Trajectory;Ljava/lang/String;)Ljava/lang/String;

    .line 384
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    const v4, 0x7f0f02b8

    invoke-virtual {v3, v4}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 385
    iget-object v2, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object v2, v2, Lcom/mtxny/ibms/Trajectory;->tv_date_range:Landroid/widget/TextView;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 387
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object p1, p1, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const v2, 0x7f0f0317

    if-le p1, v1, :cond_8

    .line 389
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$500(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Polyline;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 390
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$500(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Polyline;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Polyline;->remove()V

    .line 394
    :cond_3
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const-string v3, "#02CB40"

    .line 395
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v3, "#FF4A4A"

    .line 396
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 397
    iget-object v3, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object v4, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {v4}, Lcom/mtxny/ibms/Trajectory;->access$600(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/AMap;

    move-result-object v4

    new-instance v5, Lcom/amap/api/maps/model/PolylineOptions;

    invoke-direct {v5}, Lcom/amap/api/maps/model/PolylineOptions;-><init>()V

    iget-object v6, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object v6, v6, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    .line 398
    invoke-virtual {v5, v6}, Lcom/amap/api/maps/model/PolylineOptions;->addAll(Ljava/lang/Iterable;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-virtual {v5, v6}, Lcom/amap/api/maps/model/PolylineOptions;->width(F)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object v5

    invoke-virtual {v5, p1}, Lcom/amap/api/maps/model/PolylineOptions;->colorValues(Ljava/util/List;)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/PolylineOptions;->useGradient(Z)Lcom/amap/api/maps/model/PolylineOptions;

    move-result-object p1

    .line 397
    invoke-virtual {v4, p1}, Lcom/amap/api/maps/AMap;->addPolyline(Lcom/amap/api/maps/model/PolylineOptions;)Lcom/amap/api/maps/model/Polyline;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/mtxny/ibms/Trajectory;->access$502(Lcom/mtxny/ibms/Trajectory;Lcom/amap/api/maps/model/Polyline;)Lcom/amap/api/maps/model/Polyline;

    .line 400
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$700(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 401
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$700(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->remove()V

    .line 403
    :cond_4
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object v3, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {v3}, Lcom/mtxny/ibms/Trajectory;->access$600(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/AMap;

    move-result-object v3

    new-instance v4, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v4}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    iget-object v5, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object v5, v5, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    .line 404
    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v4, v5}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v4

    .line 405
    invoke-virtual {v4, v0}, Lcom/amap/api/maps/model/MarkerOptions;->draggable(Z)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v4

    iget-object v5, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    .line 407
    invoke-virtual {v5}, Lcom/mtxny/ibms/Trajectory;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->isZH_CN()Z

    move-result v6

    if-eqz v6, :cond_5

    const v6, 0x7f0e001a

    goto :goto_1

    :cond_5
    const v6, 0x7f0e001b

    :goto_1
    invoke-static {v5, v6}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 406
    invoke-static {v5}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v4

    .line 403
    invoke-virtual {v3, v4}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/mtxny/ibms/Trajectory;->access$702(Lcom/mtxny/ibms/Trajectory;Lcom/amap/api/maps/model/Marker;)Lcom/amap/api/maps/model/Marker;

    .line 408
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$700(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/amap/api/maps/model/Marker;->setObject(Ljava/lang/Object;)V

    .line 410
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$800(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 411
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$800(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->remove()V

    .line 413
    :cond_6
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object v3, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {v3}, Lcom/mtxny/ibms/Trajectory;->access$600(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/AMap;

    move-result-object v3

    new-instance v4, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v4}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    iget-object v5, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object v5, v5, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    iget-object v6, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object v6, v6, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    .line 414
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v1

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v4, v5}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v4

    .line 415
    invoke-virtual {v4, v0}, Lcom/amap/api/maps/model/MarkerOptions;->draggable(Z)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v4

    iget-object v5, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    .line 417
    invoke-virtual {v5}, Lcom/mtxny/ibms/Trajectory;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->isZH_CN()Z

    move-result v6

    if-eqz v6, :cond_7

    const v6, 0x7f0e0018

    goto :goto_2

    :cond_7
    const v6, 0x7f0e0019

    :goto_2
    invoke-static {v5, v6}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 416
    invoke-static {v5}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v4

    .line 413
    invoke-virtual {v3, v4}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/mtxny/ibms/Trajectory;->access$802(Lcom/mtxny/ibms/Trajectory;Lcom/amap/api/maps/model/Marker;)Lcom/amap/api/maps/model/Marker;

    .line 418
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$800(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    iget-object v3, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object v3, v3, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/amap/api/maps/model/Marker;->setObject(Ljava/lang/Object;)V

    .line 420
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object v3, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {v3}, Lcom/mtxny/ibms/Trajectory;->access$300(Lcom/mtxny/ibms/Trajectory;)Lcom/mtxny/ibms/bean/TrajectoryBean;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/mtxny/ibms/Trajectory;->initAddress(Lcom/mtxny/ibms/bean/TrajectoryBean;)V

    .line 422
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$900(Lcom/mtxny/ibms/Trajectory;)V

    const-string p1, "%.2f"

    new-array v1, v1, [Ljava/lang/Object;

    .line 424
    iget-object v3, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {v3}, Lcom/mtxny/ibms/Trajectory;->access$300(Lcom/mtxny/ibms/Trajectory;)Lcom/mtxny/ibms/bean/TrajectoryBean;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/TrajectoryBean;->getData()Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->getSumTrade()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v1, v0

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 425
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object v0, v0, Lcom/mtxny/ibms/Trajectory;->tv_total_lic:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-virtual {v3, v2}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "km"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_3

    .line 428
    :cond_8
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$500(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Polyline;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 429
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$500(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Polyline;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Polyline;->remove()V

    .line 432
    :cond_9
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$700(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    if-eqz p1, :cond_a

    .line 433
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$700(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->remove()V

    .line 435
    :cond_a
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$800(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 436
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$800(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->remove()V

    .line 439
    :cond_b
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$200(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    move-result-object p1

    if-eqz p1, :cond_c

    .line 440
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$200(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->removeMarker()V

    .line 443
    :cond_c
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object p1, p1, Lcom/mtxny/ibms/Trajectory;->iv_play:Landroid/widget/ImageView;

    const v0, 0x7f080136

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 444
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$1000(Lcom/mtxny/ibms/Trajectory;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p1

    if-eqz p1, :cond_d

    .line 445
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$1000(Lcom/mtxny/ibms/Trajectory;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 448
    :cond_d
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object p1, p1, Lcom/mtxny/ibms/Trajectory;->points:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_e

    .line 449
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    const v0, 0x7f0f02eb

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    .line 451
    :cond_e
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    iget-object p1, p1, Lcom/mtxny/ibms/Trajectory;->tv_total_lic:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "0km"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 455
    :cond_f
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 456
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$3;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$300(Lcom/mtxny/ibms/Trajectory;)Lcom/mtxny/ibms/bean/TrajectoryBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/TrajectoryBean;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception p1

    .line 459
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_3
    return-void
.end method
