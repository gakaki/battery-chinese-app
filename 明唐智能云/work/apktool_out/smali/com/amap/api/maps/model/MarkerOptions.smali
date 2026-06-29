.class public final Lcom/amap/api/maps/model/MarkerOptions;
.super Lcom/amap/api/maps/model/BaseOptions;
.source "MarkerOptions.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;
    }
.end annotation


# static fields
.field public static final CREATOR:Lcom/amap/api/maps/model/MarkerOptionsCreator;


# instance fields
.field a:Ljava/lang/String;

.field private alpha:F

.field private altitude:F

.field private anchorU:F

.field private anchorV:F

.field private angleOffset:F

.field private autoOverturn:Z

.field private bitmapDescriptors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/BitmapDescriptor;",
            ">;"
        }
    .end annotation
.end field

.field private dispLevel:I

.field private gpsLatLng:Lcom/amap/api/maps/model/LatLng;

.field private infoWindowEnabled:Z

.field private isBelowMaskLayer:Z

.field private isDraggable:Z

.field private isFlat:Z

.field private isGps:Z

.field private isRotatingMode:Z

.field private isViewMode:Z

.field private isVisible:Z

.field private latLng:Lcom/amap/api/maps/model/LatLng;

.field private offsetX:I

.field private offsetY:I

.field private period:I

.field private perspective:Z

.field private rotate:F

.field private screenX:I

.field private screenY:I

.field private snippet:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private updateFlags:Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;

.field private zIndex:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    new-instance v0, Lcom/amap/api/maps/model/MarkerOptionsCreator;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MarkerOptionsCreator;-><init>()V

    sput-object v0, Lcom/amap/api/maps/model/MarkerOptions;->CREATOR:Lcom/amap/api/maps/model/MarkerOptionsCreator;

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    .line 211
    invoke-direct {p0}, Lcom/amap/api/maps/model/BaseOptions;-><init>()V

    const/high16 v0, 0x3f000000    # 0.5f

    .line 31
    iput v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->anchorU:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 32
    iput v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->anchorV:F

    const/4 v1, 0x0

    .line 33
    iput v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->zIndex:F

    const/4 v2, 0x0

    .line 34
    iput-boolean v2, p0, Lcom/amap/api/maps/model/MarkerOptions;->isDraggable:Z

    const/4 v3, 0x1

    .line 35
    iput-boolean v3, p0, Lcom/amap/api/maps/model/MarkerOptions;->isVisible:Z

    .line 36
    iput v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->altitude:F

    .line 41
    iput-boolean v2, p0, Lcom/amap/api/maps/model/MarkerOptions;->perspective:Z

    .line 43
    iput v2, p0, Lcom/amap/api/maps/model/MarkerOptions;->offsetX:I

    iput v2, p0, Lcom/amap/api/maps/model/MarkerOptions;->offsetY:I

    .line 45
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lcom/amap/api/maps/model/MarkerOptions;->bitmapDescriptors:Ljava/util/List;

    const/16 v4, 0x14

    .line 50
    iput v4, p0, Lcom/amap/api/maps/model/MarkerOptions;->period:I

    .line 51
    iput-boolean v2, p0, Lcom/amap/api/maps/model/MarkerOptions;->isGps:Z

    .line 52
    iput-boolean v2, p0, Lcom/amap/api/maps/model/MarkerOptions;->isFlat:Z

    .line 53
    iput-boolean v2, p0, Lcom/amap/api/maps/model/MarkerOptions;->isRotatingMode:Z

    .line 54
    iput v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->angleOffset:F

    .line 60
    iput-boolean v2, p0, Lcom/amap/api/maps/model/MarkerOptions;->isViewMode:Z

    .line 532
    iput v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->alpha:F

    .line 534
    iput-boolean v2, p0, Lcom/amap/api/maps/model/MarkerOptions;->autoOverturn:Z

    .line 536
    iput-boolean v3, p0, Lcom/amap/api/maps/model/MarkerOptions;->infoWindowEnabled:Z

    const/4 v0, 0x5

    .line 538
    iput v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->dispLevel:I

    .line 839
    new-instance v0, Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->updateFlags:Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;

    const-string v0, "MarkerOptions"

    .line 212
    iput-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->type:Ljava/lang/String;

    return-void
