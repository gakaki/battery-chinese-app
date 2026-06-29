.class public Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;
.super Lcom/autonavi/base/ae/gmap/gloverlay/BaseMapOverlay;
.source "CrossVectorOverlay.java"

# interfaces
.implements Lcom/autonavi/amap/mapcore/interfaces/ICrossVectorOverlay;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/autonavi/base/ae/gmap/gloverlay/BaseMapOverlay<",
        "Lcom/autonavi/base/ae/gmap/gloverlay/GLCrossVector;",
        "Ljava/lang/Object;",
        ">;",
        "Lcom/autonavi/amap/mapcore/interfaces/ICrossVectorOverlay;"
    }
.end annotation


# instance fields
.field attr:Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;

.field private imageListener:Lcom/amap/api/maps/model/CrossOverlay$GenerateCrossImageListener;

.field private isImageMode:Z

.field private updateListener:Lcom/amap/api/maps/model/CrossOverlay$OnCrossVectorUpdateListener;


# direct methods
.method public constructor <init>(ILandroid/content/Context;Lcom/autonavi/amap/mapcore/interfaces/IAMap;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseMapOverlay;-><init>(ILandroid/content/Context;Lcom/autonavi/amap/mapcore/interfaces/IAMap;)V

    const/4 p1, 0x0

    .line 25
    iput-boolean p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->isImageMode:Z

    const/4 p1, 0x0

    .line 119
    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->attr:Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;

    return-void
.end method

.method static synthetic access$000(Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;)Z
    .locals 0

    .line 23
    iget-boolean p0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->isImageMode:Z

    return p0
.end method

.method static synthetic access$100(Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;Z)V
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->initImageMode(Z)V

    return-void
.end method

.method static synthetic access$200(Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;I)V
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->drawVectorFailed(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;)Lcom/amap/api/maps/model/CrossOverlay$OnCrossVectorUpdateListener;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->updateListener:Lcom/amap/api/maps/model/CrossOverlay$OnCrossVectorUpdateListener;

    return-object p0
.end method

.method private drawVectorFailed(I)V
    .locals 2

    .line 202
    iget-boolean v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->isImageMode:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->imageListener:Lcom/amap/api/maps/model/CrossOverlay$GenerateCrossImageListener;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 203
    invoke-interface {v0, v1, p1}, Lcom/amap/api/maps/model/CrossOverlay$GenerateCrossImageListener;->onGenerateComplete(Landroid/graphics/Bitmap;I)V

    .line 205
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->updateListener:Lcom/amap/api/maps/model/CrossOverlay$OnCrossVectorUpdateListener;

    if-eqz v0, :cond_1

    .line 206
    new-instance v0, Lcom/amap/api/maps/model/CrossOverlay$UpdateItem;

    invoke-direct {v0}, Lcom/amap/api/maps/model/CrossOverlay$UpdateItem;-><init>()V

    .line 207
    iput p1, v0, Lcom/amap/api/maps/model/CrossOverlay$UpdateItem;->dataUpdateFlag:I

    .line 208
    iget-object p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->updateListener:Lcom/amap/api/maps/model/CrossOverlay$OnCrossVectorUpdateListener;

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Lcom/amap/api/maps/model/CrossOverlay$OnCrossVectorUpdateListener;->onUpdate(ILcom/amap/api/maps/model/CrossOverlay$UpdateItem;)V

    :cond_1
    return-void
.end method

.method private initImageMode(Z)V
    .locals 1

    .line 217
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mGLOverlay:Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;

    if-eqz v0, :cond_0

    .line 218
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mGLOverlay:Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;

    check-cast v0, Lcom/autonavi/base/ae/gmap/gloverlay/GLCrossVector;

    invoke-virtual {v0, p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/GLCrossVector;->initTextureCallback(Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addItem(Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public addOverlayTexture(Landroid/graphics/Bitmap;II)V
    .locals 1

    .line 89
    new-instance v0, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;

    invoke-direct {v0}, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;-><init>()V

    .line 90
    iput p2, v0, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mId:I

    .line 91
    iput p3, v0, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mAnchor:I

    .line 93
    iput-object p1, v0, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mBitmap:Landroid/graphics/Bitmap;

    const/4 p1, 0x0

    .line 94
    iput p1, v0, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mXRatio:F

    .line 95
    iput p1, v0, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mYRatio:F

    const/4 p1, 0x1

    .line 96
    iput-boolean p1, v0, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->isGenMimps:Z

    .line 97
    iget-object p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    iget p2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mEngineID:I

    invoke-interface {p1, p2, v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->addOverlayTexture(ILcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;)V

    return-void
.end method

.method public createOverlayTexture(Landroid/graphics/Bitmap;)I
    .locals 2

    .line 101
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    iget v1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mEngineID:I

    invoke-interface {v0, v1, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->createOverlayTexture(ILandroid/graphics/Bitmap;)I

    move-result p1

    return p1
.end method

.method public dipToPixel(Landroid/content/Context;I)I
    .locals 2

    if-nez p1, :cond_0

    return p2

    :cond_0
    const/4 v0, 0x1

    int-to-float v1, p2

    .line 112
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 110
    invoke-static {v0, v1, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    float-to-int p1, p1

    return p1

    :catch_0
    return p2
.end method

.method public imageContentResult([III)V
    .locals 2

    const/4 v0, -0x1

    if-nez p1, :cond_0

    .line 258
    invoke-direct {p0, v0}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->drawVectorFailed(I)V

    return-void

    .line 261
    :cond_0
    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->imageListener:Lcom/amap/api/maps/model/CrossOverlay$GenerateCrossImageListener;

    if-eqz v1, :cond_2

    .line 262
    invoke-static {p1, p2, p3}, Lcom/amap/api/col/3l/dx;->a([III)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 263
    iget-object p2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->imageListener:Lcom/amap/api/maps/model/CrossOverlay$GenerateCrossImageListener;

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    :cond_1
    invoke-interface {p2, p1, v0}, Lcom/amap/api/maps/model/CrossOverlay$GenerateCrossImageListener;->onGenerateComplete(Landroid/graphics/Bitmap;I)V

    :cond_2
    return-void
.end method

.method protected iniGLOverlay()V
    .locals 2

    .line 40
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_0

    .line 41
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay$1;

    invoke-direct {v1, p0}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay$1;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public remove()V
    .locals 2

    const/4 v0, 0x0

    .line 223
    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->imageListener:Lcom/amap/api/maps/model/CrossOverlay$GenerateCrossImageListener;

    const/4 v0, 0x0

    .line 224
    invoke-virtual {p0, v0}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->setVisible(Z)V

    .line 225
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_0

    .line 226
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay$5;

    invoke-direct {v1, p0}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay$5;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public resumeMarker(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 57
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_0

    .line 58
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay$2;

    invoke-direct {v1, p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay$2;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;Landroid/graphics/Bitmap;)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public setAttribute(Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->attr:Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;

    return-void
.end method

.method public setData([B)I
    .locals 6

    .line 143
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, -0x1

    const/16 v2, 0x15

    if-ge v0, v2, :cond_0

    .line 144
    invoke-direct {p0, v1}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->drawVectorFailed(I)V

    return v1

    .line 149
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->attr:Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;

    if-nez v0, :cond_1

    .line 150
    new-instance v0, Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;

    invoke-direct {v0}, Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;-><init>()V

    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->attr:Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;

    .line 152
    new-instance v2, Landroid/graphics/Rect;

    iget-object v3, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v3}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapWidth()I

    move-result v3

    iget-object v4, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v4}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapHeight()I

    move-result v4

    mul-int/lit8 v4, v4, 0x4

    div-int/lit8 v4, v4, 0xb

    const/4 v5, 0x0

    invoke-direct {v2, v5, v5, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v2, v0, Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;->stAreaRect:Landroid/graphics/Rect;

    .line 154
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->attr:Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;

    const/16 v2, 0xd9

    const/16 v3, 0x5f

    invoke-static {v2, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    iput v2, v0, Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;->stAreaColor:I

    .line 156
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->attr:Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;

    iget-object v2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mContext:Landroid/content/Context;

    const/16 v3, 0x16

    invoke-virtual {p0, v2, v3}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->dipToPixel(Landroid/content/Context;I)I

    move-result v2

    iput v2, v0, Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;->fArrowBorderWidth:I

    .line 158
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->attr:Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;

    const/16 v2, 0x32

    const/16 v3, 0x14

    invoke-static {v5, v5, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    iput v2, v0, Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;->stArrowBorderColor:I

    .line 160
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->attr:Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;

    iget-object v2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mContext:Landroid/content/Context;

    const/16 v3, 0x12

    invoke-virtual {p0, v2, v3}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->dipToPixel(Landroid/content/Context;I)I

    move-result v2

    iput v2, v0, Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;->fArrowLineWidth:I

    .line 162
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->attr:Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;

    const/16 v2, 0xfd

    const/16 v3, 0x41

    const/16 v4, 0xff

    invoke-static {v4, v4, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    iput v2, v0, Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;->stArrowLineColor:I

    .line 163
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->attr:Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;

    iput-boolean v5, v0, Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;->dayMode:Z

    :cond_1
    if-eqz p1, :cond_2

    .line 167
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->attr:Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;

    if-eqz v0, :cond_2

    .line 169
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_2

    .line 172
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v2, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay$4;

    invoke-direct {v2, p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay$4;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;[B)V

    invoke-interface {v0, v2}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    :cond_2
    return v1
.end method

.method public setGenerateCrossImageListener(Lcom/amap/api/maps/model/CrossOverlay$GenerateCrossImageListener;)V
    .locals 0

    .line 245
    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->imageListener:Lcom/amap/api/maps/model/CrossOverlay$GenerateCrossImageListener;

    return-void
.end method

.method public setImageMode(Z)V
    .locals 0

    .line 241
    iput-boolean p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->isImageMode:Z

    return-void
.end method

.method public setOnCrossVectorUpdateListener(Lcom/amap/api/maps/model/CrossOverlay$OnCrossVectorUpdateListener;)V
    .locals 0

    .line 249
    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->updateListener:Lcom/amap/api/maps/model/CrossOverlay$OnCrossVectorUpdateListener;

    return-void
.end method

.method public setVisible(Z)V
    .locals 2

    .line 127
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_0

    .line 128
    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay$3;

    invoke-direct {v1, p0, p1}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay$3;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;Z)V

    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->queueEvent(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
