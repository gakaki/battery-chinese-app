.class public Lio/dcloud/js/map/amap/adapter/MapMarker;
.super Ljava/lang/Object;
.source "MapMarker.java"


# instance fields
.field private isDraggable:Z

.field private isPop:Z

.field private isToTop:Z

.field private mBubbleIcon:Ljava/lang/String;

.field private mBubbleLabel:Ljava/lang/String;

.field private mIWebview:Lio/dcloud/common/DHInterface/IWebview;

.field private mIcon:Ljava/lang/String;

.field mIcons:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/maps/model/BitmapDescriptor;",
            ">;"
        }
    .end annotation
.end field

.field private mLabel:Ljava/lang/String;

.field private mLoadImagePath:Ljava/lang/String;

.field private mLoadImageUrlData:Ljava/lang/String;

.field private mMapPoint:Lio/dcloud/js/map/amap/adapter/MapPoint;

.field private mMarker:Lcom/amap/api/maps/model/Marker;

.field private mPeriod:I

.field private uuid:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lio/dcloud/js/map/amap/adapter/MapPoint;Lio/dcloud/common/DHInterface/IWebview;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "pMapPoint",
            "webview"
        }
    .end annotation

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->isDraggable:Z

    iput-boolean v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->isPop:Z

    iput-boolean v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->isToTop:Z

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMapPoint:Lio/dcloud/js/map/amap/adapter/MapPoint;

    iput-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    return-void
.end method

