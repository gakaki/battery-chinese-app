.class public Lcom/amap/api/maps/model/GLTFOverlayOptions;
.super Lcom/amap/api/maps/model/BaseOptions;
.source "GLTFOverlayOptions.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/lang/Cloneable;


# static fields
.field public static final CREATOR:Lcom/amap/api/maps/model/GLTFOverlayOptionsCreator;


# instance fields
.field private currentAnimationIndex:I

.field private infoWindowView:Lcom/amap/api/maps/model/BitmapDescriptor;

.field private isClick:Z

.field private isClickable:Z

.field private isDraggable:Z

.field private isGlbFormat:Z

.field private mAltitude:D

.field private mLatLng:Lcom/amap/api/maps/model/LatLng;

.field private mModelData:[B

.field private mScale:D

.field private mUriResources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/GLTFResourceIterm;",
            ">;"
        }
    .end annotation
.end field

.field private mXDegree:D

.field private mYDegree:D

.field private mZDegree:D

.field private maxZoom:F

.field private minZoom:F

.field private title:Ljava/lang/String;

.field private zIndex:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 465
    new-instance v0, Lcom/amap/api/maps/model/GLTFOverlayOptionsCreator;

    invoke-direct {v0}, Lcom/amap/api/maps/model/GLTFOverlayOptionsCreator;-><init>()V

    sput-object v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->CREATOR:Lcom/amap/api/maps/model/GLTFOverlayOptionsCreator;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 67
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    .line 28
    new-instance v0, Lcom/amap/api/maps/model/LatLng;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2, v1, v2}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    iput-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mLatLng:Lcom/amap/api/maps/model/LatLng;

    iput-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mZDegree:D

    iput-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mXDegree:D

    iput-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mYDegree:D

    iput-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mAltitude:D

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mScale:D

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mUriResources:Ljava/util/List;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isClickable:Z

    iput-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isDraggable:Z

    iput-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isClick:Z

    iput v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->currentAnimationIndex:I

    const/high16 v1, 0x40400000    # 3.0f

    iput v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->minZoom:F

    const/high16 v1, 0x41a00000    # 20.0f

    iput v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->maxZoom:F

    iput-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isGlbFormat:Z

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->zIndex:F

    const-string v0, "GLTFOverlayOptions"

    .line 68
    iput-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->type:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 442
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    .line 28
    new-instance v0, Lcom/amap/api/maps/model/LatLng;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2, v1, v2}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    iput-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mLatLng:Lcom/amap/api/maps/model/LatLng;

    iput-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mZDegree:D

    iput-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mXDegree:D

    iput-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mYDegree:D

    iput-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mAltitude:D

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mScale:D

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mUriResources:Ljava/util/List;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isClickable:Z

    iput-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isDraggable:Z

    iput-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isClick:Z

    iput v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->currentAnimationIndex:I

    const/high16 v1, 0x40400000    # 3.0f

    iput v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->minZoom:F

    const/high16 v1, 0x41a00000    # 20.0f

    iput v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->maxZoom:F

    iput-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isGlbFormat:Z

    const/4 v1, 0x0

    iput v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->zIndex:F

    .line 443
    const-class v1, Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/LatLng;

    iput-object v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mLatLng:Lcom/amap/api/maps/model/LatLng;

    .line 444
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v1

    iput-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mZDegree:D

    .line 445
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v1

    iput-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mXDegree:D

    .line 446
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v1

    iput-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mYDegree:D

    .line 447
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v1

    iput-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mAltitude:D

    .line 448
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v1

    iput-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mScale:D

    iget-object v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mModelData:[B

    .line 449
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readByteArray([B)V

    .line 450
    const-class v1, Lcom/amap/api/maps/model/GLTFResourceIterm;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readArrayList(Ljava/lang/ClassLoader;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mUriResources:Ljava/util/List;

    const/4 v1, 0x3

    new-array v1, v1, [Z

    .line 452
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readBooleanArray([Z)V

    aget-boolean v0, v1, v0

    iput-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isClickable:Z

    const/4 v0, 0x1

    aget-boolean v0, v1, v0

    iput-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isDraggable:Z

    const/4 v0, 0x2

    aget-boolean v0, v1, v0

    iput-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isGlbFormat:Z

    .line 456
    const-class v0, Lcom/amap/api/maps/model/BitmapDescriptor;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/model/BitmapDescriptor;

    iput-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->infoWindowView:Lcom/amap/api/maps/model/BitmapDescriptor;

    .line 457
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->title:Ljava/lang/String;

    .line 458
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->currentAnimationIndex:I

    .line 459
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->minZoom:F

    .line 460
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->maxZoom:F

    .line 461
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    iput p1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->zIndex:F

    return-void
.end method

.method constructor <init>(Lcom/amap/api/maps/model/LatLng;DDLjava/lang/String;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/maps/model/LatLng;",
            "DD",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/GLTFResourceIterm;",
            ">;)V"
        }
    .end annotation

    .line 85
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    .line 28
    new-instance v0, Lcom/amap/api/maps/model/LatLng;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2, v1, v2}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    iput-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mLatLng:Lcom/amap/api/maps/model/LatLng;

    iput-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mZDegree:D

    iput-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mXDegree:D

    iput-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mYDegree:D

    iput-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mAltitude:D

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mScale:D

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mUriResources:Ljava/util/List;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isClickable:Z

    iput-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isDraggable:Z

    iput-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isClick:Z

    iput v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->currentAnimationIndex:I

    const/high16 v1, 0x40400000    # 3.0f

    iput v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->minZoom:F

    const/high16 v1, 0x41a00000    # 20.0f

    iput v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->maxZoom:F

    iput-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isGlbFormat:Z

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->zIndex:F

    iput-object p1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mLatLng:Lcom/amap/api/maps/model/LatLng;

    iput-wide p2, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mAltitude:D

    iput-wide p4, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mScale:D

    if-eqz p6, :cond_0

    .line 90
    invoke-virtual {p6}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mModelData:[B

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 92
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mModelData:[B

    :goto_0
    iput-object p7, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mUriResources:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public altitude(D)Lcom/amap/api/maps/model/GLTFOverlayOptions;
    .locals 0

    iput-wide p1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mAltitude:D

    return-object p0
.end method

.method public clone()Lcom/amap/api/maps/model/GLTFOverlayOptions;
    .locals 3

    .line 499
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 501
    invoke-virtual {v0}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    .line 503
    :goto_0
    new-instance v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/GLTFOverlayOptions;-><init>()V

    iget-object v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mLatLng:Lcom/amap/api/maps/model/LatLng;

    .line 504
    invoke-virtual {v1}, Lcom/amap/api/maps/model/LatLng;->clone()Lcom/amap/api/maps/model/LatLng;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mLatLng:Lcom/amap/api/maps/model/LatLng;

    iget-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mZDegree:D

    iput-wide v1, v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mZDegree:D

    iget-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mXDegree:D

    iput-wide v1, v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mXDegree:D

    iget-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mYDegree:D

    iput-wide v1, v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mYDegree:D

    iget-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mAltitude:D

    iput-wide v1, v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mAltitude:D

    iget-wide v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mScale:D

    iput-wide v1, v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mScale:D

    iget-object v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mModelData:[B

    iput-object v1, v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mModelData:[B

    iget-object v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mUriResources:Ljava/util/List;

    iput-object v1, v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mUriResources:Ljava/util/List;

    iget-boolean v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isClickable:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isClickable:Z

    iget-boolean v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isDraggable:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isDraggable:Z

    iget-object v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->infoWindowView:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-eqz v1, :cond_0

    .line 515
    invoke-virtual {v1}, Lcom/amap/api/maps/model/BitmapDescriptor;->clone()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->infoWindowView:Lcom/amap/api/maps/model/BitmapDescriptor;

    :cond_0
    iget-object v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->title:Ljava/lang/String;

    if-eqz v1, :cond_1

    iput-object v1, v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->title:Ljava/lang/String;

    :cond_1
    iget v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->currentAnimationIndex:I

    iput v1, v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->currentAnimationIndex:I

    iget v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->minZoom:F

    iput v1, v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->minZoom:F

    iget v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->maxZoom:F

    iput v1, v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->maxZoom:F

    iget-boolean v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isGlbFormat:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isGlbFormat:Z

    iget v1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->zIndex:F

    iput v1, v0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->zIndex:F

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 20
    invoke-virtual {p0}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->clone()Lcom/amap/api/maps/model/GLTFOverlayOptions;

    move-result-object v0

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAltitude()D
    .locals 2

    iget-wide v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mAltitude:D

    return-wide v0
.end method

.method public getCurrentAnimationIndex()I
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->currentAnimationIndex:I

    return v0
.end method

.method public getInfoWindowView()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->infoWindowView:Lcom/amap/api/maps/model/BitmapDescriptor;

    return-object v0
.end method

.method public getLatLng()Lcom/amap/api/maps/model/LatLng;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mLatLng:Lcom/amap/api/maps/model/LatLng;

    return-object v0
.end method

.method public getMaxZoom()F
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->maxZoom:F

    return v0
.end method

.method public getMinZoom()F
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->minZoom:F

    return v0
.end method

.method public getModelData()[B
    .locals 1

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mModelData:[B

    return-object v0
.end method

.method public getScale()D
    .locals 2

    iget-wide v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mScale:D

    return-wide v0
.end method

.method public getUriResources()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/GLTFResourceIterm;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mUriResources:Ljava/util/List;

    return-object v0
.end method

.method public getXDegree()D
    .locals 2

    iget-wide v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mXDegree:D

    return-wide v0
.end method

.method public getYDegree()D
    .locals 2

    iget-wide v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mYDegree:D

    return-wide v0
.end method

.method public getZDegree()D
    .locals 2

    iget-wide v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mZDegree:D

    return-wide v0
.end method

.method public getZIndex()F
    .locals 1

    iget v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->zIndex:F

    return v0
.end method

.method public glbFormat(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isGlbFormat:Z

    return-void
.end method

.method public infoWindowView(Lcom/amap/api/maps/model/BitmapDescriptor;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->infoWindowView:Lcom/amap/api/maps/model/BitmapDescriptor;

    return-void
.end method

.method public isClickable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isClickable:Z

    return v0
.end method

.method public isDraggable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isDraggable:Z

    return v0
.end method

.method public isGlbFormat()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isGlbFormat:Z

    return v0
.end method

.method public isInfoWindowShow()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isClick:Z

    return v0
.end method

.method public latLng(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/GLTFOverlayOptions;
    .locals 0

    iput-object p1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mLatLng:Lcom/amap/api/maps/model/LatLng;

    return-object p0
.end method

.method public modelData([B)Lcom/amap/api/maps/model/GLTFOverlayOptions;
    .locals 0

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mModelData:[B

    :cond_0
    return-object p0
.end method

.method public rotationDegree(DDD)Lcom/amap/api/maps/model/GLTFOverlayOptions;
    .locals 0

    iput-wide p1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mXDegree:D

    iput-wide p3, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mYDegree:D

    iput-wide p5, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mZDegree:D

    return-object p0
.end method

.method public scale(D)Lcom/amap/api/maps/model/GLTFOverlayOptions;
    .locals 0

    iput-wide p1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mScale:D

    return-object p0
.end method

.method public setClickable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isClickable:Z

    return-void
.end method

.method public setCurrentAnimationIndex(I)V
    .locals 0

    iput p1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->currentAnimationIndex:I

    return-void
.end method

.method public setDraggable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isDraggable:Z

    return-void
.end method

.method public setZIndex(F)V
    .locals 0

    iput p1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->zIndex:F

    return-void
.end method

.method public setZoomRange(FF)V
    .locals 0

    iput p1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->minZoom:F

    iput p2, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->maxZoom:F

    return-void
.end method

.method public tapClick()V
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isClick:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isClick:Z

    return-void
.end method

.method public uriResources(Ljava/util/List;)Lcom/amap/api/maps/model/GLTFOverlayOptions;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/GLTFResourceIterm;",
            ">;)",
            "Lcom/amap/api/maps/model/GLTFOverlayOptions;"
        }
    .end annotation

    iput-object p1, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mUriResources:Ljava/util/List;

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mLatLng:Lcom/amap/api/maps/model/LatLng;

    .line 474
    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    iget-wide v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mZDegree:D

    .line 475
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    iget-wide v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mXDegree:D

    .line 476
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    iget-wide v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mYDegree:D

    .line 477
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    iget-wide v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mAltitude:D

    .line 478
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    iget-wide v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mScale:D

    .line 479
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mModelData:[B

    .line 480
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->mUriResources:Ljava/util/List;

    .line 481
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    const/4 v0, 0x3

    new-array v0, v0, [Z

    const/4 v1, 0x0

    iget-boolean v2, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isClickable:Z

    aput-boolean v2, v0, v1

    const/4 v1, 0x1

    iget-boolean v2, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isDraggable:Z

    aput-boolean v2, v0, v1

    const/4 v1, 0x2

    iget-boolean v2, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->isGlbFormat:Z

    aput-boolean v2, v0, v1

    .line 483
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBooleanArray([Z)V

    iget-object v0, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->infoWindowView:Lcom/amap/api/maps/model/BitmapDescriptor;

    if-eqz v0, :cond_0

    .line 485
    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    :cond_0
    iget-object p2, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->title:Ljava/lang/String;

    if-eqz p2, :cond_1

    .line 488
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    :cond_1
    iget p2, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->currentAnimationIndex:I

    .line 490
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->minZoom:F

    .line 491
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget p2, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->maxZoom:F

    .line 492
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget p2, p0, Lcom/amap/api/maps/model/GLTFOverlayOptions;->zIndex:F

    .line 493
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    return-void
.end method