.end method

.method private a()V
    .locals 1

    .line 262
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->bitmapDescriptors:Ljava/util/List;

    if-nez v0, :cond_0

    .line 264
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->bitmapDescriptors:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 266
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    return-void
.end method

.method private b()V
    .locals 7

    .line 827
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->isGps:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->latLng:Lcom/amap/api/maps/model/LatLng;

    if-eqz v0, :cond_0

    .line 828
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->latLng:Lcom/amap/api/maps/model/LatLng;

    iget-wide v0, v0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-object v2, p0, Lcom/amap/api/maps/model/MarkerOptions;->latLng:Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, v2, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v0, v1, v2, v3}, Lcom/autonavi/util/a;->a(DD)[D

    move-result-object v0

    .line 831
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    const/4 v2, 0x1

    aget-wide v3, v0, v2

    const/4 v5, 0x0

    aget-wide v5, v0, v5

    invoke-direct {v1, v3, v4, v5, v6}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    iput-object v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->gpsLatLng:Lcom/amap/api/maps/model/LatLng;

    .line 832
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->updateFlags:Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;

    iput-boolean v2, v0, Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;->gpsLatLngUpdate:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 835
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method


# virtual methods
.method public final alpha(F)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 551
    iput p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->alpha:F

    return-object p0
.end method

.method public final altitude(F)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 685
    iput p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->altitude:F

    return-object p0
.end method

.method public final anchor(FF)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 300
    iput p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->anchorU:F

    .line 301
    iput p2, p0, Lcom/amap/api/maps/model/MarkerOptions;->anchorV:F

    return-object p0
.end method

.method protected final angleOffset(F)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 112
    iput p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->angleOffset:F

    return-object p0
.end method

.method public final autoOverturnInfoWindow(Z)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 572
    iput-boolean p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->autoOverturn:Z

    return-object p0
.end method

.method public final belowMaskLayer(Z)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 663
    iput-boolean p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isBelowMaskLayer:Z

    return-object p0
.end method

.method public final clone()Lcom/amap/api/maps/model/MarkerOptions;
    .locals 2

    .line 743
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 745
    invoke-virtual {v0}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    .line 747
    :goto_0
    new-instance v0, Lcom/amap/api/maps/model/MarkerOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/MarkerOptions;-><init>()V

    .line 748
    iget-object v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->latLng:Lcom/amap/api/maps/model/LatLng;

    iput-object v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->latLng:Lcom/amap/api/maps/model/LatLng;

    .line 749
    iget-object v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->gpsLatLng:Lcom/amap/api/maps/model/LatLng;

    iput-object v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->gpsLatLng:Lcom/amap/api/maps/model/LatLng;

    .line 750
    iget-object v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->title:Ljava/lang/String;

    iput-object v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->title:Ljava/lang/String;

    .line 751
    iget-object v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->snippet:Ljava/lang/String;

    iput-object v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->snippet:Ljava/lang/String;

    .line 752
    iget v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->anchorU:F

    iput v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->anchorU:F

    .line 753
    iget v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->anchorV:F

    iput v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->anchorV:F

    .line 754
    iget v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->zIndex:F

    iput v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->zIndex:F

    .line 755
    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isDraggable:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->isDraggable:Z

    .line 756
    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isVisible:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->isVisible:Z

    .line 758
    iget-object v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->a:Ljava/lang/String;

    iput-object v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->a:Ljava/lang/String;

    .line 759
    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->perspective:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->perspective:Z

    .line 760
    iget v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->offsetX:I

    iput v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->offsetX:I

    .line 761
    iget v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->offsetY:I

    iput v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->offsetY:I

    .line 762
    iget-object v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->bitmapDescriptors:Ljava/util/List;

    iput-object v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->bitmapDescriptors:Ljava/util/List;

    .line 763
    iget v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->period:I

    iput v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->period:I

    .line 764
    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isGps:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->isGps:Z

    .line 765
    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isFlat:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->isFlat:Z

    .line 766
    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isRotatingMode:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->isRotatingMode:Z

    .line 767
    iget v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->angleOffset:F

    iput v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->angleOffset:F

    .line 768
    iget v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->screenX:I

    iput v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->screenX:I

    .line 769
    iget v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->screenY:I

    iput v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->screenY:I

    .line 770
    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isViewMode:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->isViewMode:Z

    .line 772
    iget v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->alpha:F

    iput v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->alpha:F

    .line 773
    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->autoOverturn:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->autoOverturn:Z

    .line 774
    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->infoWindowEnabled:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->infoWindowEnabled:Z

    .line 775
    iget v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->dispLevel:I

    iput v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->dispLevel:I

    .line 776
    iget v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->rotate:F

    iput v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->rotate:F

    .line 777
    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isBelowMaskLayer:Z

    iput-boolean v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->isBelowMaskLayer:Z

    .line 779
    iget-object v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->updateFlags:Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;

    iput-object v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->updateFlags:Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;

    .line 781
    iget v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->altitude:F

    iput v1, v0, Lcom/amap/api/maps/model/MarkerOptions;->altitude:F

    return-object v0
.end method

.method public final bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 19
    invoke-virtual {p0}, Lcom/amap/api/maps/model/MarkerOptions;->clone()Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    return-object v0
.end method

.method public final describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final displayLevel(I)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 597
    iput p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->dispLevel:I

    return-object p0
.end method

.method public final draggable(Z)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 353
    iput-boolean p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isDraggable:Z

    return-object p0
.end method

.method public final getAlpha()F
    .locals 1

    .line 561
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->alpha:F

    return v0
.end method

.method public final getAltitude()F
    .locals 1

    .line 695
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->altitude:F

    return v0
.end method

.method public final getAnchorU()F
    .locals 1

    .line 433
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->anchorU:F

    return v0
.end method

.method public final getAnchorV()F
    .locals 1

    .line 463
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->anchorV:F

    return v0
.end method

.method public final getAngleOffset()F
    .locals 1

    .line 123
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->angleOffset:F

    return v0
.end method

.method public final getDisplayLevel()I
    .locals 1

    .line 609
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->dispLevel:I

    return v0
.end method

.method public final getIcon()Lcom/amap/api/maps/model/BitmapDescriptor;
    .locals 2

    .line 419
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->bitmapDescriptors:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 420
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->bitmapDescriptors:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/model/BitmapDescriptor;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getIcons()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/maps/model/BitmapDescriptor;",
            ">;"
        }
    .end annotation

    .line 154
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->bitmapDescriptors:Ljava/util/List;

    check-cast v0, Ljava/util/ArrayList;

    return-object v0