.method private getDefaultMarkerIcon()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 4

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 417
    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "res/point.png"

    .line 418
    invoke-static {v1}, Lio/dcloud/common/adapter/util/PlatformUtil;->getResInputStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    const/4 v2, 0x0

    .line 417
    invoke-static {v0, v2, v1, v2, v2}, Landroid/graphics/BitmapFactory;->decodeResourceStream(Landroid/content/res/Resources;Landroid/util/TypedValue;Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mLabel:Ljava/lang/String;

    .line 421
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 422
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v2}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 423
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 424
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 425
    new-instance v2, Landroid/widget/ImageView;

    iget-object v3, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v3}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 426
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 427
    new-instance v0, Landroid/widget/TextView;

    iget-object v3, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v3}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v3, -0x1000000

    .line 428
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v3, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mLabel:Ljava/lang/String;

    .line 429
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 430
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 431
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 432
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 433
    invoke-static {v1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromView(Landroid/view/View;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    return-object v0

    .line 435
    :cond_0
    invoke-static {v0}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    return-object v0

    :cond_1
    return-object v2
.end method

.method private getMapMarkOptions()Lcom/amap/api/maps/model/MarkerOptions;
    .locals 2

    .line 212
    new-instance v0, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMapPoint:Lio/dcloud/js/map/amap/adapter/MapPoint;

    if-eqz v1, :cond_0

    .line 214
    invoke-virtual {v1}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLng()Lcom/amap/api/maps/model/LatLng;

    move-result-object v1

    .line 215
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;

    :cond_0
    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mBubbleLabel:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 218
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->snippet(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    :cond_1
    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mLabel:Ljava/lang/String;

    .line 220
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mLabel:Ljava/lang/String;

    .line 221
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->title(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;

    :cond_2
    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIcons:Ljava/util/ArrayList;

    if-eqz v1, :cond_3

    .line 224
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->icons(Ljava/util/ArrayList;)Lcom/amap/api/maps/model/MarkerOptions;

    iget v1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mPeriod:I

    if-lez v1, :cond_5

    .line 226
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->period(I)Lcom/amap/api/maps/model/MarkerOptions;

    goto :goto_0

    :cond_3
    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIcon:Ljava/lang/String;

    if-eqz v1, :cond_4

    .line 228
    invoke-virtual {p0, v1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getIcon(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    goto :goto_0

    .line 230
    :cond_4
    invoke-direct {p0}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getDefaultMarkerIcon()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;

    :cond_5
    :goto_0
    iget-boolean v1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->isDraggable:Z

    if-eqz v1, :cond_6

    .line 233
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/MarkerOptions;->draggable(Z)Lcom/amap/api/maps/model/MarkerOptions;

    :cond_6
    return-object v0
.end method


# virtual methods
.method public base64ToBitmap(Landroid/widget/ImageView;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "imageView"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mLoadImageUrlData:Ljava/lang/String;

    const-string v1, ","

    .line 404
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 405
    aget-object v0, v0, v1

    .line 406
    invoke-static {v0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    .line 407
    array-length v1, v0

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 408
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 409
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    return-void
.end method

.method public bringToTop()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 279
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->setToTop()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->isToTop:Z

    :goto_0
    return-void
.end method

.method public checkPop()V
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->isPop:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    .line 372
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->showInfoWindow()V

    :cond_0
    return-void
.end method

.method public getBubbleIcon()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mBubbleIcon:Ljava/lang/String;

    return-object v0
.end method

.method public getBubbleLabel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mBubbleLabel:Ljava/lang/String;

    return-object v0
.end method

.method public getIcon(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "path"
        }
    .end annotation

    .line 240
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 241
    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v0

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IFrameView;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->obtainFullUrl()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lio/dcloud/common/DHInterface/IApp;->convert2AbsFullPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mLabel:Ljava/lang/String;

    .line 242
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 243
    invoke-static {p1}, Lio/dcloud/common/adapter/util/CanvasHelper;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromBitmap(Landroid/graphics/Bitmap;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    goto :goto_0

    .line 245
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 246
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 247
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 248
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v2}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 249
    invoke-static {p1}, Lio/dcloud/common/adapter/util/CanvasHelper;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 250
    new-instance p1, Landroid/widget/TextView;

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v2}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {p1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v2, -0x1000000

    .line 251
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mLabel:Ljava/lang/String;

    .line 252
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 253
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 254
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 255
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 256
    invoke-static {v0}, Lcom/amap/api/maps/model/BitmapDescriptorFactory;->fromView(Landroid/view/View;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public getIcon()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIcon:Ljava/lang/String;

    return-object v0
.end method

.method public getLabel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mLabel:Ljava/lang/String;

    return-object v0
.end method

.method public getLoadImage()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mLoadImagePath:Ljava/lang/String;

    return-object v0
.end method

.method public getLoadImageDataURL()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mLoadImageUrlData:Ljava/lang/String;

    return-object v0
.end method

.method public getMapPoint()Lio/dcloud/js/map/amap/adapter/MapPoint;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMapPoint:Lio/dcloud/js/map/amap/adapter/MapPoint;

    return-object v0
.end method

.method public getMarker()Lcom/amap/api/maps/model/Marker;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    return-object v0
.end method

.method public getPopIcon()Landroid/graphics/drawable/Drawable;
    .locals 5

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mBubbleIcon:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 347
    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v0

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IFrameView;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->obtainFullUrl()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mBubbleIcon:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lio/dcloud/common/DHInterface/IApp;->convert2AbsFullPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 348
    invoke-static {v0}, Lio/dcloud/common/adapter/util/CanvasHelper;->getDrawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 350
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    .line 351
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    neg-int v3, v1

    .line 352
    div-int/lit8 v3, v3, 0x2

    neg-int v2, v2

    div-int/lit8 v1, v1, 0x2

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v2, v1, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return-object v0
.end method

.method public getUuid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->uuid:Ljava/lang/String;

    return-object v0
.end method

.method public getWebview()Lio/dcloud/common/DHInterface/IWebview;
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    return-object v0
.end method

.method public hide()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 264
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/Marker;->setVisible(Z)V

    :cond_0
    return-void
.end method

.method public hideBubble()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 366
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->hideInfoWindow()V

    :cond_0
    return-void
.end method

.method public initMapMarker(Lio/dcloud/js/map/amap/adapter/DHMapView;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mapView"
        }
    .end annotation

    .line 118
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->getMap()Lcom/amap/api/maps/AMap;

    move-result-object p1

    invoke-direct {p0}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getMapMarkOptions()Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/AMap;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    iget-boolean p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->isToTop:Z

    if-eqz p1, :cond_0

    .line 120
    invoke-virtual {p0}, Lio/dcloud/js/map/amap/adapter/MapMarker;->bringToTop()V

    :cond_0
    return-void
.end method

.method public isDraggable()Z
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 302
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->isDraggable()Z

    move-result v0

    return v0

    :cond_0
    iget-boolean v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->isDraggable:Z

    return v0
.end method

.method public loadImage(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "path"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mLoadImagePath:Ljava/lang/String;

    return-void
.end method

.method public loadImageBitmap(Landroid/widget/ImageView;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "imageView"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    .line 392
    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v0

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IFrameView;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIWebview:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v1}, Lio/dcloud/common/DHInterface/IWebview;->obtainFullUrl()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mLoadImagePath:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lio/dcloud/common/DHInterface/IApp;->convert2AbsFullPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 393
    invoke-static {v0}, Lio/dcloud/common/adapter/util/CanvasHelper;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 394
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    .line 395
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    return-void
.end method

.method public loadImageDataURL(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "base64"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mLoadImageUrlData:Ljava/lang/String;

    return-void
.end method

.method public setBubble(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "label",
            "icon",
            "isPop"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mBubbleLabel:Ljava/lang/String;

    iput-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mBubbleIcon:Ljava/lang/String;

    iput-boolean p3, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->isPop:Z

    return-void
.end method

.method public setBubbleIcon(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pBubbleIcon"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mBubbleIcon:Ljava/lang/String;

    return-void
.end method

.method public setBubbleLabel(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pBubbleLabel"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mBubbleLabel:Ljava/lang/String;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 200
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setSnippet(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setDraggable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "draggable"
        }
    .end annotation

    iput-boolean p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->isDraggable:Z

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 292
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setDraggable(Z)V

    :cond_0
    return-void
.end method

.method public setIcon(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pIcon"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIcon:Ljava/lang/String;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 136
    invoke-virtual {p0, p1}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getIcon(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setIcon(Lcom/amap/api/maps/model/BitmapDescriptor;)V

    :cond_0
    return-void
.end method

.method public setIcons(Lorg/json/JSONArray;I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "jsonArray",
            "period"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 314
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIcons:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 315
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    :try_start_0
    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIcons:Ljava/util/ArrayList;

    .line 317
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getIcon(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 320
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    if-lez p2, :cond_1

    iput p2, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mPeriod:I

    :cond_1
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIcons:Ljava/util/ArrayList;

    .line 326
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_2

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz p1, :cond_2

    iget-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIcons:Ljava/util/ArrayList;

    .line 327
    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/Marker;->setIcons(Ljava/util/ArrayList;)V

    iget p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mPeriod:I

    if-lez p1, :cond_2

    iget-object p2, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    .line 329
    invoke-virtual {p2, p1}, Lcom/amap/api/maps/model/Marker;->setPeriod(I)V

    :cond_2
    return-void
.end method

.method public setLabel(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pLabel"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mLabel:Ljava/lang/String;

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz p1, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mIcon:Ljava/lang/String;

    .line 151
    invoke-virtual {p0, v0}, Lio/dcloud/js/map/amap/adapter/MapMarker;->getIcon(Ljava/lang/String;)Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/Marker;->setIcon(Lcom/amap/api/maps/model/BitmapDescriptor;)V

    :cond_0
    return-void
.end method

.method public setMapPoint(Lio/dcloud/js/map/amap/adapter/MapPoint;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pMapPoint"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMapPoint:Lio/dcloud/js/map/amap/adapter/MapPoint;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    .line 168
    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatLng()Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setPosition(Lcom/amap/api/maps/model/LatLng;)V

    :cond_0
    return-void
.end method

.method public setPop(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "isPop"
        }
    .end annotation

    iput-boolean p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->isPop:Z

    return-void
.end method

.method public setUuid(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "uuid"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->uuid:Ljava/lang/String;

    return-void
.end method

.method public show()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/MapMarker;->mMarker:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 270
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/Marker;->setVisible(Z)V

    :cond_0
    return-void
.end method