.end method

.method public final getInfoWindowOffsetX()I
    .locals 1

    .line 443
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->offsetX:I

    return v0
.end method

.method public final getInfoWindowOffsetY()I
    .locals 1

    .line 453
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->offsetY:I

    return v0
.end method

.method public final getPeriod()I
    .locals 1

    .line 180
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->period:I

    return v0
.end method

.method public final getPosition()Lcom/amap/api/maps/model/LatLng;
    .locals 1

    .line 389
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->latLng:Lcom/amap/api/maps/model/LatLng;

    return-object v0
.end method

.method public final getRotateAngle()F
    .locals 1

    .line 631
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->rotate:F

    return v0
.end method

.method protected final getScreenX()I
    .locals 1

    .line 810
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->screenX:I

    return v0
.end method

.method protected final getScreenY()I
    .locals 1

    .line 818
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->screenY:I

    return v0
.end method

.method public final getSnippet()Ljava/lang/String;
    .locals 1

    .line 409
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->snippet:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 1

    .line 399
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final bridge synthetic getUpdateFlags()Lcom/amap/api/maps/model/BaseOptions$BaseUpdateFlags;
    .locals 1

    .line 19
    invoke-virtual {p0}, Lcom/amap/api/maps/model/MarkerOptions;->getUpdateFlags()Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;

    move-result-object v0

    return-object v0
.end method

.method public final getUpdateFlags()Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;
    .locals 1

    .line 856
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->updateFlags:Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;

    return-object v0
.end method

.method public final getZIndex()F
    .locals 1

    .line 528
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->zIndex:F

    return v0
.end method

.method public final icon(Lcom/amap/api/maps/model/BitmapDescriptor;)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 1

    .line 280
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/maps/model/MarkerOptions;->a()V

    .line 281
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->bitmapDescriptors:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 282
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->bitmapDescriptors:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 283
    iput-boolean p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isRotatingMode:Z

    .line 284
    iget-object p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->updateFlags:Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;->bitmapDescriptorsUpdate:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 286
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-object p0
.end method

.method public final icons(Ljava/util/ArrayList;)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/maps/model/BitmapDescriptor;",
            ">;)",
            "Lcom/amap/api/maps/model/MarkerOptions;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 70
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 71
    iput-object p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->bitmapDescriptors:Ljava/util/List;

    const/4 p1, 0x0

    .line 72
    iput-boolean p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isRotatingMode:Z

    .line 73
    iget-object p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->updateFlags:Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;->bitmapDescriptorsUpdate:Z

    :cond_0
    return-object p0
.end method

.method public final infoWindowEnable(Z)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 641
    iput-boolean p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->infoWindowEnabled:Z

    return-object p0
.end method

.method public final isBelowMaskLayer()Z
    .locals 1

    .line 674
    iget-boolean v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->isBelowMaskLayer:Z

    return v0
.end method

.method public final isDraggable()Z
    .locals 1

    .line 473
    iget-boolean v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->isDraggable:Z

    return v0
.end method

.method public final isFlat()Z
    .locals 1

    .line 503
    iget-boolean v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->isFlat:Z

    return v0
.end method

.method public final isGps()Z
    .locals 1

    .line 493
    iget-boolean v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->isGps:Z

    return v0
.end method

.method public final isInfoWindowAutoOverturn()Z
    .locals 1

    .line 583
    iget-boolean v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->autoOverturn:Z

    return v0
.end method

.method public final isInfoWindowEnable()Z
    .locals 1

    .line 652
    iget-boolean v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->infoWindowEnabled:Z

    return v0
.end method

.method public final isPerspective()Z
    .locals 1

    .line 191
    iget-boolean v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->perspective:Z

    return v0
.end method

.method public final isRotatingMode()Z
    .locals 1

    .line 144
    iget-boolean v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->isRotatingMode:Z

    return v0
.end method

.method protected final isViewMode()Z
    .locals 1

    .line 801
    iget-boolean v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->isViewMode:Z

    return v0
.end method

.method public final isVisible()Z
    .locals 1

    .line 483
    iget-boolean v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->isVisible:Z

    return v0
.end method

.method public final period(I)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 1

    const/4 v0, 0x1

    if-gt p1, v0, :cond_0

    .line 166
    iput v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->period:I

    goto :goto_0

    .line 168
    :cond_0
    iput p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->period:I

    :goto_0
    return-object p0
.end method

.method public final perspective(Z)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 203
    iput-boolean p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->perspective:Z

    return-object p0
.end method

.method public final position(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 1

    .line 242
    iput-object p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->latLng:Lcom/amap/api/maps/model/LatLng;

    const/4 p1, 0x0

    .line 243
    iput-boolean p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isViewMode:Z

    .line 244
    invoke-direct {p0}, Lcom/amap/api/maps/model/MarkerOptions;->b()V

    .line 245
    iget-object p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->updateFlags:Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;->latlngUpdate:Z

    return-object p0
.end method

.method public final resetUpdateFlags()V
    .locals 1

    .line 847
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->updateFlags:Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;->reset()V

    return-void
.end method

.method public final rotateAngle(F)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 620
    iput p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->rotate:F

    return-object p0
.end method

.method public final rotatingIcons(Ljava/util/ArrayList;F)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/maps/model/BitmapDescriptor;",
            ">;F)",
            "Lcom/amap/api/maps/model/MarkerOptions;"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 89
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 90
    iput-object p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->bitmapDescriptors:Ljava/util/List;

    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-eqz v0, :cond_0

    .line 92
    iput p2, p0, Lcom/amap/api/maps/model/MarkerOptions;->angleOffset:F

    goto :goto_0

    :cond_0
    const/high16 p2, 0x43b40000    # 360.0f

    .line 94
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p2, p1

    iput p2, p0, Lcom/amap/api/maps/model/MarkerOptions;->angleOffset:F

    :goto_0
    const/4 p1, 0x1

    .line 97
    iput-boolean p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isRotatingMode:Z

    .line 98
    iget-object p2, p0, Lcom/amap/api/maps/model/MarkerOptions;->updateFlags:Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;

    iput-boolean p1, p2, Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;->bitmapDescriptorsUpdate:Z

    :cond_1
    return-object p0
.end method

.method public final setFlat(Z)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 257
    iput-boolean p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isFlat:Z

    return-object p0
.end method

.method public final setGps(Z)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 377
    iput-boolean p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isGps:Z

    .line 378
    invoke-direct {p0}, Lcom/amap/api/maps/model/MarkerOptions;->b()V

    return-object p0
.end method

.method public final setInfoWindowOffset(II)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 315
    iput p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->offsetX:I

    .line 316
    iput p2, p0, Lcom/amap/api/maps/model/MarkerOptions;->offsetY:I

    return-object p0
.end method

.method protected final setRotatingMode(Z)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 133
    iput-boolean p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isRotatingMode:Z

    return-object p0
.end method

.method protected final setScreenPosition(II)V
    .locals 0

    .line 791
    iput p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->screenX:I

    .line 792
    iput p2, p0, Lcom/amap/api/maps/model/MarkerOptions;->screenY:I

    const/4 p1, 0x1

    .line 793
    iput-boolean p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isViewMode:Z

    return-void
.end method

.method public final snippet(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 340
    iput-object p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->snippet:Ljava/lang/String;

    return-object p0
.end method

.method public final title(Ljava/lang/String;)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 328
    iput-object p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->title:Ljava/lang/String;

    return-object p0
.end method

.method public final visible(Z)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 0

    .line 365
    iput-boolean p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isVisible:Z

    return-object p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 4

    .line 713
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->latLng:Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 714
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->title:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 715
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->snippet:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 716
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->anchorU:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 717
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->anchorV:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 718
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->offsetX:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 719
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->offsetY:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v0, 0x8

    new-array v0, v0, [Z

    .line 720
    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isVisible:Z

    const/4 v2, 0x0

    aput-boolean v1, v0, v2

    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isDraggable:Z

    const/4 v3, 0x1

    aput-boolean v1, v0, v3

    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isGps:Z

    const/4 v3, 0x2

    aput-boolean v1, v0, v3

    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isFlat:Z

    const/4 v3, 0x3

    aput-boolean v1, v0, v3

    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->autoOverturn:Z

    const/4 v3, 0x4

    aput-boolean v1, v0, v3

    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->infoWindowEnabled:Z

    const/4 v3, 0x5

    aput-boolean v1, v0, v3

    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isBelowMaskLayer:Z

    const/4 v3, 0x6

    aput-boolean v1, v0, v3

    iget-boolean v1, p0, Lcom/amap/api/maps/model/MarkerOptions;->isRotatingMode:Z

    const/4 v3, 0x7

    aput-boolean v1, v0, v3

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBooleanArray([Z)V

    .line 721
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 722
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->period:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 723
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->bitmapDescriptors:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 724
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->zIndex:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 725
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->alpha:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 726
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->dispLevel:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 727
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->rotate:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 728
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->angleOffset:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 729
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->screenX:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 730
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->screenY:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 731
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->altitude:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 732
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->bitmapDescriptors:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 733
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->bitmapDescriptors:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Parcelable;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    :cond_0
    return-void
.end method

.method public final zIndex(F)Lcom/amap/api/maps/model/MarkerOptions;
    .locals 2

    .line 514
    iget v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->zIndex:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_0

    .line 515
    iget-object v0, p0, Lcom/amap/api/maps/model/MarkerOptions;->updateFlags:Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/amap/api/maps/model/MarkerOptions$MarkerUpdateFlags;->zIndexUpdate:Z

    .line 517
    :cond_0
    iput p1, p0, Lcom/amap/api/maps/model/MarkerOptions;->zIndex:F

    return-object p0
.end method
